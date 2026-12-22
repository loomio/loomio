require 'test_helper'

class TopicServiceTest < ActiveSupport::TestCase
  setup do
    @user = users(:user)
    @group = groups(:group)

    @discussion = DiscussionService.create(params: {
      title: "Test Discussion",
      group_id: @group.id,
      max_depth: 2
    }, actor: @user)
    @topic = @discussion.topic

    @comment1 = Comment.new(body: "comment1", parent: @discussion)
    @comment2 = Comment.new(body: "comment2", parent: @comment1)
    @comment3 = Comment.new(body: "comment3", parent: @comment2)

    @discussion_event = @discussion.created_topic_item
    CommentService.create(comment: @comment1, actor: @user) { |created_topic_item| @comment1_event = created_topic_item }
    CommentService.create(comment: @comment2, actor: @user) { |created_topic_item| @comment2_event = created_topic_item }
    CommentService.create(comment: @comment3, actor: @user) { |created_topic_item| @comment3_event = created_topic_item }

    poll = PollService.create(params: {
      title: "Test Poll",
      poll_type: "proposal",
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 5.days.from_now,
      group_id: @group.id,
      topic_id: @topic.id
    }, actor: @user)
    @poll_created_topic_item = poll.created_topic_item
  end

  test "flattens topic_items to max_depth 1" do
    @topic.update!(max_depth: 1)
    TopicService.repair(@topic.id)

    [@comment1_event, @comment2_event, @comment3_event, @poll_created_topic_item].each(&:reload)

    assert_equal 1, @comment1_event.depth
    assert_equal 1, @comment2_event.depth
    assert_equal 1, @comment3_event.depth

    assert_equal @discussion_event.id, @comment1_event.parent_id
    assert_equal @discussion_event.id, @comment2_event.parent_id
    assert_equal @discussion_event.id, @comment3_event.parent_id
    assert_equal @discussion_event.id, @poll_created_topic_item.parent_id
  end

  test "branches topic_items at max_depth 2" do
    @topic.update!(max_depth: 2)
    TopicService.repair(@topic.id)

    [@comment1_event, @comment2_event, @comment3_event, @poll_created_topic_item].each(&:reload)

    assert_equal 1, @comment1_event.depth
    assert_equal 2, @comment2_event.depth
    assert_equal 2, @comment3_event.depth

    assert_equal @discussion_event.id, @comment1_event.parent_id
    assert_equal @comment1_event.id, @comment2_event.parent_id
    assert_equal @comment1_event.id, @comment3_event.parent_id
    assert_equal @discussion_event.id, @poll_created_topic_item.parent_id
  end

  test "branches topic_items at max_depth 3" do
    @topic.update!(max_depth: 3)
    TopicService.repair(@topic.id)

    [@comment1_event, @comment2_event, @comment3_event, @poll_created_topic_item].each(&:reload)

    assert_equal 1, @comment1_event.depth
    assert_equal 2, @comment2_event.depth
    assert_equal 3, @comment3_event.depth

    assert_equal @discussion_event.id, @comment1_event.parent_id
    assert_equal @comment1_event.id, @comment2_event.parent_id
    assert_equal @comment2_event.id, @comment3_event.parent_id
    assert_equal @discussion_event.id, @poll_created_topic_item.parent_id
  end


  test "repair clears stale parent from root topic_item" do
    poll = PollService.create(params: {
      title: "Standalone Poll",
      poll_type: "proposal",
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 5.days.from_now,
      group_id: @group.id
    }, actor: @user)
    created_topic_item = poll.created_topic_item
    created_topic_item.update_columns(parent_id: created_topic_item.id)

    TopicService.repair(poll.topic_id)

    assert_nil created_topic_item.reload.parent_id
    assert_equal 0, created_topic_item.sequence_id
  end

  test "repair ignores a topic whose topicable was concurrently removed" do
    Topic.stub(:find_by, @topic) do
      @topic.stub(:topicable, nil) do
        assert_nothing_raised { TopicService.repair(@topic.id) }
      end
    end
  end

  test "repair repairs a discarded topic when explicitly given" do
    @topic.update_columns(discarded_at: Time.current)
    @discussion_event.update_columns(child_count: 999)

    TopicService.repair(@topic.id)

    TopicService.verify_integrity!(@topic.id)
    refute_equal 999, @discussion_event.reload.child_count
  end

  test "repair does not retain a partially rebuilt topic tree" do
    original_positions = @topic.items.order(:id).pluck(:id, :parent_id, :position, :position_key, :depth)

    TopicService.stub(:reset_child_positions, ->(*) { raise "repair interrupted" }) do
      assert_raises(RuntimeError) { TopicService.repair(@topic.id) }
    end

    assert_equal original_positions, @topic.items.reload.order(:id).pluck(:id, :parent_id, :position, :position_key, :depth)
  end

  test "database rejects a child whose parent belongs to another topic" do
    target = DiscussionService.create(
      params: {title: "Target discussion", group_id: @group.id},
      actor: @user
    )

    assert_raises ActiveRecord::InvalidForeignKey do
      TopicItem.create!(
        kind: "discussion_edited",
        itemable: @discussion,
        topic: target.topic,
        parent: @discussion_event,
        user: @user
      )
    end
  end

  test "verify_integrity raises for an invalid topic_item tree" do
    @discussion_event.update_columns(child_count: 999)

    error = assert_raises(TopicService::IntegrityError) do
      TopicService.verify_integrity!(@topic.id)
    end

    assert_match(/topic_item #{@discussion_event.id} child_count/, error.message)
  end

  # -- Move --

  test "move moves discussion to a public_only group" do
    admin = users(:admin)
    public_group = groups(:public_group)
    public_group.add_member!(admin)

    discussion = discussions(:discussion)
    topic = discussion.topic
    topic_item = nil
    moved_topic = TopicService.move(topic: topic, params: { group_id: public_group.id }, actor: admin) do |moved_topic_item|
      topic_item = moved_topic_item
    end

    assert_same topic, moved_topic
    assert_equal "discussion_moved", topic_item.kind
    assert_equal false, topic.reload.private
  end

  test "move updates privacy for private_only groups" do
    admin = users(:admin)
    public_group = groups(:public_group)
    public_group.add_admin!(admin)
    subgroup = groups(:subgroup)

    discussion = DiscussionService.create(params: { title: "Test", group_id: public_group.id, private: false }, actor: admin)
    assert_equal false, discussion.topic.private
    TopicService.move(topic: discussion.topic, params: { group_id: subgroup.id }, actor: admin)
    assert_equal true, discussion.topic.reload.private
  end

  test "move versions the topic group without recording it on the topic_item" do
    admin = users(:admin)
    alien_group = groups(:alien_group)
    alien_group.add_member!(admin)

    discussion = discussions(:discussion)
    source_group_id = discussion.topic.group_id

    assert_difference -> { discussion.topic.versions.count }, 1 do
      TopicService.move(topic: discussion.topic, params: { group_id: alien_group.id }, actor: admin)
    end

    assert_equal alien_group.id, discussion.topic.reload.group_id
    assert_equal [source_group_id, alien_group.id], discussion.topic.versions.last.changeset['group_id']

    moved_event = discussion.topic_items.where(kind: 'discussion_moved').order(:id).last!
    assert_equal admin.id, moved_event.user_id
  end

  test "move converts a group discussion to a direct thread for its participants" do
    mover = users(:admin)
    voter = users(:member)
    commenter = User.create!(
      name: "Direct commenter",
      email: "direct-commenter-#{SecureRandom.hex(4)}@example.com",
      username: "directcommenter#{SecureRandom.hex(4)}",
      email_verified: true
    )
    reactor = User.create!(
      name: "Direct reactor",
      email: "direct-reactor-#{SecureRandom.hex(4)}@example.com",
      username: "directreactor#{SecureRandom.hex(4)}",
      email_verified: true
    )
    observer = User.create!(
      name: "Direct observer",
      email: "direct-observer-#{SecureRandom.hex(4)}@example.com",
      username: "directobserver#{SecureRandom.hex(4)}",
      email_verified: true
    )
    [commenter, reactor, observer].each { |user| @group.add_member!(user) }

    comment = Comment.new(body: "Participating by commenting", parent: @discussion)
    CommentService.create(comment:, actor: commenter)
    ReactionService.update(
      reaction: Reaction.new(reactable: comment),
      params: { reaction: "🙂" },
      actor: reactor
    )

    poll = @topic.polls.first!
    stance = poll.stances.uncast.find_by!(participant: voter, latest: true)
    stance.choice = poll.poll_option_names.first
    StanceService.create(stance:, actor: voter)

    TopicReader.for(user: observer, topic: @topic).viewed!
    @topic.add_admin!(commenter, @user)

    TopicService.move(topic: @topic, params: { make_direct: true }, actor: mover)

    participant_ids = [@user.id, mover.id, voter.id, commenter.id, reactor.id]
    active_readers = @topic.topic_readers.active

    assert_nil @topic.reload.group_id
    assert @topic.private
    assert_equal participant_ids.sort, active_readers.pluck(:user_id).sort
    assert_equal participant_ids.sort, active_readers.guests.pluck(:user_id).sort
    assert_equal [@user.id, mover.id].sort, active_readers.admins.pluck(:user_id).sort
    assert_not_nil @topic.topic_readers.find_by!(user: observer).revoked_at
    assert TopicQuery.visible_to(user: commenter, topic_id: @topic.id).exists?
    assert_not TopicQuery.visible_to(user: observer, topic_id: @topic.id).exists?
  end

  test "move does not convert a thread containing an anonymous poll to direct" do
    @topic.update!(polls_one_at_a_time: false)
    PollService.create(params: {
      title: "Anonymous poll",
      poll_type: "proposal",
      topic_id: @topic.id,
      anonymous: true,
      poll_option_names: %w[Agree Disagree],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: users(:admin))
    group_id = @topic.group_id
    reader_attributes = @topic.topic_readers.order(:id).pluck(:id, :guest, :admin, :revoked_at)

    error = assert_raises ActiveRecord::RecordInvalid do
      TopicService.move(topic: @topic, params: { make_direct: true }, actor: users(:admin))
    end

    assert_includes error.record.errors[:base], I18n.t("errors.direct_thread_anonymous_poll")
    assert_equal group_id, @topic.reload.group_id
    assert_equal reader_attributes, @topic.topic_readers.order(:id).pluck(:id, :guest, :admin, :revoked_at)
  end

  test "move does not treat an unknown destination group as direct" do
    group_id = @topic.group_id

    assert_raises ActiveRecord::RecordNotFound do
      TopicService.move(topic: @topic, params: { group_id: -1 }, actor: users(:admin))
    end

    assert_equal group_id, @topic.reload.group_id
  end

  test "move does not let a non-admin convert a group discussion to direct" do
    assert_raises CanCan::AccessDenied do
      TopicService.move(topic: @topic, params: { make_direct: true }, actor: users(:member))
    end

    assert_equal @group.id, @topic.reload.group_id
  end

  test "move from direct to group clears guest flag for destination group members while keeping non-member guests" do
    author = users(:admin)
    destination_member = users(:member)
    non_member_guest = users(:alien)

    direct = DiscussionService.create(params: { title: "Direct Draft", private: true }, actor: author)
    topic = direct.topic
    topic.add_guest!(destination_member, author)
    topic.add_guest!(non_member_guest, author)

    assert topic.topic_readers.find_by!(user: author).guest
    assert topic.topic_readers.find_by!(user: destination_member).guest
    assert topic.topic_readers.find_by!(user: non_member_guest).guest

    TopicService.move(topic: topic, params: { group_id: @group.id }, actor: author)

    author_reader = topic.topic_readers.find_by!(user: author)
    member_reader = topic.topic_readers.find_by!(user: destination_member)
    guest_reader = topic.topic_readers.find_by!(user: non_member_guest)

    assert_equal @group.id, topic.reload.group_id
    assert_not author_reader.guest
    assert author_reader.admin
    assert_not member_reader.guest
    assert guest_reader.guest
    assert_equal [topic.id], TopicQuery.relevant_to(user: author, group_ids: [@group.id]).where(id: topic.id).map(&:id)
  end

  # -- Close / Reopen --

  test "locks a topic" do
    discussion = DiscussionService.create(params: {
      title: 'Lockable Discussion',
      group_id: @group.id
    }, actor: @user)

    assert_nil discussion.topic.locked_at
    TopicService.lock(topic: discussion.topic, actor: @user)
    assert_not_nil discussion.topic.reload.locked_at
  end

  test "lock rejects a topic with an open poll" do
    error = assert_raises ActiveRecord::RecordInvalid do
      TopicService.lock(topic: @topic, actor: @user)
    end

    assert_includes error.record.errors[:base], I18n.t("errors.lock_thread_open_polls")
    assert_nil @topic.reload.locked_at
  end

  test "discard preserves earlier discarded_at on already discarded child polls" do
    earlier = 2.days.ago.change(usec: 0)
    poll = @topic.polls.first!
    poll.update_columns(discarded_at: earlier, discarded_by: users(:admin).id)

    TopicService.discard(topic: @topic, actor: @user)

    assert_not_nil @topic.reload.discarded_at
    assert_equal earlier, poll.reload.discarded_at
    assert_equal users(:admin).id, poll.discarded_by
  end

  test "unlocks a locked topic" do
    discussion = DiscussionService.create(params: {
      title: 'Unlockable Discussion',
      group_id: @group.id
    }, actor: @user)
    discussion.topic.update!(locked_at: 1.day.ago)

    TopicService.unlock(topic: discussion.topic, actor: @user)
    assert_nil discussion.topic.reload.locked_at
  end

  test "lock and unlock are recorded in the topic's version history" do
    discussion = DiscussionService.create(params: {title: 'Audited lock', group_id: @group.id}, actor: @user)
    topic = discussion.topic

    assert_difference -> { topic.versions.count }, 2 do
      TopicService.lock(topic: topic, actor: @user)
      TopicService.unlock(topic: topic.reload, actor: @user)
    end

    locked, unlocked = topic.versions.last(2)
    assert_equal @user.id, locked.whodunnit
    assert_equal [nil, @user.id], locked.changeset["locker_id"]
    assert_nil locked.changeset["locked_at"].first
    assert_equal @user.id, unlocked.whodunnit
    assert_equal [@user.id, nil], unlocked.changeset["locker_id"]
  end

  # -- Mark as read --

  test "mark_as_read_simple_params ignores a topic the actor can no longer view" do
    @topic.update!(discarded_at: Time.current)

    assert_nothing_raised do
      TopicService.mark_as_read_simple_params(@discussion.id, @discussion_event.sequence_id, @user.id)
    end
  end

  test "mark_as_read rejects a topic the actor cannot view" do
    @topic.update!(discarded_at: Time.current)

    assert_raises CanCan::AccessDenied do
      TopicService.mark_as_read(
        topic: @topic,
        params: {ranges: @discussion_event.sequence_id},
        actor: @user
      )
    end
  end

  test "guests invited before a scheduled poll opens get a stance" do
    guest_email = "scheduled-guest-#{SecureRandom.hex(4)}@example.com"
    poll = PollService.create(params: {
      title: "Scheduled poll",
      poll_type: "proposal",
      poll_option_names: [ "Agree", "Disagree" ],
      group_id: @group.id,
      opening_at: 3.days.from_now,
      closing_at: 7.days.from_now
    }, actor: @user)

    TopicService.invite(topic: poll.topic, actor: @user, params: { recipient_emails: [ guest_email ] })

    guest = User.find_by!(email: guest_email)
    assert poll.stances.latest.exists?(participant_id: guest.id)
  end
end
