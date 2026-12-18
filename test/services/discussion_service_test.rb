require 'test_helper'

class DiscussionServiceTest < ActiveSupport::TestCase
  inline_jobs "notifies mentioned users in discussion description"
  setup do
    @user = users(:user)
    @admin = users(:admin)
    @alien = users(:alien)
    @group = groups(:group)
  end

  # -- Create --

  test "creating a discussion notifies the selected current group" do
    discussion = DiscussionService.create(params: {
      title: "Group invitation",
      group_id: @group.id,
      recipient_audience: "group"
    }, actor: @admin)

    notification = Notification.find_by!(kind: "new_discussion", subject: discussion.created_topic_item)
    expected_ids = @group.members.active.humans.where.not(id: @admin.id).pluck(:id).sort
    assert_equal expected_ids, notification.recipient_user_ids.sort
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_equal expected_ids, notification.notification_deliveries.where(channel: "in_app").pluck(:recipient_id).sort
    email_ids = notification.notification_deliveries.where(channel: "email").pluck(:recipient_id)
    assert_includes email_ids, users(:member_normal).id
    assert_includes email_ids, users(:member_loud).id
    refute_includes email_ids, users(:member_quiet).id
    refute_includes email_ids, @admin.id
  end

  test "creates a discussion" do
    topic_item = nil
    discussion = DiscussionService.create(params: {
      title: 'Test Discussion',
      description: 'Test description',
      group_id: @group.id,
      private: true,
      author_id: @alien.id
    }, actor: @user) { |created_item| topic_item = created_item }

    assert_kind_of Discussion, discussion
    assert discussion.persisted?
    assert_kind_of Topic, discussion.topic
    assert_equal @user, discussion.reload.author
    assert_equal discussion.created_topic_item.id, topic_item.id
    assert_equal @user.id, topic_item.user_id
  end

  test "creates a public discussion when the group requires public discussions" do
    group = Group.create!(
      name: "Open Group #{SecureRandom.hex(4)}",
      group_privacy: 'open'
    )
    Membership.create!(user: @user, group: group, accepted_at: Time.current, admin: true)

    discussion = DiscussionService.create(
      params: { title: 'Public Discussion', group_id: group.id },
      actor: @user
    )

    assert group.public_discussions_only?
    assert_equal false, discussion.topic.private
  end

  test "returns an invalid discussion when its privacy is not permitted by the group" do
    group = Group.create!(
      name: "Open Group #{SecureRandom.hex(4)}",
      group_privacy: 'open'
    )
    Membership.create!(user: @user, group: group, accepted_at: Time.current, admin: true)

    discussion = DiscussionService.create(
      params: { title: 'Private Discussion', group_id: group.id, private: true },
      actor: @user
    )

    assert_equal ['must be public'], discussion.errors[:private]
    assert_not discussion.persisted?
  end

  test "does not allow unauthorized user to create discussion" do
    assert_raises CanCan::AccessDenied do
      DiscussionService.create(params: {
        title: 'Unauthorized Discussion',
        description: 'Test',
        group_id: @group.id,
        private: true
      }, actor: @alien)
    end
  end

  test "creates a direct discussion with tags without raising" do
    discussion = DiscussionService.create(params: {
      title: 'Direct Discussion',
      description: 'Test description',
      tags: ['urgent']
    }, actor: @user)

    assert discussion.persisted?
    assert_nil discussion.group_id
    assert_equal ['urgent'], discussion.topic.tags
  end

  test "does not email people when creating discussion" do
    assert_no_difference 'ActionMailer::Base.deliveries.count' do
      DiscussionService.create(params: {
        title: 'Test Discussion',
        description: 'Test description',
        group_id: @group.id
      }, actor: @user)
    end
  end

  test "notifies mentioned users in discussion description" do
    @admin.update!(username: "mentionme#{SecureRandom.hex(4)}")

    assert_difference "Notification.where(kind: 'user_mentioned').count", 1 do
      DiscussionService.create(params: {
        title: 'Test Discussion',
        description: "A mention for @#{@admin.username}!",
        description_format: 'md',
        group_id: @group.id
      }, actor: @user)
    end
  end

  test "create leaves a newly mentioned explicit recipient to the mention notification" do
    recipient = users(:member)
    recipient.update!(username: "createmention#{SecureRandom.hex(4)}")

    discussion = DiscussionService.create(
      params: {
        title: "Mention notification",
        description: "Please review this, @#{recipient.username}",
        description_format: "md",
        group_id: @group.id,
        recipient_user_ids: [ recipient.id ]
      },
      actor: @user
    )
    notification = Notification.find_by!(kind: "new_discussion", subject: discussion.created_topic_item)

    assert_equal [ recipient.id ], notification.recipient_context["newly_mentioned_user_ids"]
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_empty notification.notification_deliveries
    assert Notification.exists?(kind: "user_mentioned", subject: discussion.created_topic_item)
  end

  test "does not notify users outside the group" do
    assert_no_difference "Notification.where(kind: 'user_mentioned').count" do
      DiscussionService.create(params: {
        title: 'Test Discussion',
        description: "A mention for @#{@alien.username}!",
        description_format: 'md',
        group_id: @group.id
      }, actor: @user)
    end
  end

  test "creates discussion reader for author" do
    discussion = DiscussionService.create(params: {
      title: 'Test Discussion',
      description: 'Test description',
      group_id: @group.id
    }, actor: @user)

    reader = TopicReader.for(user: @user, topic: discussion.topic)
    assert_predicate reader, :persisted?
    assert_predicate reader, :admin?
    assert_not reader.guest?
    assert_equal @user.id, reader.inviter_id
    assert_includes ['normal', 'loud'], reader.volume_email
  end

  # -- Update --

  test "significant context changes are recorded for a change note or explicit recipients" do
    discussion = discussions(:discussion)
    [{recipient_message: 'Please review the edit'}, {recipient_user_ids: [users(:member).id]}].each_with_index do |edit, index|
      travel_to Time.current + (index + 1).hours do
        DiscussionService.update(discussion: discussion, actor: @user,
          params: {description: "Updated context #{index}"}.merge(edit))
        assert_equal Time.current, discussion.reload.context_changed_at
      end
    end
  end

  test "quiet edits and bookkeeping preserve the significant context change time" do
    discussion = discussions(:discussion)
    DiscussionService.update(discussion: discussion, actor: @user, params: {description: 'Quiet context edit'})
    assert_nil discussion.reload.context_changed_at
    DiscussionService.update(discussion: discussion, actor: @user, params: {recipient_message: 'Review this context'})
    changed_at = discussion.reload.context_changed_at
    travel_to 1.hour.from_now do
      DiscussionService.update(discussion: discussion, actor: @user,
        params: {title: 'New heading', description: 'Another quiet edit', allow_comments: false})
      assert_equal changed_at, discussion.reload.context_changed_at
    end
  end

  test "failed updates roll back the context and its significant change timestamp" do
    discussion = discussions(:discussion)
    description = discussion.description
    NotificationService.stub(:create!, ->(**) { raise 'notification failed' }) do
      assert_raises(RuntimeError) do
        DiscussionService.update(discussion: discussion, actor: @user,
          params: {description: 'Should roll back', recipient_message: 'Important edit'})
      end
    end
    assert_nil discussion.reload.context_changed_at
    assert_equal description, discussion.description
  end

  test "updates a discussion" do
    discussion = discussions(:discussion)
    discussion.topic.update!(allow_comments: true, newest_first: false, comment_length_max: 0)
    topic_item_was_yielded = false
    assert_enqueued_with(job: PublishTopicModelWorker, args: ['Discussion', discussion.id, { exclude_types: [] }]) do
      DiscussionService.update(
        discussion: discussion,
        actor: @user,
        params: {title: 'New Title', allow_comments: false, newest_first: true, comment_length_max: 120}
      ) { topic_item_was_yielded = true }
    end
    assert_equal 'New Title', discussion.reload.title
    assert_equal false, discussion.topic.reload.allow_comments
    assert_equal true, discussion.topic.newest_first
    assert_equal 120, discussion.topic.comment_length_max
    assert_not topic_item_was_yielded
  end

  test "returns an invalid discussion without updating it" do
    discussion = discussions(:discussion)
    original_title = discussion.title
    topic_item_was_yielded = false

    updated_discussion = DiscussionService.update(
      discussion: discussion,
      actor: @user,
      params: { title: '' }
    ) { topic_item_was_yielded = true }

    assert_same discussion, updated_discussion
    assert_predicate updated_discussion, :invalid?
    assert_not topic_item_was_yielded
    assert_equal original_title, discussion.reload.title
  end

  test "updating a discussion preserves its topic tags" do
    discussion = discussions(:discussion)
    discussion.topic.update!(tags: [ 'literature' ])

    discussion.stub(:update_versions_count, nil) do
      TopicItems::DiscussionEdited.stub(:create!, nil) do
        DiscussionService.update(
          discussion: discussion,
          actor: @user,
          params: { description: 'Updated context', tags: [] }
        )
      end
    end

    assert_equal [ 'literature' ], discussion.topic.reload.tags
  end

  test "update does not allow unauthorized user" do
    discussion = discussions(:discussion)

    assert_raises CanCan::AccessDenied do
      DiscussionService.update(discussion: discussion, actor: @alien, params: { title: 'Hacked' })
    end
  end

  test "update allows group admin to update" do
    discussion = discussions(:discussion)
    DiscussionService.update(discussion: discussion, actor: @admin, params: { title: 'Admin Updated' })
    assert_equal 'Admin Updated', discussion.reload.title
  end

  test "update rechecks permission after waiting for the topic write lock" do
    discussion = topics(:discussion_topic).discussion
    actor = users(:member_normal)
    group = discussion.group
    group.update!(members_can_edit_discussions: true)
    assert actor.can?(:update, discussion)
    original_title = discussion.title
    topic = discussion.topic
    write_lock = topic.method(:with_write_lock)

    # Another request can revoke member editing after the initial check while
    # this request waits; keep the real lock/transaction for the second check.
    revoke_before_lock = ->(&block) do
      group.update!(members_can_edit_discussions: false)
      write_lock.call(&block)
    end
    topic.stub(:with_write_lock, revoke_before_lock) do
      assert_raises(CanCan::AccessDenied) do
        DiscussionService.update(discussion: discussion, actor: actor, params: {title: 'Blocked while waiting'})
      end
    end

    assert_equal original_title, discussion.reload.title
    assert_not actor.can?(:update, discussion)
  end

  test "permission to edit does not permit inviting a new guest" do
    discussion = topics(:discussion_topic).discussion
    actor = users(:guest_admin_normal)
    original_title = discussion.title
    assert actor.can?(:update, discussion)
    assert_not actor.can?(:add_guests, discussion.topic)

    assert_no_difference ['User.count', 'TopicReader.count', 'TopicItem.count', 'Notification.count'] do
      assert_raises(CanCan::AccessDenied) do
        DiscussionService.update(
          discussion: discussion,
          actor: actor,
          params: {title: 'Unauthorized invitation', recipient_emails: ['disallowed-discussion-guest@example.com']}
        )
      end
    end

    assert_equal original_title, discussion.reload.title
  end

  test "update cannot move a discussion to another group" do
    discussion = discussions(:discussion)
    destination = groups(:alien_group)

    DiscussionService.update(
      discussion: discussion,
      actor: @user,
      params: { title: 'Safe update', group_id: destination.id }
    )

    assert_equal @group.id, discussion.reload.group_id
    assert_equal 'Safe update', discussion.title
  end

  test "update keeps its history topic_item and creates one logical notification" do
    discussion = discussions(:discussion)
    recipient = users(:member)
    TopicReader.for(user: recipient, topic: discussion.topic).set_volume!(email: :normal, push: :quiet)

    topic_item = nil
    updated_discussion = DiscussionService.update(
      discussion: discussion,
      actor: @user,
      params: {
        title: "Notification-backed edit",
        recipient_user_ids: [ recipient.id ],
        recipient_message: "Please review the changes"
      }
    ) { |created_topic_item| topic_item = created_topic_item }
    assert_equal discussion, updated_discussion
    notification = Notification.find_by!(kind: "discussion_edited", subject: topic_item)

    assert_equal "discussion_edited", topic_item.kind
    assert_equal discussion.topic_id, topic_item.topic_id
    assert_not_respond_to topic_item, :recipient_message
    assert_equal "TopicItem", notification.subject_type
    assert_equal topic_item.id, notification.subject_id
    assert_equal [ recipient.id ], notification.recipient_user_ids
    assert_equal "Please review the changes", notification.recipient_message
    assert_equal 1, Notification.where(kind: "discussion_edited", subject: topic_item).count

    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
  end

  test "update leaves a newly mentioned explicit recipient to the mention notification" do
    discussion = discussions(:discussion)
    recipient = users(:member)
    recipient.update!(username: "editmention#{SecureRandom.hex(4)}")
    TopicReader.for(user: recipient, topic: discussion.topic).set_volume!(email: :normal, push: :quiet)

    DiscussionService.update(
      discussion: discussion,
      actor: @user,
      params: {
        description: "Please review this, @#{recipient.username}",
        description_format: "md",
        recipient_user_ids: [ recipient.id ]
      }
    )
    notification = Notification.about(discussion).find_by!(kind: "discussion_edited")

    assert_equal [ recipient.id ], notification.recipient_context["newly_mentioned_user_ids"]
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_empty notification.notification_deliveries
    assert Notification.about(discussion).exists?(kind: "user_mentioned")
    assert discussion.reload.context_changed_at
  end

  test "eventless update without a direct recipients does not create a notification" do
    discussion = discussions(:discussion)

    assert_no_difference "TopicItem.where(kind: 'discussion_edited').count" do
      NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
        DiscussionService.update(
          discussion: discussion,
          actor: @user,
          params: { title: "Saved without a notification" }
        )
      end
    end

    assert_equal "Saved without a notification", discussion.reload.title
  end

  # -- Discard --

  test "discard rejects an outsider without changing the discussion or its topic" do
    discussion = topics(:discussion_topic).discussion
    assert_not users(:alien_loud).can?(:discard, discussion)

    assert_no_enqueued_jobs do
      assert_raises(CanCan::AccessDenied) do
        DiscussionService.discard(discussion: discussion, actor: users(:alien_loud))
      end
    end

    assert_nil discussion.reload.discarded_at
    assert_nil discussion.topic.reload.discarded_at
  end

  test "discard marks discussion and polls as discarded" do
    discussion = discussions(:discussion)

    poll = PollService.create(params: {
      title: 'Test Poll',
      poll_type: 'proposal',
      closing_at: 3.days.from_now,
      group_id: @group.id,
      topic_id: discussion.topic_id,
      poll_option_names: ['agree', 'disagree']
    }, actor: @admin)

    topic_item = nil
    discarded_discussion = DiscussionService.discard(discussion: discussion, actor: @admin) do |discarded_topic_item|
      topic_item = discarded_topic_item
    end

    assert_same discussion, discarded_discussion
    assert_not_nil discarded_discussion.discarded_at
    assert_equal discussion.created_topic_item, topic_item
    assert_not_nil discussion.reload.discarded_at
    assert_not_nil discussion.topic.reload.discarded_at
    assert_not_nil poll.reload.discarded_at
  end

end
