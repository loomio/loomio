module Dev::Scenarios::OatmilkCooperative
  def setup_manual_oatmilk_group
    group, coordinator = create_manual_oatmilk_cooperative

    sign_in coordinator
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_calendar
    group, coordinator, discussion = create_manual_oatmilk_cooperative
    group.update!(calendar_enabled: true)

    samira = User.find_by!(email: 'samira@oatmilk.example')
    alex = User.find_by!(email: 'alex@oatmilk.example')
    priya = create_manual_oatmilk_member(name: 'Priya Nair', email: 'priya@oatmilk.example')
    tom = create_manual_oatmilk_member(name: 'Tom Walker', email: 'tom@oatmilk.example')
    lena = create_manual_oatmilk_member(name: 'Lena Fischer', email: 'lena@oatmilk.example')
    taylor = create_manual_oatmilk_member(name: 'Taylor Reed', email: 'taylor@oatmilk.example')
    morgan = create_manual_oatmilk_member(name: 'Morgan Price', email: 'morgan@oatmilk.example')
    extra_members = [priya, tom, lena, taylor, morgan]
    extra_members.each { |member| group.add_member!(member) }
    all_invitees = [samira, alex, *extra_members]

    subgroup = Group.new(
      name: 'Bottle Trial Board',
      description: 'Oversee the returnable bottle trial and report back to the cooperative.',
      parent: group,
      group_privacy: 'closed',
      calendar_enabled: true,
      creator: coordinator
    )
    GroupService.create(group: subgroup, actor: coordinator)
    [samira, alex, priya].each { |member| subgroup.add_member!(member) }

    zone = ActiveSupport::TimeZone['UTC']
    base = Date.current
    assembly_start = zone.local((base + 2.days).year, (base + 2.days).month, (base + 2.days).day, 10, 0)
    assembly_poll = create_manual_oatmilk_event(
      group: group,
      actor: coordinator,
      invitees: all_invitees,
      title: 'Monthly cooperative assembly',
      location: 'Roastery meeting room & https://meet.example.com/oatmilk-assembly',
      starts_at: assembly_start,
      ends_at: assembly_start + 2.hours,
      details: <<~HTML
        <p>Join our monthly assembly to review the six-week returnable bottle trial, confirm winter cafe delivery routes, and agree on Q1 equipment maintenance.</p>
        <p><mark>Please confirm your attendance so we can set up chairs and tea in the roastery room.</mark> Remote participants can join via the meeting link above.</p>
        <table><thead><tr><th>Agenda item</th><th>Owner</th></tr></thead><tbody><tr><td>Bottle trial launch plan</td><td>Samira Patel</td></tr><tr><td>Cafe partner onboarding</td><td>Alex Morgan</td></tr><tr><td>Quarterly budget check</td><td>Tom Walker</td></tr></tbody></table>
      HTML
    )

    going = assembly_poll.poll_options.find_by!(icon: 'agree')
    maybe = assembly_poll.poll_options.find_by!(icon: 'abstain')
    not_attending = assembly_poll.poll_options.find_by!(icon: 'disagree')

    [
      [samira, going, 'I will bring the printed cafe bottle return checklist.'],
      [alex, going, 'Confirming attendance from the roastery room.'],
      [priya, going, nil],
      [lena, going, nil],
      [tom, maybe, 'Joining online if the bank reconciliation finishes on time.'],
      [taylor, not_attending, 'Out on the Northside cafe delivery run.']
    ].each do |voter, option, reason|
      stance = assembly_poll.stances.latest.find_by!(participant: voter)
      StanceService.update(
        stance: stance,
        actor: voter,
        params: {
          none_of_the_above: false,
          reason: reason,
          stance_choices_attributes: [{ poll_option_id: option.id, score: 1 }]
        }.compact
      )
    end
    assembly_poll.update_counts!

    training_day = base + 5.days
    create_manual_oatmilk_event(
      group: group,
      actor: samira,
      invitees: [coordinator, alex, lena, taylor],
      title: 'Cafe bottle return training',
      location: 'Eastside Roasters training room',
      starts_at: zone.local(training_day.year, training_day.month, training_day.day, 14, 0),
      ends_at: zone.local(training_day.year, training_day.month, training_day.day, 15, 30),
      details: '<p>Hands-on walkthrough of bottle deposit tracking, crate labelling, and weekly wash-line handoffs for participating cafes.</p>'
    )

    open_house_day = base + 1.month + 4.days
    create_manual_oatmilk_event(
      group: group,
      actor: alex,
      invitees: all_invitees,
      title: 'Cafe partner tasting & open house',
      location: 'Oatmilk Cooperative tasting bar',
      starts_at: zone.local(open_house_day.year, open_house_day.month, open_house_day.day, 16, 0),
      ends_at: zone.local(open_house_day.year, open_house_day.month, open_house_day.day, 18, 0),
      details: '<p>Seasonal barista blend tasting for local cafe partners, with a short tour of the new bottle washing station.</p>'
    )

    agm_day = base + 2.months + 10.days
    create_manual_oatmilk_event(
      group: group,
      actor: coordinator,
      invitees: all_invitees,
      title: 'Annual general meeting',
      location: 'Community Hall, 42 Mill St',
      starts_at: zone.local(agm_day.year, agm_day.month, agm_day.day, 0, 0),
      ends_at: zone.local((agm_day + 1.day).year, (agm_day + 1.day).month, (agm_day + 1.day).day, 0, 0),
      all_day: true,
      details: '<p>Annual cooperative review, board elections, and member surplus distribution vote.</p>'
    )

    supplier_day = base + 4.days
    create_manual_oatmilk_event(
      group: subgroup,
      actor: coordinator,
      invitees: [samira, alex, priya],
      title: 'Bottle washer supplier demo',
      location: 'Warehouse bay 2',
      starts_at: zone.local(supplier_day.year, supplier_day.month, supplier_day.day, 11, 0),
      ends_at: zone.local(supplier_day.year, supplier_day.month, supplier_day.day, 12, 30),
      details: '<p>Live throughput and sanitisation test with the compact rotary bottle washer.</p>'
    )

    contract_poll = PollService.create(
      params: {
        group_id: group.id,
        title: 'Approve organic oat supplier contract',
        details: '<p>Renew our 12-month supply agreement with Valley Organic Oats at the agreed cooperative rate.</p>',
        details_format: 'html',
        poll_type: 'proposal',
        poll_option_names: %w[agree abstain disagree],
        opening_at: Time.current,
        closing_at: 3.days.from_now
      },
      actor: coordinator
    )
    PollService.close(poll: contract_poll, actor: coordinator)
    OutcomeService.create(
      outcome: Outcome.new(
        poll: contract_poll,
        statement: 'Renewed the Valley Organic Oats contract for 12 months. Review delivery lead times and price indexing next week.',
        review_on: base + 9.days
      ),
      actor: coordinator
    )

    market_one = base + 6.days
    market_two = base + 13.days
    expo_day = base + 1.month + 12.days
    year_start = base.beginning_of_year
    group.group_external_calendars.create!(
      name: "Local farmers' markets",
      url: 'https://calendar.example.org/farmers-markets.ics',
      color: 'teal',
      creator: coordinator,
      last_synced_at: 12.minutes.ago,
      cached_events: [
        {
          'uid' => 'spring-market-1',
          'name' => 'Harbour farmers market',
          'start' => zone.local(year_start.year, 2, 14, 8, 0).iso8601,
          'end' => zone.local(year_start.year, 2, 14, 13, 0).iso8601,
          'timed' => true,
          'location' => 'Harbourside Pavilion'
        },
        {
          'uid' => 'autumn-market-1',
          'name' => 'Autumn harvest market',
          'start' => zone.local(year_start.year, 4, 18, 8, 0).iso8601,
          'end' => zone.local(year_start.year, 4, 18, 13, 0).iso8601,
          'timed' => true,
          'location' => 'Harbourside Pavilion'
        },
        {
          'uid' => 'winter-coop-fair',
          'name' => 'Winter co-op tasting fair',
          'start' => Date.new(year_start.year, 7, 11).iso8601,
          'end' => Date.new(year_start.year, 7, 12).iso8601,
          'timed' => false,
          'location' => 'Civic Exhibition Centre'
        },
        {
          'uid' => 'spring-growers-1',
          'name' => 'Spring growers market',
          'start' => zone.local(year_start.year, 10, 10, 8, 0).iso8601,
          'end' => zone.local(year_start.year, 10, 10, 13, 0).iso8601,
          'timed' => true,
          'location' => 'Harbourside Pavilion'
        },
        {
          'uid' => 'harbour-market-1',
          'name' => 'Harbour farmers market',
          'start' => zone.local(market_one.year, market_one.month, market_one.day, 8, 0).iso8601,
          'end' => zone.local(market_one.year, market_one.month, market_one.day, 13, 0).iso8601,
          'timed' => true,
          'location' => 'Harbourside Pavilion',
          'description' => 'Weekly local producers market — Oatmilk Cooperative stall B4.',
          'external_url' => 'https://example.org/harbour-market'
        },
        {
          'uid' => 'harbour-market-2',
          'name' => 'Harbour farmers market',
          'start' => zone.local(market_two.year, market_two.month, market_two.day, 8, 0).iso8601,
          'end' => zone.local(market_two.year, market_two.month, market_two.day, 13, 0).iso8601,
          'timed' => true,
          'location' => 'Harbourside Pavilion',
          'description' => 'Weekly local producers market — Oatmilk Cooperative stall B4.'
        },
        {
          'uid' => 'coop-expo',
          'name' => 'Regional food co-op expo',
          'start' => expo_day.iso8601,
          'end' => (expo_day + 1.day).iso8601,
          'timed' => false,
          'location' => 'Civic Exhibition Centre',
          'description' => 'Annual showcase of regional food cooperatives and sustainable packaging.'
        }
      ]
    )

    sign_in coordinator
    case params[:view]
    when 'event'
      redirect_to poll_path(assembly_poll)
    when 'dashboard'
      redirect_to '/dashboard/calendar'
    when 'features'
      redirect_to "/#{group.handle}/settings/features"
    else
      redirect_to "/#{group.handle}/calendar"
    end
  end

  def create_manual_oatmilk_event(actor:, invitees:, title:, location:, starts_at:, ends_at:, details:, group: nil, topic: nil, all_day: false)
    options = [
      { name: 'Going', icon: 'agree' },
      { name: 'Maybe', icon: 'abstain' },
      { name: 'Not attending', icon: 'disagree' }
    ]
    params = {
      title: title,
      details: details,
      details_format: 'html',
      poll_type: 'event',
      time_zone: 'UTC',
      event_starts_at: starts_at,
      event_ends_at: ends_at,
      event_all_day: all_day,
      event_location: location,
      opening_at: Time.current,
      closing_at: starts_at,
      poll_options_attributes: options
    }
    params[:topic_id] = topic.id if topic
    params[:group_id] = group.id if group && !topic

    poll = PollService.create(params: params, actor: actor)
    PollService.invite(
      poll: poll,
      params: { recipient_user_ids: invitees.map(&:id), notify_recipients: false },
      actor: actor
    )
    poll
  end

  def setup_manual_oatmilk_discussion
    _group, coordinator, discussion = create_manual_oatmilk_cooperative

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_invite_thread
    group, admin, discussion = create_manual_oatmilk_cooperative
    subgroup = Group.new(
      name: 'Bottle Trial Board',
      description: 'Oversee the returnable bottle trial and report back to the cooperative.',
      parent: group,
      group_privacy: 'closed',
      creator: admin
    )
    GroupService.create(group: subgroup, actor: admin)
    subgroup.add_member!(User.find_by!(email: 'samira@oatmilk.example'))
    mark_manual_oatmilk_delegates(group)
    create_manual_oatmilk_chatbot(group, admin)

    if params[:view] == 'subgroup'
      discussion = DiscussionService.create(
        params: {
          group_id: subgroup.id,
          title: 'Bottle trial feedback from the cooperative',
          description: <<~HTML,
            <p>The Bottle Trial Board is preparing the six-week returnable bottle trial. We would like the rest of the cooperative to help us check the plan before collections begin.</p>
            <p><strong>Please share questions about bottle deposits, collection days, and washing capacity.</strong> We will use the feedback to update the cafe guide and assign any remaining work.</p>
            <p>Read the <a href="https://example.com/oatmilk-bottle-return-guide">draft bottle return guide</a> and add your suggestions below. The board will review them at its next meeting.</p>
          HTML
          description_format: 'html',
          private: true
        },
        actor: admin
      )
    end

    sign_in admin
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_copy_markdown
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    comment = discussion.comments.first
    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')

    Reaction.create!(reactable: comment, user: coordinator, reaction: '👍')
    Reaction.create!(reactable: comment, user: production_lead, reaction: '👍')

    production_stance = poll.stances.latest.find_by!(participant: production_lead)
    StanceService.update(
      stance: production_stance,
      actor: production_lead,
      params: {
        choice: {poll.poll_options.first.name => 1},
        reason: 'The six-week trial gives us enough time to test collections and washing capacity.'
      }
    )
    Reaction.create!(reactable: production_stance, user: coordinator, reaction: '❤️')
    CommentService.create(
      comment: Comment.new(
        parent: production_stance,
        body: 'Could we confirm which cafes will participate before the trial starts?'
      ),
      actor: sales_lead
    )

    StanceService.update(
      stance: poll.stances.latest.find_by!(participant: sales_lead),
      actor: sales_lead,
      params: {
        choice: {poll.poll_options.second.name => 1},
        reason: 'I can support the trial once the collection dates are confirmed with each cafe.'
      }
    )

    PollService.close(poll: poll, actor: coordinator)
    OutcomeService.create(
      outcome: Outcome.new(
        poll: poll,
        statement: 'Run the six-week bottle trial with three cafes. Review return rates, washing time, and transport costs each week.'
      ),
      actor: coordinator
    )

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_discussion_with_push
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    TopicReader.for(topic: discussion.topic, user: coordinator).set_volume!(email: :quiet, push: :normal)

    sign_in coordinator
    create_manual_oatmilk_push_subscription
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_discussion_intro
    group, coordinator, = create_manual_oatmilk_cooperative
    commenter = User.find_by!(email: 'alex@oatmilk.example')
    group.tags.create!(name: 'Packaging', color: '#1565c0')
    discussion = DiscussionService.create(
      params: {
        group_id: group.id,
        title: 'Improve the cafe bottle return process',
        description: <<~HTML,
          <p>Use this discussion to improve how we collect returnable bottles from cafe customers before the six-week trial begins.</p>
          <p><strong>Questions to resolve before the trial:</strong></p>
          <ul><li>Choose a weekly collection day</li><li>Agree how cafes will store returned bottles</li><li>Assign the washing and return-rate records</li></ul>
          <p>Read the <a href="https://example.com/oatmilk-bottle-return-guide">draft bottle return guide</a> before adding your suggestions.</p>
        HTML
        description_format: 'html',
        private: false,
        allow_reactions: true
      },
      actor: coordinator
    )
    discussion.created_topic_item.update!(tags: ['Packaging'])
    CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: 'I can ask the cafe teams which collection days work best and add their answers to the draft guide.'
      ),
      actor: commenter
    )

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_comment_discussion
    group, coordinator, = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    discussion = DiscussionService.create(
      params: {
        group_id: group.id,
        title: 'Improve the cafe bottle collection process',
        description: <<~HTML,
          <p>Use this thread to improve the collection process for returnable bottles from cafe customers.</p>
          <p>Share practical suggestions about collection days, storage, washing, and communication with cafe staff.</p>
          <p>We will use these comments to update the <a href="https://example.com/oatmilk-bottle-return-guide">draft bottle return guide</a>.</p>
        HTML
        description_format: 'html',
        private: false,
        allow_reactions: true
      },
      actor: coordinator
    )
    [
      [production_lead, 'I can ask the cafe teams which collection days work best for them.'],
      [sales_lead, 'Tuesday collections fit the current delivery route, provided cafes can store the empty bottles until then.'],
      [production_lead, 'We should give each cafe two labelled crates so full and empty bottles stay separate.'],
      [sales_lead, 'I will draft a counter card explaining the deposit and what customers should do with damaged bottles.'],
      [production_lead, 'Once we confirm the route and storage plan, I will add them to the washing checklist and bottle return guide.']
    ].each do |actor, body|
      CommentService.create(comment: Comment.new(parent: discussion, body: body), actor: actor)
    end

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_advice_discussion
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'alex@oatmilk.example')
    sales_lead = User.find_by!(email: 'samira@oatmilk.example')

    [
      [production_lead, 'The supplier can provide a trial washer next month. I will check its water use and cleaning cycle time.'],
      [sales_lead, 'Three cafes can join the trial if collections happen on Tuesdays. They also want a simple guide for customers.'],
      [coordinator, 'Please add the food-safety checks and staff training time to the comparison before we request quotes.'],
      [production_lead, 'I have added those requirements and will share the updated comparison after the warehouse visit.']
    ].each do |actor, body|
      CommentService.create(comment: Comment.new(parent: discussion, body: body), actor: actor)
    end

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_profile
    _group, coordinator, = create_manual_oatmilk_cooperative
    sign_in coordinator
    redirect_to '/profile'
  end

  def setup_manual_oatmilk_merge_accounts
    _group, coordinator, = create_manual_oatmilk_cooperative
    gmail_account = create_manual_oatmilk_merge_gmail_account
    sign_in gmail_account
    redirect_to '/profile'
  end

  def setup_manual_oatmilk_merge_verification_email
    _group, coordinator, = create_manual_oatmilk_cooperative
    gmail_account = create_manual_oatmilk_merge_gmail_account

    MergeUsersService.send_merge_verification_email(
      actor: gmail_account,
      target_email: coordinator.email
    )
    sign_in coordinator
    last_email(to: coordinator)
  end

  def setup_manual_oatmilk_email_settings
    _group, coordinator, = create_manual_oatmilk_cooperative
    sign_in coordinator
    redirect_to '/email_preferences'
  end

  def setup_manual_oatmilk_email_settings_with_push
    _group, coordinator, = create_manual_oatmilk_cooperative
    sign_in coordinator
    create_manual_oatmilk_push_subscription
    redirect_to '/email_preferences'
  end

  def setup_manual_oatmilk_proposal_invitation_email
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    recipient = User.find_by!(email: 'samira@oatmilk.example')
    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')

    ActionMailer::Base.deliveries.clear
    deliver_manual_oatmilk_notification_email(
      kind: 'poll_announced',
      subject: poll,
      actor: coordinator,
      recipient: recipient
    )
    last_email(to: recipient)
  end

  def setup_manual_oatmilk_proposal_outcome_email
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')

    StanceService.update(
      stance: poll.stances.latest.find_by!(participant: production_lead),
      actor: production_lead,
      params: {
        choice: {poll.poll_options.first.name => 1},
        reason: 'The trial gives us enough time to test the return and washing process.'
      }
    )
    StanceService.update(
      stance: poll.stances.latest.find_by!(participant: sales_lead),
      actor: sales_lead,
      params: {
        choice: {poll.poll_options.second.name => 1},
        reason: 'I can support the trial once the cafe collection dates are confirmed.'
      }
    )
    PollService.close(poll: poll, actor: coordinator)
    outcome = OutcomeService.create(
      outcome: Outcome.new(
        poll: poll,
        statement: 'Run the six-week bottle trial with three cafes and review the return rate, washing time, and transport cost each week.'
      ),
      actor: coordinator
    )

    ActionMailer::Base.deliveries.clear
    deliver_manual_oatmilk_notification_email(
      kind: 'outcome_created',
      subject: outcome.created_topic_item,
      actor: coordinator,
      recipient: production_lead
    )
    last_email(to: production_lead)
  end

  def setup_manual_oatmilk_digest_email
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')

    Topic.where(group_id: group.id).where.not(id: discussion.topic_id).update_all(last_activity_at: 2.days.ago)
    reader = TopicReader.for(topic: discussion.topic, user: coordinator)
    reader.viewed!([[0, discussion.topic.reload.last_sequence_id]])

    notification_items = []
    CommentService.create(
      comment: Comment.new(parent: discussion, body: 'Jamie, could you confirm the cafe collection schedule before the bottle trial begins?'),
      actor: production_lead
    ) { |topic_item| notification_items << [topic_item, production_lead, 'user_mentioned'] }
    CommentService.create(
      comment: Comment.new(parent: discussion, body: 'I added the latest return-rate figures and the questions from the cafe teams.'),
      actor: sales_lead
    ) { |topic_item| notification_items << [topic_item, sales_lead, 'comment_replied_to'] }

    notification_items.each do |topic_item, actor, kind|
      notification = Notification.create!(kind: kind, subject: topic_item, actor: actor)
      NotificationDelivery.create!(
        notification: notification,
        recipient: coordinator,
        channel: 'in_app',
        delivered_at: Time.current,
        translation_values: {name: actor.name, title: discussion.title}
      )
    end

    DigestMailer.digest(coordinator.id, 1.hour.ago).deliver_now
    last_email(to: coordinator)
  end

  def setup_manual_oatmilk_notifications
    group, coordinator, discussion = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')
    schedule_discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    mention_comment = Comment.new(
      parent: discussion,
      body: 'Alex, could you confirm the cafe collection schedule before the trial begins?'
    )
    CommentService.create(comment: mention_comment, actor: production_lead)

    sales_lead.notifications.delete_all
    [
      {
        kind: 'new_discussion',
        subject: schedule_discussion,
        actor: coordinator,
        title: schedule_discussion.title,
        created_at: 2.hours.ago
      },
      {
        kind: 'poll_announced',
        subject: poll,
        actor: coordinator,
        title: poll.title,
        poll_type: I18n.t('poll_types.proposal'),
        created_at: 1.hour.ago
      },
      {
        kind: 'user_mentioned',
        subject: mention_comment,
        actor: production_lead,
        title: discussion.title,
        created_at: 5.minutes.ago
      }
    ].each do |attributes|
      create_delivered_notification(
        kind: attributes.fetch(:kind),
        subject: attributes.fetch(:subject),
        actor: attributes.fetch(:actor),
        recipient: sales_lead,
        created_at: attributes.fetch(:created_at),
        translation_values: {
          name: attributes.fetch(:actor).name,
          title: attributes.fetch(:title),
          poll_type: attributes[:poll_type]
        }.compact
      )
    end

    sign_in sales_lead
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_bookmarks
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    comment = discussion.comments.first
    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')
    voter = User.find_by!(email: 'samira@oatmilk.example')
    stance = Stance.find_by!(poll: poll, participant: voter, latest: true)

    StanceService.update(
      stance: stance,
      actor: voter,
      params: {
        choice: {poll.poll_options.first.name => 1},
        reason: 'The six-week trial gives us enough time to measure returns and cleaning work.'
      }
    )
    PollService.close(poll: poll, actor: coordinator)
    outcome = Outcome.new(
      poll: poll,
      statement: 'We will run the bottle trial with three cafes and review the results after six weeks.'
    )
    OutcomeService.create(outcome: outcome, actor: coordinator)

    [discussion, comment, poll, stance, outcome].each do |bookmarkable|
      Bookmark.create!(user: coordinator, bookmarkable: bookmarkable)
    end

    sign_in coordinator
    redirect_to '/bookmarks'
  end

  def setup_manual_oatmilk_thread_navigation
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    discussion.update!(
      description: <<~HTML,
        <p>Several cafe customers have asked whether we can supply oat milk in returnable glass bottles. This thread is for working through the practical questions before we decide whether to run a trial. 🥛</p>
        <h2>Collection schedule</h2>
        <p>Plan weekly collections across the three participating cafes and confirm who tracks bottle return rates.</p>
        <h2>Deposit and washing</h2>
        <p>Confirm deposit guidance, washing capacity, and food-safety checks for every returned batch.</p>
      HTML
      description_format: 'html'
    )
    commenter = User.find_by!(email: 'alex@oatmilk.example')
    12.times do |index|
      CommentService.create(
        comment: Comment.new(
          parent: discussion,
          body: "Bottle trial update #{index + 1}: record the collection and washing observations for the weekly review."
        ),
        actor: commenter
      )
    end
    reader = TopicReader.for(user: coordinator, topic: discussion.topic)
    reader.read_ranges = [[0, 1]]
    reader.last_read_at = 1.hour.ago
    reader.save!

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_signed_out
    create_manual_oatmilk_cooperative
    sign_out
    redirect_to dashboard_path
  end

  def setup_manual_oatmilk_login_token
    _group, coordinator, = create_manual_oatmilk_cooperative
    login_token = LoginToken.create!(user: coordinator)
    sign_out
    redirect_to login_token_path(login_token.token)
  end

  def setup_manual_oatmilk_chatbot
    group, coordinator, = create_manual_oatmilk_cooperative
    create_manual_oatmilk_chatbot(group, coordinator)
    sign_in coordinator

    if params[:view] == 'poll'
      poll = group.polls.find_by!(title: 'Run a six-week returnable bottle trial')
      redirect_to poll_path(poll)
    else
      redirect_to group_path(group)
    end
  end

  # The comment, in another language, with its translation into the language
  # being captured, so translated manual screenshots need no live translation
  # service.
  MANUAL_TRANSLATED_COMMENT = {
    'en' => 'I can ask three cafes to track how many bottles are returned each week.',
    'es' => 'Puedo pedir a tres cafeterías que registren cuántas botellas se devuelven cada semana.',
    'pt_BR' => 'Posso pedir a três cafés que registrem quantas garrafas são devolvidas por semana.',
    'fr' => 'Je peux demander à trois cafés de noter combien de bouteilles sont rapportées chaque semaine.',
    'de' => 'Ich kann drei Cafés bitten zu erfassen, wie viele Flaschen jede Woche zurückgegeben werden.',
    'it' => 'Posso chiedere a tre caffè di registrare quante bottiglie vengono restituite ogni settimana.',
    'nl_NL' => 'Ik kan drie cafés vragen bij te houden hoeveel flessen er elke week worden teruggebracht.',
    'ru' => 'Я могу попросить три кафе отмечать, сколько бутылок возвращают каждую неделю.',
    'uk' => 'Я можу попросити три кав’ярні відстежувати, скільки пляшок повертають щотижня.',
    'be' => 'Я магу папрасіць тры кавярні адзначаць, колькі бутэлек вяртаюць кожны тыдзень.',
    'fi' => 'Voin pyytää kolmea kahvilaa seuraamaan, montako pulloa palautetaan joka viikko.',
    'hu' => 'Megkérhetek három kávézót, hogy kövessék, hetente hány üveget hoznak vissza.',
    'he' => 'אפשר לבקש משלושה בתי קפה לעקוב אחרי מספר הבקבוקים שמוחזרים בכל שבוע.',
    'ja' => '3つのカフェに、毎週返却されるボトルの数を記録してもらえます。'
  }.freeze

  def setup_manual_oatmilk_translated_comment
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    target = Rails.env.test? ? ENV.fetch('DOCS_SCREENSHOT_APP_LOCALE', 'en') : 'en'
    source = target == 'es' ? 'pt_BR' : 'es'
    comment = discussion.comments.first
    comment.update_columns(
      body: MANUAL_TRANSLATED_COMMENT.fetch(source),
      content_locale: TranslationService.locale_for_google(source)
    )
    Translation.create!(
      translatable: comment,
      language: TranslationService.locale_for_google(target),
      fields: {'body' => MANUAL_TRANSLATED_COMMENT.fetch(target, MANUAL_TRANSLATED_COMMENT.fetch('en'))}
    )

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_formatting
    group, coordinator, = create_manual_oatmilk_cooperative
    params.fetch(:key, 0).to_i.times do |index|
      DiscussionService.create(
        params: {
          group_id: group.id,
          title: "Formatting draft #{index + 1}",
          description: 'A placeholder used to keep screenshot editor drafts isolated.'
        },
        actor: coordinator
      )
    end
    discussion = DiscussionService.create(
      params: {
        group_id: group.id,
        title: 'Returnable bottles for cafe customers',
        description: 'Use formatting to make the returnable bottle trial easy to scan.',
        allow_reactions: true
      },
      actor: coordinator
    )

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_at_linking
    group, admin, main_discussion = create_manual_oatmilk_cooperative
    main_discussion.update!(
      description: <<~HTML,
        <p>Several cafe customers have asked whether we can supply oat milk in returnable glass bottles.</p>
        <h2 id="collection-schedule">Collection schedule</h2>
        <p>Plan weekly collections across the three participating cafes.</p>
        <h2 id="deposit-and-washing">Deposit and washing</h2>
        <p>Confirm deposit guidance and food-safety washing records for every returned batch.</p>
      HTML
      description_format: 'html'
    )

    subgroup = Group.new(
      name: 'Bottle Trial Board',
      description: '<h2>Trial milestones</h2><p>Oversee the returnable bottle trial and report back to the cooperative.</p>',
      description_format: 'html',
      parent: group,
      group_privacy: 'closed',
      is_visible_to_parent_members: true,
      parent_members_can_see_discussions: true,
      creator: admin
    )
    GroupService.create(group: subgroup, actor: admin)

    current_discussion = DiscussionService.create(
      params: {
        group_id: subgroup.id,
        title: 'Cafe partner onboarding checklist',
        description: 'Track what each cafe needs before the first returnable bottle delivery.'
      },
      actor: admin
    )

    sign_in admin
    redirect_to discussion_path(current_discussion)
  end

  def setup_manual_oatmilk_direct_discussions
    _group, coordinator, = create_manual_oatmilk_cooperative
    participants = User.where(email: ['samira@oatmilk.example', 'alex@oatmilk.example'])
    DiscussionService.create(
      params: {
        title: 'Cafe bottle collection check-in',
        description: 'Coordinate collection dates directly with the people managing the returnable bottle trial.',
        recipient_user_ids: participants.pluck(:id)
      },
      actor: coordinator
    )

    sign_in coordinator
    redirect_to '/direct'
  end

  def setup_manual_oatmilk_join_group
    group, = create_manual_oatmilk_cooperative
    group.update!(discussion_privacy_options: 'public_only')
    visitor = create_manual_oatmilk_member(
      name: 'Riley Thompson',
      email: 'riley@oatmilk.example'
    )

    sign_in visitor
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_membership_request
    group, coordinator, = create_manual_oatmilk_cooperative
    group.update!(
      membership_granted_upon: 'approval',
      request_to_join_prompt: 'Tell us how you are connected to local food production or cooperative work.'
    )
    applicant = create_manual_oatmilk_member(
      name: 'Riley Thompson',
      email: 'riley@oatmilk.example'
    )
    MembershipRequestService.create(
      membership_request: MembershipRequest.new(
        group: group,
        introduction: 'I coordinate deliveries for a local cafe and would like to help with the returnable bottle trial.'
      ),
      actor: applicant
    )

    sign_in coordinator
    redirect_to group_membership_requests_path(group)
  end

  def setup_manual_oatmilk_pending_membership_request
    group, _coordinator, applicant, = create_manual_oatmilk_membership_request_state

    sign_in applicant
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_declined_membership_request
    group, coordinator, applicant, request = create_manual_oatmilk_membership_request_state
    MembershipRequestService.decline(
      membership_request: request,
      actor: coordinator,
      decline_reason: 'Please tell us which cafe you work with and how you would like to contribute.'
    )

    sign_in applicant
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_ignored_membership_request
    group, coordinator, applicant, request = create_manual_oatmilk_membership_request_state
    MembershipRequestService.ignore(membership_request: request, actor: coordinator)

    sign_in applicant
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_invitations
    group, coordinator, = create_manual_oatmilk_invitations

    sign_in coordinator
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_subgroup_invitations
    _group, coordinator, subgroups = create_manual_oatmilk_invitations

    sign_in coordinator
    redirect_to group_path(subgroups.first)
  end

  def setup_manual_oatmilk_closed_subgroup
    _group, coordinator, subgroup, = create_manual_oatmilk_closed_subgroup

    sign_in coordinator
    redirect_to group_path(subgroup)
  end

  def setup_manual_oatmilk_closed_subgroup_admin
    _group, _coordinator, subgroup, subgroup_creator = create_manual_oatmilk_closed_subgroup

    sign_in subgroup_creator
    redirect_to group_path(subgroup)
  end

  def setup_manual_oatmilk_closed_subgroup_member
    _group, coordinator, subgroup, = create_manual_oatmilk_closed_subgroup
    subgroup.add_member!(coordinator)

    sign_in coordinator
    redirect_to group_path(subgroup)
  end

  def setup_manual_oatmilk_delegates
    group, coordinator = create_manual_oatmilk_cooperative
    mark_manual_oatmilk_delegates(group)

    sign_in coordinator
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_delegate_poll
    group, coordinator = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    mark_manual_oatmilk_delegates(group)

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_unreleased_email
    group, coordinator = create_manual_oatmilk_cooperative
    create_pending_email(
      group: group,
      headers: {
        to: "#{group.handle}@#{ENV.fetch('REPLY_HOSTNAME', 'localhost')}",
        from: 'Taylor Brooks <taylor@bottles.example>',
        subject: 'Returnable bottle collection proposal'
      },
      body_html: '<p>Could we arrange a collection schedule for returned bottles?</p>',
      body_text: 'Could we arrange a collection schedule for returned bottles?'
    )

    sign_in coordinator
    redirect_to group_emails_path(group)
  end

  def setup_manual_oatmilk_participation_report
    group, coordinator = create_manual_oatmilk_cooperative
    group.update_column(:created_at, 9.months.ago)
    Topic.where(group_id: group.id).order(:id).each do |topic|
      occurred_at = 1.month.ago.change(hour: 12)
      topic.update_column(:created_at, occurred_at)
      topic.topicable.update_column(:created_at, occurred_at)
      Poll.where(topic_id: topic.id).update_all(created_at: occurred_at)
    end
    group.discussions.first.comments.update_all(created_at: 1.month.ago.change(hour: 12))
    add_manual_oatmilk_participation_report_data(group: group, coordinator: coordinator)

    sign_in coordinator
    redirect_to "/report/?group_ids=#{group.id}&start_on=#{9.months.ago.strftime('%Y-%m')}"
  end

  def setup_manual_oatmilk_new_discussion
    group, coordinator = create_manual_oatmilk_cooperative
    group.tags.create!(name: 'Sustainability', color: '#2e7d32')
    group.tags.create!(name: 'Packaging', color: '#1565c0')

    sign_in coordinator
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_tags
    group, coordinator, discussion = create_manual_oatmilk_cooperative
    group.tags.create!(name: 'Cafe partnerships', color: '#6a1b9a')
    group.tags.create!(name: 'Packaging', color: '#1565c0')
    group.tags.create!(name: 'Sustainability', color: '#2e7d32')
    discussion.created_topic_item.update!(tags: ['Cafe partnerships', 'Packaging'])
    group.discussions.find_by!(title: 'Weekly production schedule').created_topic_item.update!(tags: ['Sustainability'])

    sign_in coordinator
    redirect_to group_path(group)
  end

  def setup_manual_oatmilk_tasks
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    add_manual_oatmilk_tasks(discussion, coordinator)

    sign_in coordinator
    redirect_to '/tasks'
  end

  def setup_manual_oatmilk_task_discussion
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    add_manual_oatmilk_tasks(discussion, coordinator)

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_example
    group, coordinator, = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    kind = params.require(:kind)

    example = manual_oatmilk_example(kind)
    discussion = DiscussionService.create(
      params: {
        group_id: group.id,
        title: example.fetch(:title),
        description: example.fetch(:description),
        description_format: 'html',
        private: false,
        allow_reactions: true
      },
      actor: coordinator
    )

    Array(example[:comments]).zip([production_lead, sales_lead]).each do |body, actor|
      CommentService.create(comment: Comment.new(parent: discussion, body: body), actor: actor)
    end

    if example[:poll]
      poll_data = example.fetch(:poll)
      poll = PollService.create(
        params: {
          topic_id: discussion.topic_id,
          title: poll_data.fetch(:title),
          details: poll_data.fetch(:details),
          poll_type: poll_data.fetch(:type),
          poll_option_names: poll_data.fetch(:options),
          opening_at: Time.current,
          closing_at: 1.week.from_now
        },
        actor: coordinator
      )

      # One member is left without a vote, so the results show a Not voted row.
      Array(example[:votes]).zip([production_lead, coordinator]).each do |(option, reason), voter|
        option_name = (poll.poll_options.find_by(icon: option) || poll.poll_options.find_by!(name: option)).name
        StanceService.update(
          stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
          actor: voter,
          params: {choice: {option_name => 1}, reason: reason}
        )
      end

      if example[:outcome]
        PollService.close(poll: poll, actor: coordinator)
        OutcomeService.create(
          outcome: Outcome.new(poll: poll, statement: example.fetch(:outcome)),
          actor: coordinator
        )
      end
    end

    sign_in coordinator
    redirect_to discussion_path(discussion)
  end

  def setup_manual_oatmilk_outcome
    _group, coordinator, discussion = create_manual_oatmilk_cooperative
    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')
    # The outcome reports an approval, so the closed results need votes that support it.
    {
      coordinator => ['agree', 'The trial budget is practical and includes the expected washing costs.'],
      User.find_by!(email: 'samira@oatmilk.example') => ['agree', 'The production plan includes enough time for washing checks.'],
      User.find_by!(email: 'alex@oatmilk.example') => ['abstain', 'I will support whatever the production team decides.']
    }.each do |voter, (option, reason)|
      StanceService.update(
        stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
        actor: voter,
        params: {choice: {poll.poll_options.find_by!(icon: option).name => 1}, reason: reason}
      )
    end
    PollService.close(poll: poll, actor: coordinator)

    if params[:published] == '1'
      OutcomeService.create(
        outcome: Outcome.new(
          poll: poll,
          review_on: 6.months.from_now.to_date,
          statement: 'The cooperative approved the six-week returnable bottle trial. Jamie will confirm the cafe collection schedule, and we will review return rates and washing time when the trial ends.'
        ),
        actor: coordinator
      )
    end

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_invite_poll
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')

    subgroup = Group.new(
      name: 'Bottle Trial Board',
      description: 'Oversee the returnable bottle trial and report back to the cooperative.',
      parent: group,
      group_privacy: 'closed',
      creator: coordinator
    )
    GroupService.create(group: subgroup, actor: coordinator)
    subgroup.add_member!(production_lead)
    subgroup.add_member!(sales_lead)
    mark_manual_oatmilk_delegates(group)
    create_manual_oatmilk_chatbot(group, coordinator)

    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: 'Approve the bottle trial responsibilities',
        details: '<p>Before the six-week returnable bottle trial begins, we need to agree who is responsible for each part of the work.</p><p><strong>Samira</strong> will oversee bottle washing and food-safety checks. <strong>Alex</strong> will confirm the cafe collection schedule, and Jamie will keep the weekly return-rate report.</p><p>Please check that these responsibilities cover the work and that each person has enough time to carry them out. We will review the arrangement after the first two weeks.</p>',
        details_format: 'html',
        poll_type: 'proposal',
        poll_option_names: %w[agree abstain disagree],
        specified_voters_only: true,
        opening_at: Time.current,
        closing_at: 1.week.from_now
      },
      actor: coordinator
    )

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_quorum
    group, coordinator, discussion = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    operations_lead = create_manual_oatmilk_member(
      name: 'Taylor Reed',
      email: 'taylor@oatmilk.example'
    )
    finance_lead = create_manual_oatmilk_member(
      name: 'Morgan Price',
      email: 'morgan@oatmilk.example'
    )
    group.add_member!(operations_lead)
    group.add_member!(finance_lead)

    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')
    poll.update!(quorum_pct: 60)
    PollService.invite(
      poll: poll, actor: coordinator,
      params: {recipient_user_ids: [operations_lead.id, finance_lead.id], notify_recipients: false}
    )

    vote_share = params[:vote_share] == '1'
    if vote_share
      poll.poll_options.find_by!(icon: 'agree').update!(
        test_operator: 'gte',
        test_percent: 75,
        test_against: 'voter_percent'
      )
    end

    votes = params.fetch(:votes, 0).to_i.clamp(0, vote_share ? 5 : 3)
    vote_plan = if vote_share
      [
        [coordinator, 'agree', 'The trial budget is practical and includes the expected washing costs.'],
        [production_lead, 'agree', 'The production plan includes enough time for washing checks.'],
        [sales_lead, 'agree', 'The cafe partners have confirmed the deposit amount.'],
        [operations_lead, 'disagree', 'We should allow more for replacement bottles.'],
        [finance_lead, 'agree', 'The collection budget is within the trial allocation.']
      ]
    else
      [
        [coordinator, 'agree', 'The trial budget is practical and includes the expected washing costs.'],
        [production_lead, 'disagree', 'We should allow more for replacement bottles.'],
        [sales_lead, 'agree', 'The cafe partners have confirmed the deposit amount.']
      ]
    end
    vote_plan.first(votes).each do |voter, option, reason|
      stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
      poll_option = poll.poll_options.find_by!(icon: option)
      StanceService.update(
        stance: stance,
        actor: voter,
        params: {
          choice: {poll_option.name => 1},
          reason: reason
        }
      )
    end

    sign_in coordinator
    redirect_to params[:view] == 'edit' ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  # The electorate has total vote weight 6. Partial turnout gives Agree one person
  # with weight 2, Disagree three people with weight 1, and pending weight 3.
  # This distinguishes headcount, weighted support, and weighted quorum.
  def setup_manual_oatmilk_vote_weights
    group, coordinator, discussion = create_manual_oatmilk_cooperative
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    board_member = create_manual_oatmilk_member(name: 'Priya Nair', email: 'priya@oatmilk.example')
    treasurer = create_manual_oatmilk_member(name: 'Tom Walker', email: 'tom@oatmilk.example')
    operations_coordinator = create_manual_oatmilk_member(name: 'Lena Fischer', email: 'lena@oatmilk.example')
    [board_member, treasurer, operations_coordinator].each { |member| group.add_member!(member) }
    {
      coordinator => ['Board chair', 2],
      board_member => ['Board member', 2],
      treasurer => ['Treasurer', 1],
      production_lead => ['Production lead', 1],
      sales_lead => ['Sales lead', 0],
      operations_coordinator => ['Operations coordinator', 0]
    }.each do |member, (title, weight)|
      membership = group.memberships.active.find_by!(user: member)
      membership.update!(title: title, weight: weight)
      MembershipService.update_user_titles(membership.id)
    end

    poll = discussion.polls.find_by!(title: 'Run a six-week returnable bottle trial')
    PollService.invite(
      poll: poll, actor: coordinator,
      params: {recipient_user_ids: [board_member.id, treasurer.id, operations_coordinator.id], notify_recipients: false}
    )
    poll.update!(weighted_voting: true, quorum_pct: 60)
    if %w[1 partial].include?(params[:votes])
      votes = [
        [coordinator, 'agree'], [treasurer, 'agree'], [board_member, 'disagree'],
        [production_lead, 'disagree'], [sales_lead, 'disagree'], [operations_coordinator, 'disagree']
      ]
      if params[:votes] == 'partial'
        votes.reject! { |voter, _| [board_member, treasurer].include?(voter) }
      end
      votes.each do |voter, icon|
        option = poll.poll_options.find_by!(icon: icon)
        StanceService.update(
          stance: poll.stances.latest.find_by!(participant: voter),
          actor: voter,
          params: {choice: {option.name => 1}}
        )
      end
    end

    sign_in coordinator
    redirect_to case params[:view]
    when 'group' then group_path(group)
    when 'edit' then "/p/#{poll.key}/edit"
    else poll_path(poll)
    end
  end

  def setup_manual_oatmilk_stv
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    voters = [
      coordinator,
      User.find_by!(email: 'samira@oatmilk.example'),
      User.find_by!(email: 'alex@oatmilk.example')
    ]
    [
      ['Taylor Reed', 'taylor@oatmilk.example'],
      ['Morgan Price', 'morgan@oatmilk.example'],
      ['Riley Thompson', 'riley@oatmilk.example'],
      ['Casey Nguyen', 'casey@oatmilk.example'],
      ['Jordan Williams', 'jordan@oatmilk.example'],
      ['Avery Brown', 'avery@oatmilk.example'],
      ['Robin Singh', 'robin@oatmilk.example']
    ].each do |name, email|
      member = create_manual_oatmilk_member(name: name, email: email)
      group.add_member!(member)
      voters << member
    end

    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: 'Elect the reusable packaging committee',
        details: 'Rank the candidates who should oversee bottle deposits, collection, washing, and the review of the six-week trial.',
        poll_type: 'stv',
        poll_option_names: ['Samira Patel', 'Alex Morgan', 'Taylor Reed', 'Morgan Price', 'Riley Thompson'],
        stv_seats: 3,
        stv_method: 'scottish',
        stv_quota: 'droop',
        opening_at: Time.current,
        closing_at: 1.week.from_now
      },
      actor: coordinator
    )
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: voters.map(&:id)},
      actor: coordinator
    )

    if params[:results] == '1'
      ballots = [
        ['Samira Patel', 'Alex Morgan', 'Morgan Price', 'Taylor Reed', 'Riley Thompson'],
        ['Samira Patel', 'Alex Morgan', 'Morgan Price', 'Riley Thompson', 'Taylor Reed'],
        ['Samira Patel', 'Alex Morgan', 'Morgan Price', 'Taylor Reed', 'Riley Thompson'],
        ['Samira Patel', 'Morgan Price', 'Alex Morgan', 'Riley Thompson', 'Taylor Reed'],
        ['Samira Patel', 'Morgan Price', 'Alex Morgan', 'Taylor Reed', 'Riley Thompson'],
        ['Alex Morgan', 'Morgan Price', 'Samira Patel', 'Riley Thompson', 'Taylor Reed'],
        ['Alex Morgan', 'Morgan Price', 'Riley Thompson', 'Samira Patel', 'Taylor Reed'],
        ['Morgan Price', 'Alex Morgan', 'Samira Patel', 'Riley Thompson', 'Taylor Reed'],
        ['Taylor Reed', 'Morgan Price', 'Alex Morgan', 'Samira Patel', 'Riley Thompson'],
        ['Riley Thompson', 'Morgan Price', 'Alex Morgan', 'Samira Patel', 'Taylor Reed']
      ]
      voters.zip(ballots).each do |voter, ranking|
        stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
        StanceService.update(
          stance: stance,
          actor: voter,
          params: {
            choice: ranking.each_with_index.to_h { |name, index| [name, index + 1] },
            reason: 'I ranked the candidates according to the skills needed for the bottle trial.'
          }
        )
      end
      PollService.close(poll: poll, actor: coordinator)
    end

    if params[:outcome] == '1'
      OutcomeService.create(
        outcome: Outcome.new(
          poll: poll,
          statement: 'Samira Patel, Alex Morgan, and Morgan Price are elected to the reusable packaging committee. Their term starts on 1 November, and the committee meets for the first time that week.'
        ),
        actor: coordinator
      )
    end

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_new_poll
    group, coordinator, = create_manual_oatmilk_cooperative

    sign_in coordinator
    redirect_to "/p/new?template_key=#{params.require(:poll_type)}&group_id=#{group.id}"
  end

  def setup_manual_oatmilk_discussion_templates
    group, coordinator, = create_manual_oatmilk_cooperative
    create_manual_oatmilk_discussion_template(group: group, coordinator: coordinator)

    sign_in coordinator
    redirect_to "/discussion_templates/?group_id=#{group.id}"
  end

  def setup_manual_oatmilk_discussion_template_form
    group, coordinator, = create_manual_oatmilk_cooperative
    template = create_manual_oatmilk_discussion_template(group: group, coordinator: coordinator)

    sign_in coordinator
    redirect_to "/discussion_templates/#{template.id}"
  end

  def setup_manual_oatmilk_discussion_from_template
    group, coordinator, = create_manual_oatmilk_cooperative
    template = create_manual_oatmilk_discussion_template(group: group, coordinator: coordinator)

    sign_in coordinator
    redirect_to "/d/new?template_id=#{template.id}&group_id=#{group.id}"
  end

  def setup_manual_oatmilk_meeting_poll
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    voters = [
      coordinator,
      User.find_by!(email: 'samira@oatmilk.example'),
      User.find_by!(email: 'alex@oatmilk.example')
    ]
    [['Taylor Reed', 'taylor@oatmilk.example'], ['Morgan Price', 'morgan@oatmilk.example']].each do |name, email|
      member = create_manual_oatmilk_member(name: name, email: email)
      group.add_member!(member)
      voters << member
    end

    meeting_day = 1.week.from_now.beginning_of_day
    times = [
      meeting_day + 10.hours,
      meeting_day + 14.hours,
      meeting_day + 1.day + 10.hours,
      meeting_day + 2.days + 14.hours
    ]
    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: 'Schedule the bottle trial planning meeting',
        details: 'Choose the times you can meet to confirm cafe collections, washing checks, and responsibilities for the six-week trial.',
        poll_type: 'meeting',
        poll_option_names: times.map(&:iso8601),
        meeting_duration: 90,
        opening_at: Time.current,
        closing_at: 4.days.from_now
      },
      actor: coordinator
    )
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: voters.map(&:id)},
      actor: coordinator
    )

    scores = [
      [2, 2, 1, 0],
      [2, 1, 2, 0],
      [1, 2, 2, 0],
      [0, 2, 1, 2],
      [0, 1, 2, 2]
    ]
    votes = params[:mode] == 'vote' ? 4 : 5
    voters.last(votes).zip(scores.last(votes)).each do |voter, values|
      stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
      StanceService.update(
        stance: stance,
        actor: voter,
        params: {
          choice: poll.poll_options.zip(values).to_h { |option, score| [option.name, score] },
          reason: 'I can rearrange other work if the most popular time is selected.'
        }
      )
    end
    PollService.close(poll: poll, actor: coordinator) if params[:mode] == 'closed'

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_opt_in
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    volunteers = [
      coordinator,
      User.find_by!(email: 'samira@oatmilk.example'),
      User.find_by!(email: 'alex@oatmilk.example')
    ]
    [['Taylor Reed', 'taylor@oatmilk.example'], ['Morgan Price', 'morgan@oatmilk.example']].each do |name, email|
      member = create_manual_oatmilk_member(name: name, email: email)
      group.add_member!(member)
      volunteers << member
    end

    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: 'Join the reusable packaging working group',
        details: 'We need three people to coordinate bottle deposits, cafe collections, washing checks, and the review of the six-week trial.',
        poll_type: 'count',
        poll_option_names: %w[accept decline],
        agree_target: 3,
        opening_at: Time.current,
        closing_at: 1.week.from_now
      },
      actor: coordinator
    )
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: volunteers.map(&:id)},
      actor: coordinator
    )
    [[coordinator, 'accept'], [volunteers[1], 'accept'], [volunteers[2], 'decline']].each do |voter, icon|
      stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
      option = poll.poll_options.find_by!(icon: icon == 'accept' ? 'agree' : 'disagree')
      StanceService.update(
        stance: stance,
        actor: voter,
        params: {choice: {option.name => 1}, reason: icon == 'accept' ? 'I can help coordinate the trial.' : 'I cannot commit enough time this month.'}
      )
    end

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_poll_type
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    voters = [
      coordinator,
      User.find_by!(email: 'samira@oatmilk.example'),
      User.find_by!(email: 'alex@oatmilk.example')
    ]
    [['Taylor Reed', 'taylor@oatmilk.example'], ['Morgan Price', 'morgan@oatmilk.example']].each do |name, email|
      member = create_manual_oatmilk_member(name: name, email: email)
      group.add_member!(member)
      voters << member
    end

    poll_type = params.require(:poll_type)
    config = manual_oatmilk_poll_type_config.fetch(poll_type)
    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: config.fetch(:title),
        details: config.fetch(:details),
        poll_type: poll_type,
        poll_option_names: config.fetch(:options),
        choice_count_min: config[:choice_count_min],
        choice_count_max: config[:choice_count_max],
        points_per_voter: config[:points_per_voter],
        score_min: config[:score_min],
        score_max: config[:score_max],
        opening_at: Time.current,
        closing_at: 1.week.from_now
      }.compact,
      actor: coordinator
    )
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: voters.map(&:id)},
      actor: coordinator
    )

    if params[:mode].in?(%w[results closed outcome])
      config.fetch(:votes).zip(voters).each do |choice, voter|
        stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
        StanceService.update(
          stance: stance,
          actor: voter,
          params: {choice: choice, reason: config.fetch(:reason)}
        )
      end
    end

    if params[:mode].in?(%w[closed outcome])
      PollService.close(poll: poll, actor: coordinator)
    end

    if params[:mode] == 'outcome'
      OutcomeService.create(
        outcome: Outcome.new(
          poll: poll,
          statement: manual_oatmilk_poll_type_outcome(poll_type)
        ),
        actor: coordinator
      )
    end

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_poll_template_form
    group, coordinator, = create_manual_oatmilk_cooperative
    sign_in coordinator
    query = "group_id=#{group.id}"
    query += "&template_key=#{params[:template_key]}" if params[:template_key].present?
    redirect_to "/poll_templates/new?#{query}"
  end

  def setup_manual_oatmilk_custom_poll_template
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    template = create_manual_oatmilk_poll_template(group: group, coordinator: coordinator)
    template.hide! if params[:hidden].present?
    sign_in coordinator

    if params[:view] == 'edit'
      redirect_to "/poll_templates/#{template.id}/edit"
    elsif params[:view] == 'new'
      redirect_to "/poll_templates/new?template_id=#{template.id}&group_id=#{group.id}"
    elsif params[:view] == 'list'
      redirect_to "/p/new?group_id=#{group.id}"
    else
      redirect_to discussion_path(discussion)
    end
  end

  def setup_manual_oatmilk_advice_template
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    template = create_manual_oatmilk_advice_template(group: group, coordinator: coordinator)
    sign_in coordinator
    if params[:view] == 'form'
      redirect_to "/p/new?template_key=#{template.id}&group_id=#{group.id}"
    else
      redirect_to discussion_path(discussion)
    end
  end

  def setup_manual_oatmilk_advice_poll
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    voters = [
      coordinator,
      User.find_by!(email: 'samira@oatmilk.example'),
      User.find_by!(email: 'alex@oatmilk.example')
    ]
    template = create_manual_oatmilk_advice_template(group: group, coordinator: coordinator)
    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: 'Choose a bottle washing supplier',
        details: 'We need advice about capacity, food-safety records, water use, and support before selecting a supplier for the returnable bottle trial.',
        poll_type: template.poll_type,
        poll_template_id: template.id,
        choice_count_min: template.choice_count_min,
        choice_count_max: template.choice_count_max,
        points_per_voter: template.points_per_voter,
        poll_options_attributes: manual_oatmilk_poll_options_attributes(template),
        opening_at: Time.current,
        closing_at: 1.week.from_now
      },
      actor: coordinator
    )
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: voters.map(&:id)},
      actor: coordinator
    )

    if params[:mode] == 'results'
      [[voters[1], 'Agree'], [voters[2], 'Agree']].each do |voter, option_name|
        stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
        StanceService.update(
          stance: stance,
          actor: voter,
          params: {
            choice: {option_name => 1},
            reason: 'Confirm service response times and batch-record support before signing the supplier agreement.'
          }
        )
      end
    end

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_consent_process
    group, admin, = create_manual_oatmilk_cooperative
    poll = PollService.create(params: {
      group_id: group.id,
      title: 'Require two approvals for payments over $2,000',
      details: '<p><strong>Proposed policy change</strong><br>Require two members to approve any payment over $2,000, starting next month.</p><p><strong>Reason for the change</strong><br>We currently rely on one person to check large payments. A second approval will help catch mistakes and keep spending within the budget agreed by the group.</p><p><strong>Consent check</strong><br>Jamie will document the approval steps and arrange a backup approver. We will review the policy after three months. Please raise any risks that need addressing before we adopt it.</p>',
      details_format: 'html', poll_type: 'proposal', poll_option_name_format: 'plain',
      tags: ['Policy', 'Consent'], shuffle_options: false, stance_reason_required: 'required', opening_at: Time.current, closing_at: 7.days.from_now,
      poll_options_attributes: [
        {name: 'Consent', icon: 'agree', meaning: 'I support trying this policy change',
         prompt: 'How will this change help the group?'},
        {name: 'Consent with concerns', icon: 'abstain', meaning: 'I can work with this change and have concerns to record',
         prompt: 'What should we monitor or review?'},
        {name: 'Objection', icon: 'disagree', meaning: 'I see a risk the group needs to address before proceeding',
         prompt: 'What needs to change to address the risk?', test_operator: 'lte', test_percent: 0, test_against: 'score_percent'}
      ]
    }, actor: admin)
    sign_in admin
    redirect_to poll_path(poll)
  end

  def setup_manual_oatmilk_proposal_template_poll
    group, coordinator, = create_manual_oatmilk_cooperative
    discussion = group.discussions.find_by!(title: 'Weekly production schedule')
    voters = [
      coordinator,
      User.find_by!(email: 'samira@oatmilk.example'),
      User.find_by!(email: 'alex@oatmilk.example')
    ]
    template_key = params.require(:template)
    template = (PollTemplateService.default_templates + PollTemplateService.example_templates)
      .find { |item| item.key == template_key }
    raise ActiveRecord::RecordNotFound, "Unknown poll template #{template_key}" unless template

    poll_params = {
      topic_id: discussion.topic_id,
      title: manual_oatmilk_proposal_title(template_key),
      details: manual_oatmilk_proposal_details(template_key),
      poll_type: template.poll_type,
      poll_template_key: template.key,
      choice_count_min: template.choice_count_min,
      choice_count_max: template.choice_count_max,
      points_per_voter: template.points_per_voter,
      stance_reason_required: template.stance_reason_required,
      opening_at: Time.current,
      closing_at: 1.week.from_now
    }
    if template.poll_options.any?
      poll_params[:poll_options_attributes] = manual_oatmilk_poll_options_attributes(template)
    end
    poll = PollService.create(params: poll_params, actor: coordinator)
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: voters.map(&:id)},
      actor: coordinator
    )

    if params[:mode].in?(%w[results outcome]) && poll.poll_options.any?
      voters.each_with_index do |voter, index|
        stance = Stance.find_by!(poll: poll, participant: voter, latest: true)
        option = poll.poll_options[index % [poll.poll_options.length, 3].min]
        StanceService.update(
          stance: stance,
          actor: voter,
          params: {
            choice: {option.name => 1},
            reason: manual_oatmilk_proposal_reason(template_key, index)
          }
        )
      end
    end

    if params[:mode] == 'outcome'
      PollService.close(poll: poll, actor: coordinator)
      OutcomeService.create(
        outcome: Outcome.new(
          poll: poll,
          statement: manual_oatmilk_proposal_outcome(template_key)
        ),
        actor: coordinator
      )
    end

    sign_in coordinator
    redirect_to poll_path(poll)
  end

  # A single fictional story shared by the marketing tour's six captures.
  def setup_website_tour
    group, coordinator, discussion = create_manual_oatmilk_cooperative
    group.update!(handle: nil)
    group.add_admin!(User.find_by!(email: 'samira@oatmilk.example'))
    names = ['Robin Ellis', 'Morgan Lee', 'Jess Rivera', 'Taylor Brooks', 'Casey Wilson', 'Drew Campbell', 'Avery Singh', 'Riley Moore', 'Chris Adams']
    names.each_with_index do |name, index|
      group.add_member!(create_manual_oatmilk_member(name: name, email: "tour#{index}@oatmilk.example"))
    end
    discussion.update!(
      title: 'Should we trial returnable bottles?',
      description: '<p>Three local cafes have asked for our oat milk in returnable glass bottles. Could we try it for six weeks?</p><p>Let’s work out collection days, washing capacity, and the deposit before we vote.</p>',
      description_format: 'html'
    )
    CommentService.create(
      comment: Comment.new(parent: discussion, body: 'Tuesday collections fit our delivery route. Each cafe will need two crates for empty bottles.'),
      actor: User.find_by!(email: 'samira@oatmilk.example')
    )
    poll = discussion.polls.first!
    if params[:stage] == 'discuss'
      conversation = DiscussionService.create(params: {group_id: group.id, title: discussion.title, description: discussion.description, description_format: 'html', private: false}, actor: discussion.author)
      discussion.comments.order(:id).each do |comment|
        CommentService.create(comment: Comment.new(parent: conversation, body: comment.body), actor: comment.author)
      end
      sign_in coordinator
      return redirect_to discussion_path(conversation)
    end
    poll.update!(
      title: 'Approve a six-week returnable bottle trial',
      details: '<p>Supply three cafes with returnable bottles for six weeks. Collect empties every Tuesday and track return rates, washing time, and costs.</p><p>Review the results together before deciding whether to continue.</p>',
      details_format: 'html'
    )
    voters = [coordinator] + group.members.where.not(id: coordinator.id).order(:id).to_a
    PollService.invite(poll: poll, params: {recipient_user_ids: voters.map(&:id)}, actor: coordinator)
    if params[:stage].in?(%w[vote outcome])
      voters.each_with_index do |voter, index|
        option = poll.poll_options.order(:priority)[index == 10 ? 1 : (index == 11 ? 2 : 0)].name
        reason = case index
                 when 0 then 'A small trial makes sense. I can coordinate the Tuesday collections.'
                 when 10 then 'I’ll leave this to the people running the trial.'
                 when 11 then 'I’m concerned about washing capacity during our busiest weeks.'
                 else ['The cafes are keen to try this.', 'Six weeks will give us useful return-rate data.', 'Happy to help with the washing and bottle checks.'][index % 3]
                 end
        stance = StanceService.update(stance: poll.stances.latest.find_by!(participant: voter), actor: voter,
                             params: {choice: {option => 1}, reason: reason})
        raise stance.errors.full_messages.join(', ') if stance.errors.any?
      end
    end
    if params[:stage] == 'outcome'
      PollService.close(poll: poll, actor: coordinator)
      OutcomeService.create(outcome: Outcome.new(poll: poll,
        statement: 'We’ll run the six-week trial with three cafes. Jamie will coordinate Tuesday collections; Samira will check washing capacity each week. We’ll review return rates and costs together before continuing.'), actor: coordinator)
    end
    sign_in coordinator
    redirect_to case params[:stage]
                when 'group', 'invite' then group_path(group)
                when 'discuss' then discussion_path(discussion)
                else poll_path(poll)
                end
  end

  private

  def create_manual_oatmilk_membership_request_state
    group, coordinator, = create_manual_oatmilk_cooperative
    group.update!(membership_granted_upon: 'approval')
    applicant = create_manual_oatmilk_member(
      name: 'Riley Thompson',
      email: 'riley@oatmilk.example'
    )
    request = MembershipRequestService.create(
      membership_request: MembershipRequest.new(
        group: group,
        introduction: 'I coordinate deliveries for a local cafe and would like to help with the returnable bottle trial.'
      ),
      actor: applicant
    )

    [group, coordinator, applicant, request]
  end

  def create_manual_oatmilk_discussion_template(group:, coordinator:)
    DiscussionTemplateService.ensure_templates_materialized(group)
    group.tags.find_or_create_by!(name: 'Bottle trial') { |tag| tag.color = '#1565c0' }
    poll_template_ids = %w[check consent].map do |key|
      source = PollTemplateService.built_in_templates.find { |template| template.key == key }
      create_manual_oatmilk_poll_template_copy(source: source, group: group, coordinator: coordinator).id
    end

    DiscussionTemplate.create!(
      group: group,
      author: coordinator,
      position: -1,
      process_name: 'Bottle trial review',
      process_subtitle: 'Review evidence and agree changes after each trial cycle',
      process_introduction: 'Use this process after each trial cycle to review the evidence before deciding what to change.',
      process_introduction_format: 'html',
      title: 'Returnable bottle trial review',
      title_placeholder: 'Name the trial cycle and review date',
      description: <<~HTML,
        <p>Review the latest return rates, washing records, cafe feedback, and transport costs.</p>
        <p><strong>Before commenting:</strong></p>
        <ul><li>Read the weekly trial report</li><li>Identify evidence for any proposed change</li><li>Note who would be affected</li></ul>
        <p>We will use a Sense check to identify revisions, followed by Consent when the updated plan is ready.</p>
      HTML
      description_format: 'html',
      tags: ['Bottle trial'],
      recipient_audience: 'group',
      poll_template_keys_or_ids: poll_template_ids,
      polls_one_at_a_time: true,
      comment_length_max: 500
    )
  end

  def create_manual_oatmilk_poll_template_copy(source:, group:, coordinator:)
    PollTemplate.create!(
      group: group,
      author: coordinator,
      poll_type: source.poll_type,
      process_name: source.process_name,
      process_subtitle: source.process_subtitle,
      process_introduction: source.process_introduction,
      process_introduction_format: source.process_introduction_format,
      title: source.title,
      title_placeholder: source.title_placeholder,
      details: source.details,
      details_format: source.details_format,
      reason_prompt: source.reason_prompt,
      outcome_statement: source.outcome_statement,
      default_duration_in_days: source.default_duration_in_days,
      choice_count_min: source.choice_count_min,
      choice_count_max: source.choice_count_max,
      points_per_voter: source.points_per_voter,
      stance_reason_required: source.stance_reason_required,
      poll_options: source.poll_options,
      tags: source.tags
    )
  end

  def manual_oatmilk_poll_options_attributes(template)
    template.poll_options.each_with_index.map do |option, priority|
      option.slice('name', 'icon', 'meaning', 'prompt').merge(priority: priority)
    end
  end

  def manual_oatmilk_proposal_title(template_key)
    {
      'advice' => 'Choose a bottle washing supplier',
      'consent' => 'Start the returnable bottle trial next month',
      'consensus' => 'Adopt the cooperative bottle return standard',
      'check' => 'Is the bottle trial plan ready for final review?',
      'majority' => 'Approve the returnable bottle trial budget',
      'gradients_of_agreement' => 'Support the proposed cafe collection schedule',
      'question' => 'Questions about the returnable bottle trial'
    }.fetch(template_key)
  end

  # Each outcome follows from the votes cast above: Jamie, Samira, and Alex
  # choose the first, second, and third options in turn.
  # Each outcome follows from the votes in manual_oatmilk_poll_type_config.
  def manual_oatmilk_poll_type_outcome(poll_type)
    {
      'poll' => 'Cafe collections will get the most time at the planning meeting. The washing workflow and return-rate reporting will share the remaining time, with the washing workflow first.',
      'score' => 'We will run the trial at Central Station cafe, which had the highest average score. If Central Station cannot take part, we will choose between Riverside market and University food court, which tied for second.',
      'dot_vote' => 'The strategy review will spend the most time on financial sustainability, followed by staff development. The other three areas will share one session.',
      'ranked_choice' => 'We will order the 500 ml amber bottle for the trial. If the supplier cannot deliver it in time, we will use the 500 ml clear bottle.'
    }.fetch(poll_type)
  end

  def manual_oatmilk_proposal_outcome(template_key)
    {
      'check' => 'The plan needs changes before final review. Jamie will confirm supplier response times and add a weekly return-rate review, then run a Sense check on the revised plan next week.',
      'advice' => 'I have chosen Riverside Wash as our bottle washing supplier. Following the advice, their contract includes a one-day response time for faults. Deliveries start on 3 November.',
      'consent' => "Samira's objection is resolved: the supplier has confirmed a one-day response time for faults. The trial starts on 3 November. Jamie is responsible for the collection schedule, and we will review return rates when the six weeks end.",
      'consensus' => "We have not reached consensus yet. Alex's concern will be addressed by adding a weekly return-rate review to the standard. Jamie will share the revised standard for another Consensus proposal on 20 October."
    }.fetch(template_key, 'The cooperative will proceed with the returnable bottle trial and review collection and washing data after six weeks.')
  end

  def manual_oatmilk_proposal_details(_template_key)
    "Review the collection schedule, deposit guidance, washing workflow, food-safety checks, and return-rate reporting before responding."
  end

  def manual_oatmilk_proposal_reason(_template_key, index)
    [
      'The collection schedule and washing checks are ready.',
      'Confirm supplier response times before launch.',
      'Add a weekly return-rate review during the trial.'
    ][index]
  end

  def create_manual_oatmilk_advice_template(group:, coordinator:)
    source = PollTemplateService.example_templates.find { |item| item.key == 'advice' }
    PollTemplate.create!(
      group: group,
      author: coordinator,
      poll_type: source.poll_type,
      process_name: source.process_name,
      process_subtitle: source.process_subtitle,
      process_introduction: source.process_introduction,
      title: source.title,
      title_placeholder: source.title_placeholder,
      details: source.details,
      reason_prompt: source.reason_prompt,
      outcome_statement: source.outcome_statement,
      default_duration_in_days: source.default_duration_in_days,
      choice_count_min: source.choice_count_min,
      choice_count_max: source.choice_count_max,
      points_per_voter: source.points_per_voter,
      stance_reason_required: source.stance_reason_required,
      poll_options: source.poll_options,
      tags: source.tags
    )
  end

  def create_manual_oatmilk_poll_template(group:, coordinator:)
    PollTemplate.create!(
      group: group,
      author: coordinator,
      poll_type: 'proposal',
      process_name: 'Policy change consent process',
      process_subtitle: 'Reach consent on changes to group policies',
      process_introduction: '<p>Use this process when a proposed change affects group policies or member responsibilities.</p><p>Before opening voting, explain the change, who it affects, and any risks or limits.</p><p>A policy change passes when no objections remain. Work with anyone who objects to address the risk and amend the proposal as needed.</p>',
      process_introduction_format: 'html',
      title: 'Policy change: [short description]',
      title_placeholder: 'Name the policy and proposed change',
      details: '<p><strong>Proposed policy change</strong><br>Describe what would change and who would be affected.</p><p><strong>Reason for the change</strong><br>Explain the problem this addresses and any risks or limits.</p><p><strong>Consent check</strong><br>Give consent if the proposal is good enough and safe to try. If you object, explain the risk and suggest a change.</p>',
      details_format: 'html',
      tags: ['Policy', 'Consent'], shuffle_options: false, stance_reason_required: 'required',
      reason_prompt: 'Explain your response and suggest any changes needed',
      outcome_statement: '<p>Record the agreed policy change, who will implement it, and when it will be reviewed.</p>',
      default_duration_in_days: 7,
      poll_options: [
        {name: 'Consent', icon: 'agree', meaning: 'I support trying this policy change', prompt: 'How will this change help the group?'},
        {name: 'Consent with concerns', icon: 'abstain', meaning: 'I can work with this change and have concerns to record', prompt: 'What should we monitor or review?'},
        {name: 'Objection', icon: 'disagree', meaning: 'I see a risk the group needs to address before proceeding', prompt: 'What needs to change to address the risk?', test_operator: 'lte', test_percent: 0, test_against: 'score_percent'}
      ]
    )
  end

  def manual_oatmilk_poll_type_config
    {
      'poll' => {
        title: 'Which bottle trial topics need the most meeting time?',
        details: 'Choose up to two topics for the Oatmilk Cooperative planning meeting. We will use the result to set the agenda.',
        options: ['Cafe collection schedule', 'Bottle deposit amount', 'Washing workflow', 'Return-rate reporting'],
        choice_count_min: 1,
        choice_count_max: 2,
        votes: [
          {'Cafe collection schedule' => 1, 'Washing workflow' => 1},
          {'Cafe collection schedule' => 1, 'Bottle deposit amount' => 1},
          {'Washing workflow' => 1, 'Return-rate reporting' => 1},
          {'Cafe collection schedule' => 1, 'Return-rate reporting' => 1}
        ],
        reason: 'These topics affect every cafe collection, so we should confirm them together before the trial starts.'
      },
      'score' => {
        title: 'Score possible locations for the bottle trial',
        details: 'Score each location from 0 (unsuitable) to 10 (ideal) for the six-week trial.',
        options: ['Central Station cafe', 'Riverside market', 'University food court', 'Harbour offices'],
        score_min: 0,
        score_max: 10,
        votes: [
          {'Central Station cafe' => 8, 'Riverside market' => 6, 'University food court' => 7, 'Harbour offices' => 5},
          {'Central Station cafe' => 7, 'Riverside market' => 8, 'University food court' => 6, 'Harbour offices' => 6},
          {'Central Station cafe' => 9, 'Riverside market' => 7, 'University food court' => 8, 'Harbour offices' => 4},
          {'Central Station cafe' => 6, 'Riverside market' => 7, 'University food court' => 7, 'Harbour offices' => 6}
        ],
        reason: 'I scored customer access highly and reduced scores where storage or transport may constrain collections.'
      },
      'dot_vote' => {
        title: "Set priorities for next year's strategy review",
        details: 'Allocate ten points across the areas that should receive the most time in our annual strategy review.',
        options: ['Member participation', 'Financial sustainability', 'Products and services', 'Environmental impact', 'Staff development'],
        points_per_voter: 10,
        votes: [
          {'Member participation' => 3, 'Financial sustainability' => 3, 'Environmental impact' => 2, 'Staff development' => 2},
          {'Member participation' => 2, 'Financial sustainability' => 4, 'Products and services' => 2, 'Environmental impact' => 2},
          {'Member participation' => 2, 'Financial sustainability' => 3, 'Products and services' => 1, 'Staff development' => 4},
          {'Financial sustainability' => 2, 'Products and services' => 2, 'Environmental impact' => 3, 'Staff development' => 3}
        ],
        reason: 'I gave more time to member participation and financial sustainability because both need decisions before we set next year’s priorities.'
      },
      'ranked_choice' => {
        title: 'Rank the bottle designs for the trial',
        details: 'Rank the four bottle designs in the order the cooperative should consider them for the trial.',
        options: ['500 ml amber bottle', '500 ml clear bottle', '750 ml amber bottle', '1 litre clear bottle'],
        choice_count_min: 4,
        votes: [
          {'500 ml amber bottle' => 4, '500 ml clear bottle' => 3, '750 ml amber bottle' => 2, '1 litre clear bottle' => 1},
          {'500 ml clear bottle' => 4, '500 ml amber bottle' => 3, '1 litre clear bottle' => 2, '750 ml amber bottle' => 1},
          {'750 ml amber bottle' => 4, '500 ml clear bottle' => 3, '500 ml amber bottle' => 2, '1 litre clear bottle' => 1},
          {'500 ml amber bottle' => 4, '750 ml amber bottle' => 3, '500 ml clear bottle' => 2, '1 litre clear bottle' => 1}
        ],
        reason: 'I ranked the designs by handling, storage, and compatibility with the existing washing equipment.'
      }
    }
  end

  def add_manual_oatmilk_tasks(discussion, coordinator)
    discussion.update!(
      description_format: 'html',
      description: <<~HTML
        <p>Checklist for preparing the returnable bottle trial:</p>
        <ul data-type="taskList">
          <li data-type="taskItem" data-checked="false">
            <p>Confirm bottle washer capacity with suppliers <span class="mention" data-mention-id="#{coordinator.username}">@#{coordinator.name}</span></p>
          </li>
          <li data-type="taskItem" data-checked="true">
            <p>Share cafe collection dates <span class="mention" data-mention-id="#{coordinator.username}">@#{coordinator.name}</span></p>
          </li>
          <li data-type="taskItem" data-checked="false" data-dismissed="true">
            <p>Order disposable paper sample cups <span class="mention" data-mention-id="#{coordinator.username}">@#{coordinator.name}</span></p>
          </li>
        </ul>
      HTML
    )
  end

  def manual_oatmilk_example(kind)
    examples = {
      'meeting_focus' => {
        title: 'Plan our September production meeting',
        description: '<p>What should we focus on at our September production meeting?</p><p>Add agenda items that need the whole cooperative’s attention.</p>',
        comments: [
          'Please include bottle-return rates from the three cafe partners.',
          'I would like ten minutes to compare delivery schedules for the trial.'
        ]
      },
      'meeting_agenda' => {
        title: 'September production meeting agenda',
        description: '<p><strong>Meeting focus:</strong> preparing the six-week returnable bottle trial.</p><ul><li>Cafe collection schedule</li><li>Washing capacity and food-safety checks</li><li>Transport costs and responsibilities</li></ul>',
        poll: {
          title: 'I have read the agenda and will attend',
          details: 'Confirm that you have reviewed the agenda before the meeting.',
          type: 'count',
          options: %w[accept decline]
        }
      },
      'meeting_minutes' => {
        title: 'September meeting minutes and actions',
        description: '<p>Thanks for a focused meeting. The minutes record the collection timetable, washing trial, and assigned follow-up tasks.</p>',
        poll: {
          title: 'Approve the September meeting minutes',
          details: 'Confirm that the minutes accurately record our decisions and actions.',
          type: 'proposal',
          options: %w[agree abstain disagree block]
        }
      },
      'document_introduce' => {
        title: 'Develop a reusable packaging policy',
        description: '<p>We need a shared policy for bottle deposits, collection, washing, and replacement. Add requirements or risks that the first draft should cover.</p>',
        comments: [
          'The policy should explain who records damaged or missing bottles.',
          'Cafe partners need a simple collection checklist and a named contact.'
        ]
      },
      'document_integrate' => {
        title: 'Reusable packaging policy — first draft',
        description: '<p>The first draft includes the feedback about deposits, damaged bottles, collection records, and cafe support.</p><p>Please read it and indicate whether the policy is ready for final editing.</p>',
        poll: {
          title: 'Is the reusable packaging policy on the right track?',
          details: 'Use this sense check to identify anything that needs more work.',
          type: 'check',
          options: %w[looks_good not_sure concerned]
        }
      },
      'document_approval' => {
        title: 'Approve the reusable packaging policy',
        description: '<p>Feedback from the cooperative and cafe partners is now incorporated. The policy is ready for formal approval.</p>',
        poll: {
          title: 'Adopt the reusable packaging policy',
          details: 'Approve the policy for the six-week trial and review it when the trial ends.',
          type: 'proposal',
          options: %w[agree abstain disagree block]
        }
      },
      'document_outcome' => {
        title: 'Approve the reusable packaging policy',
        description: '<p>Feedback from the cooperative and cafe partners is now incorporated. The policy is ready for formal approval.</p>',
        poll: {
          title: 'Adopt the reusable packaging policy',
          details: 'Approve the policy for the six-week trial and review it when the trial ends.',
          type: 'proposal',
          options: %w[agree abstain disagree block]
        },
        outcome: 'The reusable packaging policy was approved for the six-week trial. We will review it with cafe partners when the trial ends.'
      },
      'board_minutes' => {
        title: 'October board meeting',
        description: '<p>Agenda, papers, and minutes for the October board meeting.</p>',
        poll: {
          title: 'Accept the minutes of the October board meeting',
          details: "Please read the minutes and note your actions.\n\nVote **Accept** if the minutes and actions are correct, or **Review** if there is anything to discuss.",
          type: 'poll',
          options: %w[Accept Review]
        },
        votes: [
          ['Accept', 'Thanks. I have started on my actions.'],
          ['Accept', '']
        ]
      },
      'board_report' => {
        title: 'October board reports',
        description: '<p>The finance and operations reports for the October board meeting. Ask questions here before the meeting.</p>',
        poll: {
          title: 'Approve the quarterly financial statements',
          details: "Vote **Agree** if you approve the financial statements, or **Disagree** if you have questions.\n\nChange your vote once your questions are answered.",
          type: 'proposal',
          options: %w[agree abstain disagree block]
        },
        votes: [
          ['disagree', 'Why is the washing cost higher than last quarter?'],
          ['agree', '']
        ]
      },
      'board_funding' => {
        title: 'Funding application to the Community Food Trust',
        description: '<p>The Community Food Trust has invited us to apply for a grant toward the returnable bottle trial.</p><p>The draft application covers the washing equipment, the cafe collection runs, and six months of reporting.</p><p>Please read the draft and raise any risks before we submit it.</p>',
        comments: [
          'The reporting schedule looks manageable alongside the trial.'
        ],
        poll: {
          title: "Let's apply for the Community Food Trust grant",
          details: 'Tell us if you see any risks, and where the application could be stronger.',
          type: 'check',
          options: %w[looks_good not_sure concerned]
        },
        votes: [
          ['agree', 'The budget matches the trial plan.'],
          ['abstain', 'I would like a second quote for the washing equipment.']
        ]
      },
      'thread_raise_issue' => {
        title: 'Choosing a bottle washing supplier',
        description: '<p>Our current washing setup cannot handle the expected return volume. We need to compare local suppliers before the bottle trial begins.</p><p>Share capacity, water-use, food-safety, and support requirements here.</p>',
        comments: [
          'I can request capacity and water-use figures from two suppliers.',
          'I will ask the cafe partners about their preferred collection days.'
        ]
      }
    }

    examples.fetch(kind)
  end

  def create_manual_oatmilk_closed_subgroup
    group, coordinator = create_manual_oatmilk_cooperative
    subgroup_creator = User.find_by!(email: 'samira@oatmilk.example')
    subgroup = Group.new(
      key: 'oatmilkpackaging',
      name: 'Packaging Working Group',
      description: 'Coordinate packaging suppliers, bottle returns, and labelling.',
      parent: group,
      group_privacy: 'closed',
      creator: subgroup_creator
    )
    GroupService.create(group: subgroup, actor: subgroup_creator, skip_authorize: true)

    [group, coordinator, subgroup, subgroup_creator]
  end

  def create_manual_oatmilk_invitations
    group, coordinator = create_manual_oatmilk_cooperative

    subgroups = ['Packaging Working Group', 'Cafe Partnerships'].map do |name|
      subgroup = Group.new(
        name: name,
        parent: group,
        group_privacy: 'secret',
        members_can_add_members: true,
        creator: coordinator
      )
      GroupService.create(group: subgroup, actor: coordinator)
      subgroup.add_admin!(coordinator)
      subgroup
    end

    ['casey@oatmilk.example', 'morgan@oatmilk.example'].each do |email|
      Membership.create!(
        user: User.new(email: email),
        group: group,
        inviter: coordinator,
        accepted_at: nil
      )
    end

    [group, coordinator, subgroups]
  end

  def create_manual_oatmilk_chatbot(group, coordinator)
    chatbot = Chatbot.new(
      group: group,
      author: coordinator,
      kind: 'webhook',
      webhook_kind: 'slack',
      name: 'Oatmilk Cooperative chat',
      server: 'https://hooks.example.com/services/oatmilk/cooperative/docs',
      event_kinds: [],
      notification_only: false
    )
    chatbot.save!(validate: false)
    chatbot
  end

  def mark_manual_oatmilk_delegates(group)
    group.memberships.joins(:user).where(users: {email: [
      'samira@oatmilk.example',
      'alex@oatmilk.example'
    ]}).update_all(delegate: true)
  end

  # Build a sizeable but deterministic history that resembles a growing working
  # group. Recent months have more active people, while delegates retain clear
  # high, medium, and low participation tiers. Every action and tag series is
  # populated so this scenario can drive both manual screenshots and testing.
  def add_manual_oatmilk_participation_report_data(group:, coordinator:)
    production_lead = User.find_by!(email: 'samira@oatmilk.example')
    sales_lead = User.find_by!(email: 'alex@oatmilk.example')
    baseline_poll = group.polls.find_by!(title: 'Run a six-week returnable bottle trial')
    baseline_stance = baseline_poll.stances.latest.find_by!(participant: production_lead)
    StanceService.update(
      stance: baseline_stance,
      actor: production_lead,
      params: {
        choice: { baseline_poll.poll_options.first.name => 1 },
        reason: 'The trial is ready to proceed.'
      }
    )
    participant_profiles = [
      [production_lead, 8, 'New Zealand', 'Production'],
      [sales_lead, 8, 'Australia', 'Cafe partnerships'],
      ['Taylor Reed', 'taylor@oatmilk.example', 7, 'United Kingdom', 'Operations'],
      ['Morgan Price', 'morgan.price@oatmilk.example', 7, 'New Zealand', 'Finance'],
      ['Casey Nguyen', 'casey@oatmilk.example', 6, 'Vietnam', 'Quality'],
      ['Jordan Williams', 'jordan@oatmilk.example', 5, 'United States', 'Distribution'],
      ['Avery Brown', 'avery@oatmilk.example', 4, 'Canada', 'Production'],
      ['Robin Singh', 'robin.singh@oatmilk.example', 4, 'India', 'Cafe partnerships'],
      ['Mia Thompson', 'mia@oatmilk.example', 3, 'New Zealand', 'Operations'],
      ['Noah Wilson', 'noah@oatmilk.example', 2, 'Australia', 'Finance'],
      ['Sofia Garcia', 'sofia@oatmilk.example', 1, 'Spain', 'Quality'],
      ['Eli Martin', 'eli@oatmilk.example', 1, 'United Kingdom', 'Distribution']
    ]
    participants = participant_profiles.map do |profile|
      user, activity_count, country, tag = if profile.first.is_a?(User)
        profile
      else
        name, email, count, profile_country, profile_tag = profile
        [create_manual_oatmilk_member(name: name, email: email), count, profile_country, profile_tag]
      end
      group.add_member!(user) unless group.members.include?(user)
      { user: user, activity_count: activity_count, country: country, tag: tag }
    end

    coordinator.update_column(:country, 'New Zealand')
    passive_profiles = [
      ['Harper Lee', 'harper@oatmilk.example', 'New Zealand'],
      ['Jess Rivera', 'jess@oatmilk.example', 'Australia'],
      ['Theo Evans', 'theo@oatmilk.example', 'United Kingdom'],
      ['Amelia King', 'amelia@oatmilk.example', 'Canada'],
      ['Lucas Silva', 'lucas@oatmilk.example', 'Brazil'],
      ['Isla Campbell', 'isla@oatmilk.example', 'New Zealand'],
      ['Hugo Dubois', 'hugo@oatmilk.example', 'France'],
      ['Zara Ahmed', 'zara@oatmilk.example', 'Pakistan'],
      ['Oliver Smith', 'oliver@oatmilk.example', 'Australia'],
      ['Grace Kim', 'grace@oatmilk.example', 'South Korea'],
      ['Ben Clarke', 'ben@oatmilk.example', 'New Zealand'],
      ['Freya Jensen', 'freya@oatmilk.example', 'Denmark']
    ]
    passive_profiles.each do |name, email, country|
      member = create_manual_oatmilk_member(name: name, email: email)
      member.update_column(:country, country)
      group.add_member!(member)
    end

    # This data set creates many events in a short time. Keep them visible in
    # the app without enqueueing email or push deliveries for scenario users.
    group.members.update_all(volume_email_default: User.volume_email_defaults[:quiet], volume_push_default: User.volume_push_defaults[:quiet])
    group.memberships.update_all(volume_email: Membership.volume_emails[:quiet], volume_push: Membership.volume_pushes[:quiet])
    TopicReader.where(user_id: group.member_ids).update_all(
      volume_email: TopicReader.volume_emails[:quiet],
      volume_push: TopicReader.volume_pushes[:quiet]
    )

    tag_colors = ['#1565c0', '#2e7d32', '#ef6c00', '#6a1b9a', '#00838f', '#c62828']
    participants.map { |profile| profile.fetch(:tag) }.uniq.zip(tag_colors).each do |tag, color|
      group.tags.create!(name: tag, color: color)
    end

    participants.each do |profile|
      profile.fetch(:user).update_column(:country, profile.fetch(:country))
      group.membership_for(profile.fetch(:user)).update!(delegate: true)
    end

    authored_counts = Hash.new(0)
    8.times.reverse_each do |index|
      active_profiles = participants.select { |profile| profile.fetch(:activity_count) > index }
      occurred_at = (index + 1).months.ago.change(hour: 12)
      month_name = occurred_at.strftime('%B')
      thread_count = if index < 2
        3
      elsif index < 4
        2
      else
        1
      end

      thread_count.times do |thread_index|
        author_profile = active_profiles.min_by { |profile| authored_counts[profile.fetch(:user).id] }
        author = author_profile.fetch(:user)
        authored_counts[author.id] += 1
        tag = participants.fetch((index * 2 + thread_index) % participants.length).fetch(:tag)
        month_name = occurred_at.strftime('%B')
        discussion = DiscussionService.create(
          params: {
            group_id: group.id,
            title: "#{tag} review for #{month_name}",
            description: "Review the month's #{tag.downcase} work and agree the next practical steps.",
            tags: [tag]
          },
          actor: author
        )
        comments = active_profiles.map do |profile|
          CommentService.create(
            comment: Comment.new(parent: discussion, body: "I have reviewed the #{tag.downcase} figures and added my follow-up for #{month_name}."),
            actor: profile.fetch(:user)
          )
        end
        poll = PollService.create(
          params: {
            topic_id: discussion.topic_id,
            title: "Confirm the #{tag.downcase} plan for #{month_name}",
            poll_type: 'proposal',
            poll_option_names: %w[agree abstain disagree],
            opening_at: Time.current,
            closing_at: 1.week.from_now
          },
          actor: author
        )
        PollService.invite(
          poll: poll,
          params: { recipient_user_ids: active_profiles.map { |profile| profile.fetch(:user).id } },
          actor: coordinator
        )
        option = poll.poll_options.find_by!(icon: 'agree')
        issued_stances = active_profiles.map do |profile|
          Stance.find_by!(poll: poll, participant: profile.fetch(:user), latest: true)
        end
        cast_stances = active_profiles.each_with_index.filter_map do |profile, participant_index|
          next if participant_index.positive? && (participant_index + index + thread_index).remainder(5).zero?

          user = profile.fetch(:user)
          stance = Stance.find_by!(poll: poll, participant: user, latest: true)
          StanceService.update(
            stance: stance,
            actor: user,
            params: { choice: { option.name => 1 }, reason: 'The plan is practical and ready to proceed.' }
          )
          stance
        end
        PollService.close(poll: poll, actor: author)
        outcome = OutcomeService.create(
          outcome: Outcome.new(poll: poll, statement: "Proceed with the agreed #{tag.downcase} actions for #{month_name}."),
          actor: author
        )
        reactions = comments.zip(active_profiles).map do |comment, profile|
          Reaction.create!(reactable: comment, user: profile.fetch(:user), reaction: '+1')
        end

        discussion.topic.update_column(:created_at, occurred_at)
        discussion.update_column(:created_at, occurred_at)
        Comment.where(id: comments.map(&:id)).update_all(created_at: occurred_at)
        poll.update_column(:created_at, occurred_at)
        Stance.where(id: issued_stances.map(&:id)).update_all(created_at: occurred_at)
        Stance.where(id: cast_stances.map(&:id)).update_all(cast_at: occurred_at)
        outcome.update_column(:created_at, occurred_at)
        Reaction.where(id: reactions.map(&:id)).update_all(created_at: occurred_at)
      end
    end

    group.memberships.order(:id).each_with_index do |membership, index|
      membership.update_column(:created_at, (8 - (index % 8)).months.ago.change(hour: 10))
    end
  end

  def create_manual_oatmilk_cooperative
    coordinator = create_manual_oatmilk_member(
      name: 'Jamie Chen',
      email: 'jamie@oatmilk.example',
      avatar_filename: 'jamie-chen.png'
    )
    production_lead = create_manual_oatmilk_member(
      name: 'Samira Patel',
      email: 'samira@oatmilk.example',
      avatar_filename: 'samira-patel.png'
    )
    sales_lead = create_manual_oatmilk_member(
      name: 'Alex Morgan',
      email: 'alex@oatmilk.example',
      avatar_filename: 'alex-morgan.png'
    )

    group = Group.new(
      name: 'Oatmilk Cooperative',
      handle: 'oatmilk-cooperative',
      description: 'We make oat milk for local cafes and shops. We use Loomio to discuss our work and make decisions together.',
      group_privacy: 'closed',
      discussion_privacy_options: 'public_or_private',
      creator: coordinator
    )
    GroupService.create(group: group, actor: coordinator)
    group.cover_photo.attach(
      io: File.open(Rails.root.join('vue/tests/playwright/assets/avatars/oatmilk-cooperative-cover.jpg')),
      filename: 'oatmilk-cooperative-cover.jpg'
    )
    group.logo.attach(
      io: File.open(Rails.root.join('vue/tests/playwright/assets/avatars/oatmilk-cooperative-logo.png')),
      filename: 'oatmilk-cooperative-logo.png'
    )
    group.add_admin!(coordinator)
    group.add_member!(production_lead)
    group.add_member!(sales_lead)

    discussion = DiscussionService.create(
      params: {
        group_id: group.id,
        title: 'Returnable bottles for cafe customers',
        description: <<~HTML,
          <p>Several cafe customers have asked whether we can supply oat milk in returnable glass bottles. This thread is for working through the practical questions before we decide whether to run a trial. 🥛</p>
          <p><strong>We need a plan that cafe staff can explain easily</strong>, including the deposit, collection days, and what happens when a bottle is damaged or not returned.</p>
          <p>Please read the <a href="https://example.com/oatmilk-bottle-return-guide">draft bottle return guide</a> and add any questions about washing capacity, food-safety checks, transport costs, or weekly reporting.</p>
        HTML
        description_format: 'html',
        private: false,
        allow_reactions: true
      },
      actor: production_lead
    )

    CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: 'I can ask three cafes to track how many bottles are returned each week.'
      ),
      actor: sales_lead
    )

    poll = PollService.create(
      params: {
        topic_id: discussion.topic_id,
        title: 'Run a six-week returnable bottle trial',
        details: <<~HTML,
          <p>Supply returnable glass bottles to three cafe customers for six weeks, with one collection from each cafe every week.</p>
          <p><mark>Before launch, confirm the deposit guidance and the food-safety record for every washed batch.</mark></p>
          <table><thead><tr><th>Measure</th><th>Review</th></tr></thead><tbody><tr><td>Return rate</td><td>Weekly</td></tr><tr><td>Cleaning time</td><td>Each batch</td></tr><tr><td>Transport cost</td><td>End of trial</td></tr></tbody></table>
        HTML
        details_format: 'html',
        poll_type: 'proposal',
        poll_option_names: %w[agree abstain disagree],
        opening_at: Time.current,
        closing_at: 1.week.from_now
      },
      actor: coordinator
    )
    PollService.invite(
      poll: poll,
      params: {recipient_user_ids: [production_lead.id, sales_lead.id]},
      actor: coordinator
    )

    DiscussionService.create(
      params: {
        group_id: group.id,
        title: 'Weekly production schedule',
        description: <<~HTML,
          <p>Use this thread to plan production shifts and delivery days for the coming month, including the extra work required for the bottle trial.</p>
          <blockquote><p>Keep enough time between filling and dispatch for the food-safety checks.</p></blockquote>
          <p><em>Flag any shift that still needs cover</em>, and check the <a href="https://example.com/oatmilk-delivery-calendar">shared delivery calendar</a> before confirming a route.</p>
        HTML
        description_format: 'html',
        private: false
      },
      actor: coordinator
    )

    [group, coordinator, discussion]
  end

  def create_manual_oatmilk_member(name:, email:, avatar_filename: nil)
    user = User.create!(
      name: name,
      email: email,
      password: 'password',
      detected_locale: Rails.env.test? ? ENV.fetch('DOCS_SCREENSHOT_APP_LOCALE', 'en') : 'en',
      email_verified: true,
      legal_accepted: true,
      experiences: {changePicture: true, hideOnboarding: true, theme: params[:theme].presence || (Rails.env.test? ? ENV['DOCS_SCREENSHOT_THEME'].presence : nil) || 'light'}
    )

    if avatar_filename
      File.open(Rails.root.join('vue/tests/playwright/assets/avatars', avatar_filename)) do |avatar|
        user.uploaded_avatar.attach(io: avatar, filename: avatar_filename)
      end
      user.update!(avatar_kind: 'uploaded')
    end

    user
  end

  def deliver_manual_oatmilk_notification_email(kind:, subject:, actor:, recipient:)
    notification = Notification.create!(kind: kind, subject: subject, actor: actor)
    delivery = NotificationDelivery.create!(
      notification: notification,
      recipient: recipient,
      channel: 'email'
    )
    NotificationMailer.notification(delivery.id).deliver_now
    delivery.update!(delivered_at: Time.current)
  end

  def create_manual_oatmilk_push_subscription
    PushSubscriptionService.create_or_update!(
      session: Current.session,
      params: {
        endpoint: "https://updates.push.services.mozilla.com/wpush/v2/#{SecureRandom.hex(12)}",
        p256dh_key: SecureRandom.base64(32),
        auth_key: SecureRandom.base64(16),
        name: 'Firefox on laptop'
      },
      user_agent: 'Mozilla/5.0 Firefox/142.0'
    )
  end

  def create_manual_oatmilk_merge_gmail_account
    create_manual_oatmilk_member(
      name: 'Jamie Chen',
      email: 'jamie.chen@gmail.example',
      avatar_filename: 'jamie-chen.png'
    )
  end
end
