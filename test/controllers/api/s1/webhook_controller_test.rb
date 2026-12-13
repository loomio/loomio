require "test_helper"

class Api::S1::WebhookControllerTest < ActionDispatch::IntegrationTest
  setup do
    @secret_previous = ENV["LOOMIO_SUBSCRIPTIONS_CALLBACK_SECRET"]
    @installation_previous = ENV["LOOMIO_INSTALLATION_ID"]
    ENV["LOOMIO_SUBSCRIPTIONS_CALLBACK_SECRET"] = "callback-secret"
    ENV["LOOMIO_INSTALLATION_ID"] = "loomio.example"

    user = User.create!(name: "Coordinator", email: "coordinator@example.com",
      username: "coordinator", email_verified: true)
    @group = Group.new(name: "Example Cooperative", group_privacy: "secret")
    @group.creator = user
    @group.save!
  end

  teardown do
    restore_env("LOOMIO_SUBSCRIPTIONS_CALLBACK_SECRET", @secret_previous)
    restore_env("LOOMIO_INSTALLATION_ID", @installation_previous)
  end

  test "applies a signed subscription snapshot and records its receipt" do
    assert_difference -> { SubscriptionUpdateReceipt.count }, 1 do
      post_update(payload)
    end

    assert_response :ok
    subscription = @group.reload.subscription
    assert_equal "sub_123", subscription.billing_service_subscription_id
    assert_equal "product_123", subscription.billing_service_product_id
    assert_equal "price_123", subscription.billing_service_price_point_id
    assert_equal "connected-standard", subscription.plan
    assert_equal "active", subscription.state
    assert_equal "loomio_subscriptions", subscription.payment_method
    assert_equal 100, subscription.max_members
    assert_nil subscription.max_subgroups
    refute subscription.allow_guests
    assert_equal "USD", subscription.info.fetch("billing_service_currency")
  end

  test "applies max_subgroups entitlement for cap, disabled, and unlimited" do
    capped = versioned_payload("evt_cap", 1, state: "active")
    capped["subscription"]["price_point"]["id"] = "price_cap"
    capped["subscription"]["price_point"]["entitlements"]["max_subgroups"] = 3
    post_update(capped)
    assert_response :ok
    sub = @group.reload.subscription
    assert_equal 3, sub.max_subgroups

    disabled = versioned_payload("evt_zero", 2, state: "active")
    disabled["subscription"]["price_point"]["id"] = "price_zero"
    disabled["subscription"]["price_point"]["entitlements"]["max_subgroups"] = 0
    post_update(disabled)
    assert_response :ok
    assert_equal 0, sub.reload.max_subgroups

    unlimited = versioned_payload("evt_unlimited", 3, state: "active")
    unlimited["subscription"]["price_point"]["id"] = "price_unlimited"
    unlimited["subscription"]["price_point"]["entitlements"]["max_subgroups"] = nil
    post_update(unlimited)
    assert_response :ok
    assert_nil sub.reload.max_subgroups
  end

  test "preserves local entitlement overrides on renewals and reapplies entitlements on plan change" do
    post_update(versioned_payload("evt_purchase", 1, state: "active"))
    assert_response :ok
    sub = @group.reload.subscription
    assert_equal 100, sub.max_members
    refute sub.allow_guests

    sub.update!(max_members: 1000, allow_guests: true)

    renewal = versioned_payload("evt_renewal", 2, state: "active")
    renewal["subscription"]["next_billing_at"] = 2.months.from_now.iso8601
    post_update(renewal)
    assert_response :ok
    sub.reload
    assert_equal 1000, sub.max_members
    assert sub.allow_guests

    upgrade = versioned_payload("evt_upgrade", 3, state: "active")
    upgrade["subscription"]["product"] = { "id" => "product_pro", "code" => "pro", "name" => "Pro" }
    upgrade["subscription"]["price_point"]["id"] = "price_pro"
    upgrade["subscription"]["price_point"]["entitlements"]["max_members"] = 300
    upgrade["subscription"]["price_point"]["entitlements"]["allow_guests"] = true
    post_update(upgrade)
    assert_response :ok
    sub.reload
    assert_equal "pro", sub.plan
    assert_equal 300, sub.max_members
    assert sub.allow_guests
  end

  test "accepts a repeated delivery without applying it twice" do
    body = JSON.generate(payload)
    post_signed_body(body)

    assert_no_difference -> { SubscriptionUpdateReceipt.count } do
      post_signed_body(body)
    end

    assert_response :ok
  end

  test "rejects a reused event id with a different payload" do
    post_update(payload)
    changed = payload.deep_dup
    changed["subscription"]["state"] = "past_due"

    post_update(changed)

    assert_response :conflict
    assert_equal "active", @group.reload.subscription.state
  end

  test "rejects an invalid signature" do
    body = JSON.generate(payload)
    post api_s1_webhook_path,
      params: body,
      headers: signed_headers(body).merge("X-Loomio-Subscriptions-Signature" => "sha256=bad")

    assert_response :unauthorized
    assert_nil @group.reload.subscription
  end

  test "rejects a signed event of another type" do
    changed = payload.merge("type" => "subscription.deleted")

    post_update(changed)

    assert_response :unprocessable_entity
    assert_nil @group.reload.subscription
  end

  test "rejects a target kind that this Loomio subscription projection does not support" do
    changed = payload.deep_dup
    changed["target"] = {
      "id" => "target_seat",
      "kind" => "seat",
      "group_id" => @group.key,
      "user_id" => "user-123"
    }

    post_update(changed)

    assert_response :unprocessable_entity
    assert_nil @group.reload.subscription
  end

  test "does not overwrite a subscription that is still managed by Chargify" do
    subscription = Subscription.for!(@group)
    subscription.update!(
      plan: "legacy-product",
      state: "active",
      payment_method: "chargify",
      chargify_subscription_id: 123
    )

    assert_no_difference -> { SubscriptionUpdateReceipt.count } do
      post_update(payload)
    end

    assert_response :unprocessable_entity
    subscription.reload
    assert_equal "chargify", subscription.payment_method
    assert_equal "legacy-product", subscription.plan
    assert_nil subscription.billing_service_subscription_id
  end

  test "confirmed cancellation queues one discard and a notice after the discard" do
    @group.add_admin!(@group.creator)
    child = groups(:orphan_group)
    child.update_columns(parent_id: @group.id, subscription_id: nil)
    cancellation = payload
    cancellation["subscription"].merge!("state" => "canceled", "canceled_at" => Time.current.iso8601)

    assert_enqueued_jobs 1, only: WarnAndDiscardCanceledGroupWorker do
      2.times { post_update(cancellation) }
    end
    assert @group.reload.kept?

    assert_enqueued_jobs 1, only: ActionMailer::MailDeliveryJob do
      perform_enqueued_jobs(only: WarnAndDiscardCanceledGroupWorker)
    end
    assert @group.reload.discarded?
    assert child.reload.discarded?
    assert_no_enqueued_jobs(only: DestroyGroupWorker) { post_update(cancellation) }
  end

  test "a scheduled, expired, or stale billing event does not discard a group" do
    assert_no_enqueued_jobs(only: WarnAndDiscardCanceledGroupWorker) do
      %w[canceling expired active canceled].each_with_index do |state, index|
        update = payload
        update["event_id"] = "evt_#{index}"
        update["occurred_at"] = 1.day.ago.iso8601 if state == "canceled"
        update["subscription"]["state"] = state
        post_update(update)
        assert_response :ok
      end
    end
    assert_equal "active", @group.reload.subscription.state
    assert @group.kept?
  end

  test "returns unauthorized when the timestamp header is missing or malformed" do
    body = JSON.generate(payload)

    post api_s1_webhook_path, params: body,
      headers: signed_headers(body).except("X-Loomio-Subscriptions-Timestamp")
    assert_response :unauthorized

    post api_s1_webhook_path, params: body,
      headers: signed_headers(body).merge("X-Loomio-Subscriptions-Timestamp" => "soon")
    assert_response :unauthorized
    assert_nil @group.reload.subscription
  end

  test "records but does not apply a snapshot older than the applied version" do
    post_update(versioned_payload("evt_2", 2, state: "past_due"))
    assert_response :ok

    assert_difference -> { SubscriptionUpdateReceipt.count }, 1 do
      post_update(versioned_payload("evt_1", 1, state: "active"))
    end

    assert_response :ok
    subscription = @group.reload.subscription
    assert_equal "past_due", subscription.state
    assert_equal 2, subscription.billing_service_version
    assert_equal subscription, SubscriptionUpdateReceipt.find_by!(event_id: "evt_1").subscription
  end

  test "does not reapply a different event carrying the applied version" do
    post_update(versioned_payload("evt_2", 2, state: "past_due"))
    post_update(versioned_payload("evt_2b", 2, state: "canceled"))

    assert_response :ok
    assert_equal "past_due", @group.reload.subscription.state
  end

  test "applies a newer version and an unversioned snapshot from an older service" do
    post_update(versioned_payload("evt_1", 1, state: "active"))
    post_update(versioned_payload("evt_3", 3, state: "past_due"))

    assert_equal "past_due", @group.reload.subscription.state
    assert_equal 3, @group.subscription.billing_service_version

    unversioned = payload.merge("event_id" => "evt_unversioned")
    post_update(unversioned)

    assert_response :ok
    assert_equal "active", @group.reload.subscription.state
    assert_equal 3, @group.subscription.billing_service_version
  end

  test "applies the first version of a replacement service subscription" do
    post_update(versioned_payload("evt_old", 7, state: "canceled"))
    replacement = versioned_payload("evt_new", 1, state: "active")
    replacement["subscription"]["id"] = "sub_456"

    post_update(replacement)

    subscription = @group.reload.subscription
    assert_equal "sub_456", subscription.billing_service_subscription_id
    assert_equal "active", subscription.state
    assert_equal 1, subscription.billing_service_version
  end

  test "rejects a version that is not a positive integer" do
    post_update(versioned_payload("evt_bad", "2", state: "active"))

    assert_response :unprocessable_entity
    assert_nil @group.reload.subscription
  end

  test "moves a Chargify subscription to native billing on a matching cutover snapshot without overwriting local entitlements" do
    subscription = chargify_subscription
    subscription.update!(max_members: 1000, allow_guests: true)
    cutover = versioned_payload("evt_cutover", 1, state: "active")
    cutover["cutover"] = { "chargify_subscription_id" => 123 }

    post_update(cutover)

    assert_response :ok
    subscription.reload
    assert_equal "native", subscription.billing_owner
    assert_equal "loomio_subscriptions", subscription.payment_method
    assert_equal 123, subscription.chargify_subscription_id
    assert_equal "sub_123", subscription.billing_service_subscription_id
    assert_equal 1000, subscription.max_members
    assert subscription.allow_guests

    post_update(versioned_payload("evt_after", 2, state: "past_due"))
    assert_response :ok
    assert_equal "past_due", subscription.reload.state
    assert_equal 1000, subscription.max_members
  end

  test "refuses a cutover snapshot naming another Chargify subscription" do
    subscription = chargify_subscription
    cutover = payload.merge("cutover" => { "chargify_subscription_id" => 999 })

    assert_no_difference -> { SubscriptionUpdateReceipt.count } do
      post_update(cutover)
    end

    assert_response :unprocessable_entity
    assert_equal "chargify", subscription.reload.billing_owner
  end

  private

  def chargify_subscription
    subscription = Subscription.for!(@group)
    subscription.update!(plan: "legacy-product", state: "active", payment_method: "chargify",
      chargify_subscription_id: 123)
    subscription
  end

  def versioned_payload(event_id, version, state:)
    value = payload.merge("event_id" => event_id, "version" => version)
    value["subscription"]["state"] = state
    value
  end

  def payload
    {
      "event_id" => "evt_123",
      "type" => "subscription.updated",
      "occurred_at" => Time.current.iso8601,
      "installation_id" => "loomio.example",
      "organization" => { "id" => @group.key, "name" => @group.name },
      "target" => {
        "id" => "target_123",
        "kind" => "group",
        "group_id" => @group.key,
        "group_name" => @group.name
      },
      "subscription" => {
        "id" => "sub_123",
        "state" => "active",
        "product" => {
          "id" => "product_123",
          "code" => "connected-standard",
          "name" => "Standard"
        },
        "price_point" => {
          "id" => "price_123",
          "name" => "Standard monthly",
          "entitlements" => {
            "max_members" => 100,
            "max_orgs" => 1,
            "max_subgroups" => nil,
            "max_threads" => nil,
            "allow_guests" => false
          }
        },
        "currency" => "USD",
        "recurring_amount_cents" => 2_900,
        "interval_count" => 1,
        "interval_unit" => "month",
        "current_period_started_at" => Time.current.iso8601,
        "current_period_ends_at" => 1.month.from_now.iso8601,
        "next_billing_at" => 1.month.from_now.iso8601,
        "expires_at" => nil,
        "canceled_at" => nil
      }
    }
  end

  def post_update(value)
    post_signed_body(JSON.generate(value))
  end

  def post_signed_body(body)
    post api_s1_webhook_path, params: body, headers: signed_headers(body)
  end

  def signed_headers(body)
    timestamp = Time.current.to_i.to_s
    signature = OpenSSL::HMAC.hexdigest("SHA256", ENV.fetch("LOOMIO_SUBSCRIPTIONS_CALLBACK_SECRET"),
      "#{timestamp}.#{body}")
    {
      "Content-Type" => "application/json",
      "X-Loomio-Subscriptions-Event-Id" => JSON.parse(body).fetch("event_id"),
      "X-Loomio-Subscriptions-Timestamp" => timestamp,
      "X-Loomio-Subscriptions-Signature" => "sha256=#{signature}"
    }
  end

  def restore_env(name, value)
    value.nil? ? ENV.delete(name) : ENV[name] = value
  end
end
