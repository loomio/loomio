# Solid Queue shares the primary PostgreSQL database, so enqueuing inside the
# notification transaction commits the notification and its routing job together
# with no post-commit crash window. Routing is idempotent on retries.
class RouteNotificationDeliveriesWorker < ApplicationJob
  self.enqueue_after_transaction_commit = false

  retry_on StandardError, wait: :polynomially_longer, attempts: 5

  def perform(notification_id)
    notification = Notification.find_by(id: notification_id)
    return unless notification

    NotificationDeliveryRouter.for(notification).route!
  end
end
