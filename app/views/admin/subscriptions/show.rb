# frozen_string_literal: true

class Views::Admin::Subscriptions::Show < Views::Admin::Layout
  def initialize(subscription:)
    super(title: "Subscription ##{subscription.id}")
    @subscription = subscription
  end

  def view_template
    page_header("Subscription ##{@subscription.id}", action_label: "Edit subscription", action_path: edit_admin_subscription_path(@subscription))
    render_status_panel
    render_entitlements_panel
    render_groups_panel
    render_details_panel
    if @subscription.billing_owner_chargify? && @subscription.chargify_subscription_id.present?
      panel("Operations") do
        button_to "Refresh from Chargify", refresh_admin_subscription_path(@subscription), method: :post, class: "admin-button", form: { data: { confirm: "Refresh this subscription from Chargify?" } }
      end
    end
  end

  private

  def render_status_panel
    panel("Subscription") do
      dl(class: "admin-definition-list") do
        detail_row("State") { value(@subscription.state) }
        detail_row("Plan") { plan_summary }
        detail_row("Billing") { billing_summary }
        if @subscription.billing_service_subscription_id.present?
          detail_row("Subscriptions app") do
            link_to @subscription.billing_service_subscription_id, billing_service_subscription_url, target: "_blank", rel: "noopener noreferrer"
          end
          if customer_search_url
            detail_row("Customer") do
              link_to "Find in Loomio Subscriptions", customer_search_url, target: "_blank", rel: "noopener noreferrer"
            end
          end
        end
        detail_row("Renewed at") { value(@subscription.renewed_at) }
        detail_row("Renews at") { value(@subscription.renews_at) }
        detail_row("Expires at") { value(@subscription.expires_at) }
        detail_row("Canceled at") { value(@subscription.canceled_at) } if @subscription.canceled_at.present?
      end
    end
  end

  def render_entitlements_panel
    panel("Entitlements") do
      definition_list(@subscription, entitlement_keys)
    end
  end

  def render_groups_panel
    panel("Groups") do
      ul(class: "admin-list") do
        @subscription.groups.each { |group| li { link_to group.name, admin_group_path(group) } }
      end
    end
  end

  def render_details_panel
    panel("Technical & legacy details") do
      details(class: "admin-disclosure") do
        summary { "Show IDs and sync metadata" }
        definition_list(@subscription, detail_keys) do |key, attribute|
          if key == :chargify_subscription_id && attribute.present? && @subscription.billing_owner_chargify? && ENV["CHARGIFY_APP_NAME"].present?
            link_to attribute.to_s, "https://#{ENV.fetch('CHARGIFY_APP_NAME')}.chargify.com/subscriptions/#{attribute}", target: "_blank", rel: "noopener noreferrer"
          else
            value(attribute)
          end
        end
      end
    end
  end

  def detail_row(label, &)
    div do
      dt { label }
      dd(&)
    end
  end

  def plan_summary
    info = @subscription.info || {}
    name = info["billing_service_product_name"].presence || @subscription.plan.presence || "—"
    cents = info["billing_service_recurring_amount_cents"]
    currency = info["billing_service_currency"]
    interval_unit = info["billing_service_interval_unit"]
    interval_count = info["billing_service_interval_count"].to_i

    return name unless cents && currency.present? && interval_unit.present?

    amount = Kernel.format("%.2f", cents.to_i / 100.0)
    cadence = interval_count > 1 ? "#{interval_count} #{interval_unit.pluralize}" : interval_unit
    "#{name} (#{currency} #{amount} / #{cadence})"
  end

  def billing_summary
    @subscription.billing_owner_native? ? "Loomio Subscriptions" : value(@subscription.payment_method)
  end

  def billing_service_subscription_url
    base = Subscriptions::Identity.service_url.chomp("/")
    "#{base}/admin/subscriptions/#{@subscription.billing_service_subscription_id}"
  end

  def customer_search_url
    query = @subscription.groups.first&.name.presence || @subscription.owner&.email.presence
    return unless query

    base = Subscriptions::Identity.service_url.chomp("/")
    "#{base}/admin/accounts?q=#{ERB::Util.url_encode(query)}"
  end

  def entitlement_keys
    %i[max_members max_threads max_orgs max_subgroups allow_guests allow_email_invitations]
  end

  def detail_keys
    %i[id plan payment_method owner_id billing_service_subscription_id billing_service_updated_at billing_service_version trial_extended_at chargify_subscription_id created_at updated_at]
  end
end
