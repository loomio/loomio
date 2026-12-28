require 'test_helper'
require 'csv'
require 'zip'

class PollExporterTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @admin = users(:admin)

    @poll = PollService.create(
      params: {
        title: "Board Election",
        poll_type: 'stv',
        group_id: @group.id,
        closing_at: 1.day.from_now,
        stv_seats: 2,
        specified_voters_only: true,
        poll_option_names: %w[Alice Bob Carol]
      },
      actor: @admin)

    @alice = @poll.poll_options.find_by(name: 'Alice')
    @bob   = @poll.poll_options.find_by(name: 'Bob')
    @carol = @poll.poll_options.find_by(name: 'Carol')

    # 3 voters: Alice > Bob > Carol (score = rank placement, 1 = first choice)
    3.times do
      voter = User.create!(name: "V #{SecureRandom.hex(4)}", email: "#{SecureRandom.hex(4)}@test.com")
      @group.add_member!(voter)
      stance = @poll.stances.build(participant: voter, poll: @poll)
      stance.stance_choices.build(poll_option: @alice, score: 1)
      stance.stance_choices.build(poll_option: @bob,   score: 2)
      stance.stance_choices.build(poll_option: @carol,  score: 3)
      stance.cast_at = Time.current
      stance.save!
    end

    # 2 voters: Bob > Carol
    2.times do
      voter = User.create!(name: "V #{SecureRandom.hex(4)}", email: "#{SecureRandom.hex(4)}@test.com")
      @group.add_member!(voter)
      stance = @poll.stances.build(participant: voter, poll: @poll)
      stance.stance_choices.build(poll_option: @bob,   score: 1)
      stance.stance_choices.build(poll_option: @carol,  score: 2)
      stance.cast_at = Time.current
      stance.save!
    end

    @poll.update_counts!
    @exporter = PollExporter.new(@poll)
  end

  test "to_blt produces valid BLT output" do
    blt = @exporter.to_blt
    lines = blt.strip.split("\n")

    # Header: num_candidates num_seats
    assert_equal "3 2", lines[0]

    # Find the terminator before reading ballots so malformed output fails
    # here instead of leaving the test scanning beyond the end of the file.
    i = lines.index("0")
    assert_not_nil i, 'BLT output must terminate its ballots with 0'
    ballot_lines = lines[1...i]

    alice_idx = @poll.poll_options.order(:priority).index(@alice) + 1
    bob_idx   = @poll.poll_options.order(:priority).index(@bob) + 1
    carol_idx = @poll.poll_options.order(:priority).index(@carol) + 1

    assert_includes ballot_lines, "3 #{alice_idx} #{bob_idx} #{carol_idx} 0"
    assert_includes ballot_lines, "2 #{bob_idx} #{carol_idx} 0"
    ballot_rankings = ballot_lines.map { |line| line.split.drop(1).map(&:to_i) }
    assert_equal ballot_rankings.sort, ballot_rankings

    # End-of-ballots marker
    assert_equal "0", lines[i]

    # Candidate names
    assert_equal '"Alice"', lines[i + 1]
    assert_equal '"Bob"',   lines[i + 2]
    assert_equal '"Carol"', lines[i + 3]

    # Election title
    assert_equal '"Board Election"', lines[i + 4]
  end

  test "to_csv includes member title, delegate status, and vote weight for vote rows" do
    poll = PollService.create(params: {
      title: 'Weighted proposal', poll_type: 'proposal', group_id: @group.id,
      poll_option_names: %w[agree disagree], closing_at: 1.day.from_now, weighted_voting: true
    }, actor: @admin)
    stance = poll.stances.latest.first
    membership = @group.membership_for(stance.participant)
    membership.update!(title: 'Board chair', delegate: true)
    stance.update!(weight: 2)

    rows = CSV.parse(PollExporter.new(poll).to_csv)
    votes_index = rows.index(['votes'])
    headers = rows[votes_index + 1]
    vote_rows = rows[(votes_index + 2)..]
    vote_row = vote_rows.find { |row| row[headers.index('voter_id')] == stance.participant_id.to_s }

    assert_equal 'member_title', headers[4]
    assert_equal 'delegate', headers[5]
    assert_equal 'vote_weight', headers[6]
    assert_equal 'Board chair', vote_row[headers.index('member_title')]
    assert_equal 'true', vote_row[headers.index('delegate')]
    assert_equal '2', vote_row[headers.index('vote_weight')]
  end


  test "to_csv does not use member titles or delegate status from another group" do
    stance = @poll.stances.latest.first
    membership = @group.membership_for(stance.participant)
    membership.update!(title: nil, delegate: false)

    other_group = Group.create!(name: 'Other Group', handle: 'poll-export-other-group')
    other_group.add_member!(stance.participant).update!(title: 'Other chair', delegate: true)

    rows = CSV.parse(@exporter.to_csv)
    votes_index = rows.index(['votes'])
    headers = rows[votes_index + 1]
    vote_rows = rows[(votes_index + 2)..]
    vote_row = vote_rows.find { |row| row[headers.index('voter_id')] == stance.participant_id.to_s }

    assert_nil vote_row[headers.index('member_title')]
    assert_equal 'false', vote_row[headers.index('delegate')]
  end

  test "to_csv includes cast_at and none_of_the_above and omits redacted reasons" do
    poll = PollService.create(params: {
      title: 'Option poll', poll_type: 'poll', group_id: @group.id,
      poll_option_names: %w[Alpha Beta], closing_at: 1.day.from_now,
      show_none_of_the_above: true
    }, actor: @admin)
    voter = users(:user)
    @group.add_member!(voter)
    PollService.group_members_added(@group.id)

    cast_stance = poll.stances.latest.find_by!(participant: @admin)
    cast_stance.update!(none_of_the_above: true, cast_at: Time.current, reason: "Hidden text", redacted_at: Time.current)
    uncast_stance = poll.stances.latest.find_by!(participant: voter)
    uncast_stance.update!(cast_at: nil, none_of_the_above: false)

    rows = CSV.parse(PollExporter.new(poll.reload).to_csv)
    votes_index = rows.index(['votes'])
    headers = rows[votes_index + 1]
    vote_rows = rows[(votes_index + 2)..]

    cast_row = vote_rows.find { |row| row[headers.index('voter_id')] == @admin.id.to_s }
    uncast_row = vote_rows.find { |row| row[headers.index('voter_id')] == voter.id.to_s }

    assert_not_nil cast_row[headers.index('cast_at')]
    assert_equal 'true', cast_row[headers.index('none_of_the_above')]
    assert_nil cast_row[headers.index('reason')]
    assert_nil uncast_row[headers.index('cast_at')]
    assert_equal 'false', uncast_row[headers.index('none_of_the_above')]
  end

  test "to_xlsx builds Poll, Options, and Votes worksheets without formula evaluation" do
    stance = @poll.stances.latest.first
    stance.update!(reason: "=HYPERLINK(\"https://evil.example\")")

    xlsx_bytes = PollExporter.new(@poll.reload).to_xlsx
    xml_entries = {}
    Zip::InputStream.open(StringIO.new(xlsx_bytes)) do |io|
      while (entry = io.get_next_entry)
        xml_entries[entry.name] = io.read.force_encoding("UTF-8")
      end
    end

    xml_entries.each do |name, xml|
      doc = Nokogiri::XML(xml, &:strict)
      assert_empty doc.errors, "Invalid XML in #{name}"
    end

    workbook_xml = xml_entries.fetch("xl/workbook.xml")
    %w[Poll Options Votes].each do |sheet_name|
      assert_includes workbook_xml, "name=\"#{sheet_name}\""
    end

    sheet_xmls = xml_entries.select { |name, _| name.start_with?("xl/worksheets/sheet") }.values.join
    assert_includes sheet_xmls, "Board Election"
    assert_includes sheet_xmls, "none_of_the_above"
    assert_includes sheet_xmls, "cast_at"
    assert_not_includes sheet_xmls, "max_score_percent"
    assert_not_includes sheet_xmls, "<f>"
  end

  test "to_csv omits internal chart scaling column max_score_percent from poll_options" do
    rows = CSV.parse(@exporter.to_csv)
    option_headers = rows[rows.index(['poll_options']) + 1]

    assert_includes option_headers, 'score'
    assert_includes option_headers, 'score_percent'
    assert_not_includes option_headers, 'max_score_percent'
  end

  test "blt_file_name includes poll details" do
    name = @exporter.blt_file_name
    assert name.start_with?("poll-#{@poll.id}-#{@poll.key}-")
    assert name.end_with?(".blt")
  end

  test "closed anonymous weighted export includes reconciled totals and role-scoped Voters sheet" do
    @group.update!(is_visible_to_public: true, discussion_privacy_options: 'public_or_private')
    voter_a = users(:user)
    voter_b = users(:member_normal)
    late_voter = users(:member_loud)
    @group.membership_for(@admin).update!(weight: BigDecimal("3.5"))
    @group.membership_for(voter_a).update!(weight: BigDecimal("1.5"))
    @group.membership_for(voter_b).update!(weight: BigDecimal("2.0"))
    @group.membership_for(late_voter).update!(weight: BigDecimal("4.0"))

    poll = nil
    travel_to Time.zone.parse("2026-12-20 10:00:00") do
      poll = PollService.create(params: {
        title: "AGM Resolution", poll_type: "proposal", group_id: @group.id, private: false,
        anonymous: true, weighted_voting: true, specified_voters_only: true,
        recipient_user_ids: [@admin.id, voter_a.id, voter_b.id],
        poll_option_names: %w[agree disagree], closing_at: 5.days.from_now, notify_on_open: false
      }, actor: @admin)
      PollService.open(poll: poll, actor: @admin, params: { notify_recipients: false })
    end

    # Open anonymous poll cannot be exported via results export.
    assert_raises(CanCan::AccessDenied) { PollExporter.new(poll, actor: @admin).to_csv }
    assert_raises(CanCan::AccessDenied) { PollExporter.new(poll, actor: @admin).to_xlsx }

    agree, disagree = poll.poll_options.order(:priority).to_a
    travel_to Time.zone.parse("2026-12-20 11:00:00") do
      PollService.invite(poll: poll, actor: @admin, params: { recipient_user_ids: [late_voter.id] })
      [
        [@admin, agree],
        [voter_a, disagree],
        [voter_b, agree]
      ].each do |voter, opt|
        AnonymousBallotService.create(
          anonymous_ballot: poll.anonymous_ballots.build(anonymous_ballot_choices_attributes: [{ poll_option_id: opt.id, score: 1 }]),
          actor: voter
        )
      end
      PollService.close(poll: poll, actor: @admin)
    end
    poll.reload

    # Group admin gets full reconciliation, emails, weights, vote_cast, and added_after_open.
    admin_csv = CSV.parse(PollExporter.new(poll, actor: @admin).to_csv)
    poll_headers = admin_csv[admin_csv.index(["poll"]) + 1]
    poll_row = admin_csv[admin_csv.index(["poll"]) + 2]
    assert_equal "11", poll_row[poll_headers.index("vote_weight_eligible")]
    assert_equal "7", poll_row[poll_headers.index("vote_weight_cast")]
    assert_equal "4", poll_row[poll_headers.index("vote_weight_uncast")]

    voter_headers = admin_csv[admin_csv.index(["voters"]) + 1]
    voter_rows = admin_csv[(admin_csv.index(["voters"]) + 2)..]
    assert_includes voter_headers, "voter_email"
    assert_includes voter_headers, "vote_cast"
    assert_includes voter_headers, "vote_weight"
    assert_includes voter_headers, "added_after_open"
    cast_weight_sum = voter_rows.select { |r| r[voter_headers.index("vote_cast")] == "true" }
                                .sum { |r| BigDecimal(r[voter_headers.index("vote_weight")]) }
    uncast_weight_sum = voter_rows.select { |r| r[voter_headers.index("vote_cast")] == "false" }
                                  .sum { |r| BigDecimal(r[voter_headers.index("vote_weight")]) }
    assert_equal BigDecimal("7"), cast_weight_sum
    assert_equal BigDecimal("4"), uncast_weight_sum
    late_row = voter_rows.find { |r| r[voter_headers.index("voter_id")] == late_voter.id.to_s }
    assert_equal "true", late_row[voter_headers.index("added_after_open")]

    # Ordinary member gets weights & vote_cast (threshold met) without emails.
    member_csv = CSV.parse(PollExporter.new(poll, actor: voter_a).to_csv)
    member_headers = member_csv[member_csv.index(["voters"]) + 1]
    assert_not_includes member_headers, "voter_email"
    assert_includes member_headers, "vote_weight"
    assert_includes member_headers, "vote_cast"

    # Signed-out visitor on a public poll gets names & vote_cast only (no weights, emails, or details).
    public_csv = CSV.parse(PollExporter.new(poll).to_csv)
    public_headers = public_csv[public_csv.index(["voters"]) + 1]
    assert_equal %w[voter_id voter_name vote_cast], public_headers

    # XLSX uses "Voters" worksheet for anonymous polls.
    xlsx_bytes = PollExporter.new(poll, actor: voter_a).to_xlsx
    workbook_xml = nil
    Zip::InputStream.open(StringIO.new(xlsx_bytes)) do |io|
      while (entry = io.get_next_entry)
        workbook_xml = io.read.force_encoding("UTF-8") if entry.name == "xl/workbook.xml"
      end
    end
    %w[Poll Options Voters].each do |sheet_name|
      assert_includes workbook_xml, "name=\"#{sheet_name}\""
    end
  end

  test "pre-close voter roll export exposes electorate and weights to poll admins without participation status" do
    voter_a = users(:user)
    @group.membership_for(@admin).update!(weight: BigDecimal("5.25"))
    @group.membership_for(voter_a).update!(weight: BigDecimal("2.75"))

    poll = PollService.create(params: {
      title: "Draft AGM Poll", poll_type: "proposal", group_id: @group.id,
      anonymous: true, weighted_voting: true, specified_voters_only: true,
      recipient_user_ids: [@admin.id, voter_a.id],
      poll_option_names: %w[agree disagree], closing_at: 5.days.from_now, notify_on_open: false
    }, actor: @admin)

    # Non-admin and signed-out users cannot export the pre-close voter roll.
    assert_raises(CanCan::AccessDenied) { PollExporter.new(poll, actor: voter_a).to_voters_csv }
    assert_raises(CanCan::AccessDenied) { PollExporter.new(poll).to_voters_xlsx }

    # Admin can export pre-open voter roll with weights.
    csv = CSV.parse(PollExporter.new(poll, actor: @admin).to_voters_csv)
    poll_headers = csv[csv.index(["poll"]) + 1]
    poll_row = csv[csv.index(["poll"]) + 2]
    assert_equal "2", poll_row[poll_headers.index("vote_count_eligible")]
    assert_equal "8", poll_row[poll_headers.index("vote_weight_eligible")]
    assert_not_includes poll_headers, "vote_count_cast"
    assert_not_includes poll_headers, "vote_weight_cast"

    voter_headers = csv[csv.index(["voters"]) + 1]
    voter_rows = csv[(csv.index(["voters"]) + 2)..]
    assert_includes voter_headers, "voter_email"
    assert_includes voter_headers, "vote_weight"
    assert_not_includes voter_headers, "vote_cast"
    assert_equal BigDecimal("8"), voter_rows.sum { |r| BigDecimal(r[voter_headers.index("vote_weight")]) }

    # After opening and casting a vote, voter roll still exposes zero participation status or counts cast.
    PollService.open(poll: poll, actor: @admin, params: { notify_recipients: false })
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(anonymous_ballot_choices_attributes: [{ poll_option_id: poll.poll_options.first.id, score: 1 }]),
      actor: voter_a
    )
    open_csv = PollExporter.new(poll.reload, actor: @admin).to_voters_csv
    assert_not_includes open_csv, "vote_cast"
    assert_not_includes open_csv, "vote_count_cast"
    assert_not_includes open_csv, "vote_weight_cast"

    # Once closed, pre-close voter roll export is disabled in favor of the full export.
    # Because only 1 vote was cast (below participation threshold), even an admin's
    # closed export omits other voters' weights and vote_cast status.
    PollService.close(poll: poll, actor: @admin)
    assert_raises(CanCan::AccessDenied) { PollExporter.new(poll.reload, actor: @admin).to_voters_csv }

    closed_below_threshold = CSV.parse(PollExporter.new(poll.reload, actor: @admin).to_csv)
    below_headers = closed_below_threshold[closed_below_threshold.index(["voters"]) + 1]
    below_rows = closed_below_threshold[(closed_below_threshold.index(["voters"]) + 2)..]
    assert_not_includes below_headers, "vote_cast"
    admin_row = below_rows.find { |r| r[below_headers.index("voter_id")] == @admin.id.to_s }
    other_row = below_rows.find { |r| r[below_headers.index("voter_id")] == voter_a.id.to_s }
    assert_equal "5.25", admin_row[below_headers.index("vote_weight")]
    assert_nil other_row[below_headers.index("vote_weight")]
  end
end
