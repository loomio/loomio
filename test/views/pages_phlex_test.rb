require "test_helper"

class PagesPhlexTest < ActiveSupport::TestCase
  def setup
    super
    @group = groups(:group)
    @user = users(:user)

    @recipient = LoggedOutUser.new(
      locale: "en",
      time_zone: "Pacific/Auckland",
      date_time_pref: "iso"
    )

    @discussion = discussions(:discussion)
    @discussion.update_columns(title: "Pages Test Discussion", description: "<p>Discussion body for pages test</p>")

    ActionMailer::Base.deliveries.clear
  end

  def render_phlex(component)
    ApplicationController.renderer.render(component, layout: false)
  end

  # ── DiscussionShow ──────────────────────────────────────────────

  test "discussion show renders title and group name" do
    pagination = { limit: 10, offset: 0 }
    output = render_phlex(Views::Topics::Show.new(
      topic: @discussion.topic, recipient: @recipient, pagination: pagination
    ))

    assert_includes output, "Pages Test Discussion"
    assert_includes output, @group.full_name
    assert_includes output, @discussion.author.name
  end

  test "export pagination links stay in the export and are nofollow" do
    2.times do |index|
      comment = Comment.create!(body: "Pagination comment #{index}", body_format: "md", parent: @discussion, author: @user)
      comment.topic_items.create!(kind: :new_comment, user: @user, topic: @discussion.topic, created_at: comment.created_at)
    end

    output = render_phlex(Views::Topics::Show.new(
      topic: @discussion.topic, recipient: @recipient, pagination: { limit: 1, offset: 0 }, export: true
    ))

    assert_match(/<a[^>]+href="\?offset=1&limit=1&export=1"[^>]+rel="next nofollow"/, output)
  end

  test "discussion show excludes hidden stances before pagination" do
    @discussion.topic.update!(polls_one_at_a_time: false)
    hidden_poll = PollService.create(params: {
      title: 'Hidden SSR poll',
      poll_type: 'proposal',
      topic_id: @discussion.topic_id,
      hide_results: 'until_closed',
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: users(:admin))

    component = Views::Topics::Show.new(
      topic: @discussion.topic,
      recipient: @recipient,
      pagination: { limit: 10, offset: 0 }
    )
    hidden_ids = component.send(:stance_ids_hidden_from_activity).pluck(:id)

    assert_includes hidden_ids, hidden_poll.stances.find_by!(participant_id: @user.id).id
  end

  test "discussion show renders comment thread items" do
    comment = Comment.create!(
      body: "Test comment in pages",
      body_format: "md",
      parent: @discussion,
      author: @user
    )
    comment.topic_items.create!(kind: :new_comment, user: @user, topic: @discussion.topic, created_at: comment.created_at)

    pagination = { limit: 10, offset: 0 }
    output = render_phlex(Views::Topics::Show.new(
      topic: @discussion.topic, recipient: @recipient, pagination: pagination
    ))

    assert_includes output, "Test comment in pages"
    assert_includes output, @user.name
  end

  test "discussion show renders poll created thread items" do
    poll = Poll.create!(
      title: "Pages Test Proposal",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree abstain]
    )
    poll.create_missing_created_topic_item!

    pagination = { limit: 10, offset: 0 }
    output = render_phlex(Views::Topics::Show.new(
      topic: @discussion.topic, recipient: @recipient, pagination: pagination
    ))

    assert_includes output, "Pages Test Proposal"
  end

  test "discussion show renders stance created thread items" do
    poll = Poll.create!(
      title: "Stance Test Proposal",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree abstain],
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    agree_option = poll.poll_options.find_by!(name: I18n.t("poll_proposal_options.agree"))
    stance = poll.stances.build(participant: @user, reason: "I agree")
    stance.stance_choices.build(poll_option: agree_option, score: 1)
    stance.save!
    stance.topic_items.create!(kind: :stance_created, user: @user, topic: @discussion.topic, created_at: stance.created_at)

    pagination = { limit: 10, offset: 0 }
    output = render_phlex(Views::Topics::Show.new(
      topic: @discussion.topic, recipient: @recipient, pagination: pagination
    ))

    assert_includes output, @user.name
    assert_includes output, "stance-created"
  end

  # ── ThreadItems::NewComment ─────────────────────────────────────

  test "new comment component renders" do
    comment = Comment.create!(
      body: "Standalone comment test",
      body_format: "md",
      parent: @discussion,
      author: @user
    )
    comment.create_missing_created_topic_item!
    item = comment.created_topic_item

    output = render_phlex(Views::Topics::TopicItems::NewComment.new(item: item, current_user: @recipient))

    assert_includes output, "Standalone comment test"
    assert_includes output, @user.name
    assert_includes output, "new-comment"
  end

  # ── ThreadItems::PollCreated ────────────────────────────────────

  test "poll created component renders for proposal" do
    poll = Poll.create!(
      title: "Poll Created Component Test",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree abstain]
    )
    poll.create_missing_created_topic_item!
    item = poll.created_topic_item

    output = render_phlex(Views::Topics::TopicItems::PollCreated.new(item: item, current_user: @recipient))

    assert_includes output, "Poll Created Component Test"
    assert_includes output, @user.name
    assert_includes output, "poll-created"
  end

  # ── ThreadItems::StanceCreated ──────────────────────────────────

  test "stance created component renders for proposal" do
    poll = Poll.create!(
      title: "Stance Proposal",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree abstain],
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    agree_option = poll.poll_options.find_by!(name: I18n.t("poll_proposal_options.agree"))
    stance = poll.stances.build(participant: @user, reason: "I agree")
    stance.stance_choices.build(poll_option: agree_option, score: 1)
    stance.save!
    stance.create_missing_created_topic_item!
    item = stance.created_topic_item

    output = render_phlex(Views::Topics::TopicItems::StanceCreated.new(item: item, current_user: @recipient))

    assert_includes output, @user.name
    assert_includes output, "stance-created"
  end

  test "stance created component renders vote removed when revoked" do
    poll = Poll.create!(
      title: "Revoked Stance Proposal",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree abstain],
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    agree_option = poll.poll_options.find_by!(name: I18n.t("poll_proposal_options.agree"))
    stance = poll.stances.build(participant: @user, reason: "I agree")
    stance.stance_choices.build(poll_option: agree_option, score: 1)
    stance.save!
    stance.create_missing_created_topic_item!
    item = stance.created_topic_item
    stance.update_column(:revoked_at, Time.current)
    item.reload

    %i[created updated].each do |kind|
      output = render_phlex(Views::Topics::TopicItems::StanceCreated.new(item: item, current_user: @recipient, kind: kind))
      assert_includes output, I18n.t("poll_common_votes_panel.vote_removed")
    end
  end

  # ── ThreadItems::Removed ────────────────────────────────────────

  test "removed component renders" do
    comment = Comment.create!(
      body: "Will be discarded",
      body_format: "md",
      parent: @discussion,
      author: @user
    )
    comment.create_missing_created_topic_item!
    item = comment.created_topic_item

    output = render_phlex(Views::Topics::TopicItems::Removed.new(item: item, current_user: @recipient))

    assert_includes output, "item-removed"
    assert_includes output, I18n.t("thread_item.removed")
  end

  # ── StanceBody ──────────────────────────────────────────────────

  test "stance body does not render a redacted reason" do
    poll = PollService.create(params: {
      title: 'Redacted SSR poll',
      poll_type: 'proposal',
      topic_id: @discussion.topic_id,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: users(:admin))
    stance = poll.stances.find_by!(participant_id: @user.id)
    stance.update!(
      stance_choices_attributes: [{ poll_option_id: poll.poll_options.first.id }],
      reason: 'Secret redacted reason',
      redacted_at: Time.current,
      cast_at: Time.current
    )

    output = render_phlex(Views::Topics::StanceBody.new(
      stance: stance,
      voter: stance.participant,
      poll: poll,
      current_user: @user
    ))

    refute_includes output, 'Secret redacted reason'
  end

  test "stance body renders for poll type" do
    poll = Poll.create!(
      title: "Poll Type Stance",
      poll_type: "poll",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[Apple Banana],
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    apple_option = poll.poll_options.find_by!(name: "Apple")
    stance = poll.stances.build(participant: @user)
    stance.stance_choices.build(poll_option: apple_option, score: 1)
    stance.save!

    output = render_phlex(Views::Topics::StanceBody.new(
      stance: stance, voter: @user, poll: poll, current_user: @recipient
    ))

    assert_includes output, @user.name
    assert_includes output, "Apple"
  end

  test "stance body renders for dot_vote type" do
    poll = Poll.create!(
      title: "Dot Vote Stance",
      poll_type: "dot_vote",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[Red Blue],
      points_per_voter: 8,
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    red_option = poll.poll_options.find_by!(name: "Red")
    blue_option = poll.poll_options.find_by!(name: "Blue")
    stance = poll.stances.build(participant: @user)
    stance.stance_choices.build(poll_option: red_option, score: 5)
    stance.stance_choices.build(poll_option: blue_option, score: 3)
    stance.save!

    output = render_phlex(Views::Topics::StanceBody.new(
      stance: stance, voter: @user, poll: poll, current_user: @recipient
    ))

    assert_includes output, @user.name
    assert_includes output, "Red"
    assert_includes output, "Blue"
  end

  test "stance body renders for score type" do
    poll = Poll.create!(
      title: "Score Stance",
      poll_type: "score",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[Alpha Beta],
      score_max: 9,
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    alpha_option = poll.poll_options.find_by!(name: "Alpha")
    stance = poll.stances.build(participant: @user)
    stance.stance_choices.build(poll_option: alpha_option, score: 7)
    stance.save!

    output = render_phlex(Views::Topics::StanceBody.new(
      stance: stance, voter: @user, poll: poll, current_user: @recipient
    ))

    assert_includes output, @user.name
    assert_includes output, "Alpha"
  end

  test "stance body renders for ranked_choice type" do
    poll = Poll.create!(
      title: "Ranked Choice Stance",
      poll_type: "ranked_choice",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[First Second Third],
      choice_count_min: 3,
      specified_voters_only: true
    )
    poll.create_missing_created_topic_item!

    first_option = poll.poll_options.find_by!(name: "First")
    second_option = poll.poll_options.find_by!(name: "Second")
    stance = poll.stances.build(participant: @user)
    stance.stance_choices.build(poll_option: first_option, score: 2)
    stance.stance_choices.build(poll_option: second_option, score: 1)
    stance.save!

    output = render_phlex(Views::Topics::StanceBody.new(
      stance: stance, voter: @user, poll: poll, current_user: @recipient
    ))

    assert_includes output, @user.name
    assert_includes output, "First"
    assert_includes output, "Second"
  end

  # ── GroupShow ───────────────────────────────────────────────────

  test "group show renders group name and description" do
    output = render_phlex(Views::Groups::Show.new(group: @group, recipient: @recipient))

    assert_includes output, @group.full_name
    assert_includes output, "group-page"
  end

  # ── GroupExport ─────────────────────────────────────────────────

  test "group csv export uses topic ids for topicable records" do
    comment = Comment.new(parent: @discussion, body: "Exported comment")
    CommentService.create(comment: comment, actor: @user)
    poll = Poll.create!(
      title: "Exported poll",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree]
    )

    exporter = GroupExporter.new(@group)
    discussions_rows = CSV.parse(exporter.table_to_csv(:discussions), headers: true)
    comments_rows = CSV.parse(exporter.table_to_csv(:comments), headers: true)
    polls_rows = CSV.parse(exporter.table_to_csv(:polls), headers: true)
    discussion_row = discussions_rows.find { |row| row["Title"] == "Pages Test Discussion" }
    comment_row = comments_rows.find { |row| row["Body"] == "Exported comment" }
    poll_row = polls_rows.find { |row| row["Title"] == "Exported poll" }

    assert_includes discussions_rows.headers, "Topic ID"
    assert_includes discussions_rows.headers, "Group ID"
    assert_includes discussions_rows.headers, "Group name"
    assert_equal @discussion.topic_id.to_s, discussion_row["Topic ID"]
    assert_equal @group.id.to_s, discussion_row["Group ID"]
    assert_equal @group.full_name, discussion_row["Group name"]
    assert_includes comments_rows.headers, "Topic ID"
    refute_includes comments_rows.headers, "Discussion ID"
    assert_equal @discussion.topic_id.to_s, comment_row["Topic ID"]
    assert_includes polls_rows.headers, "Topic ID"
    assert_includes polls_rows.headers, "Group ID"
    assert_includes polls_rows.headers, "Group name"
    assert_equal @discussion.topic_id.to_s, poll_row["Topic ID"]
    assert_equal @group.id.to_s, poll_row["Group ID"]
    assert_equal @group.full_name, poll_row["Group name"]
  end

  # ── PollExport ──────────────────────────────────────────────────

  test "poll export renders poll and responses" do
    poll = Poll.create!(
      title: "Export Test Proposal",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      topic: @discussion.topic,
      author: @user,
      poll_option_names: %w[agree disagree abstain]
    )
    poll.create_missing_created_topic_item!

    exporter = PollExporter.new(poll)
    output = render_phlex(Views::Polls::Export.new(
      poll: poll, exporter: exporter, recipient: @recipient
    ))

    assert_match(/\A<!doctype html>/i, output)
    assert_includes output, "Export Test Proposal"
    assert_includes output, "poll-export"
    assert_includes output, "topic-card"
    assert_includes output, "v-application"
    assert_not_includes output, "You have until"
  end

  test "poll email summary and responses hide premature outcomes and redacted reasons" do
    hidden_poll = PollService.create(params: {
      title: "Hidden Outcome Mail Poll",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      hide_results: "until_closed",
      poll_option_names: %w[agree disagree]
    }, actor: users(:admin))
    Outcome.create!(poll: hidden_poll, author: users(:admin), statement: "Premature mail outcome", latest: true)

    summary_html = render_phlex(Views::NotificationMailer::Poll::Summary.new(poll: hidden_poll, recipient: @user))
    assert_not_includes summary_html, "Premature mail outcome"

    open_poll = PollService.create(params: {
      title: "Redacted Reason Mail Poll",
      poll_type: "proposal",
      group_id: @group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: users(:admin))
    stance = open_poll.stances.latest.find_by!(participant: @user)
    stance.update!(
      reason: "Redacted mail reason",
      redacted_at: Time.current,
      cast_at: Time.current,
      stance_choices_attributes: [{ poll_option_id: open_poll.poll_options.first.id, score: 1 }]
    )
    responses_html = render_phlex(Views::NotificationMailer::Poll::Responses.new(
      topic_item: open_poll.created_topic_item,
      recipient: users(:admin)
    ))
    assert_not_includes responses_html, "Redacted mail reason"
  end

  # ── ErrorPage ────────────────────────────────────────────────────

  test "error page renders configured brand assets" do
    output = render_phlex(Views::Application::Error.new(
      title: "Not found",
      body: "The requested item was not found"
    ))

    assert_includes output, "Not found"
    assert_includes output, "The requested item was not found"
    assert_includes output, AppConfig.theme[:favicon16_src]
    assert_includes output, "<svg"
  end
end
