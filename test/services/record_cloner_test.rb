require 'test_helper'

class RecordClonerTest < ActiveSupport::TestCase
  setup do
    @user = users(:user)
    @actor = users(:alien)

    # Reset invitation throttle from accumulated test runs
    Rails.cache.delete(ThrottleService.cache_key(per: 'day', key: 'UserInviterInvitations', id: @user.id))
    Rails.cache.delete(ThrottleService.cache_key(per: 'hour', key: 'UserInviterInvitations', id: @user.id))

    # Use a fresh group to avoid fixture discussions without created_topic_items
    @group = Group.new(
      name: "Cloner Test Group",
      handle: "cloner-test-#{SecureRandom.hex(4)}",
      description: "Group for record cloner testing",
      members_can_add_members: true,
      members_can_edit_discussions: true,
      members_can_edit_comments: true,
      members_can_raise_motions: true,
      members_can_vote: true,
      members_can_start_discussions: true,
      non_members_can_start_discussions: true,
      members_can_create_subgroups: true,
      subscription: Subscription.create!(plan: 'trial')
    )
    @group.group_privacy = 'secret'
    @group.save!
    @group.add_admin!(@user)

    @discussion = DiscussionService.create(params: { title: "Cloner Test", group_id: @group.id }, actor: @user)

    # Create a comment in the discussion
    comment = Comment.new(body: "Test comment", parent: @discussion, author: @user)
    CommentService.create(comment: comment, actor: @user)

    # Create poll in the discussion's topic
    @poll = PollService.create(params: {
      title: 'Test Poll',
      poll_type: 'proposal',
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree'],
      group_id: @group.id,
      topic_id: @discussion.topic_id
    }, actor: @user)

    # Cast a stance - use only choice= setter (not stance_choices.build)
    # to avoid exceeding points_per_voter limit on proposal polls
    stance = @poll.stances.uncast.find_by(participant_id: @user.id, latest: true)
    if stance
      stance.choice = 'Agree'
      stance.reason = "good idea"
      StanceService.create(stance: stance, actor: @user)
    end

    # Close poll and create outcome
    PollService.close(poll: @poll, actor: @user)
    @outcome = Outcome.new(
      poll: @poll,
      author: @user,
      statement: "We agreed"
    )
    OutcomeService.create(outcome: @outcome, actor: @user)

    # Repair topic_item chain for discussion
    TopicService.repair(@discussion.topic.id)
  end

  # -- Clone Group --

  test "clones a group with all fields" do
    clone = RecordCloner.new(recorded_at: 2.days.ago).create_clone_group_for_actor(@group, @actor)

    # Check key settings are copied
    %w[
      name
      description
      members_can_add_members
      members_can_edit_discussions
      members_can_edit_comments
      members_can_raise_motions
      members_can_vote
      members_can_start_discussions
      non_members_can_start_discussions
      members_can_create_subgroups
    ].each do |field|
      assert_equal @group.send(field), clone.send(field), "#{field} should be copied"
    end

    assert clone.id.present?
    assert_nil clone.handle  # Handle is reset
    assert_equal @actor.id, clone.creator_id
    assert_equal false, clone.is_visible_to_public
    assert_equal 'private_only', clone.discussion_privacy_options
    assert_equal 'approval', clone.membership_granted_upon

    # Check discussions and their polls are cloned
    assert_equal @group.discussions.kept.count, clone.discussions.count
    assert clone.discussions.count >= 1
    assert clone.discussions.first.polls.count >= 1

    # Each cloned discussion has its own topic pointing to the clone group
    clone.discussions.each do |disc|
      assert disc.topic.persisted?
      assert_equal clone.id, disc.topic.group_id, "Discussion topic should belong to clone group"
      assert_equal 'Discussion', disc.topic.topicable_type
      assert_equal disc.id, disc.topic.topicable_id
    end
  end

  test "create_clone_group never produces a topicless poll or discussion" do
    # Add a standalone poll (its own topic) alongside the setup's in-thread poll,
    # then clone via the production entry point. Guards against the cloner
    # orphaning records now that polls/discussions have a NOT-dangling FK to topics.
    PollService.create(params: {
      title: 'Standalone Poll',
      poll_type: 'proposal',
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree'],
      group_id: @group.id
    }, actor: @user)

    poll_ids = Poll.pluck(:id)
    discussion_ids = Discussion.pluck(:id)
    null_polls_before = Poll.where(topic_id: nil).count
    null_discussions_before = Discussion.where(topic_id: nil).count

    clone = RecordCloner.new(recorded_at: 2.days.ago).create_clone_group(@group)

    new_polls = Poll.where.not(id: poll_ids)
    new_discussions = Discussion.where.not(id: discussion_ids)

    assert_equal 2, new_polls.count, "both the in-thread and standalone source polls should be cloned"
    assert_equal @group.discussions.kept.count, new_discussions.count
    assert_equal null_polls_before, Poll.where(topic_id: nil).count, "clone must not create topicless polls"
    assert_equal null_discussions_before, Discussion.where(topic_id: nil).count, "clone must not create topicless discussions"
    new_polls.each { |p| assert_equal clone.id, p.topic&.group_id, "#{p.title} should have a topic in the clone group" }
    new_discussions.each { |d| assert_equal clone.id, d.topic&.group_id, "#{d.title} should have a topic in the clone group" }
  end

  # -- Clone Discussion --

  test "clones a discussion with topic_items and comments" do
    clone = RecordCloner.new(recorded_at: 2.days.ago).new_clone_discussion_and_events(@discussion)
    clone.save!
    clone.reload

    assert_equal @discussion.title, clone.title
    assert_equal @discussion.description, clone.description
    assert_equal @discussion.description_format, clone.description_format
    assert_equal @discussion.comments.count, clone.comments.count
    assert_equal @discussion.polls.count, clone.polls.count

    # Clone drops poll_closed_by_user/poll_expired/poll_reopened topic_items
    drop_kinds = %w[poll_closed_by_user poll_expired poll_reopened]
    expected_items = @discussion.topic.items.reject { |i| drop_kinds.include?(i.kind) }.count
    assert_equal expected_items, clone.topic.items.count

    # Topic is a new record, not the original
    assert_not_equal @discussion.topic_id, clone.topic_id
    assert clone.topic.persisted?

    # Topic fields are cloned from the original
    assert_equal @discussion.topic.max_depth, clone.topic.max_depth
    assert_equal @discussion.topic.newest_first, clone.topic.newest_first
    assert_equal @discussion.topic.private, clone.topic.private

    # Topic points back to the cloned discussion
    assert_equal 'Discussion', clone.topic.topicable_type
    assert_equal clone.id, clone.topic.topicable_id

    # In-thread polls share the discussion's topic
    clone.polls.each do |poll|
      assert_equal clone.topic_id, poll.topic_id, "In-thread poll should share discussion topic"
    end
  end

  # -- Clone Poll --

  test "clones a poll with correct attributes" do
    clone = RecordCloner.new(recorded_at: 2.days.ago).new_clone_poll(@poll)
    clone.save!
    clone.reload

    assert_equal @poll.title, clone.title
    assert_equal @poll.details, clone.details
    assert_equal @poll.details_format, clone.details_format
    assert clone.closing_at > @poll.closing_at
    assert clone.created_at > @poll.created_at

    # Check poll options are cloned
    assert_equal @poll.poll_options.count, clone.poll_options.count
    assert_equal @poll.poll_options.first.name, clone.poll_options.first.name

    # Standalone clone gets its own topic
    assert clone.topic.persisted?
    assert_not_equal @poll.topic_id, clone.topic_id
    assert_equal 'Poll', clone.topic.topicable_type
    assert_equal clone.id, clone.topic.topicable_id
    assert_equal @poll.topic.max_depth, clone.topic.max_depth
  end

  test "clones poll stances and outcomes" do
    clone = RecordCloner.new(recorded_at: 2.days.ago).new_clone_poll(@poll)
    clone.save!
    clone.reload

    # Check stances are cloned
    assert clone.stances.count >= 1

    # Verify the cast stance was cloned with correct participant
    original_cast_stance = @poll.stances.where.not(cast_at: nil).first
    if original_cast_stance
      clone_cast_stance = clone.stances.find_by(participant_id: original_cast_stance.participant_id)
      assert_not_nil clone_cast_stance, "Cast stance should be cloned with same participant"
    end

    # Check outcomes are cloned
    assert_equal @poll.outcomes.count, clone.outcomes.count
    assert_equal @poll.outcomes.first.statement, clone.outcomes.first.statement
  end

  test "clones a weighted poll with its vote weights" do
    poll = PollService.create(params: {
      title: "Weighted poll",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: [ "agree", "disagree" ],
      group_id: @group.id,
      weighted_voting: true
    }, actor: @user)
    poll.stances.latest.find_by!(participant_id: @user.id).update!(weight: 2.5)

    clone = RecordCloner.new(recorded_at: 2.days.ago).new_clone_poll(poll)
    clone.save!

    assert clone.reload.weighted_voting?
    assert_equal 2.5, clone.stances.find_by!(participant_id: @user.id).weight
  end

  test "every blocked column exists" do
    RecordCloner::BLOCKED_COLUMNS.each do |model, columns|
      assert_empty columns - model.column_names, "#{model} blocks columns it does not have"
    end
  end

  test "clones poll and topic settings that are not individually listed" do
    @poll.update_columns(quorum_pct: 40)
    @poll.topic.update_columns(allow_comments: false, allow_reactions: false)

    clone = RecordCloner.new(recorded_at: 2.days.ago).new_clone_poll(@poll)
    clone.save!
    clone.reload

    assert_equal 40, clone.quorum_pct
    assert_equal false, clone.topic.allow_comments
    assert_equal false, clone.topic.allow_reactions
  end

  test "clones an anonymous poll" do
    poll = PollService.create(params: {
      title: "Anonymous poll",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: [ "agree", "disagree" ],
      group_id: @group.id,
      anonymous: true
    }, actor: @user)

    clone = RecordCloner.new(recorded_at: 2.days.ago).new_clone_poll(poll)
    clone.save!

    assert clone.reload.anonymous?
  end
end
