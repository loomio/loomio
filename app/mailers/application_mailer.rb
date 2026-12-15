class ApplicationMailer < ActionMailer::Base
  include ERB::Util
  include ActionView::Helpers::TextHelper
  include EmailHelper
  include LocalesHelper

  layout false

  helper :email
  helper :formatted_date

  NOTIFICATIONS_EMAIL_ADDRESS = ENV.fetch('NOTIFICATIONS_EMAIL_ADDRESS', "notifications@#{ENV['SMTP_DOMAIN']}")
  default :from => "\"#{AppConfig.theme[:site_name]}\" <#{NOTIFICATIONS_EMAIL_ADDRESS}>"
  before_action :utm_hash

  # Suppress demo mail in production while allowing development/test previews.
  def self.demo_email_blocked?(email)
    Rails.env.production? && /@(?:[^@]+\.)?example\z/i.match?(email)
  end

  protected

  # Keep readable content separate from the scheduling part. Some clients pick
  # an ICS alternative instead of displaying HTML when both are alternatives.
  # CalConnect's interoperability layout also includes a downloadable copy:
  # https://standards.calconnect.org/docs/cc-r-18003-2019.html#_structure_of_a_best_practice_imip_message_containing_an_event
  def calendar_message!(method)
    calendar_part = message.all_parts.find { |item| item.mime_type == 'text/calendar' }
    calendar = calendar_part.decoded
    html_part = message.html_part
    alternative = Mail::Part.new(content_type: 'multipart/alternative')
    alternative.add_part(Mail::Part.new(content_type: 'text/plain; charset=UTF-8',
      body: ReverseMarkdown.convert(html_part.decoded, unknown_tags: :bypass)))
    alternative.add_part(html_part)

    # The format collector drops the scheduling method; restore it after mail().
    calendar_part.content_type = "text/calendar; method=#{method}; component=VEVENT; charset=UTF-8"
    calendar_part.content_disposition = 'inline'
    download = Mail::Part.new(content_type: 'application/ics; name="invite.ics"',
      content_disposition: 'attachment; filename="invite.ics"',
      content_transfer_encoding: 'base64', body: Base64.strict_encode64(calendar))

    message.parts.clear
    message.content_type = 'multipart/mixed'
    message.add_part(alternative)
    message.add_part(calendar_part)
    message.add_part(download)
    message
  end

  def utm_hash
    @utm_hash = { utm_medium: 'email', utm_campaign: action_name }
  end

  def from_user_via_loomio(user)
    if user.present?
      "\"#{I18n.t('base_mailer.via_loomio', name: user.name, site_name: AppConfig.theme[:site_name])}\" <#{NOTIFICATIONS_EMAIL_ADDRESS}>"
    else
      "\"#{AppConfig.theme[:site_name]}\" <#{NOTIFICATIONS_EMAIL_ADDRESS}>"
    end
  end

  def send_email(to:, locale:, component:, **mail_options)
    return if spam?(to) || rejected_address?(to)

    I18n.with_locale(first_supported_locale(locale)) do
      mail(mail_options.merge(to: to, subject: yield)) do |format|
        format.html { render component }
      end
    end
  end

  def spam?(to)
    SpamRules.blocked?(Mail::Address.new(to).address, target: :email, action: 'email') || NOTIFICATIONS_EMAIL_ADDRESS == to
  end

  def rejected_address?(to)
    email = to.match(/<(.+)>/)&.[](1) || to
    return true if self.class.demo_email_blocked?(email)

    EmailSuppression.for_address(email).active.exists?
  end
end
