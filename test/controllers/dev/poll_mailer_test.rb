require 'test_helper'

# Email rendering tests using fixtures for users/group/discussion.
# Only creates polls (which are poll_type-specific) per test.
class Dev::PollMailerTest < ActiveSupport::TestCase
  inline_jobs
  include Dev::FakeDataHelper

  # POLL_TYPES = %w[proposal poll dot_vote score count meeting ranked_choice].freeze
  POLL_TYPES = %w[proposal].freeze

  setup do
    Rails.application.routes.default_url_options[:host] = "https://loomio.test"
    @actor = users(:admin)
    @observer = users(:user)
    @voter = users(:member)
    @mentioned = users(:admin)
    # Use a minimal 3-member group so inline_jobs renders emails only for the
    # participants under test rather than every member of the shared fixture group.
    @group = Group.create!(name: "Poll Mailer Group", group_privacy: "closed", creator: @actor)
    @group.add_admin!(@actor)
    @group.add_member!(@observer)
    @group.add_member!(@voter)
    @discussion = DiscussionService.create(params: { group_id: @group.id, title: "Poll Mailer Discussion" }, actor: @actor)
    ActionMailer::Base.deliveries.clear
  end

  private

  def option_names_for(poll_type)
    case poll_type.to_s
    when 'proposal' then %w[agree abstain disagree block]
    when 'count' then %w[accept decline]
    when 'meeting' then [3.days.from_now.iso8601, 4.days.from_now.iso8601, 5.days.from_now.iso8601]
    else %w[Option_A Option_B Option_C]
    end
  end

  def poll_extra_config(poll_type)
    case poll_type.to_s
    when 'dot_vote' then {points_per_voter: 10}
    when 'meeting' then {time_zone: 'Asia/Seoul', can_respond_maybe: true}
    when 'ranked_choice' then {choice_count_min: 3}
    when 'score' then {score_max: 9, score_min: 0}
    else {}
    end
  end

  def build_poll_params(poll_type:, anonymous: false, hide_results: :off, **overrides)
    {
      title: "Test #{poll_type} poll",
      poll_type: poll_type,
      topic_id: @discussion.topic.id,
      anonymous: anonymous,
      hide_results: hide_results,
      opening_at: Time.current, closing_at: 5.days.from_now,
      poll_option_names: option_names_for(poll_type),
      specified_voters_only: false
    }.merge(poll_extra_config(poll_type)).merge(overrides)
  end

  # Cast stance via service (triggers topic_items/emails, requires open poll)
  # Returns the topic_item from StanceService.update
  def cast_stance(poll, user)
    if poll.anonymous?
      ballot = poll.anonymous_ballots.build(
        anonymous_ballot_choices_attributes: [
          {poll_option_id: poll.poll_options.first.id, score: 1}
        ]
      )
      AnonymousBallotService.create(anonymous_ballot: ballot, actor: user)
      return
    end

    stance = poll.stances.find_by(participant_id: user.id, latest: true)
    return unless stance
    topic_item = nil
    StanceService.update(stance: stance, actor: user, params: cast_stance_params(poll)) { |created_topic_item| topic_item = created_topic_item }
    stance.reload
    topic_item
  end

  # Save stance directly (no authorization check, for closed polls / display purposes)
  def save_cast_stance(poll, user)
    return cast_stance(poll, user) if poll.anonymous?

    stance = poll.stances.find_by(participant_id: user.id, latest: true)
    return unless stance
    choice = poll.poll_options.limit(poll.choice_count_min).map.with_index do |option, i|
      [option.name, fake_score(poll, i)]
    end.to_h
    stance.update!(choice: choice, cast_at: Time.current)
    stance
  end

  def find_email_for(user)
    ActionMailer::Base.deliveries
      .select { |e| Array(e.to).include?(user.email) }
      .last
  end

  def parse_email(email)
    return nil unless email
    Nokogiri::HTML(email.body.parts.last.decoded)
  end

  # Scenario builders

  def build_poll_created(poll_type:, anonymous: false, hide_results: :off)
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results, notify_on_open: true), actor: @actor)
    @scenario_observer = @observer
    @scenario_actor = @actor
    @email = find_email_for(@observer)
    @parsed_body = parse_email(@email)
  end

  def build_poll_outcome_created(poll_type:, anonymous: false, hide_results: :off)
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results), actor: @actor)
    save_cast_stance(@poll, @voter)
    @poll.update!(closed_at: 1.day.ago, closing_at: 1.day.ago)
    @poll.update_counts!
    outcome = Outcome.new(poll: @poll, author: @actor, statement: "The outcome statement")
    OutcomeService.create(outcome: outcome, actor: @actor, params: {recipient_emails: [@observer.email]})
    @scenario_observer = @observer
    @scenario_actor = @actor
    @email = find_email_for(@observer)
    @parsed_body = parse_email(@email)
  end

  def build_poll_outcome_review_due(poll_type:, anonymous: false, hide_results: :off)
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results), actor: @actor)
    save_cast_stance(@poll, @voter)
    @poll.update!(closed_at: 1.day.ago, closing_at: 1.day.ago)
    @poll.update_counts!
    outcome = Outcome.new(poll: @poll, author: @actor, statement: "The outcome statement", review_on: Date.today)
    outcome.save!
    NotificationService.create!(
      kind: "outcome_review_due",
      subject: outcome,
      actor: outcome.author
    )
    @scenario_observer = @actor
    @scenario_actor = @actor
    @email = find_email_for(@actor)
    @parsed_body = parse_email(@email)
  end

  def build_poll_stance_created(poll_type:, anonymous: false, hide_results: :off)
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results), actor: @actor)
    topic = @poll.topic
    TopicReader.find_or_create_by!(topic: topic, user: @actor).set_volume!(email: 'loud', push: 'quiet') if topic
    topic_item = nil
    if @poll.anonymous?
      topic_item = cast_stance(@poll, @voter)
    else
      stance = @poll.stances.find_by!(participant_id: @voter.id, latest: true)
      StanceService.update(
        stance: stance,
        actor: @voter,
        params: cast_stance_params(@poll).merge(reason: "I support this proposal")
      ) { |created_topic_item| topic_item = created_topic_item }
    end
    @scenario_observer = @actor
    # Anonymous ballots have no topic item, so use the voter as their actor.
    @scenario_actor = topic_item&.user || @voter
    @email = find_email_for(@actor)
    @parsed_body = parse_email(@email)
  end

  def build_poll_closing_soon(poll_type:, anonymous: false, hide_results: :off, notify_on_closing_soon: 'voters')
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results,
                       opened_at: 6.days.ago,
                       opening_at: 6.days.ago, closing_at: 1.day.from_now.beginning_of_hour,
                       quorum_pct: 80,
                       notify_on_closing_soon: notify_on_closing_soon), actor: @actor)
    ActionMailer::Base.deliveries.clear
    # Cast a stance while poll is open so we have voter data
    save_cast_stance(@poll, @voter)
    @poll.update_counts!
    PollService.publish_closing_soon
    observer = (notify_on_closing_soon == 'author') ? @actor : @observer
    @scenario_observer = observer
    @scenario_actor = @actor
    @email = find_email_for(observer)
    @parsed_body = parse_email(@email)
  end

  def build_poll_user_mentioned(poll_type:, anonymous: false, hide_results: :off)
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results), actor: @actor)
    # Clear deliveries so we only see emails from the mention, not poll_announced
    ActionMailer::Base.deliveries.clear
    if @poll.anonymous?
      @scenario_observer = @mentioned
      @scenario_actor = @voter
      @email = find_email_for(@mentioned)
      @parsed_body = parse_email(@email)
      return
    end

    stance = @poll.stances.find_by(participant_id: @voter.id, latest: true)
    params = cast_stance_params(@poll)
    params[:reason] = "<p><span class='mention' data-mention-id='#{@mentioned.username}'>@#{@mentioned.name}</span></p>"
    params[:reason_format] = "html"
    StanceService.update(stance: stance, actor: @voter, params: params)
    @scenario_observer = @mentioned
    @scenario_actor = @voter
    @email = find_email_for(@mentioned)
    @parsed_body = parse_email(@email)
  end

  def build_poll_expired_author(poll_type:, anonymous: false, hide_results: :off)
    @poll = PollService.create(params: build_poll_params(poll_type: poll_type, anonymous: anonymous, hide_results: hide_results), actor: @actor)
    # Cast stances while poll is still open, then expire it
    save_cast_stance(@poll, @voter)
    save_cast_stance(@poll, @observer)
    @poll.update_counts!
    @poll.update_attribute(:closing_at, 1.day.ago)
    PollService.expire_lapsed_polls
    @scenario_observer = @actor
    @scenario_actor = @actor
    @email = find_email_for(@actor)
    @parsed_body = parse_email(@email)
  end

  # Assertions

  def i18n_params
    {group:      @group.name,
     discussion: @discussion.title,
     voter:      "",
     poll:       @poll.title,
     title:      @poll.title,
     actor:      @scenario_actor.name,
     poll_type:  I18n.t("poll_types.#{@poll.poll_type}")}
  end

  def assert_text(selector, val)
    html = @parsed_body.css(selector).to_s.downcase
    assert_includes html, val.downcase, "Expected '#{selector}' HTML to include '#{val}'"
  end

  def assert_element(selector)
    assert @parsed_body.css(selector).to_s.length > 0, "Expected element '#{selector}' to exist"
  end

  def assert_notification_headline(key)
    text = @parsed_body.css('strong.email-notification-text').text
    expected = I18n.t(key, **i18n_params)
    assert_includes text, expected, "Expected notification text to include i18n key '#{key}'"
  end

  def assert_no_email_sent
    assert_nil @email, "Expected no email to be sent to observer"
  end

  public

  test "ordinary poll options use the primary rounded outline" do
    build_poll_created(poll_type: 'poll')

    option = @parsed_body.at_css('.email-poll-option-standard')
    assert option
    assert_includes option['style'], "border: 1px solid #{AppConfig.theme[:primary_color]}"
    assert_includes option['style'], 'border-radius: 4px'
  end

  test "semantic poll options use their option color for the rounded outline" do
    build_poll_created(poll_type: 'proposal')

    options = @parsed_body.css('.email-poll-option:not(.email-poll-option-standard)')
    assert_equal @poll.poll_options.size, options.size
    @poll.poll_options.zip(options).each do |poll_option, option|
      assert_includes option['style'], "border: 1px solid #{poll_option.color}"
      assert_includes option['style'], 'border-radius: 4px'
    end
  end

  POLL_TYPES.each do |poll_type|
    test "#{poll_type} created email" do
      build_poll_created(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.poll_announced")
      assert_text('main', "Please vote")
    end

    test "anonymous #{poll_type} created email" do
      build_poll_created(poll_type: poll_type, anonymous: true)
      assert_notification_headline("notifications.without_title.poll_announced")
      assert_text('main', I18n.t("poll_common_action_panel.anonymous"))
      assert_text('main', "Please vote")
    end

    test "#{poll_type} outcome_created email" do
      build_poll_outcome_created(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.outcome_created")
      assert_text('main', "Outcome")
      assert_text('main', "Results")
      assert_text('main', @voter.name)
    end

    test "#{poll_type} outcome_review_due email" do
      build_poll_outcome_review_due(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.outcome_review_due")
      assert_text('main', "Outcome")
      assert_text('main', "Results")
      assert_text('main', @voter.name)
    end

    test "anonymous #{poll_type} outcome_created email" do
      build_poll_outcome_created(poll_type: poll_type, anonymous: true)
      assert_notification_headline("notifications.without_title.outcome_created")
      assert_text('main', "Outcome")
      assert_text('main', "Results")
      assert_text('main', "Anonymous")
    end

    test "#{poll_type} stance_created email" do
      build_poll_stance_created(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.stance_created")
      assert_text('main', "I support this proposal")
    end

    test "anonymous #{poll_type} vote does not send a stance_created email" do
      build_poll_stance_created(poll_type: poll_type, anonymous: true)
      assert_no_email_sent
    end

    test "results_hidden #{poll_type} stance_created email is suppressed until close" do
      # A poll that hides results until it closes must not leak a new ballot to
      # loud subscribers before close — StanceCreated#subscribed_recipients
      # returns no one while results are hidden.
      build_poll_stance_created(poll_type: poll_type, hide_results: 'until_closed')
      assert_no_email_sent
    end

    test "#{poll_type} poll_closing_soon email" do
      build_poll_closing_soon(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.poll_closing_soon")
      assert_text('main', "Please vote")
    end

    test "anonymous #{poll_type} poll_closing_soon email" do
      build_poll_closing_soon(poll_type: poll_type, anonymous: true)
      assert_notification_headline("notifications.without_title.poll_closing_soon")
      assert_text('main', "Please vote")
    end

    test "hide_results #{poll_type} poll_closing_soon email" do
      build_poll_closing_soon(poll_type: poll_type, hide_results: 'until_closed')
      assert_notification_headline("notifications.without_title.poll_closing_soon")
      assert_text('main', "Please vote")
    end

    test "until_vote #{poll_type} email hides results from a recipient who has not voted" do
      build_poll_closing_soon(poll_type: poll_type, hide_results: 'until_vote')
      assert_notification_headline("notifications.without_title.poll_closing_soon")
      assert_text('main', I18n.t('thread_markdown.hidden_until_voted'))
    end

    test "#{poll_type} poll_closing_soon_author email" do
      build_poll_closing_soon(poll_type: poll_type, notify_on_closing_soon: 'author')
      assert_notification_headline("notifications.without_title.poll_closing_soon_author")
      assert_text('main', "Please vote")
    end

    test "#{poll_type} poll_user_mentioned_email" do
      build_poll_user_mentioned(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.user_mentioned")
    end

    test "anonymous #{poll_type} poll_user_mentioned_email" do
      build_poll_user_mentioned(poll_type: poll_type, anonymous: true)
      assert_no_email_sent
    end

    test "hidden #{poll_type} poll_user_mentioned_email" do
      build_poll_user_mentioned(poll_type: poll_type, hide_results: 'until_closed')
      assert_no_email_sent
    end

    test "#{poll_type} poll_expired_author_email" do
      build_poll_expired_author(poll_type: poll_type)
      assert_notification_headline("notifications.without_title.poll_expired_author")
      assert_text('main', I18n.t('poll_mailer.common.create_outcome'))
      assert_text('main', "Results")
    end

    test "anonymous #{poll_type} poll_expired_author_email" do
      build_poll_expired_author(poll_type: poll_type, anonymous: true)
      assert_notification_headline("notifications.without_title.poll_expired_author")
      assert_text('main', I18n.t('poll_mailer.common.create_outcome'))
      assert_text('main', "Results")
      assert_text('main', "Anonymous")
    end

    test "#{poll_type} compare view" do
      skip "way tooo slow for regular test runs. but keep incase you want to test the chatbot views?"
      @poll = PollService.create(params: build_poll_params(poll_type: poll_type, notify_on_open: true), actor: @actor)

      topic_item = @poll.topic_items.last
      recipient = @observer

      event_key = NotificationMailer.event_key_for(topic_item, recipient)
      subject_params = {
        title: @poll.title,
        poll_type: I18n.t("decision_tools_card.#{@poll.poll_type}_title"),
        actor: topic_item.user.name,
        site_name: AppConfig.theme[:site_name]
      }
      email_subject = I18n.t("notifications.email_subject.#{event_key}", **subject_params)

      component = Views::Dev::Polls::Compare.new(
        email_subject: email_subject,
        print: Views::Polls::Export.new(poll: @poll, exporter: PollExporter.new(@poll), recipient: recipient),
        email: NotificationMailer.build_component(topic_item: topic_item, recipient: recipient),
        matrix: Views::Chatbot::Matrix::Poll.new(topic_item: topic_item, poll: @poll, recipient: recipient),
        markdown: Views::Chatbot::Markdown::Poll.new(topic_item: topic_item, poll: @poll, recipient: recipient),
        slack: Views::Chatbot::Slack::Poll.new(topic_item: topic_item, poll: @poll, recipient: recipient)
      )

      html = ApplicationController.renderer.render(component, layout: false)
      assert_includes html, "Format Comparison"
      assert_includes html, "compare-grid"
    end
  end
end
