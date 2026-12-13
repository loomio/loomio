# frozen_string_literal: true

class Views::Subscriptions::ChooseGroup < Views::BasicLayout
  def initialize(groups:)
    super(title: "Choose an organization")
    @groups = groups
  end

  def view_template
    main(class: "sistema", style: "max-width: 680px; margin: 24px auto; padding: 32px; background: #fff; border-radius: 12px;") do
      h1(style: "margin: 0 0 8px; font-size: 24px; font-weight: 600; line-height: 1.3;") do
        "Choose an organization"
      end
      p(style: "margin: 0 0 24px; color: #4b5563; font-size: 15px;") do
        "Select the organization whose subscription you want to manage."
      end
      if @groups.empty?
        p(style: "margin: 0; color: #4b5563; font-size: 15px;") do
          "You do not administer or own billing for any organizations."
        end
      else
        div(style: "display: flex; flex-direction: column; gap: 12px;") do
          @groups.each { |group| render_group_row(group) }
        end
      end
    end
  end

  private

  def render_group_row(group)
    subscription = group.subscription
    div(style: "display: flex; align-items: center; justify-content: space-between; gap: 16px; " \
               "padding: 16px; border: 1px solid #e5e7eb; border-radius: 8px;") do
      div do
        a(
          href: subscription_portal_group_path(group.id),
          style: "font-weight: 600; font-size: 16px; color: #111827; text-decoration: none;"
        ) { group.full_name }
        if subscription&.plan.present?
          div(style: "margin-top: 4px; font-size: 13px; color: #6b7280;") do
            plan_label = subscription.info&.dig("billing_service_product_name").presence ||
              subscription.plan.to_s.titleize
            plain plan_label
            plain(subscription.is_active? ? " · Active" : " · Expired")
          end
        end
      end
      a(
        href: subscription_portal_group_path(group.id),
        style: "display: inline-block; padding: 8px 14px; border-radius: 6px; " \
               "background: var(--loomio-primary-color, #3157f6); " \
               "color: var(--loomio-primary-text-color, #fff); " \
               "font-size: 14px; font-weight: 500; text-decoration: none; white-space: nowrap;"
      ) { "Manage" }
    end
  end
end
