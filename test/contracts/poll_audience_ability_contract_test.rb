require "test_helper"
require_relative "ability_contract_helper"

# Server answers for starting polls and managing who takes part, across the
# shared role matrix, checked against the client's PollAbility by
# vue/tests/component/poll_audience_ability_contract.test.js.
class PollAudienceAbilityContractTest < ActiveSupport::TestCase
  include AbilityContractHelper

  POLL_FIELDS = %w[group_id topic_id author_id closed_at closing_at opened_at opening_at discarded_at hide_results anonymous specified_voters_only].freeze
  SETTINGS = {
    "permissive" => {members_can_announce: true, members_can_add_guests: true, members_can_raise_motions: true, members_can_edit_discussions: true},
    "restrictive" => {members_can_announce: false, members_can_add_guests: false, members_can_raise_motions: false, members_can_edit_discussions: false}
  }.freeze
  STATES = %w[open closed closed_anonymous].freeze

  test "writes the poll audience ability contract for the client" do
    cases = travel_to(CONTRACT_TIME) do
      TOPICS.flat_map do |topic_name|
        settings = topics(topic_name).group_id ? SETTINGS : {"defaults" => {}}
        settings.keys.product(STATES, [false, true], [false, true]).flat_map do |setting, state, specified, locked|
          cases_for(topic_name, setting, settings.fetch(setting), state, specified, locked)
        end + cases_for(topic_name, "guest_author", SETTINGS["permissive"], "open", false, false, author_role: :guest_normal)
      end
    end
    write_ability_contract("poll_audience_abilities", cases)
  end

  private

  # The client only holds polls it can see, so record viewing answers only then.
  def visible_answers(ability, poll)
    ability.can?(:show, poll) ? {view_anonymous_voters: ability.can?(:view_anonymous_voters, poll)} : {}
  end

  def cases_for(topic_name, setting, group_settings, state, specified, locked, author_role: nil)
    topic = Topic.find(topics(topic_name).id)
    topic.update_columns(polls_one_at_a_time: false, locked_at: nil)
    if topic.group_id
      topic.group.update_columns(group_settings)
      Subscription.for!(topic.group).update_columns(allow_guests: true)
    end
    poll, poll_roles = poll_for(topic, state, specified, author_role)
    topic.update_columns(locked_at: (locked ? 1.day.ago : nil))
    topic.reload
    poll.reload
    serialized = PollSerializer.new(poll, scope: {current_user_id: users(:admin).id}).as_json.fetch(:poll).stringify_keys
    poll_payload = serialized.slice(*POLL_FIELDS).merge("group_id" => topic.group_id, "anonymous_ballot_submitted" => false)
    topic_payload = raw(topic, %i[group_id locked_at topicable_type polls_one_at_a_time]).merge("active_polls_count" => topic.active_polls_count)
    group_payload = topic.group_id ? raw(topic.group, group_settings.keys).merge(allow_guests: true) : {}

    ROLES.map do |role|
      user = users(role)
      ability = ability_for(user)
      {
        name: "#{role} #{topic_name} #{setting} #{state}#{' specified-voters' if specified}#{' locked' if locked} poll",
        roles: role_facts(user, topic).merge(poll_roles.fetch(role)),
        poll: poll_payload,
        topic: topic_payload,
        group: group_payload,
        expected: {
          create: ability.can?(:create, Poll.new(topic: topic, author: user)),
          announce: ability.can?(:announce, poll),
          remind: ability.can?(:remind, poll),
          add_voters: ability.can?(:add_voters, poll),
          add_guests: ability.can?(:add_guests, poll.topic),
          create_outcome: ability.can?(:create, Outcome.new(poll: poll, author: user))
        }.merge(visible_answers(ability, poll))
      }
    end
  end

  def poll_for(topic, state, specified, author_role)
    @audience_polls ||= {}
    key = [topic.id, state, specified, author_role]
    @audience_polls[key] ||= begin
      author = author_role ? users(author_role) : topic.admins.order(:id).first!
      creator = (topic.group_id && author_role == :guest_normal) ? topic.admins.order(:id).first! : author
      anonymous = state == "closed_anonymous"
      poll = PollService.create(params: {
        title: "Audience contract", poll_type: "proposal", poll_option_names: %w[Agree Disagree],
        opening_at: Time.current, closing_at: 3.days.from_now, topic_id: topic.id, notify_on_open: false, specified_voters_only: specified,
        anonymous: anonymous, hide_results: (anonymous ? "until_closed" : "off")
      }, actor: creator)
      poll.update_columns(author_id: author.id) if creator != author
      PollService.close(poll: poll, actor: creator) if state.start_with?("closed")
      poll_roles = ROLES.to_h do |role|
        user = users(role)
        [role, {poll_admin: poll.admins.exists?(user.id), poll_member: poll.members.exists?(user.id)}]
      end
      [poll, poll_roles]
    end
  end
end
