# frozen_string_literal: true

class Views::Admin::Subscriptions::Edit < Views::Admin::Layout
  def initialize(subscription:)
    super(title: "Edit subscription ##{subscription.id}")
    @subscription = subscription
  end

  def view_template
    page_header("Edit subscription ##{@subscription.id}")
    form_with(model: @subscription, url: admin_subscription_path(@subscription), method: :put, class: "admin-form") do |form|
      form_errors(@subscription, title: "Subscription could not be updated")
      if @subscription.billing_owner_native?
        plan_field_native(form)
      else
        select_field(form, :plan, plan_choices)
      end
      select_field(form, :payment_method, Subscription::PAYMENT_METHODS)
      select_field(form, :state, Subscription::STATES)
      field(form, :expires_at, value: @subscription.expires_at&.iso8601)
      field(form, :max_threads, type: :number_field)
      field(form, :max_members, type: :number_field)
      field(form, :max_orgs, type: :number_field)
      field(form, :max_subgroups, type: :number_field)
      checkbox_field(form, :allow_guests)
      checkbox_field(form, :allow_email_invitations)
      field(form, :chargify_subscription_id)
      field(form, :owner_id, type: :number_field)
      form.submit("Save subscription", class: "admin-button")
      unless @subscription.billing_owner_native?
        form.button("Save and refresh from Chargify", name: "refresh_from_chargify", value: "1", class: "admin-button")
      end
    end
  end

  private

  # Keep the stored plan selectable so saving the form never silently resets
  # it to the first Chargify plan.
  def plan_choices
    choices = Object.const_defined?(:SubscriptionService) ? SubscriptionService::PLANS.keys : []
    return choices if @subscription.plan.blank? || choices.include?(@subscription.plan)

    [ @subscription.plan, *choices ]
  end

  # The subscription service owns native plans; a disabled field is not
  # submitted, so the stored product code is kept.
  def plan_field_native(form)
    div(class: "admin-field") do
      form.label(:plan)
      form.select(:plan, [ @subscription.plan ].compact, {}, disabled: true)
      p { "Managed by Loomio Subscriptions" }
    end
  end
end
