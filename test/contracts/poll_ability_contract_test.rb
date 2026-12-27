require "test_helper"

# The client interprets raw poll state itself to decide which poll actions to
# offer. This test records the server's Ability answers for a matrix of poll
# states, results settings, thread locks and roles, together with the poll
# fields the client receives from PollSerializer, in tmp/contracts.
# vue/tests/component/poll_ability_contract.test.js checks AbilityService
# against the same cases. The file is generated, so it is not committed.
class PollAbilityContractTest < ActiveSupport::TestCase
  CONTRACT_PATH = Rails.root.join("tmp/contracts/poll_abilities.json")
  CONTRACT_TIME = Time.utc(2026, 1, 1, 12)
  POLL_FIELDS = %w[topic_id author_id closed_at closing_at opened_at opening_at discarded_at hide_results anonymous weighted_voting].freeze
  STATES = %w[scheduled open lapsed closed discarded].freeze
  RESULTS = {
    "off" => {hide_results: "off"},
    "until_vote" => {hide_results: "until_vote"},
    "until_closed" => {hide_results: "until_closed"},
    "weighted" => {hide_results: "off", weighted_voting: true},
    "anonymous" => {hide_results: "until_closed", anonymous: true}
  }.freeze
  # Visitors see the polls in public threads without being members.
  # Authors can manage polls they created inside a thread they do not administer.
  ROLES = {"admin" => :admin, "author" => :member_normal, "member" => :user, "visitor" => :alien}.freeze

  test "writes the poll ability contract for the client" do
    contract = JSON.parse(travel_to(CONTRACT_TIME) { build_contract }.to_json)
    CONTRACT_PATH.dirname.mkpath
    CONTRACT_PATH.write(JSON.pretty_generate(contract) + "\n")

    cases = contract.fetch("cases")
    assert_equal STATES.size * RESULTS.size * 2 * ROLES.size, cases.size
    assert_equal cases.size, cases.map { |c| c.fetch("name") }.uniq.size
  end

  private

  def build_contract
    group = groups(:group)
    group.update_columns(is_visible_to_public: true, discussion_privacy_options: "public_or_private", members_can_raise_motions: true)
    discussion = DiscussionService.create(params: {group_id: group.id, title: "Contract discussion", private: false}, actor: users(:admin))
    topic = discussion.topic
    polls_by_anonymous = [false, true].to_h do |anonymous|
      poll = PollService.create(params: {
        poll_type: "proposal", title: "Contract poll", poll_option_names: %w[Agree Disagree],
        topic_id: topic.id, closing_at: 3.days.from_now, opening_at: Time.current,
        anonymous: anonymous, hide_results: (anonymous ? "until_closed" : "off")
      }, actor: users(:member_normal))
      [anonymous, poll]
    end
    roles = ROLES.transform_values { |fixture| users(fixture) }
    abilities = roles.transform_values { |user| Ability::Base.new(user) }

    cases = STATES.product(RESULTS.keys, [false, true]).flat_map do |state, results, locked|
      settings = RESULTS.fetch(results)
      poll = configure_poll(polls_by_anonymous.fetch(!!settings[:anonymous]), topic, state, settings, locked)
      serialized = PollSerializer.new(poll, scope: {current_user_id: roles.fetch("admin").id}).as_json.fetch(:poll).stringify_keys.slice(*POLL_FIELDS)
      roles.map do |role, user|
        {
          name: "#{role} #{state} #{results}#{' locked' if locked}",
          role: role,
          user_id: user.id,
          poll: serialized,
          topic: {locked_at: topic.locked_at},
          group: {members_can_edit_discussions: group.members_can_edit_discussions},
          expected: expected_abilities(abilities.fetch(role), poll)
        }
      end
    end
    {contract_time: CONTRACT_TIME, cases: cases}
  end

  def configure_poll(poll, topic, state, settings, locked)
    now = Time.current
    attrs = {
      opening_at: (state == "scheduled" ? 1.hour.from_now : now),
      opened_at: (state == "scheduled" ? nil : now),
      closing_at: (state == "lapsed" ? 1.hour.ago : 3.days.from_now),
      closed_at: (state == "closed" ? now : nil),
      discarded_at: (state == "discarded" ? now : nil),
      discarded_by: (state == "discarded" ? users(:admin).id : nil),
      hide_results: settings.fetch(:hide_results),
      weighted_voting: !!settings[:weighted_voting]
    }
    poll.update_columns(attrs)
    topic.update_columns(locked_at: (locked ? 1.day.ago : nil))
    topic.reload
    poll.reload
  end

  def expected_abilities(ability, poll)
    {
      update: ability.can?(:update, poll),
      destroy: ability.can?(:destroy, poll),
      close: ability.can?(:close, poll),
      reopen: ability.can?(:reopen, poll),
      export: ability.can?(:export, poll),
      export_voters: ability.can?(:export_voters, poll),
      create_outcome: ability.can?(:create, Outcome.new(poll: poll))
    }
  end
end
