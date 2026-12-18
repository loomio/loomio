# frozen_string_literal: true

class Views::NotificationMailer::Group < Views::NotificationMailer::Layout

  def initialize(topic_item:, recipient:, event_key:)
    @topic_item = topic_item
    @recipient = recipient
    @event_key = event_key
    @group = topic_item.itemable
    @membership = @group.all_memberships.find_by(user_id: recipient.id)
  end

  def view_template
    url = (@event_key == "task_due" || @membership.nil?) ? group_url(@group) : membership_url(@membership)

    render Views::NotificationMailer::Common::Notification.new(
      topic_item: @topic_item,
      recipient: @recipient,
      event_key: @event_key,
      with_title: true,
      url: url
    )
    render Views::NotificationMailer::Group::CoverAndLogo.new(group: @group)

    h1 { plain @group.full_name }

    div do
      raw sanitize(
        MarkdownService.render_plain_text(@group.description, @group.description_format).truncate(280),
        tags: %w[p br strong em]
      )
    end

    if @event_key == "task_due"
      div(class: "email-actions") do
        render Views::NotificationMailer::Common::Button.new(
          url: url,
          text: t(:"email.view_group")
        )
      end
    else
      div(class: "email-actions") do
        render Views::NotificationMailer::Common::Button.new(
          url: url,
          text: t(:"email.to_join_group.accept_invitation")
        )
      end

      unless @recipient.email_verified
        p { plain t(:"email.to_join_group.accepting_is_important") }
      end
    end

    div(class: "email-branding") do
      image_tag(
        AppConfig.theme[:email_footer_logo_src],
        alt: "#{AppConfig.theme[:site_name]} logo",
        class: "email-footer-logo"
      )
      p(class: "email-caption") { plain t(:"email.loomio_app_description", site_name: AppConfig.theme[:site_name]) }
    end
  end
end
