# frozen_string_literal: true

class Views::Subscriptions::AdminRequired < Views::BasicLayout
  def initialize(group:, current_user:)
    super(title: "Admin or billing owner access required")
    @group = group
    @current_user = current_user
  end

  def view_template
    main(class: "sistema", style: "max-width: 680px; margin: 24px auto; padding: 32px; background: #fff; border-radius: 12px;") do
      h1(style: "margin: 0 0 12px; font-size: 24px; font-weight: 600; line-height: 1.3;") do
        "Admin or billing owner access required"
      end
      p(style: "margin: 0 0 12px; color: #374151; font-size: 15px; line-height: 1.6;") do
        plain "Only a group admin or the billing owner can manage the subscription for "
        strong { @group.full_name }
        plain "."
      end
      p(style: "margin: 0 0 12px; color: #4b5563; font-size: 15px; line-height: 1.6;") do
        plain "You are currently signed in as "
        strong { @current_user.email }
        plain "."
      end
      p(style: "margin: 0 0 24px; color: #4b5563; font-size: 15px; line-height: 1.6;") do
        "Please sign in with an admin or billing owner account for this group, or ask a group admin to manage the subscription."
      end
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
