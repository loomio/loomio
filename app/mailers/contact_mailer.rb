require "base64"

class ContactMailer < ActionMailer::Base
  default :from => "\"#{AppConfig.theme[:site_name]}\" <#{ApplicationMailer::NOTIFICATIONS_EMAIL_ADDRESS}>"

  def contact_message(name, email, subject, body, details = {}, attachments_data = [])
    component = Views::ContactMailer::ContactMessage.new(
      details: details,
      body: body
    )

    Array(attachments_data).each_with_index do |att, idx|
      att = att.transform_keys(&:to_s)
      filename = att["filename"].presence || "screenshot-#{idx + 1}.png"
      filename = "#{idx + 1}-#{filename}" if attachments[filename].present?
      attachments[filename] = {
        mime_type: att["content_type"],
        content: Base64.strict_decode64(att["data"])
      }
    end

    mail(
      to: ENV['SUPPORT_EMAIL'],
      reply_to: "\"#{name}\" <#{email}>",
      subject: subject,
    ) do |format|
      format.html { render component }
    end
  end
end
