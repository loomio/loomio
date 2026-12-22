require 'test_helper'

class Ability::PollTest < ActiveSupport::TestCase
  test "until vote exports are available before the user votes" do
    user = users(:user)
    poll = PollService.create(params: poll_params(group_id: groups(:group).id, hide_results: 'until_vote'), actor: users(:admin))

    assert user.can?(:export, poll)
    stance = poll.stances.latest.find_by!(participant_id: user.id)
    stance.choice = poll.poll_option_names.first
    StanceService.create(stance: stance, actor: user)
    assert user.can?(:export, poll)
  end

  test "visitors to public threads can export, as with thread markdown" do
    topic = topics(:public_discussion_topic)
    member = users(:user)
    Membership.create!(user: member, group: topic.group, admin: true, accepted_at: Time.current)
    poll = PollService.create(params: poll_params(topic_id: topic.id), actor: member)
    visitor = users(:alien)

    assert visitor.can?(:show, poll), "the visitor can see the public poll"
    assert visitor.can?(:export, poll)
    assert member.can?(:export, poll)
  end

  # Poll without group
  test "poll without group as topic admin can vote and manage" do
    user = users(:user)
    poll = PollService.create(params: poll_params, actor: user)
    assert user.can?(:add_voters, poll)
    assert user.can?(:announce, poll)
    assert user.can?(:add_guests, poll.topic)
    assert user.can?(:vote_in, poll)
  end

  test "poll without group as voter can vote but not manage" do
    user = users(:user)
    other = users(:alien)
    poll = PollService.create(params: poll_params(specified_voters_only: true), actor: other)
    PollService.invite(poll: poll, actor: other, params: {recipient_emails: [user.email], notify_recipients: false})
    assert poll.topic.guests.exists?(user.id), 'inviting a direct poll voter grants topic access'
    assert poll.voters_unmasked.exists?(user.id), 'the invited voter has an active stance'
    assert user.can?(:vote_in, poll)
    assert_not user.can?(:add_voters, poll)
    assert_not user.can?(:announce, poll)
    assert_not user.can?(:add_guests, poll.topic)
  end

  test "poll without group as unrelated cannot do anything" do
    user = users(:user)
    other = users(:alien)
    poll = PollService.create(params: poll_params(specified_voters_only: true), actor: other)
    assert_not user.can?(:vote_in, poll)
    assert_not user.can?(:add_voters, poll)
    assert_not user.can?(:announce, poll)
    assert_not user.can?(:add_guests, poll.topic)
  end

  test "direct poll voter records require current topic guest access" do
    poll = PollService.create(params: poll_params(topic: topics(:direct_topic), specified_voters_only: true), actor: users(:guest_admin_normal))

    %i[guest_quiet guest_normal guest_admin_normal guest_loud alien non_guest_loud former_guest_loud inactive_guest_loud].each do |role|
      voter = users(role)
      poll.stances.create!(participant: voter, latest: true)
      expected = %i[guest_quiet guest_normal guest_admin_normal guest_loud].include?(role)

      assert_equal expected, voter.can?(:vote_in, poll), role.to_s
    end
  end

  test "group members vote only through their stance" do
    member = users(:user)
    poll = PollService.create(params: poll_params(group_id: groups(:group).id), actor: users(:admin))
    stance = poll.stances.latest.find_by!(participant_id: member.id)
    assert member.can?(:vote_in, poll)

    stance.update!(revoked_at: Time.current)
    assert_not member.can?(:vote_in, poll.reload), "a member whose stance was revoked cannot vote"

    stance.destroy!
    assert_not member.can?(:vote_in, poll.reload), "a member without a stance cannot vote"
    assert poll.members.exists?(member.id)
  end

  # Poll in group - as group admin
  test "group admin can manage poll" do
    user = users(:user)
    admin = users(:admin)
    group = groups(:group)
    group.update_columns(members_can_announce: false, members_can_add_guests: false)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: user)
    assert admin.can?(:add_voters, poll)
    assert admin.can?(:announce, poll)
    assert admin.can?(:add_guests, poll.topic)
    assert admin.can?(:update, poll)

    poll.update!(closed_at: Time.current)
    assert_not admin.can?(:update, poll)
  end

  test "group admin cannot update or destroy discarded poll" do
    admin = users(:admin)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: admin)

    poll.update!(discarded_at: Time.current)

    assert_not admin.can?(:update, poll)
    assert_not admin.can?(:destroy, poll)
  end

  test "group admin specified_voters_only true cannot vote" do
    admin = users(:admin)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: admin)
    assert_not admin.can?(:vote_in, poll)
  end

  test "group admin specified_voters_only false can vote" do
    admin = users(:admin)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: admin)
    assert admin.can?(:vote_in, poll)
  end

  # Poll in group - as group member, topic admin
  test "group member topic admin with members_can_add_guests true" do
    user = users(:user)
    group = groups(:group)
    group.update_columns(members_can_add_guests: true)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: users(:admin))
    poll.stances.create!(participant_id: user.id, latest: true)
    poll.topic.topic_readers.find_or_create_by!(user: user).update!(admin: true)
    assert user.can?(:add_guests, poll.topic)
  end

  test "group member topic admin with members_can_add_guests false" do
    user = users(:user)
    group = groups(:group)
    group.update_columns(members_can_add_guests: false)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: users(:admin))
    poll.stances.create!(participant_id: user.id, latest: true)
    poll.topic.topic_readers.find_or_create_by!(user: user).update!(admin: true)
    assert_not user.can?(:add_guests, poll.topic)
  end

  test "group member topic admin with members_can_announce true" do
    user = users(:user)
    group = groups(:group)
    group.update_columns(members_can_announce: true)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: users(:admin))
    poll.stances.create!(participant_id: user.id, latest: true)
    poll.topic.topic_readers.find_or_create_by!(user: user).update!(admin: true)
    assert user.can?(:announce, poll)
  end

  test "group member topic admin can announce poll even with members_can_announce false" do
    user = users(:user)
    group = groups(:group)
    group.update_columns(members_can_announce: false)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: users(:admin))
    poll.stances.create!(participant_id: user.id, latest: true)
    poll.topic.topic_readers.find_or_create_by!(user: user).update!(admin: true)
    assert user.can?(:announce, poll)
  end

  # Poll in group - voting permissions
  test "group member with stance can vote when specified_voters_only" do
    user = users(:user)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: users(:admin))
    poll.stances.create!(participant_id: user.id, inviter_id: user.id, latest: true)
    assert user.can?(:vote_in, poll)
  end

  test "group member without stance cannot vote when specified_voters_only" do
    user = users(:user)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id, specified_voters_only: true), actor: users(:admin))
    assert_not user.can?(:vote_in, poll)
  end

  test "group member can vote when not specified_voters_only" do
    user = users(:user)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    assert user.can?(:vote_in, poll)
  end

  # Topic add_guests governed by group setting, not poll membership
  test "group member can add guests to topic when members_can_add_guests" do
    user = users(:user)
    group = groups(:group)
    group.update_columns(members_can_add_guests: true)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    assert user.can?(:add_guests, poll.topic)
  end

  test "group member cannot add guests to topic when members_can_add_guests false" do
    user = users(:user)
    group = groups(:group)
    group.update_columns(members_can_add_guests: false)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    assert_not user.can?(:add_guests, poll.topic)
  end

  # Topic guest (not a group member, but guest on the poll's topic)
  test "topic guest is not a group member" do
    guest = users(:alien)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    poll.topic.add_guest!(guest, poll.author)
    assert_not group.members.exists?(guest.id)
  end

  test "topic guest is a topic member" do
    guest = users(:alien)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    poll.topic.add_guest!(guest, poll.author)
    assert poll.topic.members.exists?(guest.id)
  end

  test "topic guest is a topic guest" do
    guest = users(:alien)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    poll.topic.add_guest!(guest, poll.author)
    assert poll.topic.guests.exists?(guest.id)
  end

  test "regular topic guest cannot create poll on a group thread even when members_can_raise_motions" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_raise_motions: true)
    discussion = DiscussionService.create(params: discussion_params(group_id: group.id), actor: users(:admin))
    discussion.topic.add_guest!(guest, discussion.author)
    poll = PollService.build(params: poll_params(topic: discussion.topic), actor: guest)
    assert_not guest.can?(:create, poll)
  end

  test "topic admin guest can create poll on a group thread" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_raise_motions: false)
    discussion = DiscussionService.create(params: discussion_params(group_id: group.id), actor: users(:admin))
    discussion.topic.add_guest!(guest, discussion.author)
    TopicReader.find_by!(user: guest, topic: discussion.topic).update!(admin: true)
    poll = PollService.build(params: poll_params(topic: discussion.topic), actor: guest)
    assert guest.can?(:create, poll)
  end

  test "direct thread guest can create poll while outsiders and revoked guests cannot" do
    topic = topics(:direct_topic)
    assert users(:guest_normal).can?(:create, PollService.build(params: poll_params(topic: topic), actor: users(:guest_normal)))
    assert users(:guest_admin_normal).can?(:create, PollService.build(params: poll_params(topic: topic), actor: users(:guest_admin_normal)))
    assert_not users(:alien).can?(:create, PollService.build(params: poll_params(topic: topic), actor: users(:alien)))
    assert_not users(:former_guest_loud).can?(:create, PollService.build(params: poll_params(topic: topic), actor: users(:former_guest_loud)))
  end

  test "topic guest cannot create poll when members_cannot_raise_motions" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_raise_motions: false)
    discussion = DiscussionService.create(params: discussion_params(group_id: group.id), actor: users(:admin))
    discussion.topic.add_guest!(guest, discussion.author)
    poll = PollService.build(params: poll_params(topic: discussion.topic), actor: guest)
    assert_not guest.can?(:create, poll)
  end

  test "topic guest can announce own poll when members_can_announce and specified_voters_only" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_announce: true, members_can_raise_motions: true)
    discussion = DiscussionService.create(params: discussion_params(group_id: group.id), actor: users(:admin))
    discussion.add_guest!(guest, discussion.author)
    guest_poll = PollService.create(params: poll_params(topic: discussion.topic, specified_voters_only: true), actor: users(:admin))
    guest_poll.update_columns(author_id: guest.id)
    assert guest.can?(:announce, guest_poll)
  end

  test "topic guest cannot announce other poll when specified_voters_only" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_announce: true)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    poll.topic.add_guest!(guest, poll.author)
    poll.update!(specified_voters_only: true)
    assert_not guest.can?(:announce, poll)
  end

  test "topic guest can announce own poll when anyone can vote" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_announce: true, members_can_raise_motions: true)
    discussion = DiscussionService.create(params: discussion_params(group_id: group.id), actor: users(:admin))
    discussion.topic.add_guest!(guest, discussion.author)
    guest_poll = PollService.create(params: poll_params(topic: discussion.topic, specified_voters_only: false), actor: users(:admin))
    guest_poll.update_columns(author_id: guest.id)
    assert guest.can?(:announce, guest_poll)
  end

  test "topic guest cannot announce discussion but can announce own poll when members_cannot_announce" do
    guest = users(:alien)
    group = groups(:group)
    group.update_columns(members_can_announce: false, members_can_raise_motions: true)
    discussion = DiscussionService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    discussion.topic.add_guest!(guest, discussion.author)
    guest_poll = PollService.create(params: poll_params(topic: discussion.topic), actor: users(:admin))
    guest_poll.update_columns(author_id: guest.id)
    assert_not guest.can?(:announce, discussion)
    assert guest.can?(:announce, guest_poll)
  end

  test "revoked guest poll author loses poll management rights" do
    topic = topics(:discussion_topic)
    guest = users(:guest_normal)
    poll = PollService.create(params: poll_params(topic: topic), actor: users(:admin))
    poll.update_columns(author_id: guest.id)

    assert guest.can?(:update, poll)
    assert guest.can?(:close, poll)
    assert guest.can?(:destroy, poll)
    assert guest.can?(:add_voters, poll)
    assert guest.can?(:announce, poll)
    assert guest.can?(:remind, poll)

    TopicReader.find_by!(user: guest, topic: topic).update!(revoked_at: Time.current)

    assert_not guest.can?(:update, poll)
    assert_not guest.can?(:close, poll)
    assert_not guest.can?(:destroy, poll)
    assert_not guest.can?(:add_voters, poll)
    assert_not guest.can?(:announce, poll)
    assert_not guest.can?(:remind, poll)

    PollService.close(poll: poll, actor: users(:admin))
    poll.reload
    assert_not guest.can?(:reopen, poll)
    assert_not guest.can?(:create, Outcome.new(poll: poll, author: guest))
  end

  # Unrelated to group
  test "unrelated user cannot do anything with group poll" do
    unrelated = users(:alien)
    group = groups(:group)
    poll = PollService.create(params: poll_params(group_id: group.id), actor: users(:admin))
    assert_not unrelated.can?(:vote_in, poll)
    assert_not unrelated.can?(:announce, poll)
    assert_not unrelated.can?(:add_guests, poll.topic)
    assert_not unrelated.can?(:update, poll)
    assert_not unrelated.can?(:destroy, poll)
    assert_not unrelated.can?(:close, poll)
    assert_not unrelated.can?(:reopen, poll)
    assert_not unrelated.can?(:show, poll)
  end

  private
  def discussion_params(**overrides)
    {
      title: "Discussion #{SecureRandom.hex(4)}",
    }.merge(overrides)
  end

  def poll_params(**overrides)
    {
      poll_type: 'poll',
      title: "Poll #{SecureRandom.hex(4)}",
      poll_option_names: %w[Yes No],
      opening_at: Time.current,
      closing_at: 1.day.from_now
    }.merge(overrides)
  end
end
