require "test_helper"

class DemoEmailDeliveryTest < ActiveSupport::TestCase
  test "demo recipients keep in app and push notifications without email jobs" do
    recipient = users(:guest_normal)
    recipient.update!(email: "alex@oatmilk.example")
    subscription = create_push_subscription(
      user: recipient,
      endpoint: "https://fcm.googleapis.com/fcm/send/demo-guest-token",
      p256dh_key: "p256dh-key",
      auth_key: "auth-key"
    )

    Rails.env.stub(:production?, true) do
      assert_no_enqueued_jobs only: DeliverNotificationEmailWorker do
        notification = route_mention(recipient)
        assert_equal [ "in_app" ], notification.notification_deliveries.where(recipient: recipient).pluck(:channel)
        assert_equal [ "push" ], notification.notification_deliveries.where(recipient: subscription).pluck(:channel)
      end
      recipient.update!(email: "alex@example.com")
      notification = route_mention(recipient)
      assert_equal %w[email in_app], notification.notification_deliveries.where(recipient: recipient).order(:channel).pluck(:channel)
    end
  end

  test "non-production previews create email deliveries for demo recipients" do
    recipient = users(:guest_normal)
    recipient.update!(email: "alex@oatmilk.example")

    assert_enqueued_jobs 1, only: DeliverNotificationEmailWorker do
      notification = route_mention(recipient)
      assert_equal %w[email in_app], notification.notification_deliveries.where(recipient: recipient).order(:channel).pluck(:channel)
    end
  end

  test "demo plan groups never create email deliveries even for real recipient addresses" do
    recipient = users(:guest_normal)
    recipient.update!(email: "real-person@example.com")
    subject = topic_items(:discussion_created_topic_item)
    group = subject.topic.group
    group.update!(subscription: group.subscription || Subscription.create!(plan: "demo", owner: users(:user)))
    group.subscription.update!(plan: "demo")

    assert_no_enqueued_jobs only: DeliverNotificationEmailWorker do
      notification = route_mention(recipient)
      assert_equal [ "in_app" ], notification.notification_deliveries.where(recipient: recipient).pluck(:channel)
    end
  end

  private

  def route_mention(recipient)
    notification = NotificationService.create!(
      kind: "user_mentioned",
      subject: topic_items(:discussion_created_topic_item),
      actor: users(:user),
      recipient_user_ids: [ recipient.id ]
    )
    NotificationDeliveryRouter.for(notification).route!
    notification
  end
end
