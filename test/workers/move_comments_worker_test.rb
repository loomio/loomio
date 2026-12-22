require 'test_helper'

class MoveCommentsWorkerTest < ActiveSupport::TestCase
  setup do
    @admin = users(:admin)
    @user = users(:user)
    @group = groups(:group)

    @source = DiscussionService.create(params: { title: "Source #{SecureRandom.hex(4)}", group_id: @group.id }, actor: @admin)
    @target = DiscussionService.create(params: { title: "Target #{SecureRandom.hex(4)}", group_id: @group.id }, actor: @admin)
    ActionMailer::Base.deliveries.clear
  end

  test "moves a top-level comment to target thread" do
    comment = Comment.new(parent: @source, body: "move me", author: @user)
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    MoveCommentsWorker.new.perform([topic_item.id], @source.topic_id, @target.topic_id)

    topic_item.reload
    comment.reload
    assert_equal @target.topic_id, topic_item.topic_id
    assert_equal @target.id, comment.parent_id
    assert_equal 'Discussion', comment.parent_type
  end

  test "moves a comment and its reply together" do
    c1 = Comment.new(parent: @source, body: "parent comment", author: @user)
    e1 = nil
    CommentService.create(comment: c1, actor: @user) { |created_topic_item| e1 = created_topic_item }

    c2 = Comment.new(parent: c1, body: "reply", author: @user)
    e2 = nil
    CommentService.create(comment: c2, actor: @user) { |created_topic_item| e2 = created_topic_item }

    MoveCommentsWorker.new.perform([e1.id], @source.topic_id, @target.topic_id)

    e1.reload; e2.reload; c1.reload; c2.reload
    # Both topic_items moved
    assert_equal @target.topic_id, e1.topic_id
    assert_equal @target.topic_id, e2.topic_id
    # Parent comment reparented to target discussion
    assert_equal @target.id, c1.parent_id
    assert_equal 'Discussion', c1.parent_type
    # Reply keeps its parent (the moved comment)
    assert_equal c1.id, c2.parent_id
    assert_equal 'Comment', c2.parent_type
  end

  test "reparents reply whose parent comment was not moved" do
    c1 = Comment.new(parent: @source, body: "stays behind", author: @user)
    e1 = nil
    CommentService.create(comment: c1, actor: @user) { |created_topic_item| e1 = created_topic_item }

    c2 = Comment.new(parent: c1, body: "gets moved", author: @user)
    e2 = nil
    CommentService.create(comment: c2, actor: @user) { |created_topic_item| e2 = created_topic_item }

    # Only move the reply, not the parent
    MoveCommentsWorker.new.perform([e2.id], @source.topic_id, @target.topic_id)

    e1.reload; e2.reload; c1.reload; c2.reload
    # Parent stays in source
    assert_equal @source.topic_id, e1.topic_id
    # Reply moved and reparented to target discussion
    assert_equal @target.topic_id, e2.topic_id
    assert_equal @target.id, c2.parent_id
    assert_equal 'Discussion', c2.parent_type
  end

  test "reparents comment on a stance when moved" do
    poll = PollService.create(params: {
      title: "Poll #{SecureRandom.hex(4)}",
      poll_type: 'proposal',
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree'],
      topic_id: @source.topic_id
    }, actor: @admin)

    stance = poll.stances.uncast.find_by(participant_id: @user.id, latest: true)
    stance.choice = 'Agree'
    StanceService.create(stance: stance, actor: @user)

    comment = Comment.new(parent: stance, body: "comment on stance", author: @user)
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    MoveCommentsWorker.new.perform([topic_item.id], @source.topic_id, @target.topic_id)

    topic_item.reload; comment.reload
    assert_equal @target.topic_id, topic_item.topic_id
    assert_equal @target.id, comment.parent_id
    assert_equal 'Discussion', comment.parent_type
  end

  test "moves poll topic_items to target topic" do
    poll = PollService.create(params: {
      title: "Moveable poll #{SecureRandom.hex(4)}",
      poll_type: 'proposal',
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree'],
      topic_id: @source.topic_id
    }, actor: @admin)

    poll_event = poll.created_topic_item

    MoveCommentsWorker.new.perform([poll_event.id], @source.topic_id, @target.topic_id)

    poll.reload; poll_event.reload
    assert_equal @target.topic_id, poll.topic_id
    assert_equal @target.topic_id, poll_event.topic_id
    assert_equal 0, @source.topic.reload.active_polls_count
    assert_equal 1, @target.topic.reload.active_polls_count
  end

  test "moving a poll between groups transfers content and active counts" do
    target_group = groups(:alien_group)
    target = DiscussionService.create(params: { title: 'Cross-group target', group_id: target_group.id }, actor: users(:alien))
    poll = PollService.create(params: {
      title: 'Cross-group poll', poll_type: 'proposal', opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree], topic_id: @source.topic_id
    }, actor: @admin)
    source_count = @group.reload.polls_count
    target_count = target_group.reload.polls_count

    MoveCommentsWorker.new.perform([poll.created_topic_item.id], @source.topic_id, target.topic_id)

    assert_equal source_count - 1, @group.reload.polls_count
    assert_equal target_count + 1, target_group.reload.polls_count
    assert_equal 0, @source.topic.reload.active_polls_count
    assert_equal 1, target.topic.reload.active_polls_count
  end

  test "moves topical poll and children to target thread then discards source topic" do
    poll = PollService.create(params: {
      title: "Topical poll #{SecureRandom.hex(4)}",
      poll_type: 'proposal',
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree'],
      group_id: @group.id
    }, actor: @admin)
    source_topic_id = poll.topic_id
    poll_event = poll.created_topic_item
    comment = Comment.new(parent: poll, body: "poll comment", author: @user)
    comment_event = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| comment_event = created_topic_item }

    SearchService.stub(:reindex_by_discussion_id, ->(*) { raise 'search indexing unavailable' }) do
      MoveCommentsWorker.new.perform([poll_event.id], source_topic_id, @target.topic_id, @admin.id)
    end

    poll.reload; poll_event.reload; comment_event.reload
    source_topic = Topic.find(source_topic_id)
    assert_not_nil source_topic.discarded_at
    assert_equal @admin.id, source_topic.discarded_by
    assert_equal @target.topic_id, poll.topic_id
    assert_equal @target.topic_id, poll_event.topic_id
    assert_equal @target.topic_id, comment_event.topic_id
    assert_equal poll.id, comment.reload.parent_id
    assert_equal 'Poll', comment.parent_type
  end

  test "does not move topic_items from another topic" do
    other = DiscussionService.create(params: { title: "Other #{SecureRandom.hex(4)}", group_id: @group.id }, actor: @admin)
    comment = Comment.new(parent: other, body: "wrong thread", author: @user)
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    MoveCommentsWorker.new.perform([topic_item.id], @source.topic_id, @target.topic_id)

    topic_item.reload
    # TopicItem stays where it was — not in source topic so it's filtered out
    assert_equal other.topic_id, topic_item.topic_id
  end

  test "repairs both source and target threads" do
    comment = Comment.new(parent: @source, body: "move me", author: @user)
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    source_items_before = @source.topic.reload.items_count
    target_items_before = @target.topic.reload.items_count

    MoveCommentsWorker.new.perform([topic_item.id], @source.topic_id, @target.topic_id)

    assert_operator @source.topic.reload.items_count, :<, source_items_before
    assert_operator @target.topic.reload.items_count, :>, target_items_before
  end
end
