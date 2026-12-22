module Dev::FakeDataHelper
  private

  def saved(obj)
    obj.tap(&:save!)
  end

  # Seed final-shape notification data without invoking audience resolution or
  # delivery workers. Dev scenarios use this for exact historical examples.
  def create_delivered_notification(kind:, subject:, actor:, recipient:, translation_values: {}, created_at: Time.current)
    notification = Notification.create!(
      kind: kind,
      subject: subject,
      actor: actor,
      translation_values: translation_values,
      recipient_user_ids: [ recipient.id ],
      deliveries_generated_at: created_at,
      created_at: created_at,
      updated_at: created_at
    )
    NotificationDelivery.create!(
      notification: notification,
      recipient: recipient,
      channel: "in_app",
      delivered_at: created_at,
      translation_values: translation_values,
      created_at: created_at,
      updated_at: created_at
    )
    notification
  end

  # only return new'd objects
  def fake_user(args = {})
    u = User.new({
      name: [Faker::Name.name,
             Faker::TvShows::RuPaul.queen,
             Faker::Superhero.name,
             Faker::TvShows::BojackHorseman.character,
             Faker::Movies::BackToTheFuture.character].sample.truncate(100),
      email: Faker::Internet.email,
      password: 'password',
      detected_locale: 'en',
      email_verified: true,
      date_time_pref: 'day_abbr',
      legal_accepted: true,
      experiences: {changePicture: true}
    }.merge(args))
    # # u.attach io: open(Faker::Avatar.image)
    # u.uploaded_avatar.attach io: File.new("#{Rails.root}/spec/fixtures/images/patrick.png"), filename: 'patrick.jpg'
    # u.update(avatar_kind: :uploaded)
    u

  end

  def fake_unverified_user(args = {})
    User.new({
      email: Faker::Internet.email,
      email_verified: false,
    }.merge(args))
  end

  def fake_group(args = {})
    defaults = {
      name: Faker::Company.name,
      description: [
        Faker::TvShows::BojackHorseman.quote,
        Faker::Movies::BackToTheFuture.quote].sample
    }

    values = defaults.merge(args)
    values[:handle] = values[:name].parameterize
    group = Group.new(values)
    # group.tags = [fake_tag]

    # puts 'attaching'
    # group.logo.attach(
    #   io: URI.open(Rails.root.join('public/brand/icon-yellow-on-white-256.png')),
    #   filename: 'loomiologo.png',
    #   identify: false,
    #   content_type: 'image/png'
    # )
    # puts 'attached'
    # group.cover_photo.attach(io: URI.open(Rails.root.join('public/brand/logo-yellow-96h.png')), filename: 'loomiocover.png')

    group
  end

  def fake_tag(args = {})
    defaults = {
      name: Faker::Space.planet,
      color: Faker::Color.hex_color
    }
    Tag.new(defaults.merge(args))
  end

  def fake_discussion(args = {})
    group = args.delete(:group) || saved(fake_group)
    group.save! unless group.persisted?
    author = args.delete(:author) || fake_user
    author.save! unless author.persisted?
    group.add_admin!(author) unless group.members.exists?(author.id)

    defaults = {
      title: [Faker::TvShows::BojackHorseman.tongue_twister,
              Faker::TvShows::Friends.quote,
              Faker::Quote.yoda,
              Faker::Quote.robin].sample.truncate(150),
      description: [Faker::TvShows::BojackHorseman.quote,
                    Faker::TvShows::Simpsons.quote,
                    Faker::Quote.famous_last_words].sample,
      private: true,
      tags: ['spicy'],
      group_id: group.id
    }

    DiscussionService.build(params: defaults.merge(args), actor: author)
  end


  def fake_new_comment_event(comment = fake_comment)
    TopicItems::NewComment.new(
      itemable: comment
    )
  end

  def fake_new_discussion_event(discussion = fake_discussion)
    TopicItems::NewDiscussion.new(
      itemable: discussion
    )
  end

  def fake_poll_created_topic_item(poll = fake_poll)
    TopicItems::PollCreated.new(
      itemable: poll
    )
  end

  def fake_stance_created_topic_item(stance = fake_stance)
    TopicItems::StanceCreated.new(
      itemable: stance
    )
  end

  def fake_outcome_created_topic_item(outcome = fake_outcome)
    TopicItems::OutcomeCreated.new(
      itemable: outcome
    )
  end

  def fake_membership(args = {})
    Membership.new({
      group: fake_group,
      user: fake_user,
    }.merge(args))
  end

  def fake_membership_request(args = {})
    MembershipRequest.new({
      requestor: fake_user,
      group: fake_group
    }.merge(args))
  end

  def fake_identity(args = {})
    Identity.new({
      user: fake_user,
      uid: "abc",
      access_token: SecureRandom.uuid,
      identity_type: :saml
    }.merge(args))
  end

  def option_names(option_count)
    seed = (0..20).to_a.sample
    options = option_count.times.map do
      [
        Faker::Food.ingredient,
        Faker::Movies::StarWars.call_squadron
      ].sample.truncate(250)
    end.uniq
    {
      poll: options,
      proposal: %w[agree abstain disagree block],
      count: %w[accept decline],
      check: %w[looks_good not_sure concerned],
      dot_vote: options,
      meeting: option_count.times.map { |i| (seed+i).days.from_now.iso8601},
      ranked_choice: options,
      score: options,
      stv: options
    }.with_indifferent_access
  end

  def fake_poll_params(args = {})
    names = option_names(args.delete(:option_count) || (2..7).to_a.sample)
    is_draft = args.delete(:draft)
    closing_at = is_draft ? nil : (args.delete(:closing_at) || 3.days.from_now)
    opening_at = is_draft ? nil : (args.key?(:opening_at) ? args.delete(:opening_at) : Time.current)

    {
      poll_type: 'poll',
      title: [Faker::Superhero.name, Faker::Movies::StarWars.quote].sample.truncate(140),
      tags: ['biggin'],
      details: [
        Faker::Movies::StarWars.quote,
        Faker::Movies::HitchhikersGuideToTheGalaxy.marvin_quote,
        Faker::Movies::PrincessBride.quote,
        Faker::Movies::Lebowski.quote,
        Faker::Movies::HitchhikersGuideToTheGalaxy.quote].sample,
      poll_option_names: names[args.fetch(:poll_type, :poll)],
      opening_at: opening_at,
      closing_at: closing_at,
      specified_voters_only: false,
      custom_fields: {}
    }.merge(args)
  end

  def fake_poll(args = {})
    author = args.delete(:author) || fake_user
    author.save! unless author.persisted?

    discussion = args.delete(:discussion)
    group = args.delete(:group)

    if discussion
      discussion.save! unless discussion.persisted?
      args[:topic_id] = discussion.topic_id
    elsif group
      group.save! unless group.persisted?
      args[:group_id] = group.id
    end

    if (gid = args[:group_id] || (args[:topic_id] && Topic.find(args[:topic_id]).group_id))
      Group.find(gid).add_admin!(author) unless Group.find(gid).members.exists?(author.id)
    end

    PollService.build(params: fake_poll_params(**args), actor: author)
  end

  def create_fake_stances(poll:)
    (2..7).to_a.sample.times do
      u = fake_user
      poll.group.add_member!(u) if poll.group.present?
      stance = fake_stance(poll: poll)
      stance.save!
      stance.create_missing_created_topic_item!
    end
    poll.update_counts!
  end



  def fake_score(poll, index = 0)
    case poll.poll_type
    when 'score'
      ((poll.score_min)..(poll.score_max)).to_a.sample
    when 'ranked_choice', 'stv'
      index + 1
    when 'meeting'
      if poll.can_respond_maybe
        [0,1,2].sample
      else
        [0,2].sample
      end
    else
      1
    end
  end

  def cast_stance_params(poll)
    if poll.require_all_choices
      num_choices = poll.poll_options.length
    else
      num_choices = (poll.choice_count_min..poll.choice_count_max).to_a.sample
    end

    choice = poll.poll_options.sample(num_choices).map.with_index do |option, index|
      score = fake_score(poll)
      [option.name, fake_score(poll, index)]
    end.to_h

    reason = [
      Faker::Hipster.sentence,
      Faker::GreekPhilosophers.quote,
      Faker::TvShows::RuPaul.quote,
      ""
    ].sample

    {
      choice: choice,
      reason: reason
    }
  end

  def fake_stance(args = {})
    poll = args[:poll] || saved(fake_poll)

    if poll.require_all_choices
      num_choices = poll.poll_options.length
    else
      num_choices = (poll.choice_count_min..poll.choice_count_max).to_a.sample
    end

    choice =  poll.poll_options.sample(num_choices).map.with_index do |option, index|
      score = fake_score(poll)
      [option.name, fake_score(poll, index)]
    end.to_h

    Stance.new({
      poll: poll,
      participant: fake_user,
      reason: [
        Faker::Hipster.sentence,
        Faker::GreekPhilosophers.quote,
        Faker::TvShows::RuPaul.quote,
        ""].sample,
      choice: choice
    }.merge(args))
  end

  def fake_comment(args = {})
    attributes = {
      body: Faker::ChuckNorris.fact,
      author: fake_user
    }
    # Building the default discussion also persists its group and author.
    attributes[:parent] = fake_discussion unless args.key?(:parent)
    Comment.new(attributes.merge(args))
  end

  def fake_reaction(args = {})
    Reaction.new({
      reactable: fake_comment,
      user: fake_user,
      reaction: "👍"
    }.merge(args))
  end

  def fake_outcome(args = {})
    poll = fake_poll
    Outcome.new({
      poll: poll,
      author: poll.author,
      statement: with_markdown(Faker::Hipster.sentence)
    }.merge(args))
  end

  def create_pending_email(group:, headers:, body_text: nil, body_html: nil)
    mail = Mail.new
    headers.each { |key, value| mail[key] = value }
    mail.text_part = Mail::Part.new(content_type: 'text/plain; charset=UTF-8', body: body_text.to_s)
    mail.html_part = Mail::Part.new(content_type: 'text/html; charset=UTF-8', body: body_html) if body_html
    source = ActionMailbox::InboundEmail.create_and_extract_message_id!(mail.encoded, status: :delivered)
    source.update!(processing_completed_at: Time.current)
    PendingEmail.create!(group: group, inbound_email: source)
  end

  def create_group_with_members
    group = saved(fake_group)
    group.add_admin!(saved(fake_user))
    3.times do
      group.add_member!(saved(fake_user))
    end
    create_chatbots_for_group(group)
    group
  end

  def create_chatbots_for_group(group)
    event_kinds = %w[
      new_discussion
      discussion_edited
      poll_created
      poll_edited
      poll_closing_soon
      poll_expired
      poll_announced
      poll_reopened
      outcome_created
    ]

    if ENV['TEST_MATRIX_SERVER']
      Chatbot.create!(
        group: group,
        kind: "matrix",
        server: ENV['TEST_MATRIX_SERVER'],
        channel: ENV['TEST_MATRIX_CHANNEL'],
        access_token: ENV['TEST_MATRIX_ACCESS_TOKEN'],
        event_kinds: event_kinds,
        # notification_only: true,
        name: "Matrix"
      )
    end

    if ENV['TEST_TEAMS_WEBHOOK']
      Chatbot.create!(
        group: group,
        kind: "webhook",
        webhook_kind: "microsoft",
        server: ENV['TEST_TEAMS_WEBHOOK'],
        event_kinds: event_kinds,
        # notification_only: true,
        name: "Microsoft Teams"
      )
    end

    if ENV['TEST_SLACK_WEBHOOK']
      Chatbot.create!(
        group: group,
        kind: "webhook",
        webhook_kind: "slack",
        server: ENV['TEST_SLACK_WEBHOOK'],
        event_kinds: event_kinds,
        # notification_only: true,
        name: "Slack"
      )
    end

    if ENV['TEST_DISCORD_WEBHOOK']
      Chatbot.create!(
        group: group,
        kind: "webhook",
        webhook_kind: "discord",
        server: ENV['TEST_DISCORD_WEBHOOK'],
        event_kinds: event_kinds,
        # notification_only: true,
        name: "Discord"
      )
    end
  end

  def create_fake_poll_in_group(args = {})
    saved(build_fake_poll_in_group)
  end

  def create_discussion_with_nested_comments
    group = create_group_with_members
    group.reload
    discussion = DiscussionService.create(params: {group_id: group.id, title: Faker::Quote.yoda.truncate(150), private: true}, actor: group.admins.first)

    15.times do
      parent_author = fake_user
      group.add_member! parent_author
      parent = fake_comment(parent: discussion)
      CommentService.create(comment: parent, actor: parent_author)

      (0..3).to_a.sample.times do
        reply_author = fake_user
        group.add_member! reply_author
        reply = fake_comment(parent: parent)
        CommentService.create(comment: reply, actor: reply_author)
      end
    end

    discussion.reload
    TopicService.repair(discussion.topic_id)
    discussion.reload
  end

  def create_discussion_with_sampled_comments
    group = create_group_with_members

    discussion = DiscussionService.create(params: {group_id: group.id, title: Faker::Quote.yoda.truncate(150), private: true}, actor: group.admins.first)
    discussion.topic.update!(max_depth: 3)

    5.times do
      group.add_member! saved(fake_user)
    end

    10.times do
      CommentService.create(comment: fake_comment(parent: discussion), actor: group.members.sample)
    end
    comments = discussion.reload.comments

    10.times do
      CommentService.create(comment: fake_comment(parent: comments.sample), actor: group.members.sample)
    end

    comments = discussion.reload.comments

    10.times do
      CommentService.create(comment: fake_comment(parent: comments.sample), actor: group.members.sample)
    end

    discussion.reload
    TopicService.repair(discussion.topic_id)
    discussion.reload
    discussion
  end


  private

  def with_markdown(text)
    "#{text} - **(markdown!)**"
  end
end
