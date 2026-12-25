# Deliver the email row assigned to this job. Solid Queue owns retry and failure history.
class DeliverNotificationEmailWorker < ApplicationJob
  retry_on StandardError, wait: :polynomially_longer, attempts: 5

  def perform(notification_delivery_id)
    delivery = NotificationDelivery.find_by(id: notification_delivery_id, channel: "email")
    return unless delivery
    return if delivery.delivered_at?
    return unless NotificationService.group_enabled?(delivery.notification.subject)

    mail_delivery = NotificationMailer.notification(delivery.id)
    mail_delivery.deliver_now
    # Rails skips deliver callbacks when a mailer action returns without calling mail().
    NotificationEmailDelivery.record_skipped(delivery) if mail_delivery.message.is_a?(ActionMailer::Base::NullMail)
  end
end
