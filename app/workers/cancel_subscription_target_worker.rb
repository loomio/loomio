# Asks the subscription service to stop native billing for a deleted group.
# The service answers idempotently, so retrying after an unknown result is safe.
class CancelSubscriptionTargetWorker < ApplicationJob
  retry_on Subscriptions::Client::Error, wait: :polynomially_longer, attempts: 12 do |job, error|
    Rails.logger.error("subscriptions: target cancellation failed for group #{job.arguments.first}: #{error.message}")
    Sentry.capture_message("Subscription target cancellation failed",
      level: :error, extra: { group_key: job.arguments.first, error: error.message })
  end

  def perform(group_key)
    status = Subscriptions::Client.new.cancel_target(group_key: group_key)
    Rails.logger.info("subscriptions: target cancellation for group #{group_key} returned #{status}")
  end
end
