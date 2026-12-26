require 'test_helper'
require 'csv'
require 'zip'

class GroupExporterTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @admin = users(:admin)
    @member = users(:user)
    @group.add_admin!(@admin)
    @group.add_member!(@member)
  end

  test "members_to_csv includes roles, title, delegate status, and formatted vote weights" do
    @group.membership_for(@member).update!(
      moderator: true,
      title: "Treasurer",
      delegate: true,
      weight: 2.5
    )
    @group.membership_for(@admin).update!(weight: 1)

    rows = CSV.parse(GroupExporter.new(@group, actor: @admin).members_to_csv, headers: true)
    assert_equal(
      ["Group ID", "Group name", "User ID", "User name", "User email", "Admin", "Moderator", "Title", "Delegate", "Vote weight", "Created at", "Accepted at"],
      rows.headers
    )

    member_row = rows.find { |row| row["User ID"] == @member.id.to_s && row["Group ID"] == @group.id.to_s }
    assert_not_nil member_row
    assert_equal @group.full_name, member_row["Group name"]
    assert_equal @member.name, member_row["User name"]
    assert_equal @member.email, member_row["User email"]
    assert_equal "false", member_row["Admin"]
    assert_equal "true", member_row["Moderator"]
    assert_equal "Treasurer", member_row["Title"]
    assert_equal "true", member_row["Delegate"]
    assert_equal "2.5", member_row["Vote weight"]

    admin_row = rows.find { |row| row["User ID"] == @admin.id.to_s && row["Group ID"] == @group.id.to_s }
    assert_equal "1", admin_row["Vote weight"]
  end

  test "members_to_csv excludes revoked memberships and secret subgroups the admin does not belong to" do
    secret_subgroup = Group.create!(name: "Secret Board", parent: @group, group_privacy: "secret")
    secret_member = User.create!(name: "Secret Member", email: "secret-member@example.com")
    secret_subgroup.add_member!(secret_member)

    visible_subgroup = Group.create!(name: "Parent-visible Subgroup", parent: @group, group_privacy: "parent_members")
    visible_member = User.create!(name: "Visible Member", email: "visible-member@example.com")
    visible_subgroup.add_member!(visible_member)

    revoked_user = User.create!(name: "Former Member", email: "former@example.com")
    revoked_membership = @group.add_member!(revoked_user)
    revoked_membership.update!(revoked_at: Time.current)

    rows = CSV.parse(GroupExporter.new(@group, actor: @admin).members_to_csv, headers: true)
    exported_user_ids = rows.map { |row| row["User ID"] }

    assert_includes exported_user_ids, visible_member.id.to_s
    assert_not_includes exported_user_ids, secret_member.id.to_s
    assert_not_includes exported_user_ids, revoked_user.id.to_s
  end

  test "polls_to_csv exports poll register and protects open anonymous and until_closed polls" do
    visible_poll = PollService.create(params: {
      title: "Budget vote",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      weighted_voting: true,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    Outcome.create!(poll: visible_poll, author: @admin, statement: "Budget approved", latest: true)

    hidden_poll = PollService.create(params: {
      title: "Hidden tally vote",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      hide_results: "until_closed",
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    Outcome.create!(poll: hidden_poll, author: @admin, statement: "Premature outcome", latest: true)

    open_anon_poll = PollService.create(params: {
      title: "Secret ballot in progress",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      anonymous: true,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)

    closed_anon_poll = PollService.create(params: {
      title: "Closed secret ballot",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      anonymous: true,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    PollService.close(poll: closed_anon_poll, actor: @admin)

    rows = CSV.parse(GroupExporter.new(@group, actor: @admin).polls_to_csv, headers: true)
    poll_ids = rows.map { |row| row["ID"] }

    assert_includes poll_ids, visible_poll.id.to_s
    assert_includes poll_ids, hidden_poll.id.to_s
    assert_includes poll_ids, closed_anon_poll.id.to_s
    assert_not_includes poll_ids, open_anon_poll.id.to_s

    visible_row = rows.find { |row| row["ID"] == visible_poll.id.to_s }
    assert_equal "Budget approved", visible_row["Outcome statement"]
    assert_equal "true", visible_row["Weighted voting"]
    assert_includes visible_row["Poll URL"], visible_poll.key

    hidden_row = rows.find { |row| row["ID"] == hidden_poll.id.to_s }
    assert_nil hidden_row["Outcome statement"]
  end

  test "to_csv_zip packages separate clean CSV tables and excludes hidden stances, redacted reasons, and secret subgroups" do
    discussion = DiscussionService.create(params: { group_id: @group.id, title: "Planning" }, actor: @admin)
    CommentService.create(comment: Comment.new(parent: discussion, body: "Public note"), actor: @admin)

    open_hidden_poll = PollService.create(params: {
      title: "Hidden results poll",
      poll_type: "proposal",
      group_id: @group.id,
      closing_at: 2.days.from_now,
      hide_results: "until_closed",
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    hidden_stance = open_hidden_poll.stances.latest.find_by!(participant: @member)
    hidden_stance.update!(
      reason: "Secret early reason",
      cast_at: Time.current,
      stance_choices_attributes: [{ poll_option_id: open_hidden_poll.poll_options.first.id, score: 1 }]
    )

    open_poll = PollService.create(params: {
      title: "Open results poll",
      poll_type: "proposal",
      group_id: @group.id,
      closing_at: 2.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    redacted_stance = open_poll.stances.latest.find_by!(participant: @member)
    redacted_stance.update!(
      reason: "Redacted text",
      redacted_at: Time.current,
      cast_at: Time.current,
      stance_choices_attributes: [{ poll_option_id: open_poll.poll_options.first.id, score: 1 }]
    )

    open_anon_poll = PollService.create(params: {
      title: "Open anonymous poll",
      poll_type: "proposal",
      group_id: @group.id,
      closing_at: 2.days.from_now,
      anonymous: true,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    CommentService.create(comment: Comment.new(parent: open_anon_poll, body: "Comment on open anonymous poll"), actor: @admin)

    secret_subgroup = Group.create!(name: "Secret Subgroup", parent: @group, group_privacy: "secret")
    secret_member = User.create!(name: "Hidden Member", email: "hidden@example.com")
    secret_subgroup.add_member!(secret_member)

    zip_bytes = GroupExporter.new(@group, actor: @admin).to_csv_zip
    entries = {}
    Zip::InputStream.open(StringIO.new(zip_bytes)) do |io|
      while (entry = io.get_next_entry)
        entries[entry.name] = CSV.parse(io.read, headers: true)
      end
    end

    assert_equal(
      %w[groups.csv memberships.csv discussions.csv comments.csv polls.csv stances.csv outcomes.csv].sort,
      entries.keys.sort
    )

    assert_not_includes entries["groups.csv"].map { |r| r["ID"] }, secret_subgroup.id.to_s
    assert_not_includes entries["memberships.csv"].map { |r| r["User ID"] }, secret_member.id.to_s

    discussion_row = entries["discussions.csv"].find { |r| r["Title"] == "Planning" }
    assert_equal @group.id.to_s, discussion_row["Group ID"]
    assert_equal @group.full_name, discussion_row["Group name"]

    poll_row = entries["polls.csv"].find { |r| r["Title"] == "Open results poll" }
    assert_equal @group.id.to_s, poll_row["Group ID"]
    assert_equal @group.full_name, poll_row["Group name"]

    assert_equal entries["comments.csv"].headers.uniq, entries["comments.csv"].headers
    assert_includes entries["comments.csv"].map { |r| r["Body"] }, "Public note"
    assert_not_includes entries["comments.csv"].map { |r| r["Body"] }, "Comment on open anonymous poll"

    stance_ids = entries["stances.csv"].map { |r| r["ID"] }
    assert_not_includes stance_ids, hidden_stance.id.to_s
    redacted_row = entries["stances.csv"].find { |r| r["ID"] == redacted_stance.id.to_s }
    assert_not_nil redacted_row
    assert_nil redacted_row["Reason"]
  end

  test "to_xlsx builds seven worksheets, avoids formula evaluation, and truncates oversized cells" do
    @group.membership_for(@member).update!(title: "=SUM(1,1)\u0001")
    DiscussionService.create(
      params: { group_id: @group.id, title: "Long post", description: "x" * 33_000 },
      actor: @admin
    )

    xlsx_bytes = GroupExporter.new(@group, actor: @admin).to_xlsx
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
    %w[Groups Memberships Discussions Comments Polls Stances Outcomes].each do |sheet_name|
      assert_includes workbook_xml, "name=\"#{sheet_name}\""
    end

    sheet_xmls = xml_entries.select { |name, _| name.start_with?("xl/worksheets/sheet") }.values.join
    assert_includes sheet_xmls, "=SUM(1,1)"
    assert_not_includes sheet_xmls, "\u0001"
    assert_includes sheet_xmls, "…"
    assert_not_includes sheet_xmls, "<f>"
    assert_equal "AA", XlsxExport.column_name(26)
  end

  test "members_to_csv omits email for pending verified invitees while keeping unverified invitee emails" do
    hex = SecureRandom.hex(4)
    verified_pending = User.create!(
      name: "Pending Verified #{hex}",
      username: "expver#{hex}",
      email: "exp.verified.#{hex}@example.org",
      email_verified: true
    )
    unverified_pending = User.create!(
      name: nil,
      username: "expunv#{hex}",
      email: "exp.unverified.#{hex}@example.org",
      email_verified: false
    )
    Membership.create!(group: @group, user: verified_pending, inviter: @admin, accepted_at: nil)
    Membership.create!(group: @group, user: unverified_pending, inviter: @admin, accepted_at: nil)

    rows = CSV.parse(GroupExporter.new(@group, actor: @admin).members_to_csv, headers: true)
    verified_row = rows.find { |row| row["User ID"] == verified_pending.id.to_s }
    unverified_row = rows.find { |row| row["User ID"] == unverified_pending.id.to_s }

    assert_not_nil verified_row
    assert_nil verified_row["User email"]
    assert_equal unverified_pending.email, unverified_row["User email"]
  end

  test "members_to_csv omits emails for members of subgroups the exporting parent admin does not administer" do
    hex = SecureRandom.hex(4)
    subgroup = Group.create!(name: "Parent-visible Export Sub #{hex}", parent: @group, group_privacy: "parent_members")
    subgroup_only_member = User.create!(
      name: "SubOnly #{hex}",
      username: "subonly#{hex}",
      email: "subonly.secret.#{hex}@example.org",
      email_verified: true
    )
    subgroup.add_member!(subgroup_only_member)
    refute @admin.adminable_group_ids.include?(subgroup.id)

    rows = CSV.parse(GroupExporter.new(@group, actor: @admin).members_to_csv, headers: true)
    sub_row = rows.find { |row| row["User ID"] == subgroup_only_member.id.to_s }

    assert_not_nil sub_row
    assert_nil sub_row["User email"]
  end
end
