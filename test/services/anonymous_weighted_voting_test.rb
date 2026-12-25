require "test_helper"
require "csv"

class AnonymousWeightedVotingTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @admin = users(:admin)
    @voter_a = users(:user)
    @voter_b = users(:member_normal)
    @voter_c = User.create!(
      name: "Zero Weight Voter",
      email: "zero-weight-#{SecureRandom.hex(4)}@example.com",
      username: "zeroweight#{SecureRandom.hex(4)}",
      email_verified: true
    )
    @revoked_voter = User.create!(
      name: "Revoked Heavy Voter",
      email: "revoked-heavy-#{SecureRandom.hex(4)}@example.com",
      username: "revokedheavy#{SecureRandom.hex(4)}",
      email_verified: true
    )
    @group.add_member!(@voter_c)
    @group.add_member!(@revoked_voter)
    @group.membership_for(@admin).update!(weight: BigDecimal("10.000"))
    @group.membership_for(@voter_a).update!(weight: BigDecimal("2.375"))
    @group.membership_for(@voter_b).update!(weight: BigDecimal("0.625"))
    @group.membership_for(@voter_c).update!(weight: BigDecimal("0"))
    @group.membership_for(@revoked_voter).update!(weight: BigDecimal("50.000"))
  end

  test "weighted anonymous proposals accumulate tallies without persisting individual ballots" do
    poll = create_anonymous_weighted_poll(poll_type: "proposal", poll_option_names: %w[agree disagree])
    agree, disagree = poll.poll_options.order(:priority).to_a

    assert_no_difference [ "AnonymousBallot.count", "AnonymousBallotChoice.count" ] do
      cast_ballot(poll, @voter_a, [ { poll_option_id: agree.id, score: 1 } ])
      cast_ballot(poll, @voter_b, [ { poll_option_id: disagree.id, score: 1 } ])
      cast_ballot(poll, @voter_c, [ { poll_option_id: agree.id, score: 1 } ])
    end

    # Direct persistence of an AnonymousBallot row is blocked on weighted polls.
    direct_ballot = poll.anonymous_ballots.build(
      anonymous_ballot_choices_attributes: [ { poll_option_id: agree.id, score: 1 } ]
    )
    assert_not direct_ballot.save
    assert_equal 0, AnonymousBallot.where(poll_id: poll.id).count

    # Repeated update_counts! calls are idempotent and preserve tallies.
    poll.update_counts!
    poll.reload

    assert_equal BigDecimal("2.375"), agree.reload.total_score
    assert_equal BigDecimal("2.375"), agree.vote_weight
    assert_equal 0, agree.vote_count
    assert_equal 0, agree.unweighted_score
    assert_equal BigDecimal("0.625"), disagree.reload.total_score
    assert_equal BigDecimal("0.625"), disagree.vote_weight
    assert_equal 0, disagree.vote_count
    assert_equal 0, disagree.unweighted_score

    PollService.close(poll: poll, actor: @admin)
    poll.reload

    assert_equal %w[chart name score voter_percent votes_cast_percent], poll.result_columns
    results = poll.results
    agree_row = results.find { |row| row[:id] == agree.id }
    disagree_row = results.find { |row| row[:id] == disagree.id }
    assert_equal 2.375, agree_row[:score]
    assert_nil agree_row[:vote_count]
    assert_nil agree_row[:unweighted_score]
    assert_empty agree_row[:voter_ids]
    assert_equal 0.625, disagree_row[:score]
    assert_nil disagree_row[:vote_count]
    assert_nil disagree_row[:unweighted_score]
    assert_not poll.voters_unmasked.exists?(@revoked_voter.id)
    assert_equal BigDecimal("10.000") + BigDecimal("2.375") + BigDecimal("0.625") + (@group.members.where.not(id: [@admin.id, @voter_a.id, @voter_b.id, @voter_c.id, @revoked_voter.id]).count * BigDecimal("1")), poll.vote_weight_eligible
  end

  test "score, dot_vote, ranked_choice, and poll types support anonymous weighted voting" do
    # Score poll: includes zero-score choices in vote_weight for weighted mean.
    score_poll = create_anonymous_weighted_poll(
      poll_type: "score",
      poll_option_names: %w[Alpha Beta],
      score_min: 0,
      score_max: 5
    )
    alpha, beta = score_poll.poll_options.order(:priority).to_a
    cast_ballot(score_poll, @voter_a, [ { poll_option_id: alpha.id, score: 4 }, { poll_option_id: beta.id, score: 0 } ])
    cast_ballot(score_poll, @voter_b, [ { poll_option_id: alpha.id, score: 2 }, { poll_option_id: beta.id, score: 5 } ])
    PollService.close(poll: score_poll, actor: @admin)
    score_poll.reload
    assert_empty score_poll.anonymous_ballots
    assert_equal %w[chart name score average], score_poll.result_columns
    # Alpha: (4*2.375 + 2*0.625) = 10.75, vote_weight = 3.0 -> average = 3.58
    # Beta: (0*2.375 + 5*0.625) = 3.125, vote_weight = 3.0 -> average = 1.04
    alpha_row = score_poll.results.find { |row| row[:id] == alpha.id }
    beta_row = score_poll.results.find { |row| row[:id] == beta.id }
    assert_equal 10.75, alpha_row[:score]
    assert_equal 3.58, alpha_row[:average]
    assert_nil alpha_row[:voter_percent]
    assert_equal 3.125, beta_row[:score]
    assert_equal 1.04, beta_row[:average]
    assert_nil beta_row[:voter_percent]

    # Dot vote poll: omits average and voter_percent to avoid per-option weight pairing
    dot_poll = create_anonymous_weighted_poll(
      poll_type: "dot_vote",
      poll_option_names: %w[North South],
      points_per_voter: 5
    )
    north, south = dot_poll.poll_options.order(:priority).to_a
    cast_ballot(dot_poll, @voter_a, [ { poll_option_id: north.id, score: 3 }, { poll_option_id: south.id, score: 2 } ])
    cast_ballot(dot_poll, @voter_b, [ { poll_option_id: north.id, score: 5 } ])
    PollService.close(poll: dot_poll, actor: @admin)
    assert_empty dot_poll.anonymous_ballots
    assert_equal %w[chart name score score_percent], dot_poll.result_columns
    north_row = dot_poll.results.find { |row| row[:id] == north.id }
    south_row = dot_poll.results.find { |row| row[:id] == south.id }
    assert_equal 10.25, north_row[:score]
    assert_equal BigDecimal("0"), north.reload.vote_weight
    assert_nil north_row[:average]
    assert_nil north_row[:voter_percent]
    assert_equal 4.75, south_row[:score]
    assert_equal BigDecimal("0"), south.reload.vote_weight
    assert_nil south_row[:average]
    assert_nil south_row[:voter_percent]

    # Ranked choice poll: omits average and voter_percent to avoid per-option weight pairing
    ranked_poll = create_anonymous_weighted_poll(
      poll_type: "ranked_choice",
      poll_option_names: %w[Red Green Blue],
      choice_count_min: 2
    )
    red, green, _blue = ranked_poll.poll_options.order(:priority).to_a
    cast_ballot(ranked_poll, @voter_a, [ { poll_option_id: red.id, score: 2 }, { poll_option_id: green.id, score: 1 } ])
    cast_ballot(ranked_poll, @voter_b, [ { poll_option_id: green.id, score: 2 }, { poll_option_id: red.id, score: 1 } ])
    PollService.close(poll: ranked_poll, actor: @admin)
    assert_empty ranked_poll.anonymous_ballots
    assert_equal %w[chart name rank score score_percent], ranked_poll.result_columns
    red_row = ranked_poll.results.find { |row| row[:id] == red.id }
    green_row = ranked_poll.results.find { |row| row[:id] == green.id }
    assert_equal 5.375, red_row[:score]
    assert_equal BigDecimal("0"), red.reload.vote_weight
    assert_nil red_row[:average]
    assert_nil red_row[:voter_percent]
    assert_equal 3.625, green_row[:score]
    assert_equal BigDecimal("0"), green.reload.vote_weight
    assert_nil green_row[:average]
    assert_nil green_row[:voter_percent]

    # Choose poll with none_of_the_above
    choose_poll = create_anonymous_weighted_poll(
      poll_type: "poll",
      poll_option_names: %w[OptionA OptionB],
      show_none_of_the_above: true
    )
    option_a = choose_poll.poll_options.order(:priority).first
    cast_ballot(choose_poll, @voter_a, [ { poll_option_id: option_a.id, score: 1 } ])
    cast_ballot(choose_poll, @voter_b, [], none_of_the_above: true)
    PollService.close(poll: choose_poll, actor: @admin)
    choose_poll.reload
    assert_empty choose_poll.anonymous_ballots
    assert_equal 0, choose_poll.vote_count_none_of_the_above
    assert_equal BigDecimal("0.625"), choose_poll.vote_weight_none_of_the_above
    nota_row = choose_poll.results.find { |row| row[:id] == 0 }
    assert_equal 0.625, nota_row[:score]
    assert_nil nota_row[:vote_count]
    assert_nil nota_row[:unweighted_score]
  end

  test "invalid ballots and duplicate votes do not alter tallies or consume the voter" do
    poll = create_anonymous_weighted_poll(
      poll_type: "dot_vote",
      poll_option_names: %w[Alpha Beta],
      points_per_voter: 4
    )
    alpha, beta = poll.poll_options.order(:priority).to_a

    assert_raises(ActiveRecord::RecordInvalid) do
      cast_ballot(poll, @voter_a, [ { poll_option_id: alpha.id, score: 3 }, { poll_option_id: beta.id, score: 3 } ])
    end
    assert_empty poll.anonymous_option_tallies
    assert_not poll.anonymous_poll_voters.find_by!(voter: @voter_a).ballot_submitted?

    cast_ballot(poll, @voter_a, [ { poll_option_id: alpha.id, score: 4 } ])
    assert_equal BigDecimal("9.5"), alpha.reload.total_score

    assert_raises(CanCan::AccessDenied) do
      cast_ballot(poll, @voter_a, [ { poll_option_id: beta.id, score: 4 } ])
    end
    assert_equal BigDecimal("0"), beta.reload.total_score
  end

  test "open anonymous weighted polls hide participation, quorum status, and results across serializers, mailers, and chatbots" do
    @group.membership_for(@admin).update!(weight: BigDecimal("100.000"))
    poll = create_anonymous_weighted_poll(
      poll_type: "proposal",
      poll_option_names: %w[agree disagree],
      quorum_pct: 50
    )
    agree = poll.poll_options.order(:priority).first
    agree.update!(test_operator: "gte", test_against: "score_percent", test_percent: 50)

    # Admin has weight 100, crossing the 50% weighted quorum with a single vote.
    cast_ballot(poll, @admin, [ { poll_option_id: agree.id, score: 1 } ])
    poll.reload

    # Even though weighted quorum is crossed by 1 person, participation status
    # stays hidden because fewer than 3 distinct voters have voted.
    assert poll.quorum_reached?
    assert_not poll.participation_status_visible?

    serialized = PollSerializer.new(poll, scope: { current_user: @voter_a, current_user_id: @voter_a.id }).as_json.fetch(:poll)
    %i[results scores_by_option total_score participation_pct vote_count_cast vote_count_uncast vote_weight_cast vote_weight_uncast vote_weight_none_of_the_above quorum_reached quorum_shortfall].each do |key|
      assert_not serialized.key?(key), "open anonymous weighted poll leaked #{key}"
    end

    assert_not @admin.can?(:export, poll)
    assert_not @admin.can?(:view_anonymous_voters, poll)
    assert_raises(CanCan::AccessDenied) do
      StanceService.reset_weights(poll: poll, actor: @admin, mode: "value", weight: "1")
    end

    # Mailer and chatbot fragments must not leak live participation weight or pass/fail checkmarks while open.
    uncast_email = ApplicationController.renderer.render(Views::NotificationMailer::Poll::Uncast.new(poll: poll), layout: false)
    uncast_matrix = ApplicationController.renderer.render(Views::Chatbot::Matrix::Uncast.new(poll: poll), layout: false)
    rules_email = ApplicationController.renderer.render(Views::NotificationMailer::Poll::Rules.new(poll: poll), layout: false)
    markdown_poll = ApplicationController.renderer.render(
      Views::Chatbot::Markdown::Poll.new(topic_item: poll.created_topic_item, poll: poll, recipient: @voter_a),
      layout: false
    )

    assert_empty uncast_email.strip
    assert_empty uncast_matrix.strip
    assert_not_includes rules_email, "✓"
    assert_not_includes rules_email, "✗"
    assert_not_includes markdown_poll, "✓"
    assert_not_includes markdown_poll, "✗"
    assert_not_includes markdown_poll, "of vote weight)"
  end

  test "closed anonymous weighted polls omit unweighted per-option counts across exports and renderers, and support record cache" do
    poll = create_anonymous_weighted_poll(
      poll_type: "score",
      poll_option_names: %w[Alpha Beta],
      score_min: 0,
      score_max: 5,
      quorum_pct: 50,
      specified_voters_only: true,
      recipient_user_ids: [ @admin.id, @voter_a.id, @voter_b.id, @voter_c.id ]
    )
    alpha, beta = poll.poll_options.order(:priority).to_a
    cast_ballot(poll, @voter_a, [ { poll_option_id: alpha.id, score: 4 }, { poll_option_id: beta.id, score: 1 } ])
    cast_ballot(poll, @voter_b, [ { poll_option_id: alpha.id, score: 2 }, { poll_option_id: beta.id, score: 5 } ])
    cast_ballot(poll, @admin, [ { poll_option_id: alpha.id, score: 3 }, { poll_option_id: beta.id, score: 2 } ])
    PollService.close(poll: poll, actor: @admin)
    poll.reload

    assert poll.participation_status_visible?

    # RecordCache matches uncached PollSerializer exactly.
    cache = RecordCache.for_collection([ poll ], @admin.id)
    cached_json = PollSerializer.new(poll, scope: { cache: cache, current_user: @admin, current_user_id: @admin.id }).as_json.fetch(:poll)
    uncached_json = PollSerializer.new(poll, scope: { current_user: @admin, current_user_id: @admin.id }).as_json.fetch(:poll)
    assert_equal uncached_json.slice(:participation_pct, :vote_weight_eligible, :vote_weight_cast, :vote_weight_uncast, :quorum_reached, :quorum_threshold, :quorum_shortfall, :results),
                 cached_json.slice(:participation_pct, :vote_weight_eligible, :vote_weight_cast, :vote_weight_uncast, :quorum_reached, :quorum_threshold, :quorum_shortfall, :results)
    assert_equal 13, cached_json[:vote_weight_eligible]
    assert_equal 13, cached_json[:vote_weight_cast]
    assert_equal 0, cached_json[:vote_weight_uncast]

    # CSV export omits per-option vote_count and unweighted_score, includes weighted totals and Voters roll.
    csv = CSV.parse(PollExporter.new(poll, actor: @admin).to_csv)
    poll_headers = csv[csv.index([ "poll" ]) + 1]
    poll_values = csv[csv.index([ "poll" ]) + 2]
    assert_equal "13", poll_values[poll_headers.index("vote_weight_eligible")]
    assert_equal "13", poll_values[poll_headers.index("vote_weight_cast")]
    assert_equal "0", poll_values[poll_headers.index("vote_weight_uncast")]
    option_headers = csv[csv.index([ "poll_options" ]) + 1]
    alpha_csv = csv[(csv.index([ "poll_options" ]) + 2)...csv.index([ "voters" ])].find { |row| row[2] == "Alpha" }
    assert_nil alpha_csv[option_headers.index("vote_count")]
    assert_nil alpha_csv[option_headers.index("unweighted_score")]
    assert_equal "40.75", alpha_csv[option_headers.index("score")]
    voter_headers = csv[csv.index([ "voters" ]) + 1]
    voter_rows = csv[(csv.index([ "voters" ]) + 2)..]
    assert_equal 4, voter_rows.size
    assert_includes voter_headers, "vote_cast"
    assert_includes voter_headers, "vote_weight"

    # Markdown results mark voted options as Anonymous, not No voters, and omit unweighted columns.
    markdown = PollMarkdownResultsService.render(poll: poll, user: @admin)
    assert_includes markdown, "Weighted points"
    assert_not_includes markdown, "| Points |"
    assert_includes markdown, "| Alpha | 40.75 | 3.1 | Anonymous |"

    # Mailer and chatbot renderers succeed without unweighted columns.
    [
      Views::NotificationMailer::Poll::Results::Simple.new(poll: poll, recipient: @admin),
      Views::Chatbot::Matrix::Simple.new(poll: poll, recipient: @admin),
      Views::Chatbot::Markdown::Poll.new(topic_item: poll.created_topic_item, poll: poll, recipient: @admin),
      Views::Chatbot::Slack::Poll.new(topic_item: poll.created_topic_item, poll: poll, recipient: @admin),
      Views::Polls::Export.new(poll: poll, exporter: PollExporter.new(poll), recipient: @admin)
    ].each do |component|
      output = ApplicationController.renderer.render(component, layout: false)
      assert_includes output, "Weighted points"
      assert_includes output, "40.75"
    end
  end

  test "option edits and voter weight changes are frozen after voting opens or a weighted vote is tallied" do
    poll = create_anonymous_weighted_poll(poll_type: "proposal", poll_option_names: %w[agree disagree])
    agree = poll.poll_options.order(:priority).first

    voter_record = poll.anonymous_poll_voters.find_by!(voter: @voter_a)
    refute voter_record.update(weight: BigDecimal("99"))
    assert voter_record.errors.added?(:weight, :invalid)

    cast_ballot(poll, @voter_a, [ { poll_option_id: agree.id, score: 1 } ])
    refute agree.reload.update(name: "Renamed")
    assert agree.errors.added?(:base, :anonymous_ballot_configuration_frozen)

    refute poll.reload.update(weighted_voting: false)
    assert poll.errors.added?(:weighted_voting, :invalid)
  end

  test "group export skips open anonymous weighted polls, round-trips closed tallies, and purge deletes tallies cleanly" do
    export_group = Group.create!(name: "Weighted Export #{SecureRandom.hex(4)}", is_visible_to_public: false)
    export_group.add_admin!(@admin)
    export_group.add_member!(@voter_a)
    export_group.membership_for(@admin).update!(weight: BigDecimal("4.5"))
    export_group.membership_for(@voter_a).update!(weight: BigDecimal("1.5"))

    export_group.add_member!(@revoked_voter)
    export_group.membership_for(@revoked_voter).update!(weight: BigDecimal("50.000"))

    open_poll = create_anonymous_weighted_poll(group_id: export_group.id, title: "Open weighted", poll_type: "proposal", poll_option_names: %w[agree disagree])
    cast_ballot(open_poll, @voter_a, [ { poll_option_id: open_poll.poll_options.first.id, score: 1 } ])

    closed_poll = create_anonymous_weighted_poll(group_id: export_group.id, title: "Closed weighted", poll_type: "poll", poll_option_names: %w[Yes No], show_none_of_the_above: true)
    yes_option = closed_poll.poll_options.order(:priority).first
    cast_ballot(closed_poll, @admin, [ { poll_option_id: yes_option.id, score: 1 } ])
    cast_ballot(closed_poll, @voter_a, [], none_of_the_above: true)
    PollService.close(poll: closed_poll, actor: @admin)

    filename = GroupExportService.export(export_group.all_groups, export_group.name)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }

    exported_poll_titles = archive.select { |item| item["table"] == "polls" }.map { |item| item.dig("record", "title") }
    assert_equal [ "Closed weighted" ], exported_poll_titles
    exported_tallies = archive.select { |item| item["table"] == "anonymous_option_tallies" }
    assert_equal 1, exported_tallies.size
    assert_equal closed_poll.id, exported_tallies.first.dig("record", "poll_id")

    # Purge deletes anonymous_option_tallies so group destruction succeeds.
    PurgeService.delete_anonymous_ballots_for_topics!(export_group.topics.pluck(:id))
    assert_equal 0, AnonymousOptionTally.where(poll_id: [ open_poll.id, closed_poll.id ]).count
    export_group.destroy!

    # Re-importing restores the closed anonymous weighted poll and exact results, keeping revoked voters excluded.
    GroupExportService.import(filename)
    imported = Poll.where.not(id: closed_poll.id).find_by!(title: "Closed weighted")
    assert imported.anonymous_weighted?
    assert_equal BigDecimal("4.5"), imported.poll_options.find_by!(name: "Yes").total_score
    assert_equal BigDecimal("1.5"), imported.vote_weight_none_of_the_above
    assert_equal BigDecimal("6.0"), imported.vote_weight_eligible
    assert_equal 1, imported.anonymous_poll_voters.revoked.count
    assert_equal @admin.id, imported.anonymous_poll_voters.revoked.first.revoker_id
  end

  private

  def create_anonymous_weighted_poll(group_id: @group.id, title: "Anonymous weighted poll", poll_type:, poll_option_names:, **extra)
    poll = PollService.create(
      params: {
        title: title,
        poll_type: poll_type,
        group_id: group_id,
        anonymous: true,
        weighted_voting: true,
        poll_option_names: poll_option_names,
        closing_at: 3.days.from_now,
        notify_on_open: false,
        **extra
      },
      actor: @admin
    )
    if (revoked = poll.anonymous_poll_voters.active.find_by(voter_id: @revoked_voter.id))
      revoked.update!(revoked_at: Time.current, revoker_id: @admin.id)
      poll.update_counts!
    end
    PollService.open(poll: poll, actor: @admin, params: { notify_recipients: false })
    poll.reload
  end

  def cast_ballot(poll, actor, choices, none_of_the_above: false)
    ballot = poll.anonymous_ballots.build(
      none_of_the_above: none_of_the_above,
      anonymous_ballot_choices_attributes: choices
    )
    AnonymousBallotService.create(anonymous_ballot: ballot, actor: actor)
  end
end
