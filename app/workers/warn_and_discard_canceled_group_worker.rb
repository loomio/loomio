class WarnAndDiscardCanceledGroupWorker < ApplicationJob
  queue_as :low

  def self.enqueue_for(group_id, subscription, source, evidence = nil)
    effective_at = [subscription.expires_at, subscription.canceled_at].compact.max
    job = effective_at&.future? ? set(wait_until: effective_at) : self
    job.perform_later(group_id, subscription.id, source, evidence)
  end

  def perform(group_id, subscription_id, source, evidence)
    GroupService.warn_and_discard_canceled_subscription(
      group_id: group_id, subscription_id: subscription_id, source: source, evidence: evidence
    )
  end
end
