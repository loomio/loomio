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
    assert_not_includes sheet_xmls, "<f>"
  end

  test "blt_file_name includes poll details" do
    name = @exporter.blt_file_name
    assert name.start_with?("poll-#{@poll.id}-#{@poll.key}-")
    assert name.end_with?(".blt")
  end
end
