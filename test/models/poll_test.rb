require 'test_helper'

class PollTest < ActiveSupport::TestCase
  setup do
    @admin = users(:admin)
    @group = groups(:group)
  end

  def poll_params(**overrides)
    closing_at = overrides.key?(:closing_at) ? overrides[:closing_at] : 5.days.from_now
    {
      poll_type: "poll",
      title: "Test poll",
      details: "with a description",
      poll_option_names: ["engage"],
      opening_at: (Time.current if closing_at),
      closing_at: closing_at,
      notify_on_closing_soon: "voters",
      notify_on_open: false
    }.merge(overrides)
  end

  def create_poll(**overrides)
    PollService.create(params: poll_params(**overrides), actor: @admin)
  end

  def create_voter(prefix)
    hex = SecureRandom.hex(4)
    User.create!(
      name: "#{prefix} #{hex}",
      email: "#{prefix}#{hex}@example.com",
      username: "#{prefix}#{hex}",
      email_verified: true
    )
  end

  def create_ranked_choice(**overrides)
    PollService.create(params: poll_params(
      poll_type: "ranked_choice",
      title: "Ranked choice",
      poll_option_names: %w[apple banana orange],
      **overrides
    ), actor: @admin)
  end

  def create_meeting(**overrides)
    PollService.create(params: poll_params(
      poll_type: "meeting",
      title: "Test meeting",
      poll_option_names: ['01-01-2015'],
      custom_fields: { can_respond_maybe: false },
      **overrides
    ), actor: @admin)
  end

  test "totals numeric poll scores stored as JSON strings or numbers" do
    poll = Poll.new(scores_by_option: ["1.25", 2, "0.75"])

    assert_equal BigDecimal("4"), poll.total_score
  end

  test "destroying a poll's topic destroys the poll (no orphaned topic_id)" do
    poll = create_poll
    topic = poll.topic
    assert_equal poll, topic.topicable

    topic.destroy

    refute Poll.exists?(poll.id), "poll should be destroyed with its topic, not orphaned"
  end

  test "destroying a group destroys its standalone polls" do
    poll = create_poll(group_id: @group.id)
    poll_id = poll.id

    @group.destroy

    refute Poll.exists?(poll_id), "group destroy should cascade to topic then poll"
  end

  test "database rejects a poll referencing a non-existent topic" do
    poll = create_poll
    poll.update_column(:topic_id, 0)
    # FK is deferrable/initially-deferred, so it fires at commit; force the
    # check now to assert it is enforced.
    assert_raises(ActiveRecord::InvalidForeignKey) do
      ActiveRecord::Base.connection.execute("SET CONSTRAINTS ALL IMMEDIATE")
    end
  end

  test "anonymity cannot change after voting opens" do
    named_poll = create_poll
    named_poll.anonymous = true
    assert_not named_poll.valid?
    assert named_poll.errors.added?(:anonymous, :invalid)

    anonymous_poll = create_poll(anonymous: true)
    anonymous_poll.anonymous = false
    assert_not anonymous_poll.valid?
    assert anonymous_poll.errors.added?(:anonymous, :cannot_deanonymize)
  end

  test "vote is needed from an eligible identified voter until their current stance is cast" do
    voter = create_voter("identifiedpendingvote")
    @group.add_member!(voter)
    poll = create_poll(group_id: @group.id)
    stance = poll.stances.latest.find_by!(participant: voter)

    assert poll.vote_needed_from?(voter)

    stance.update_column(:cast_at, Time.current)

    assert_not poll.vote_needed_from?(voter)
  end

  test "vote is not needed when poll access has been revoked" do
    voter = create_voter("revokedpendingvote")
    membership = @group.add_member!(voter)
    poll = create_poll(group_id: @group.id, private: true)

    assert poll.vote_needed_from?(voter)

    membership.update!(revoked_at: Time.current)

    assert_not poll.vote_needed_from?(voter)
  end

  test "leaving while a private poll is closed does not preserve voting rights when it reopens" do
    voter = users(:member_normal)
    poll = create_poll(group_id: @group.id, private: true)
    stance = poll.stances.latest.find_by!(participant: voter)
    PollService.close(poll: poll, actor: @admin)

    MembershipService.revoke(membership: @group.membership_for(voter), actor: voter)
    PollService.reopen(poll: poll, params: {closing_at: 3.days.from_now}, actor: @admin)

    assert poll.active?
    assert_nil stance.reload.revoked_at, 'the closed poll retains its historical voter record'
    assert_not voter.can?(:show, poll)
    assert_not voter.can?(:vote_in, poll)
    assert_not poll.vote_needed_from?(voter)
    assert_raises(CanCan::AccessDenied) do
      StanceService.update(stance: stance, actor: voter, params: {choice: {'engage' => 1}})
    end
    assert_nil stance.reload.cast_at
  end

  test "retained anonymous electorate records do not authorize voters after private access is revoked" do
    voter = users(:member_normal)
    poll = create_poll(group_id: @group.id, private: true, anonymous: true)
    assert voter.can?(:vote_in, poll)
    MembershipService.revoke(membership: @group.membership_for(voter), actor: voter)

    assert poll.anonymous_poll_voters.exists?(voter: voter)
    assert_not voter.can?(:vote_in, poll)
    assert_not poll.vote_needed_from?(voter)
  end

  test "public polls remain readable after leaving but retained voters cannot vote" do
    voter = users(:member_normal)
    @group.update!(is_visible_to_public: true, discussion_privacy_options: 'public_or_private')
    named = create_poll(group_id: @group.id, private: false)
    anonymous = create_poll(group_id: @group.id, private: false, anonymous: true)
    PollService.close(poll: named, actor: @admin)

    MembershipService.revoke(membership: @group.membership_for(voter), actor: voter)
    PollService.reopen(poll: named, params: {closing_at: 3.days.from_now}, actor: @admin)

    [named, anonymous].each do |poll|
      assert voter.can?(:show, poll)
      assert_not voter.can?(:vote_in, poll)
      assert_not poll.vote_needed_from?(voter)
      assert_not PollQuery.filter(chain: PollQuery.visible_to(user: voter),
                                 params: {status: 'vote', group_key: @group.key}, user: voter).exists?(poll.id)
    end

    @group.add_member!(voter)
    [named, anonymous].each do |poll|
      assert voter.can?(:vote_in, poll)
      assert poll.vote_needed_from?(voter)
    end
  end

  test "vote is needed from an anonymous voter until their ballot is submitted" do
    voter = create_voter("anonymouspendingvote")
    @group.add_member!(voter)
    poll = create_poll(
      group_id: @group.id,
      anonymous: true,
      specified_voters_only: true,
      recipient_user_ids: [voter.id]
    )
    anonymous_voter = poll.anonymous_poll_voters.find_by!(voter: voter)

    assert poll.vote_needed_from?(voter)

    anonymous_voter.update!(ballot_submitted: true)

    assert_not poll.vote_needed_from?(voter)
  end

  test "vote is not needed after the voting period expires" do
    voter = create_voter("expiredpendingvote")
    @group.add_member!(voter)
    poll = create_poll(group_id: @group.id)

    assert poll.vote_needed_from?(voter)

    poll.update_columns(closing_at: 1.minute.ago)

    assert_not poll.vote_needed_from?(voter)
  end

  test "validates correctly if no poll option changes have been made" do
    poll = create_poll(poll_option_names: ["agree"])
    assert poll.valid?
  end

  test "every poll type declares a complete ballot policy without validation switches" do
    expected_rules = {
      "count" => "bounded",
      "check" => "bounded",
      "question" => "reason_only",
      "proposal" => "bounded",
      "event" => "bounded",
      "meeting" => "bounded",
      "poll" => "bounded",
      "dot_vote" => "dot_vote",
      "score" => "bounded",
      "ranked_choice" => "ranked_points",
      "stv" => "ranked_preferences"
    }

    assert_equal expected_rules, AppConfig.poll_types.transform_values { |config| config["ballot_rule"] }
    AppConfig.poll_types.each_value do |config|
      assert_empty config.keys.grep(/^validate_/)
    end
  end

  test "score bounds must be nonnegative and ordered" do
    invalid_poll = create_poll(poll_type: "score", poll_option_names: %w[apple orange], score_min: -1)

    assert_predicate invalid_poll, :invalid?
    assert_not invalid_poll.persisted?

    poll = create_poll(poll_type: "score", poll_option_names: %w[apple orange])

    poll.score_min = -1
    refute poll.valid?
    assert poll.errors.added?(:score_min, :invalid)

    poll.score_min = 5
    poll.score_max = 4
    refute poll.valid?
    assert poll.errors.added?(:score_max, :invalid)
  end

  test "a legacy negative-score poll can be discarded" do
    poll = create_poll(poll_type: "score", poll_option_names: %w[apple orange])
    poll.update_column(:score_min, -1)

    PollService.discard(poll: poll, actor: @admin)

    assert poll.reload.discarded?
  end

  test "an existing negative scale does not validate again for unrelated edits" do
    poll = create_poll(poll_type: "score", poll_option_names: %w[apple orange])
    poll.update_columns(score_min: -1, closed_at: Time.current)

    assert poll.update(title: "Edited historical score poll")
    assert_equal(-1, poll.reload.score_min)
  end

  test "does not allow changing poll options if the template does not allow" do
    poll = create_poll(poll_option_names: ["agree"])
    poll.poll_options.build
    refute poll.valid?
  end

  test "does not allow higher minimum stance choices than number of poll options" do
    ranked_choice = create_ranked_choice
    ranked_choice.choice_count_min = ranked_choice.poll_options.length + 1
    ranked_choice.valid?
    assert_equal ranked_choice.poll_options.length, ranked_choice.choice_count_min
  end

  test "ranked choice accepts a full ranking despite a stored maximum choices" do
    ranked_choice = create_ranked_choice(
      choice_count_min: 2,
      choice_count_max: 1
    )

    stance = ranked_choice.stances.build(
      participant: @admin,
      cast_at: Time.current,
      stance_choices_attributes: ranked_choice.poll_options.first(2).each_with_index.map { |option, index| { poll_option_id: option.id, score: index + 1 } }
    )
    assert_predicate stance, :valid?
  end

  test "meeting derives required choice bounds when dates are added" do
    meeting = create_meeting(
      poll_option_names: %w[01-01-2015 01-02-2015],
      choice_count_min: 2,
      choice_count_max: 2
    )

    meeting.update!(poll_option_names: %w[01-01-2015 01-02-2015 01-03-2015])

    assert_equal 3, meeting.reload.choice_count_min
    assert_equal 3, meeting.choice_count_max

    stance = meeting.stances.build(
      participant: @admin,
      cast_at: Time.current,
      stance_choices_attributes: meeting.poll_options.map { |option| { poll_option_id: option.id, score: 2 } }
    )
    assert_predicate stance, :valid?
  end

  test "meeting derives required choice bounds when dates are removed" do
    meeting = create_meeting(
      poll_option_names: %w[01-01-2015 01-02-2015 01-03-2015],
      choice_count_min: 3,
      choice_count_max: 3
    )

    meeting.update!(poll_option_names: %w[01-01-2015 01-02-2015])

    assert_equal 2, meeting.reload.choice_count_min
    assert_equal 2, meeting.choice_count_max
  end

  test "poll types without a maximum choices setting derive it from their options" do
    ballots = {
      "dot_vote" => [3, 3, 2],
      "score" => [5, 4, 3],
      "stv" => [1, 2, 3]
    }

    ballots.each do |poll_type, scores|
      poll = create_poll(poll_type: poll_type, poll_option_names: %w[apple banana])
      poll.update_columns(choice_count_max: 2)

      poll.update!(poll_option_names: %w[apple banana orange])

      assert_equal 3, poll.reload.choice_count_max, poll_type

      stance = poll.stances.build(
        participant: @admin,
        cast_at: Time.current,
        stance_choices_attributes: poll.poll_options.zip(scores).map { |option, score| { poll_option_id: option.id, score: score } }
      )
      assert_predicate stance, :valid?, poll_type
    end
  end

  test "ballot configuration ignores JSON custom fields" do
    poll = create_poll(poll_type: "dot_vote", poll_option_names: %w[apple banana orange])
    poll.update_columns(
      score_min: nil,
      score_max: nil,
      points_per_voter: nil,
      choice_count_min: nil,
      choice_count_max: nil,
      custom_fields: poll.custom_fields.merge(
        "score_min" => 3,
        "score_max" => 3,
        "points_per_voter" => 1,
        "choice_count_min" => 2,
        "choice_count_max" => 2
      )
    )

    poll.reload
    assert_equal 0, poll.score_min
    assert_nil poll.score_max
    assert_equal 8, poll.points_per_voter
    assert_equal 0, poll.choice_count_min
    assert_equal 3, poll.choice_count_max

    poll.update!(score_min: 2)
    assert_equal 3, poll.reload.custom_fields["score_min"]
  end

  test "allows closing dates in the future" do
    poll = Poll.new(
      poll_type: "poll",
      title: "Test poll",
      author: @admin,
      poll_option_names: ["agree"],
      closing_at: 1.day.from_now
    )
    assert poll.valid?
  end

  test "vote weights are disabled by default" do
    poll = create_poll

    refute poll.weighted_voting?
  end

  test "anonymous participation needs the quorum or half the electorate, and at least three votes" do
    assert_equal 5, Poll.new(vote_count_eligible: 10).participation_status_votes_required
    assert_equal 3, Poll.new(vote_count_eligible: 4).participation_status_votes_required
    assert_equal 6, Poll.new(vote_count_eligible: 10, quorum_pct: 60).participation_status_votes_required
    assert_equal 3, Poll.new(vote_count_eligible: 20, quorum_pct: 10).participation_status_votes_required
  end

  test "unweighted results keep master's columns and headings" do
    poll = create_poll(group_id: @group.id, poll_type: 'proposal')

    assert_equal %w[chart name votes votes_cast_percent voter_percent voters], poll.result_columns
    assert_equal({
      'name' => 'common.option',
      'votes' => 'poll_common.votes',
      'votes_cast_percent' => 'poll_ranked_choice_form.pct_of_votes_cast',
      'voter_percent' => 'poll_ranked_choice_form.pct_of_voters'
    }, poll.result_heading_keys)
  end

  test "weighted one-point results list counts before percentages" do
    poll = create_poll(group_id: @group.id, poll_type: 'proposal', weighted_voting: true)

    assert_equal %w[chart name votes score voter_percent votes_cast_percent voters], poll.result_columns
    assert_equal({
      'name' => 'common.option',
      'votes' => 'poll_common.votes',
      'score' => 'poll_common.weighted_votes',
      'votes_cast_percent' => 'poll_common.pct_of_vote_weight_cast',
      'voter_percent' => 'poll_common.pct_of_eligible_vote_weight'
    }, poll.result_heading_keys)
  end

  test "weighted multi-point results list points before percentages" do
    poll = create_poll(
      group_id: @group.id, poll_type: 'dot_vote', weighted_voting: true,
      poll_option_names: %w[Alpha Beta], points_per_voter: 8
    )

    assert_equal %w[chart name unweighted_score score score_percent average vote_count], poll.result_columns
    assert_equal({
      'name' => 'common.option',
      'score_percent' => 'poll_common.pct_of_weighted_points',
      'unweighted_score' => 'poll_ranked_choice_form.points',
      'score' => 'poll_common.weighted_points',
      'average' => 'poll_common.weighted_mean',
      'vote_count' => 'membership_card.voters'
    }, poll.result_heading_keys)
    assert_equal 0, poll.results.find { |row| row['id'] == -1 }.fetch('score')
  end

  test "a zero-weight vote appears in plain counts but adds no weighted participation or score" do
    voters = [users(:admin), users(:user)]
    poll = create_poll(
      group_id: @group.id,
      poll_option_names: %w[Agree Disagree],
      weighted_voting: true,
      specified_voters_only: true,
      quorum_pct: 100
    )
    agree = poll.poll_options.find_by!(name: 'Agree')
    disagree = poll.poll_options.find_by!(name: 'Disagree')

    Stance.create!(
      poll: poll, participant: voters.first, weight: 0, cast_at: Time.current,
      stance_choices_attributes: [{poll_option_id: agree.id, score: 1}]
    )
    Stance.create!(
      poll: poll, participant: voters.last, weight: 3, cast_at: Time.current,
      stance_choices_attributes: [{poll_option_id: disagree.id, score: 1}]
    )
    poll.update_counts!

    assert_equal 2, poll.vote_count_eligible
    assert_equal 2, poll.vote_count_cast
    assert_equal 100, poll.participation_pct
    assert_equal 3, poll.quorum_threshold
    assert poll.quorum_reached?
    assert_equal 1, agree.reload.vote_count
    assert_equal 0, agree.total_score
    assert_equal 3, disagree.reload.total_score
    assert_equal 0, poll.results.find { |result| result[:id] == agree.id }[:voter_percent]
    assert_equal 0, poll.results.find { |result| result[:id] == agree.id }[:score_percent]
  end

  test "identified supported polls can enable vote weights" do
    poll = create_poll(weighted_voting: true)

    assert poll.weighted_voting?
  end

  test "switching vote weights after opening resets issued votes" do
    member = users(:user)
    membership = @group.membership_for(member)
    membership.update!(weight: '2.5')
    poll = create_poll(group_id: @group.id)
    stance = poll.stances.latest.find_by!(participant: member)
    option = poll.poll_options.first
    stance.update!(cast_at: Time.current, stance_choices_attributes: [{poll_option_id: option.id, score: 1}])

    PollService.update(poll: poll, params: {weighted_voting: true}, actor: @admin)
    assert_equal BigDecimal('2.5'), stance.reload.weight
    assert stance.cast_at
    assert_equal BigDecimal('2.5'), option.reload.total_score

    stance.update_columns(weight: '3')
    PollService.update(poll: poll, params: {weighted_voting: false}, actor: @admin)
    assert_equal 1, stance.reload.weight
    assert stance.cast_at
    assert_equal 1, option.reload.total_score
  end

  test "vote weights can be enabled before voting opens" do
    poll = create_poll(closing_at: nil, group_id: @group.id)

    assert poll.update(weighted_voting: true)
  end

  test "disabling vote weights before opening clamps existing stances" do
    poll = create_poll(closing_at: nil, group_id: @group.id, weighted_voting: true)
    stance = poll.stances.latest.first
    stance.update!(weight: '2.33')

    assert poll.update!(weighted_voting: false)
    assert_equal 1, stance.reload.weight
  end

  test "enabling vote weights copies current membership defaults and replaces old overrides" do
    member = users(:user)
    membership = @group.membership_for(member)
    membership.update!(weight: '2.33')
    poll = create_poll(closing_at: nil, group_id: @group.id)
    member_stance = poll.stances.latest.find_by!(participant: member)
    guest = create_voter('guest')
    guest_stance = Stance.create!(poll: poll, participant: guest, inviter: @admin)

    poll.update!(weighted_voting: true)
    assert_equal BigDecimal('2.33'), member_stance.reload.weight
    assert_equal 1, guest_stance.reload.weight

    member_stance.update!(weight: '5')
    poll.update!(weighted_voting: false)
    assert_equal 1, member_stance.reload.weight

    membership.update!(weight: '0.5')
    poll.update!(weighted_voting: true)
    assert_equal BigDecimal('0.5'), member_stance.reload.weight
    assert_equal 1, guest_stance.reload.weight
  end

  test "a group poll can enable vote weights" do
    poll = create_poll(closing_at: nil, group_id: @group.id)

    assert poll.update(weighted_voting: true)
    assert poll.reload.weighted_voting?
  end

  test "additive anonymous polls can enable vote weights while STV, meeting, and event polls cannot" do
    %w[proposal poll dot_vote score ranked_choice].each do |poll_type|
      attrs = { poll_type: poll_type, anonymous: true, hide_results: 'until_closed',
                stance_reason_required: 'disabled', notify_on_closing_soon: 'voters_uncast',
                weighted_voting: true, poll_option_names: %w[Alpha Beta Gamma] }
      poll = Poll.new(poll_params(**attrs))
      assert poll.valid?, "#{poll_type} should allow anonymous weighted voting: #{poll.errors.full_messages}"
    end

    stv_poll = Poll.new(poll_params(poll_type: 'stv', stv_seats: 1, weighted_voting: true))
    refute stv_poll.valid?
    assert stv_poll.errors.added?(:weighted_voting, :invalid)

    time_poll = Poll.new(poll_params(poll_type: 'meeting', weighted_voting: true))
    refute time_poll.valid?
    assert time_poll.errors.added?(:weighted_voting, :invalid)
  end

  test "STV polls need between one seat and one fewer than the candidates" do
    stv_params = poll_params(poll_type: 'stv', poll_option_names: %w[Alice Bob Carol])

    assert Poll.new(stv_params.merge(stv_seats: 1)).valid?
    assert Poll.new(stv_params.merge(stv_seats: 2)).valid?

    [0, -1].each do |seats|
      poll = Poll.new(stv_params.merge(stv_seats: seats))
      refute poll.valid?, "#{seats} seats should be invalid"
      assert poll.errors.added?(:stv_seats, :greater_than_or_equal_to, count: 1)
    end

    poll = Poll.new(stv_params.merge(stv_seats: 3))
    refute poll.valid?
    assert poll.errors.added?(:stv_seats, :less_than, count: 3)
  end

  test "STV polls only accept supported counting methods and quotas" do
    stv_params = poll_params(poll_type: 'stv', poll_option_names: %w[Alice Bob Carol])

    %w[scottish meek].each { |method| assert Poll.new(stv_params.merge(stv_method: method)).valid? }
    %w[droop hare].each { |quota| assert Poll.new(stv_params.merge(stv_quota: quota)).valid? }

    poll = Poll.new(stv_params.merge(stv_method: 'irish', stv_quota: 'imperiali'))
    refute poll.valid?
    assert poll.errors.added?(:stv_method, :inclusion)
    assert poll.errors.added?(:stv_quota, :inclusion)
  end

  test "STV polls revalidate seats when candidates are removed" do
    poll = create_poll(poll_type: 'stv', stv_seats: 2, poll_option_names: %w[Alice Bob Carol])
    assert poll.persisted?

    poll.poll_options.last.mark_for_destruction
    refute poll.valid?
    assert poll.errors.added?(:stv_seats, :less_than, count: 2)
  end

  test "an existing STV poll with invalid settings can still be closed" do
    poll = create_poll(poll_type: 'stv', stv_seats: 1, poll_option_names: %w[Alice Bob])
    poll.update_columns(stv_seats: 2)

    PollService.close(poll: poll, actor: @admin)

    assert poll.reload.closed_at
  end

  test "an opened anonymous poll rejects changing vote weights while an unopened one can" do
    opened_poll = create_poll(anonymous: true)
    refute opened_poll.reload.update(weighted_voting: true)
    assert opened_poll.errors.added?(:weighted_voting, :invalid)
    refute opened_poll.reload.weighted_voting?

    unopened_poll = create_poll(anonymous: true, closing_at: nil, group_id: @group.id)
    @group.membership_for(@admin).update!(weight: 3.5)
    assert unopened_poll.update(weighted_voting: true)
    assert unopened_poll.reload.weighted_voting?
    assert_equal BigDecimal('3.5'), unopened_poll.anonymous_poll_voters.find_by!(voter: @admin).weight

    assert unopened_poll.update(weighted_voting: false)
    assert_equal BigDecimal('1'), unopened_poll.anonymous_poll_voters.find_by!(voter: @admin).weight
  end

  test "direct polls can enable vote weights" do
    poll = Poll.new(poll_params(topic: topics(:direct_topic), author: @admin, weighted_voting: true))

    assert poll.valid?
  end

  test "enabling weights in a draft direct poll sets every voter to one" do
    poll = Poll.create!(poll_params(topic: topics(:direct_topic), author: @admin, closing_at: nil))
    stance = Stance.create!(poll: poll, participant: @admin, inviter: @admin)

    poll.update!(weighted_voting: true)

    assert_equal 1, stance.reload.weight
  end

  test "disallows closing dates in the past" do
    poll = Poll.new(
      poll_type: "poll",
      title: "Test poll",
      author: @admin,
      poll_option_names: ["agree"],
      closing_at: 1.day.ago
    )
    refute poll.valid?
  end

  test "allows past closing dates if it is closed" do
    poll = Poll.new(
      poll_type: "poll",
      title: "Test poll",
      author: @admin,
      poll_option_names: ["agree"],
      closed_at: 1.day.ago,
      closing_at: 1.day.ago
    )
    assert poll.valid?
  end

  test "until vote results are available to clients but hidden from server rendering before voting" do
    poll = create_poll(hide_results: "until_vote")

    assert poll.results_available?
    refute poll.results_visible?(voted: false)
    assert poll.results_visible?(voted: true)
    poll.update!(closed_at: Time.current)
    assert poll.results_visible?(voted: false)
  end

  test "until closed results remain hidden from the backend until close" do
    poll = create_poll(hide_results: "until_closed")

    refute poll.results_available?
    refute poll.results_visible?(voted: false)
    refute poll.results_visible?(voted: true)
    poll.update!(closed_at: Time.current)
    assert poll.results_available?
    assert poll.results_visible?(voted: false)
  end

  test "scheduled anonymous polls must keep results hidden until closing" do
    poll = create_poll(anonymous: true, opening_at: 3.days.from_now, hide_results: 'until_closed')
    poll.hide_results = 'off'
    assert_not poll.valid?
    assert poll.errors.added?(:hide_results, :invalid)
    assert_equal 'until_closed', poll.reload.hide_results
  end

  test "clearing the opening timestamp cannot unlock result visibility" do
    poll = create_poll(hide_results: 'until_closed')
    assert poll.opened?
    poll.assign_attributes(opened_at: nil, hide_results: 'off')
    assert_not poll.valid?
    assert poll.errors.added?(:hide_results, :cannot_show_results_early)
  end

  test "assigns poll options" do
    option_poll = create_poll(poll_option_names: ['A', 'C', 'B'])
    assert_equal ['A', 'C', 'B'], option_poll.poll_options.map(&:name)
  end

  test "orders by priority when non-meeting poll" do
    poll = create_poll
    poll.update(poll_option_names: ['Orange', 'Apple'])
    assert_equal 'Orange', poll.poll_options.first.name
    assert_equal 'Apple', poll.poll_options.second.name
    assert_equal ['Orange', 'Apple'], poll.poll_option_names
  end

  test "orders by name when meeting poll" do
    meeting = create_meeting
    meeting.update(poll_option_names: ['01-01-2018', '01-01-2017', '01-01-2016'])
    assert_equal '01-01-2016', meeting.poll_options.first.name
    assert_equal '01-01-2017', meeting.poll_options.second.name
    assert_equal '01-01-2018', meeting.poll_options.third.name
    assert_equal ['01-01-2016', '01-01-2017', '01-01-2018'], meeting.reload.poll_option_names
  end

  test "members includes guests" do
    poll = create_poll(group_id: @group.id)
    hex = SecureRandom.hex(4)
    guest = User.create!(name: "Guest", email: "guest_#{hex}@example.com", username: "guest#{hex}")
    assert_difference -> { poll.members.count }, 1 do
      poll.stances.create!(participant_id: guest.id, inviter: @admin)
      poll.add_guest!(guest, @admin)
    end
  end

  test "members includes members of the formal group" do
    poll = create_poll(group_id: @group.id)
    hex = SecureRandom.hex(4)
    new_member = User.create!(name: "New Member", email: "newmember#{hex}@example.com", username: "newmember#{hex}")
    assert_difference -> { poll.members.count }, 1 do
      @group.add_member!(new_member)
    end
  end

  test "increments voters" do
    poll = create_poll(group_id: @group.id, specified_voters_only: true)
    voter = users(:alien)
    assert_difference -> { poll.voters.count }, 1 do
      Stance.create!(poll: poll, participant: voter)
    end
  end

  test "does not increment voters_cast without a choice" do
    poll = create_poll(group_id: @group.id, specified_voters_only: true)
    voter = users(:alien)
    assert_no_difference -> { poll.voters_cast.count } do
      Stance.create!(poll: poll, participant: voter)
    end
  end

  test "increments voters_uncast without a choice" do
    poll = create_poll(group_id: @group.id, specified_voters_only: true)
    voter = users(:alien)
    assert_difference -> { poll.voters_uncast.count }, 1 do
      Stance.create!(poll: poll, participant: voter)
    end
  end

  test "cast vote increments voters" do
    poll = create_poll(group_id: @group.id, specified_voters_only: true)
    voter = users(:alien)
    assert_difference -> { poll.voters.count }, 1 do
      Stance.create!(poll: poll, choice: poll.poll_option_names.first, participant: voter)
    end
  end

  test "cast vote increments voters_cast" do
    poll = create_poll(group_id: @group.id, specified_voters_only: true)
    voter = users(:alien)
    assert_difference -> { poll.voters_cast.count }, 1 do
      Stance.create!(poll: poll, choice: poll.poll_option_names.first, participant: voter)
    end
  end

  test "cast vote does not increment uncast votes" do
    poll = create_poll(group_id: @group.id, specified_voters_only: true)
    voter = users(:alien)
    assert_no_difference -> { poll.voters_uncast.count } do
      Stance.create!(poll: poll, choice: poll.poll_option_names.first, participant: voter)
    end
  end

  test "defaults to the authors time zone" do
    hex = SecureRandom.hex(4)
    author = User.create!(name: "Seoul User", email: "seoul#{hex}@example.com", username: "seoul#{hex}", time_zone: "Asia/Seoul")
    @group.add_member!(author)
    poll = PollService.create(params: poll_params(group_id: @group.id), actor: author)
    assert_equal "Asia/Seoul", poll.time_zone
  end
end
