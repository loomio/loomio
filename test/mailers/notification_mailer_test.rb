require "test_helper"

class NotificationMailerTest < ActionMailer::TestCase
  test "group notifications can be filtered by the group handle in the subject" do
    item = topic_items(:discussion_created_topic_item)
    notification = Notification.create!(kind: item.kind, subject: item, actor: item.user)
    delivery = NotificationDelivery.create!(notification: notification, recipient: users(:member_normal), channel: "email")

    mail = Mail.read_from_string(NotificationMailer.notification(delivery.id).message.encoded)

    assert_equal "[testgroup] Test Discussion", mail.subject
    assert_equal "[testgroup]", mail["X-Loomio-Group"]&.decoded
  end

  test "the group header uses the full name when a subgroup has no handle" do
    groups(:subgroup).update!(handle: nil, name: "Café")
    item = topic_items(:discussion_in_subgroup_created_topic_item)

    mail = Mail.read_from_string(NotificationMailer.topic_item(users(:user).id, item.id).message.encoded)

    assert_equal "[Test Group - Café] Subgroup Discussion", mail.subject
    assert_equal "[Test Group - Café]", mail["X-Loomio-Group"]&.decoded
  end

  test "direct discussions have no group header" do
    item = topic_items(:direct_discussion_created_topic_item)
    mail = NotificationMailer.topic_item(users(:user).id, item.id).message

    assert_equal "Direct discussion", mail.subject
    assert_nil mail["X-Loomio-Group"]
  end

  test "membership notifications without a subject prefix have no group header" do
    recipient = users(:member_normal)
    notification = Notification.create!(kind: "membership_created", subject: groups(:group), actor: users(:admin),
                                        recipient_user_ids: [ recipient.id ])
    delivery = NotificationDelivery.create!(notification: notification, recipient: recipient, channel: "email")

    mail = NotificationMailer.notification(delivery.id).message

    assert_equal [ recipient.email ], mail.to
    assert_nil mail["X-Loomio-Group"]
  end

  test "previously queued notifications cannot send mail to demo addresses" do
    recipient = users(:user)
    notification = Notification.create!(
      kind: "new_discussion",
      subject: topic_items(:discussion_created_topic_item),
      actor: users(:user)
    )
    delivery = NotificationDelivery.create!(notification: notification, recipient: recipient, channel: "email")
    recipient.update!(email: "alex@oatmilk.example")

    Rails.env.stub(:production?, true) do
      assert_no_emails do
        DeliverNotificationEmailWorker.perform_now(delivery.id)
        NotificationMailer.topic_item(recipient.id, notification.subject_id).deliver_now
      end
    end
    assert_nil delivery.reload.delivered_at
    assert_equal 'skipped', delivery.events.sole.kind
  end

  test 'a mention email links to the thread notification form' do
    item = topic_items(:discussion_created_topic_item)
    item.update_columns(kind: 'user_mentioned')

    mail = NotificationMailer.topic_item(users(:user).id, item.id)
    document = Nokogiri::HTML5(mail.html_part&.body&.decoded || mail.body.decoded)

    assert document.at_css('.email-footer a[href*="email_actions/unsubscribe"]')
    refute document.at_css('.email-footer a[href*="email_preferences"]')
  end

  test "saved markdown cannot put an unsafe URL in notification email HTML" do
    discussion = discussions(:discussion)
    discussion.update!(
      description: "[unsafe](javascript&#58;alert(1))",
      description_format: "md"
    )

    mail = NotificationMailer.topic_item(
      users(:user).id,
      topic_items(:discussion_created_topic_item).id
    )
    document = Nokogiri::HTML5(mail.html_part&.body&.decoded || mail.body.decoded)
    unsafe_link = document.at_css(".email-user-content a")

    assert unsafe_link
    assert_equal "#", unsafe_link["href"]
    refute document.css("[href], [src]").any? { |node|
      %w[href src].filter_map { |attribute| node[attribute] }.any? do |url|
        url.match?(/\A\s*(?:javascript|data):/i)
      end
    }
  end
end
