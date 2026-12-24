require 'test_helper'

class PollQuorumTest < ActiveSupport::TestCase
  setup do
    @poll = PollService.create(params: {
      title: 'Weighted quorum', poll_type: 'proposal', poll_option_names: %w[Agree Disagree],
      weighted_voting: true, quorum_pct: 60,
      specified_voters_only: true, opening_at: Time.current, closing_at: 1.day.from_now, notify_on_open: false
    }, actor: users(:admin))
    @stances = [users(:admin), users(:user), users(:member)].zip(%w[0.125 0.375 0.5]).map do |voter, weight|
      Stance.create!(poll: @poll, participant: voter, weight: weight)
    end
    @poll.update_counts!
  end

  test 'weighted quorum uses issued weights and includes voters who have not voted' do
    assert_equal BigDecimal('0.6'), @poll.quorum_threshold
    refute @poll.quorum_reached?

    cast(@stances[0])
    cast(@stances[1])
    assert_equal 50, @poll.participation_pct
    assert_equal BigDecimal('0.1'), @poll.quorum_shortfall
    refute @poll.quorum_reached?, 'two of three voters hold only half the assigned weight'

    cast(@stances[2])
    assert @poll.quorum_reached?
  end

  test 'weighted quorum accepts the exact fractional threshold without integer rounding' do
    @poll.update!(quorum_pct: 50)
    cast(@stances[2])

    assert_equal 0, @poll.quorum_shortfall
    assert @poll.quorum_reached?, 'one of three voters holds half the assigned weight'

    @stances[2].update!(weight: '0.499')
    refute @poll.quorum_reached?
    assert_equal BigDecimal('0.001'), @poll.quorum_shortfall
  end

  test 'replaced and revoked stances do not count toward the weighted electorate or participation' do
    @poll.update!(quorum_pct: 50)
    cast(@stances[2])
    @stances[0].update_columns(latest: false, weight: 100, cast_at: Time.current)
    @stances[1].update_columns(revoked_at: Time.current, weight: 100)
    @poll.update_counts!

    assert_equal BigDecimal('0.5'), @poll.vote_weight_eligible
    assert_equal BigDecimal('0.5'), @poll.vote_weight_cast
    assert_equal BigDecimal('0.25'), @poll.quorum_threshold
    assert @poll.quorum_reached?
  end

  test 'none of the above participates but zero weight adds no voting power' do
    @poll.update!(show_none_of_the_above: true)
    @stances[2].update!(weight: 0)
    cast(@stances[2])
    refute @poll.quorum_reached?

    @stances[1].update!(cast_at: Time.current, none_of_the_above: true)
    @poll.update_counts!
    assert @poll.quorum_reached?
  end

  test 'a positive weighted quorum cannot be reached with no assigned voting power' do
    @stances.each { |stance| stance.update!(weight: 0) }
    @stances.each { |stance| cast(stance) }
    assert_equal false, @poll.quorum_reached?

    @poll.update!(quorum_pct: 0)
    assert @poll.quorum_reached?
    @poll.update!(quorum_pct: nil)
    assert_equal false, @poll.quorum_reached?
    assert_equal 0, @poll.quorum_shortfall
  end

  test 'unweighted polls count people without rounding participation percentages' do
    @poll.update!(weighted_voting: false, quorum_pct: 66)
    cast(@stances[0])
    refute @poll.quorum_reached?
    cast(@stances[1])

    assert_equal 2, @poll.quorum_threshold
    assert_equal 0, @poll.quorum_shortfall
    assert @poll.quorum_reached?
  end

  test 'turning off weighted voting counts people' do
    @poll.update!(weighted_voting: false)
    assert_equal 2, @poll.quorum_threshold
    refute @poll.quorum_reached?
  end

  test 'weighted vote share requirements use the weights of all eligible voters' do
    option = @poll.poll_options.first
    option.update!(test_operator: 'gte', test_against: 'voter_percent', test_percent: 50)
    cast(@stances[2])

    result = result_for(option)
    assert_equal 50, result[:voter_percent]
    assert_equal 100, result[:score_percent]
    assert result[:test_result], 'one of three voters holds half the assigned weight'
    assert_equal 'poll_option_form.name_gte_eligible_vote_weight', result[:test_requirement_key]

    option.update!(test_operator: 'lte', test_percent: 49)
    refute result_for(option)[:test_result]
    option.update!(test_percent: 50)
    assert_equal true, result_for(option)[:test_result]

    cast(@stances[1], @poll.poll_options.last)
    option.update!(test_operator: 'gte', test_against: 'score_percent', test_percent: 55)
    assert result_for(option)[:test_result], 'weighted support is 57 percent while plain support is 50 percent'
    option.update!(test_operator: 'lte')
    refute result_for(option)[:test_result]

    @poll.update!(weighted_voting: false)
    option.update!(test_operator: 'gte', test_against: 'voter_percent', test_percent: 50)
    result = result_for(option)
    assert_in_delta 100.0 / 3, result[:voter_percent]
    refute result[:test_result]
  end

  test 'weighted percentages include pending votes and none of the above with zero totals handled' do
    @poll.update!(show_none_of_the_above: true)
    @stances[1].update!(cast_at: Time.current, none_of_the_above: true)
    cast(@stances[0])

    assert_equal 37.5, @poll.results.find { |row| row[:id] == 0 }[:voter_percent]
    pending = @poll.results.find { |row| row[:id] == -1 }
    assert_equal 50, pending[:voter_percent]
    assert_equal 0.5, pending[:score]
    assert_nil pending[:score_percent]
    assert_equal 50, @poll.participation_pct

    @stances.each { |stance| stance.update!(weight: 0) }
    @poll.update_counts!
    assert @poll.results.all? { |row| row[:voter_percent] == 0 }
    assert @poll.results.all? { |row| row[:score_percent].nil? || row[:score_percent] == 0 }
    assert_equal 0, @poll.participation_pct
  end

  test 'turnout divides cast weight by a non-unit electorate and switches back to people' do
    @stances.zip(%w[1 2 3]).each { |stance, weight| stance.update!(weight: weight) }
    cast(@stances[0])

    assert_equal 6, @poll.vote_weight_eligible
    assert_equal 1, @poll.vote_weight_cast
    assert_equal 16, @poll.participation_pct
    assert_equal BigDecimal('3.6'), @poll.quorum_threshold
    assert_equal BigDecimal('2.6'), @poll.quorum_shortfall

    cast(@stances[1])
    assert_equal 50, @poll.participation_pct

    @poll.update!(weighted_voting: false)
    assert_equal 66, @poll.participation_pct
    assert_equal 'poll_common_percent_voted.pct_participation', @poll.participation_key
    assert_equal 'poll_common_percent_voted.pct_of_eligible_voters_must_participate', @poll.quorum_requirement_key
  end

  test 'no quorum requires zero additional votes even after votes have been cast' do
    cast(@stances[2])
    @poll.update!(quorum_pct: nil)

    assert_equal 0, @poll.quorum_threshold
    assert_equal 0, @poll.quorum_shortfall
    assert_equal false, @poll.quorum_reached?
  end

  test 'empty electorates have numeric zero turnout and result percentages in both modes' do
    @poll.stances.destroy_all
    @poll.update_counts!

    [true, false].each do |weighted|
      @poll.update!(weighted_voting: weighted, show_none_of_the_above: true)
      assert_equal 0, @poll.participation_pct
      @poll.results.each do |row|
        assert_equal 0, row[:voter_percent]
        assert_equal 0, row[:target_percent]
      end
    end
  end

  test 'weighted vote-share limits include equality and distinguish eligible from cast weight' do
    @stances.zip(%w[2 2 1]).each { |stance, weight| stance.update!(weight: weight) }
    option = @poll.poll_options.first
    cast(@stances[0], option)
    cast(@stances[1], @poll.poll_options.last)
    assert_nil result_for(option)[:test_requirement_key]
    assert_nil result_for(option)[:test_result]

    {'voter_percent' => [40, 'eligible_vote_weight'], 'score_percent' => [50, 'vote_weight_cast']}.each do |basis, (threshold, label)|
      %w[gte lte].each do |operator|
        option.update!(test_operator: operator, test_against: basis, test_percent: threshold)
        result = result_for(option)
        assert_equal true, result[:test_result], "#{operator} includes equality for #{basis}"
        assert_equal "poll_option_form.name_#{operator}_#{label}", result[:test_requirement_key]

        option.update!(test_percent: threshold + (operator == 'gte' ? 1 : -1))
        assert_equal false, result_for(option)[:test_result]
        option.update!(test_percent: threshold + (operator == 'gte' ? -1 : 1))
        assert_equal true, result_for(option)[:test_result]
      end
    end

    @poll.update!(weighted_voting: false)
    option.update!(test_operator: 'gte', test_against: 'voter_percent', test_percent: 40)
    result = result_for(option)
    assert_equal false, result[:test_result]
    assert_equal 'poll_option_form.name_gte_voter_percent', result[:test_requirement_key]
    option.update!(test_against: 'score_percent', test_percent: 50)
    result = result_for(option)
    assert_equal true, result[:test_result]
    assert_equal 'poll_option_form.name_gte_score_percent', result[:test_requirement_key]
    assert_equal 0, @poll.results.find { |row| row[:id] == -1 }[:score]
  end

  test 'remaining and none-of-the-above weight exclude replaced and revoked stances' do
    @poll.update!(show_none_of_the_above: true)
    @stances[0].update!(cast_at: Time.current, none_of_the_above: true)
    cast(@stances[1])
    [{latest: false}, {revoked_at: Time.current}].each do |attributes|
      Stance.create!(poll: @poll, participant: users(:alien), weight: 100,
                     cast_at: Time.current, none_of_the_above: true, **attributes)
      Stance.create!(poll: @poll, participant: users(:subgroup_user), weight: 100, **attributes)
    end
    @poll.update_counts!

    assert_equal 1, @poll.vote_weight_eligible
    assert_equal BigDecimal('0.5'), @poll.vote_weight_cast
    rows = @poll.results.index_by { |row| row[:id] }
    assert_equal 12.5, rows.fetch(0)[:voter_percent]
    assert_equal 50, rows.fetch(-1)[:voter_percent]
    assert_equal 0.5, rows.fetch(-1)[:score]
  end

  test 'anonymous polls retain headcount quorum and participation privacy thresholds' do
    @poll = PollService.create(params: {
      title: 'Anonymous quorum', poll_type: 'proposal', poll_option_names: %w[Agree Disagree],
      anonymous: true, quorum_pct: 60, specified_voters_only: true, show_none_of_the_above: true,
      opening_at: Time.current, closing_at: 1.day.from_now, notify_on_open: false
    }, actor: users(:admin))
    PollService.invite(poll: @poll, actor: users(:admin), params: {
      recipient_user_ids: [users(:admin).id, users(:user).id, users(:member).id], notify_recipients: false
    })

    refute @poll.weighted_voting?
    assert_equal 3, @poll.vote_count_eligible
    assert_empty @poll.stances
    assert_equal 2, @poll.quorum_threshold
    assert_equal 3, @poll.participation_status_votes_required
    option = @poll.poll_options.first
    ballot = @poll.anonymous_ballots.new(anonymous_ballot_choices_attributes: [{poll_option_id: option.id, score: 1}])
    AnonymousBallotService.create(anonymous_ballot: ballot, actor: users(:admin))

    assert_equal 33, @poll.participation_pct
    assert_equal 1, @poll.quorum_shortfall
    assert_equal false, @poll.quorum_reached?
    rows = @poll.results.index_by { |row| row[:id] }
    assert_in_delta 100.0 / 3, rows.fetch(option.id)[:voter_percent]
    assert_in_delta 200.0 / 3, rows.fetch(-1)[:voter_percent]

    AnonymousBallotService.create(anonymous_ballot: @poll.anonymous_ballots.new(none_of_the_above: true), actor: users(:user))
    assert_equal 66, @poll.participation_pct
    assert_equal 0, @poll.quorum_shortfall
    assert_equal true, @poll.quorum_reached?
    assert_in_delta 100.0 / 3, @poll.results.find { |row| row[:id] == 0 }[:voter_percent]
    refute @poll.participation_status_visible?
  end

  test 'more-than quorum requires strictly more than the configured share for unweighted polls' do
    Stance.create!(poll: @poll, participant: users(:alien), weight: 1)
    @poll.update!(weighted_voting: false, quorum_pct: 50, quorum_operator: 'gt')
    @poll.update_counts!

    assert_equal 4, @poll.vote_count_eligible
    assert_equal 3, @poll.quorum_threshold
    assert_equal 'poll_common_percent_voted.more_than_pct_of_eligible_voters_must_participate', @poll.quorum_requirement_key

    cast(@stances[0])
    cast(@stances[1])
    assert_equal 50, @poll.participation_pct
    assert_equal 1, @poll.quorum_shortfall
    refute @poll.quorum_reached?, '50% participation does not satisfy > 50%'

    cast(@stances[2])
    assert_equal 0, @poll.quorum_shortfall
    assert @poll.quorum_reached?

    # Strict > 50% on large electorates differs from >= 51% (101 vs 102 of 200).
    large = Poll.new(vote_count_eligible: 200, vote_count_uncast: 100, quorum_pct: 50, quorum_operator: 'gt')
    assert_equal 101, large.quorum_threshold
    refute large.quorum_reached?
    large.vote_count_uncast = 99
    assert large.quorum_reached?

    # > 0% requires at least one vote; an empty electorate never reaches > quorum.
    assert_equal 1, Poll.new(vote_count_eligible: 10, vote_count_uncast: 10, quorum_pct: 0, quorum_operator: 'gt').quorum_threshold
    refute Poll.new(vote_count_eligible: 10, vote_count_uncast: 10, quorum_pct: 0, quorum_operator: 'gt').quorum_reached?
    assert Poll.new(vote_count_eligible: 10, vote_count_uncast: 9, quorum_pct: 0, quorum_operator: 'gt').quorum_reached?
    refute Poll.new(vote_count_eligible: 0, vote_count_uncast: 0, quorum_pct: 50, quorum_operator: 'gt').quorum_reached?
  end

  test 'more-than weighted quorum requires strictly more than the configured share' do
    @poll.update!(quorum_pct: 50, quorum_operator: 'gt')
    assert_equal BigDecimal('0.501'), @poll.quorum_threshold
    assert_equal 'poll_common_percent_voted.more_than_pct_of_eligible_vote_weight_must_participate', @poll.quorum_requirement_key

    cast(@stances[2])
    assert_equal BigDecimal('0.001'), @poll.quorum_shortfall
    refute @poll.quorum_reached?, 'exactly 50% weight does not satisfy > 50%'

    @stances[2].update!(weight: '0.501')
    assert @poll.quorum_reached?

    # Non-terminating midpoint: 50% of 0.333 is 0.1665, so threshold is 0.167.
    cast(@stances[0])
    @stances[0].update!(weight: '0.166')
    @stances[1].update!(weight: '0.167')
    @stances[2].update!(weight: '0', cast_at: nil)
    @poll.update_counts!
    assert_equal BigDecimal('0.167'), @poll.quorum_threshold
    refute @poll.quorum_reached?
    @stances[0].update!(weight: '0.167')
    @stances[1].update!(weight: '0.166')
    assert @poll.quorum_reached?

    # Zero assigned voting power cannot satisfy > 0%.
    @stances.each { |stance| stance.update!(weight: 0) }
    @poll.update!(quorum_pct: 0, quorum_operator: 'gt')
    refute @poll.quorum_reached?
  end

  test 'more-than quorum applies to anonymous participation thresholds and respects open anonymity' do
    poll = Poll.new(vote_count_eligible: 10, quorum_pct: 50, quorum_operator: 'gt')
    assert_equal 6, poll.quorum_threshold
    assert_equal 6, poll.participation_status_votes_required

    anon = PollService.create(params: {
      title: 'Anonymous strict quorum', poll_type: 'proposal', poll_option_names: %w[Agree Disagree],
      group_id: groups(:group).id,
      anonymous: true, quorum_pct: 50, quorum_operator: 'gt', specified_voters_only: true,
      opening_at: Time.current, closing_at: 1.day.from_now, notify_on_open: false
    }, actor: users(:admin))
    PollService.invite(poll: anon, actor: users(:admin), params: {
      recipient_user_ids: [users(:admin).id, users(:user).id, users(:member).id, users(:member_normal).id],
      notify_recipients: false
    })

    payload = PollSerializer.new(anon.reload, scope: { exclude_types: [] }).as_json.fetch(:poll)
    assert_equal 4, anon.vote_count_eligible
    assert_equal 'gt', payload[:quorum_operator]
    assert_equal 3, payload[:quorum_threshold]
    assert_not payload.key?(:quorum_reached)
    assert_not payload.key?(:quorum_shortfall)
  end

  test 'poll and poll template validate quorum_operator and reset it when quorum is cleared' do
    [
      @poll,
      PollTemplate.new(
        group: groups(:group), author: users(:admin), poll_type: 'proposal',
        process_name: 'Strict quorum', process_subtitle: 'More than half', default_duration_in_days: 7
      )
    ].each do |record|
      record.assign_attributes(quorum_pct: 100, quorum_operator: 'gt')
      refute record.valid?, "#{record.class.name} must reject > 100%"
      assert_includes record.errors.attribute_names, :quorum_pct

      record.assign_attributes(quorum_pct: 99, quorum_operator: 'gt')
      assert record.valid?, "#{record.class.name} must allow > 99%"

      record.assign_attributes(quorum_pct: nil, quorum_operator: 'invalid')
      refute record.valid?, "#{record.class.name} must reject unsupported operators even without quorum_pct"
      assert_includes record.errors.attribute_names, :quorum_operator

      record.assign_attributes(quorum_pct: 50, quorum_operator: 'gt')
      record.save!
      assert_equal 'gt', record.quorum_operator

      record.update!(quorum_pct: nil)
      assert_equal 'gte', record.quorum_operator
    end

    template = PollTemplate.create!(
      group: groups(:group), author: users(:admin), poll_type: 'proposal',
      process_name: 'Strict template', process_subtitle: 'More than half', default_duration_in_days: 7,
      quorum_pct: 50, quorum_operator: 'gt'
    )
    exported = TemplateFileService.export(template: template).dig('loomio_template', 'template')
    assert_equal 'gt', exported['quorum_operator']
  end

  test 'gt and lt vote share operators compare exact shares for unweighted and weighted polls' do
    @stances.zip(%w[2 2 1]).each { |stance, weight| stance.update!(weight: weight) }
    agree = @poll.poll_options.first
    disagree = @poll.poll_options.last
    cast(@stances[0], agree)
    cast(@stances[1], disagree)

    # Weighted 2 vs 2 (50% of cast weight, 40% of eligible weight).
    agree.update!(test_operator: 'gt', test_against: 'score_percent', test_percent: 50)
    assert_equal false, result_for(agree)[:test_result]
    assert_equal 'poll_option_form.name_gt_vote_weight_cast', result_for(agree)[:test_requirement_key]

    agree.update!(test_operator: 'lt', test_against: 'score_percent', test_percent: 50)
    assert_equal false, result_for(agree)[:test_result]
    assert_equal 'poll_option_form.name_lt_vote_weight_cast', result_for(agree)[:test_requirement_key]

    agree.update!(test_operator: 'gt', test_against: 'voter_percent', test_percent: 40)
    assert_equal false, result_for(agree)[:test_result]
    assert_equal 'poll_option_form.name_gt_eligible_vote_weight', result_for(agree)[:test_requirement_key]

    agree.update!(test_operator: 'lt', test_against: 'voter_percent', test_percent: 41)
    assert_equal true, result_for(agree)[:test_result]
    assert_equal 'poll_option_form.name_lt_eligible_vote_weight', result_for(agree)[:test_requirement_key]

    # Tip the balance by 0.001 so agree is strictly > 50% of cast weight.
    @stances[0].update!(weight: '2.001')
    @poll.update_counts!
    agree.update!(test_operator: 'gt', test_against: 'score_percent', test_percent: 50)
    assert_equal true, result_for(agree)[:test_result]

    # Exact integer ratio: 51 vs 50 is strictly > 50%.
    @poll.update!(weighted_voting: false)
    agree.update_columns(total_score: 51, vote_count: 51)
    disagree.update_columns(total_score: 50, vote_count: 50)
    assert_equal true, result_for(agree)[:test_result]
    assert_equal 'poll_option_form.name_gt_score_percent', result_for(agree)[:test_requirement_key]

    agree.update_columns(total_score: 50, vote_count: 50)
    assert_equal false, result_for(agree)[:test_result]
  end

  test 'excluding an option from votes cast keeps it in quorum and eligible share while omitting it from vote share' do
    Stance.create!(poll: @poll, participant: users(:alien), weight: 1)
    @poll.update!(weighted_voting: false, quorum_pct: 50, quorum_operator: 'gt')
    yes = @poll.poll_options.first
    no = @poll.poll_options.last
    abstain = @poll.poll_options.create!(name: 'Abstain', icon: 'abstain', priority: 2, exclude_from_votes_cast: true)
    yes.update!(test_operator: 'gt', test_against: 'score_percent', test_percent: 50)
    abstain.update!(test_operator: 'lte', test_against: 'voter_percent', test_percent: 50)
    @poll.update_counts!

    # 2 abstentions + 1 yes out of 4 eligible: quorum reached (>50%), yes = 100% of counted votes cast.
    cast(@stances[0], abstain)
    cast(@stances[1], abstain)
    cast(@stances[2], yes)

    assert @poll.quorum_reached?
    yes_row = result_for(yes)
    abstain_row = result_for(abstain)
    assert_equal 100.0, yes_row[:score_percent]
    assert_equal true, yes_row[:test_result]
    assert_equal ['Abstain'], yes_row[:test_excluded_names]
    assert_nil abstain_row[:score_percent]
    assert_equal 50.0, abstain_row[:voter_percent]
    assert_equal true, abstain_row[:test_result]
    assert_equal [], abstain_row[:test_excluded_names]

    # Adding 1 No makes Yes vs No a 1-1 tie (50%), which fails > 50%.
    alien_stance = @poll.stances.latest.find_by!(participant: users(:alien))
    cast(alien_stance, no)
    assert_equal 50.0, result_for(yes)[:score_percent]
    assert_equal false, result_for(yes)[:test_result]

    # All abstentions (0 counted votes cast) fails > 50%.
    yes.update_columns(total_score: 0, vote_count: 0)
    no.update_columns(total_score: 0, vote_count: 0)
    assert_equal 0.0, result_for(yes)[:score_percent]
    assert_equal false, result_for(yes)[:test_result]
  end

  test 'poll options, templates, and majority default validate strict operators and excluded-option rules' do
    option = @poll.poll_options.first
    option.assign_attributes(test_operator: 'gt', test_percent: 100, test_against: 'score_percent')
    refute option.valid?
    assert_includes option.errors.attribute_names, :test_percent

    option.assign_attributes(test_operator: 'gt', test_percent: 99, test_against: 'score_percent')
    assert option.valid?

    option.assign_attributes(test_operator: 'lt', test_percent: 0, test_against: 'score_percent')
    refute option.valid?
    assert_includes option.errors.attribute_names, :test_percent

    option.assign_attributes(test_operator: 'lt', test_percent: 1, test_against: 'score_percent')
    assert option.valid?

    option.assign_attributes(exclude_from_votes_cast: true, test_operator: 'lte', test_percent: 30, test_against: 'score_percent')
    refute option.valid?
    assert_includes option.errors.attribute_names, :test_against

    option.assign_attributes(exclude_from_votes_cast: true, test_operator: 'lte', test_percent: 30, test_against: 'voter_percent')
    assert option.valid?

    template = PollTemplate.new(
      group: groups(:group), author: users(:admin), poll_type: 'proposal',
      process_name: 'Majority with abstain', process_subtitle: 'Exclude abstain', default_duration_in_days: 7,
      poll_options: [
        { 'name' => 'Yes', 'icon' => 'agree', 'test_operator' => 'gt', 'test_percent' => 100, 'test_against' => 'score_percent' }
      ]
    )
    refute template.valid?

    template.poll_options = [
      { 'name' => 'Yes', 'icon' => 'agree', 'test_operator' => 'gt', 'test_percent' => 50, 'test_against' => 'score_percent' },
      { 'name' => 'Abstain', 'icon' => 'abstain', 'exclude_from_votes_cast' => true }
    ]
    assert template.valid?
    template.save!
    exported_options = TemplateFileService.export(template: template).dig('loomio_template', 'template', 'poll_options')
    assert_equal true, exported_options.last['exclude_from_votes_cast']

    majority = PollTemplateService.built_in_templates.find { |t| t.key == 'majority' }
    assert_equal 'gt', majority.poll_options.first['test_operator']
    assert_equal 50, majority.poll_options.first['test_percent']
  end

  private

  def result_for(option)
    @poll.reload.results.find { |row| row[:id] == option.id }
  end

  def cast(stance, option = @poll.poll_options.first)
    stance.update!(cast_at: Time.current, stance_choices_attributes: [{poll_option_id: option.id, score: 1}])
    @poll.update_counts!
  end
end
