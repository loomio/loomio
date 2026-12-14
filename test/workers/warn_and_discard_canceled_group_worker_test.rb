require "test_helper"

class WarnAndDiscardCanceledGroupWorkerTest < ActiveSupport::TestCase
  test "canceled subscription must match evidence and not be future-dated before the group is discarded" do
    group = groups(:orphan_group)
    group.add_admin!(users(:admin))
    subscription = Subscription.for!(group)
    subscription.update_columns(payment_method: "chargify", chargify_subscription_id: 123, state: "canceled", expires_at: 1.day.from_now)

    assert_no_enqueued_jobs(only: ActionMailer::MailDeliveryJob) do
      WarnAndDiscardCanceledGroupWorker.perform_now(group.id, subscription.id, "chargify", 123)
    end
    assert group.reload.kept?

    subscription.update_columns(expires_at: nil)
    assert_no_enqueued_jobs(only: ActionMailer::MailDeliveryJob) do
      WarnAndDiscardCanceledGroupWorker.perform_now(group.id, subscription.id, "chargify", 999)
    end
    assert group.reload.kept?

    assert_enqueued_jobs 1, only: ActionMailer::MailDeliveryJob do
      WarnAndDiscardCanceledGroupWorker.perform_now(group.id, subscription.id, "chargify", 123)
    end
    assert group.reload.discarded?
  end
end
