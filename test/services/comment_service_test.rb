require 'test_helper'

class CommentServiceTest < ActiveSupport::TestCase
  inline_jobs "creates user_mentioned notification when mentioning a user",
              "marks notification as read on reply",
              "does not renotify old mentions on update"
  setup do
    @user = users(:user)
    @admin = users(:admin)
    @group = groups(:group)
    @discussion = discussions(:discussion)
  end

  test "creates a comment, returns it, and yields its topic item" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "My body is ready",
      body_format: "md"
    )

    topic_item = nil
    created_comment = CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    assert_equal comment, created_comment
    assert_kind_of TopicItem, topic_item
    assert comment.persisted?
    assert_equal "My body is ready", comment.body
    assert_not Notification.about(comment).exists?(kind: "new_comment")
  end

  test "creation preserves the group and direct topic access matrix" do
    [:discussion_topic, :direct_topic].each do |fixture|
      topic = topics(fixture)
      topic.topicable.create_missing_created_topic_item! unless topic.topicable.created_topic_item
      roles = {
        member_normal: fixture == :discussion_topic,
        guest_normal: true,
        guest_admin_normal: true,
        alien_loud: false,
        non_guest_loud: false,
        former_member_loud: false,
        former_guest_loud: false,
        inactive_member_loud: false,
        inactive_guest_loud: false,
        server_admin: false
      }

      actors = roles.map { |role, allowed| [users(role), allowed] } + [[LoggedOutUser.new, false]]
      actors.each do |actor, allowed|
        comment = Comment.new(parent: topic.topicable, body: "Access matrix comment")
        if allowed
          created_comment = CommentService.create(comment: comment, actor: actor)
          assert_predicate created_comment, :persisted?, "#{fixture}: #{actor.name}"
          assert_equal topic.id, created_comment.created_topic_item.topic_id
        else
          assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
            assert_raises CanCan::AccessDenied do
              CommentService.create(comment: comment, actor: actor)
            end
          end
        end
      end
    end
  end

  test "comments on votes and outcomes use their shared discarded predicate" do
    poll = PollService.create(params: {
      title: "Reply target",
      poll_type: "proposal",
      topic_id: @discussion.topic_id,
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: %w[Agree Disagree]
    }, actor: @admin)
    stance = poll.stances.uncast.find_by!(participant: @user)
    stance.choice = "Agree"
    stance.reason = "My vote"
    StanceService.create(stance: stance, actor: @user)
    PollService.close(poll: poll, actor: @admin)
    outcome = Outcome.new(poll: poll, statement: "The conclusion")
    OutcomeService.create(outcome: outcome, actor: @admin)

    [stance, outcome].each do |parent|
      comment = Comment.new(parent: parent, body: "Reply to #{parent.class.name}")
      assert_difference "Comment.count", 1 do
        CommentService.create(comment: comment, actor: @user)
      end
      assert_equal poll.topic_id, comment.created_topic_item.topic_id
    end

    PollService.discard(poll: poll, actor: @admin)
    assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
      assert_raises CommentService::ParentDeleted do
        CommentService.create(comment: Comment.new(parent: outcome, body: "Stale outcome reply"), actor: @user)
      end
    end
  end

  test "discarded and missing reply parents give the same warning across the access matrix" do
    roles = [:member_normal, :guest_normal, :guest_admin_normal, :alien_loud,
             :non_guest_loud, :former_member_loud, :former_guest_loud,
             :inactive_member_loud, :inactive_guest_loud, :server_admin]
    actors = roles.map { |role| users(role) } + [LoggedOutUser.new]

    [:discussion_topic, :direct_topic].each do |fixture|
      discussion = topics(fixture).topicable
      discussion.create_missing_created_topic_item! unless discussion.created_topic_item
      DiscussionService.discard(discussion: discussion, actor: discussion.author)

      assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
        actors.each do |actor|
          [discussion, nil].each do |parent|
            reply = Comment.new(parent: parent, body: "Do not post this reply")
            assert_raises CommentService::ParentDeleted, "#{fixture}: #{actor.name}" do
              CommentService.create(comment: reply, actor: actor)
            end
          end
        end
      end
    end
  end

  test "unmentioned comment does not create a notification record" do
    subscriber = @admin
    TopicReader.for(user: subscriber, topic: @discussion.topic).set_volume!(email: :loud, push: :quiet)
    comment = Comment.new(
      parent: @discussion,
      body: "Subscriber delivery",
      body_format: "md"
    )

    topic_item = nil
    NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
      CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    end

    assert_predicate comment, :persisted?
    assert_equal comment, topic_item.itemable
    assert_not Notification.about(comment).exists?
  end

  test "rolls back comment creation when topic_item creation fails" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Do not leave this behind",
      body_format: "md"
    )

    error = nil
    assert_no_enqueued_jobs(only: ReindexSearchDocumentWorker) do
      error = assert_raises RuntimeError do
        TopicItems::NewComment.stub(:create!, ->(**) { raise "topic_item failed" }) do
          CommentService.create(comment: comment, actor: @user)
        end
      end
    end

    assert_equal "topic_item failed", error.message
    assert_not Comment.exists?(body: "Do not leave this behind")
  end

  test "rolls back comment and topic_item when mention notification creation fails" do
    @admin.update!(username: "atomicmention#{SecureRandom.hex(4)}")
    comment = Comment.new(
      parent: @discussion,
      body: "Mention @#{@admin.username}",
      body_format: "md"
    )

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        CommentService.create(comment: comment, actor: @user)
      end
    end

    assert_not comment.persisted?
    assert_not TopicItem.exists?(itemable: comment)
  end

  test "marks created comment as read for the author" do
    reader = TopicReader.for(user: @user, topic: @discussion.topic)
    reader.viewed!(@discussion.topic.ranges)

    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Read my own comment",
      body_format: "md"
    )

    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    assert reader.reload.has_read?(topic_item.sequence_id)
    assert_equal 0, reader.unread_items_count
  end

  test "returns an invalid comment without creating it" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "",
      body_format: "md"
    )

    created_comment = CommentService.create(comment: comment, actor: @user)

    assert_same comment, created_comment
    assert_predicate created_comment, :invalid?
    assert_not comment.persisted?
  end

  test "raises when comment exceeds topic comment length limit" do
    @discussion.topic.update!(comment_length_max: 10)
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "This comment is too long",
      body_format: "md"
    )

    created_comment = CommentService.create(comment: comment, actor: @user)

    assert_same comment, created_comment
    assert_not comment.persisted?
    assert_includes comment.errors[:body], "Comment must be 10 characters or less"
  end

  test "comment length limit counts like javascript string length" do
    @discussion.topic.update!(comment_length_max: 1)
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "😄",
      body_format: "md"
    )

    created_comment = CommentService.create(comment: comment, actor: @user)

    assert_same comment, created_comment
    assert_includes comment.errors[:body], "Comment must be 1 characters or less"
  end

  test "comment length limit ignores html tags" do
    @discussion.topic.update!(comment_length_max: 10)
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "<p><strong>12345</strong></p>",
      body_format: "html"
    )

    CommentService.create(comment: comment, actor: @user)

    assert comment.persisted?
    assert_equal 5, comment.body_visible_text_length
  end

  test "comment length limit counts visible text inside html tags" do
    @discussion.topic.update!(comment_length_max: 4)
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "<p><strong>12345</strong></p>",
      body_format: "html"
    )

    created_comment = CommentService.create(comment: comment, actor: @user)

    assert_same comment, created_comment
    assert_includes comment.errors[:body], "Comment must be 4 characters or less"
  end

  test "builds discussion topic with comment length limit" do
    discussion = DiscussionService.build(
      params: { title: "Limited comments", group_id: @group.id, comment_length_max: 120 },
      actor: @admin
    )

    assert_equal 120, discussion.topic.comment_length_max
  end

  test "builds standalone poll topic with comment length limit" do
    poll = PollService.build(
      params: {
        title: "Limited poll comments",
        poll_type: "poll",
        group_id: @group.id,
        poll_option_names: ["yes"],
        opening_at: Time.current, closing_at: 3.days.from_now,
        comment_length_max: 80
      },
      actor: @admin
    )

    assert_equal 80, poll.topic.comment_length_max
  end

  test "creates user_mentioned notification when mentioning a user" do
    @admin.update!(username: "mentionme#{SecureRandom.hex(4)}")
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "A mention for @#{@admin.username}!",
      body_format: "md"
    )

    assert_no_difference -> { TopicItem.where(kind: "user_mentioned").count } do
      CommentService.create(comment: comment, actor: @user)
    end

    assert_includes comment.mentioned_users, @admin
    notification = Notification.about(comment).find_by!(kind: "comment_replied_to")
    assert_equal [ @admin.id ], notification.recipient_user_ids
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
  end

  test "marks notification as read on reply" do
    @user.update!(username: "replyuser#{SecureRandom.hex(4)}")

    mention_comment = Comment.new(
      author: @admin,
      parent: @discussion,
      body: "hi @#{@user.username}",
      body_format: "md"
    )
    CommentService.create(comment: mention_comment, actor: @admin)

    notification = Notification.about(mention_comment).find_by!(kind: "user_mentioned")
    delivery = notification.notification_deliveries.find_by!(channel: "in_app", recipient: @user)
    assert_nil delivery.viewed_at

    reply_comment = Comment.new(
      parent: mention_comment,
      author: @user,
      body: "gidday",
      body_format: "md"
    )
    CommentService.create(comment: reply_comment, actor: @user)

    assert_not_nil delivery.reload.viewed_at
  end

  test "updates a comment" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Original body",
      body_format: "md"
    )
    CommentService.create(comment: comment, actor: @user)

    published_models = []
    assert_no_difference -> { TopicItem.where(kind: "comment_edited").count } do
      MessageChannelService.stub(:publish_topic_model, ->(model) { published_models << model }) do
        CommentService.update(comment: comment, params: { body: "Updated body" }, actor: @user)
      end
    end

    assert_equal "Updated body", comment.reload.body
    assert_equal [ comment ], published_models
  end

  test "rolls back an edited comment when mention notification creation fails" do
    @admin.update!(username: "rollbackmention#{SecureRandom.hex(4)}")
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Original body",
      body_format: "md"
    )
    CommentService.create(comment: comment, actor: @user)

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        CommentService.update(
          comment: comment,
          params: { body: "Hello @#{@admin.username}" },
          actor: @user
        )
      end
    end

    assert_equal "Original body", comment.reload.body
    assert_not TopicItem.exists?(kind: "comment_edited", itemable: comment)
  end

  test "does not allow update to reparent a comment" do
    comment = Comment.new(parent: @discussion, author: @user, body: "Original body", body_format: "md")
    CommentService.create(comment: comment, actor: @user)
    other_discussion = DiscussionService.create(
      params: { title: "Other discussion", group_id: @group.id },
      actor: @user
    )

    updated_comment = CommentService.update(
      comment: comment,
      params: { parent_type: 'Discussion', parent_id: other_discussion.id },
      actor: @user
    )

    assert_same comment, updated_comment
    assert_predicate updated_comment, :invalid?
    comment.reload
    assert_equal @discussion, comment.parent
  end

  test "does not renotify old mentions on update" do
    @admin.update!(username: "mentiontest#{SecureRandom.hex(4)}")

    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Original",
      body_format: "md"
    )
    CommentService.create(comment: comment, actor: @user)

    # First mention should create notification
    assert_difference -> { Notification.about(comment).where(kind: "comment_replied_to").count }, 1 do
      CommentService.update(comment: comment, params: { body: "A mention for @#{@admin.username}!" }, actor: @user)
    end

    # Second update with same mention should not create new notification
    assert_no_difference -> { Notification.about(comment).where(kind: "comment_replied_to").count } do
      CommentService.update(comment: comment, params: { body: "Hello again @#{@admin.username}" }, actor: @user)
    end
  end

  test "does not update an invalid comment" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Original body",
      body_format: "md"
    )
    CommentService.create(comment: comment, actor: @user)

    CommentService.update(comment: comment, params: { body: "" }, actor: @user)

    assert_equal "Original body", comment.reload.body
  end

  test "destroys a comment when authorized" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "To be deleted",
      body_format: "md"
    )
    CommentService.create(comment: comment, actor: @user)

    published = []
    original_publish = MessageChannelService.method(:publish_models)
    MessageChannelService.define_singleton_method(:publish_models) do |models, **kwargs|
      published << [models, kwargs]
      original_publish.call(models, **kwargs)
    end

    begin
      assert_difference "Comment.count", -1 do
        CommentService.destroy(comment: comment, actor: @user)
      end
    ensure
      MessageChannelService.define_singleton_method(:publish_models, original_publish)
    end

    assert_equal [@discussion.topic], published.last.first
    assert_equal @discussion.group_id, published.last.last[:group_id]
  end

  test "destroying an topic_item reparents its timeline children" do
    comment = Comment.new(parent: @discussion, author: @user, body: "Parent")
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    reply = Comment.new(parent: comment, author: @user, body: "Reply")
    reply_event = nil
    CommentService.create(comment: reply, actor: @user) { |created_topic_item| reply_event = created_topic_item }

    topic_item.destroy!

    assert_equal topic_item.parent_id, reply_event.reload.parent_id
    assert TopicItem.exists?(reply_event.parent_id)
  end

  test "destroying a topic root destroys its complete topic_item tree" do
    comment = Comment.new(parent: @discussion, author: @user, body: "Parent")
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    reply = Comment.new(parent: comment, author: @user, body: "Reply")
    reply_event = nil
    CommentService.create(comment: reply, actor: @user) { |created_topic_item| reply_event = created_topic_item }

    @discussion.created_topic_item.destroy!

    assert_not TopicItem.exists?(topic_item.id)
    assert_not TopicItem.exists?(reply_event.id)
  end

  test "does not destroy comment when unauthorized" do
    comment = Comment.new(
      parent: @discussion,
      author: @user,
      body: "Protected comment",
      body_format: "md"
    )
    CommentService.create(comment: comment, actor: @user)

    unauthorized_user = User.create!(
      name: 'Unauthorized',
      email: "unauthorized#{SecureRandom.hex(4)}@example.com",
      email_verified: true,
      username: "unauthorized#{SecureRandom.hex(4)}"
    )

    assert_raises CanCan::AccessDenied do
      CommentService.destroy(comment: comment, actor: unauthorized_user)
    end
  end
end
