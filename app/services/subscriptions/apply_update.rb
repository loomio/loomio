require "digest"

module Subscriptions
  class ApplyUpdate
    class InvalidUpdate < StandardError; end
    class EventConflict < StandardError; end

    STATE_MAP = {
      "trialing" => "active",
      "active" => "active",
      "past_due" => "past_due",
      "canceling" => "active",
      "canceled" => "canceled",
      "paused" => "on_hold",
      "on_hold" => "on_hold",
      "expired" => "canceled"
    }.freeze
    ENTITLEMENT_KEYS = %w[allow_guests max_members max_orgs max_subgroups max_threads].freeze
    OPTIONAL_ENTITLEMENT_KEYS = %w[allow_email_invitations].freeze

    def self.call(payload:, raw_body:)
      new(payload, raw_body).call
    end

    def initialize(payload, raw_body)
      @payload = payload
      @payload_digest = Digest::SHA256.hexdigest(raw_body)
      @event_id = payload.fetch("event_id")
      raise InvalidUpdate unless payload["type"] == "subscription.updated" && @event_id.present?

      @version = parse_version(payload["version"])
    end

    # The receipt and local entitlement projection change atomically. Repeated
    # delivery of the same event is successful without applying it twice, and a
    # snapshot older than the last applied version is recorded but not applied.
    def call
      existing = SubscriptionUpdateReceipt.find_by(event_id: @event_id)
      return existing.subscription if existing && existing.payload_digest == @payload_digest
      raise EventConflict if existing

      Subscription.transaction do |transaction|
        validate_installation!
        target = @payload.fetch("target")
        raise InvalidUpdate unless target.fetch("kind") == "group"

        group = Group.parents_only.find_by!(key: target.fetch("group_id"))
        group.lock!
        subscription = Subscription.for!(group)
        cutover = subscription.billing_owner == "chargify"
        raise InvalidUpdate if cutover && !cutover?(subscription)

        receipt = SubscriptionUpdateReceipt.create!(event_id: @event_id, payload_digest: @payload_digest)
        attributes = subscription_attributes(subscription, cutover: cutover)
        previous_update = subscription.billing_service_updated_at
        stale_timestamp = @version.nil? && previous_update && previous_update > attributes[:billing_service_updated_at]
        if stale?(subscription) || stale_timestamp
          Rails.logger.info("subscriptions: ignored stale snapshot #{@event_id} version #{@version} " \
            "for subscription #{subscription.id} at version #{subscription.billing_service_version}")
        else
          subscription.update!(attributes)
          log_cutover(subscription) if cutover
          if @payload.fetch("subscription").fetch("state") == "canceled"
            confirmed_at = subscription.billing_service_updated_at.iso8601(6)
            transaction.after_commit do
              WarnAndDiscardCanceledGroupWorker.enqueue_for(group.id, subscription, "billing_service", confirmed_at)
            end
          end
        end
        receipt.update!(subscription: subscription, processed_at: Time.current)
        subscription
      end
    rescue KeyError, TypeError, ArgumentError
      raise InvalidUpdate
    rescue ActiveRecord::RecordNotUnique
      retry
    end

    private

    # Versions increase per service Subscription. Payloads without a version
    # come from a service deployed before versioning and are applied as before.
    def parse_version(value)
      return if value.nil?
      raise InvalidUpdate unless value.is_a?(Integer) && value.positive?

      value
    end

    def stale?(subscription)
      return false if @version.nil? || subscription.billing_service_version.nil?
      return false unless subscription.billing_service_subscription_id == @payload.dig("subscription", "id")

      @version <= subscription.billing_service_version
    end

    # A signed cutover snapshot moves a Chargify-owned row to native billing.
    # It must name the Chargify subscription this row records, which is kept
    # for history.
    def cutover?(subscription)
      cutover = @payload["cutover"]
      return false if cutover.nil?
      raise InvalidUpdate unless cutover.is_a?(Hash)

      chargify_subscription_id = cutover["chargify_subscription_id"].to_s
      chargify_subscription_id.present? &&
        chargify_subscription_id == subscription.chargify_subscription_id.to_s
    end

    def log_cutover(subscription)
      Rails.logger.info("subscriptions: cutover applied for subscription #{subscription.id} " \
        "chargify #{subscription.chargify_subscription_id} to #{subscription.billing_service_subscription_id} " \
        "event #{@event_id}")
    end

    def validate_installation!
      expected = Identity.installation_id
      raise InvalidUpdate if expected.blank? || @payload["installation_id"] != expected
    end

    def subscription_attributes(subscription, cutover:)
      remote = @payload.fetch("subscription")
      product = remote.fetch("product")
      price_point = remote.fetch("price_point")
      entitlements = normalized_entitlements(price_point.fetch("entitlements"))
      state = STATE_MAP.fetch(remote.fetch("state"))
      occurred_at = Time.iso8601(@payload.fetch("occurred_at"))

      attributes = {
        billing_service_subscription_id: remote.fetch("id"),
        billing_service_product_id: product.fetch("id"),
        billing_service_price_point_id: price_point.fetch("id"),
        billing_service_updated_at: occurred_at,
        billing_service_version: @version || subscription.billing_service_version,
        plan: product.fetch("code"),
        state: state,
        payment_method: "loomio_subscriptions",
        renewed_at: parse_time(remote["current_period_started_at"]),
        renews_at: parse_time(remote["next_billing_at"]),
        expires_at: parse_time(remote["expires_at"]),
        canceled_at: parse_time(remote["canceled_at"]),
        activated_at: state == "active" ? (subscription.activated_at || occurred_at) : subscription.activated_at,
        info: (subscription.info || {}).merge(
          "billing_service_product_name" => product.fetch("name"),
          "billing_service_price_point_name" => price_point.fetch("name"),
          "billing_service_currency" => remote.fetch("currency"),
          "billing_service_recurring_amount_cents" => Integer(remote.fetch("recurring_amount_cents")),
          "billing_service_interval_count" => Integer(remote.fetch("interval_count")),
          "billing_service_interval_unit" => remote.fetch("interval_unit")
        )
      }

      # Only apply plan entitlements on a new purchase or plan/price-point change.
      # Renewals, state updates, and Chargify cutovers leave local admin overrides intact.
      attributes.merge!(entitlements) if apply_entitlements?(subscription, remote, product, price_point, cutover: cutover)
      attributes
    end

    def apply_entitlements?(subscription, remote, product, price_point, cutover:)
      return false if cutover

      subscription.billing_service_subscription_id != remote.fetch("id") ||
        subscription.billing_service_product_id != product.fetch("id") ||
        subscription.billing_service_price_point_id != price_point.fetch("id")
    end

    def normalized_entitlements(entitlements)
      raise InvalidUpdate unless entitlements.is_a?(Hash)
      extra_keys = entitlements.keys - ENTITLEMENT_KEYS
      raise InvalidUpdate unless (ENTITLEMENT_KEYS - entitlements.keys).empty? && (extra_keys - OPTIONAL_ENTITLEMENT_KEYS).empty?

      entitlements.to_h do |key, value|
        normalized = if key.start_with?("allow_")
          raise InvalidUpdate unless value.in?([ true, false ])
          value
        else
          parsed = value.nil? ? nil : Integer(value)
          raise InvalidUpdate if parsed && parsed.negative?
          parsed
        end
        [ key, normalized ]
      end.symbolize_keys
    end

    def parse_time(value)
      Time.iso8601(value) if value.present?
    end
  end
end
