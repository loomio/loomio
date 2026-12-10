# frozen_string_literal: true

class Views::Subscriptions::CustomPlan < Views::BasicLayout
  def initialize(group:, subscription:, allow_self_service: false)
    @group = group
    @subscription = subscription
    @allow_self_service = allow_self_service
    super(title: heading_text)
  end

  def view_template
    main(class: "sistema", style: "max-width: 680px; margin: 24px auto; padding: 32px; background: #fff; border-radius: 12px;") do
      h1(style: "margin: 0 0 12px; font-size: 24px; font-weight: 600; line-height: 1.3;") do
        heading_text
      end
      p(style: "margin: 0 0 16px; color: #374151; font-size: 15px; line-height: 1.6;") do
        strong { @group.full_name }
        if @allow_self_service
          plain " is currently on a #{free_or_lifetime_label} plan."
        else
          plain " has an active custom subscription managed directly by the Loomio team."
        end
      end

      div(style: "margin: 0 0 20px; padding: 16px; border: 1px solid #e5e7eb; border-radius: 8px; background: #f9fafb; font-size: 14px; color: #374151;") do
        div(style: "margin-bottom: 6px;") do
          strong { "Plan: " }
          plain plan_label
        end
        unless @allow_self_service
          div(style: "margin-bottom: 6px;") do
            strong { "Billing arrangement: " }
            plain arrangement_label
          end
        end
        div do
          strong { "Status: " }
          plain status_label
        end
      end

      if @allow_self_service
        p(style: "margin: 0 0 24px; color: #4b5563; font-size: 15px; line-height: 1.6;") do
          "If you'd like to move to a current paid subscription, you can choose a plan anytime."
        end
      else
        p(style: "margin: 0 0 24px; color: #4b5563; font-size: 15px; line-height: 1.6;") do
          plain "To make changes to this subscription, please get in touch at "
          a(href: "mailto:contact@loomio.org", style: "color: var(--loomio-primary-color, #3157f6);") { "contact@loomio.org" }
          plain "."
        end
      end

      div(style: "display: flex; flex-wrap: wrap; align-items: center; gap: 16px;") do
        if @allow_self_service
          a(
            href: subscription_portal_group_path(@group.id, self_service: 1),
            style: "display: inline-block; padding: 8px 14px; border-radius: 6px; " \
                   "background: var(--loomio-primary-color, #3157f6); " \
                   "color: var(--loomio-primary-text-color, #fff); " \
                   "font-size: 14px; font-weight: 500; text-decoration: none;"
          ) { "Move to a current paid plan" }
          a(
            href: group_path(@group),
            style: "font-size: 14px; color: #4b5563; text-decoration: underline;"
          ) { "Back to #{@group.full_name}" }
        else
          a(
            href: group_path(@group),
            style: "display: inline-block; padding: 8px 14px; border-radius: 6px; " \
                   "background: var(--loomio-primary-color, #3157f6); " \
                   "color: var(--loomio-primary-text-color, #fff); " \
                   "font-size: 14px; font-weight: 500; text-decoration: none;"
          ) { "Back to #{@group.full_name}" }
        end
      end
    end
  end

  private

  def heading_text
    @allow_self_service ? "Your #{free_or_lifetime_label} plan" : "Subscription managed by Loomio"
  end

  def free_or_lifetime_label
    @subscription.lifetime_plan? ? "lifetime" : "free"
  end

  def plan_label
    @subscription.info&.dig("billing_service_product_name").presence ||
      @subscription.plan.to_s.tr("-_", " ").titleize.presence ||
      "Custom plan"
  end

  def arrangement_label
    case @subscription.payment_method
    when "manual" then "Manual / invoice"
    when "barter" then "Barter / exchange"
    when "paypal" then "PayPal"
    else "Custom"
    end
  end

  def status_label
    if @subscription.expires_at.present?
      "Active through #{@subscription.expires_at.to_date.to_fs(:long)}"
    else
      "Active (no expiration date)"
    end
  end
end
