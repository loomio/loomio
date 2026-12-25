# frozen_string_literal: true

require "test_helper"
require "zip"
require "pathname"

class GroupArchiveExporterTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @admin = users(:admin)
    @member = users(:user)
    @group.add_admin!(@admin)
    @group.add_member!(@member)
  end

  test "to_zip builds browsable offline HTML archive with valid relative links and strict privacy boundaries" do
    @group.membership_for(@member).update!(moderator: true, title: "Treasurer", delegate: true, weight: 2.5)

    visible_subgroup = Group.create!(name: "Finance Circle", parent: @group, group_privacy: "parent_members")
    visible_subgroup.add_member!(@member)
    subgroup_discussion = DiscussionService.create(
      params: { group_id: visible_subgroup.id, title: "Subgroup Audit" },
      actor: @member
    )

    secret_subgroup = Group.create!(name: "Secret Ops", parent: @group, group_privacy: "secret")
    secret_member = User.create!(name: "Secret Agent", email: "secret-agent@example.com", email_verified: true)
    secret_subgroup.add_member!(secret_member)
    DiscussionService.create(params: { group_id: secret_subgroup.id, title: "Secret Plan" }, actor: secret_member)

    discussion = DiscussionService.create(
      params: { group_id: @group.id, title: "Annual Budget", description: "Let us review the budget." },
      actor: @admin
    )
    CommentService.create(comment: Comment.new(parent: discussion, body: "Looks great to me"), actor: @member)
    discarded_comment = CommentService.create(comment: Comment.new(parent: discussion, body: "Deleted secret comment"), actor: @member)
    discarded_comment.discard!

    open_poll = PollService.create(params: {
      title: "Approve Budget",
      poll_type: "proposal",
      topic_id: discussion.topic_id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      weighted_voting: true,
      poll_option_names: %w[agree disagree abstain]
    }, actor: @admin)
    stance = open_poll.stances.latest.find_by!(participant: @member)
    stance.update!(
      reason: "Strong support",
      cast_at: Time.current,
      stance_choices_attributes: [{ poll_option_id: open_poll.poll_options.first.id, score: 1 }]
    )
    redacted_stance = open_poll.stances.latest.find_by!(participant: @admin)
    redacted_stance.update!(
      reason: "Redacted private note",
      redacted_at: Time.current,
      cast_at: Time.current,
      stance_choices_attributes: [{ poll_option_id: open_poll.poll_options.first.id, score: 1 }]
    )
    open_poll.update_counts!
    Outcome.create!(poll: open_poll, author: @admin, statement: "Budget passed", latest: true)

    standalone_poll = PollService.create(params: {
      title: "Standalone Choice",
      poll_type: "poll",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      poll_option_names: %w[OptionA OptionB]
    }, actor: @admin)
    CommentService.create(comment: Comment.new(parent: standalone_poll, body: "Comment on standalone poll"), actor: @member)

    hidden_poll = PollService.create(params: {
      title: "Hidden Results Vote",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      hide_results: "until_closed",
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    hidden_stance = hidden_poll.stances.latest.find_by!(participant: @member)
    hidden_stance.update!(
      reason: "Secret early vote reason",
      cast_at: Time.current,
      stance_choices_attributes: [{ poll_option_id: hidden_poll.poll_options.first.id, score: 1 }]
    )
    Outcome.create!(poll: hidden_poll, author: @admin, statement: "Premature hidden outcome", latest: true)

    open_anon_poll = PollService.create(params: {
      title: "Open Secret Ballot",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      anonymous: true,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)

    closed_anon_poll = PollService.create(params: {
      title: "Closed Secret Ballot",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      anonymous: true,
      poll_option_names: %w[agree disagree]
    }, actor: @admin)
    ballot = closed_anon_poll.anonymous_ballots.build(
      anonymous_ballot_choices_attributes: [{ poll_option_id: closed_anon_poll.poll_options.first.id, score: 1 }]
    )
    AnonymousBallotService.create(anonymous_ballot: ballot, actor: @member)
    PollService.close(poll: closed_anon_poll, actor: @admin)
    Outcome.create!(poll: closed_anon_poll, author: @admin, statement: "Secret ballot concluded", latest: true)

    zip_bytes = GroupArchiveExporter.new(@group, actor: @admin).to_zip
    entries = {}
    Zip::InputStream.open(StringIO.new(zip_bytes)) do |io|
      while (entry = io.get_next_entry)
        entries[entry.name] = io.read.force_encoding("UTF-8")
      end
    end

    root_prefix = entries.keys.first.split("/").first
    index_path = "#{root_prefix}/index.html"
    css_path = "#{root_prefix}/assets/archive.css"

    assert entries.key?(index_path), "Expected index.html in archive"
    assert entries.key?(css_path), "Expected shared assets/archive.css in archive"
    assert entries.key?("#{root_prefix}/assets/themeauto.css"), "Expected Loomio Vuetify themeauto.css in archive"
    assert entries.key?("#{root_prefix}/assets/app.css"), "Expected compiled Vuetify app.css in archive"
    assert entries.key?("#{root_prefix}/assets/img/agree.svg"), "Expected bundled stance SVG icon in archive"

    # Every relative href/stylesheet/img link in every HTML file must resolve to an existing file in the zip
    entries.each do |path, content|
      next unless path.end_with?(".html")

      assert_match(/\A<!doctype html>/i, content, "#{path} should start with HTML5 doctype")
      doc = Nokogiri::HTML5.parse(content)
      assert_equal "utf-8", doc.at_css('meta[charset]')&.[]("charset")&.downcase
      assert doc.at_css(".v-application"), "#{path} should render inside the canonical Vuetify layout"

      base_dir = Pathname.new(path).dirname
      doc.css("a[href], link[rel='stylesheet'][href], img[src]").each do |node|
        href = node["href"] || node["src"]
        next if href.blank? || href.start_with?("#", "http://", "https://", "mailto:", "data:")

        resolved = base_dir.join(href).cleanpath.to_s
        assert entries.key?(resolved), "Broken archive link '#{href}' in #{path} (resolved to #{resolved})"
      end
    end

    all_html = entries.select { |k, _| k.end_with?(".html") }.values.join("\n")

    # Secret subgroup and open anonymous poll must never appear anywhere
    assert_not_includes all_html, secret_subgroup.name
    assert_not_includes all_html, secret_member.name
    assert_not_includes all_html, "Secret Plan"
    assert_not_includes all_html, open_anon_poll.title

    # Discarded comment body, redacted reason, hidden poll votes/outcome, and member emails excluded
    assert_not_includes all_html, "Deleted secret comment"
    assert_not_includes all_html, "Redacted private note"
    assert_not_includes all_html, "Secret early vote reason"
    assert_not_includes all_html, "Premature hidden outcome"
    assert_not_includes all_html, @member.email

    # Main group index includes visible subgroup, discussion, polls, and member directory
    index_html = entries.fetch(index_path)
    assert_includes index_html, @group.full_name
    assert_includes index_html, visible_subgroup.name
    assert_includes index_html, discussion.title
    assert_includes index_html, open_poll.title
    assert_includes index_html, standalone_poll.title
    assert_includes index_html, closed_anon_poll.title
    assert_includes index_html, @member.name
    assert_includes index_html, "Treasurer"

    # Subgroup page exists and includes its discussion
    subgroup_path = entries.keys.find { |k| k.include?("/groups/#{visible_subgroup.key}-") }
    assert_not_nil subgroup_path
    assert_includes entries.fetch(subgroup_path), subgroup_discussion.title

    # Thread page includes kept comment, embedded poll, and link to poll page
    discussion_path = entries.keys.find { |k| k.include?("/threads/#{discussion.key}-") }
    assert_not_nil discussion_path
    discussion_html = entries.fetch(discussion_path)
    assert_includes discussion_html, "Looks great to me"
    assert_includes discussion_html, open_poll.title
    assert_includes discussion_html, "Budget passed"

    # Open poll page includes vote weight, reason, and outcome
    open_poll_path = entries.keys.find { |k| k.include?("/polls/#{open_poll.key}-") }
    assert_not_nil open_poll_path
    open_poll_html = entries.fetch(open_poll_path)
    assert_includes open_poll_html, "Strong support"
    assert_includes open_poll_html, "Weight 2.5"
    assert_includes open_poll_html, "Budget passed"

    # Standalone poll page includes its comments
    standalone_path = entries.keys.find { |k| k.include?("/polls/#{standalone_poll.key}-") }
    assert_not_nil standalone_path
    assert_includes entries.fetch(standalone_path), "Comment on standalone poll"

    # Closed anonymous poll includes outcome without leaking voter identity
    closed_anon_path = entries.keys.find { |k| k.include?("/polls/#{closed_anon_poll.key}-") }
    assert_not_nil closed_anon_path
    closed_anon_html = entries.fetch(closed_anon_path)
    assert_includes closed_anon_html, "Secret ballot concluded"
    assert_not_includes closed_anon_html, @member.name
  end
end
