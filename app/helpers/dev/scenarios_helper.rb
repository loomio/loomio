module Dev::ScenariosHelper
  include Dev::FakeDataHelper

  def saved_discussion_with_created_topic_item(group:)
    saved(fake_discussion(group: group)).tap do |discussion|
      discussion.create_missing_created_topic_item! unless discussion.created_topic_item
    end
  end

  def poll_created_scenario(params)
    group = create_group_with_members

    discussion = DiscussionService.create(params: {group_id: group.id, title: "Some discussion", private: true}, actor: group.members.first)

    actor = group.admins.first
    user  = saved(fake_user(time_zone: "America/New_York", auto_translate: params[:auto_translate].present?))

    group.add_member! user if !params[:guest]
    group.add_admin! user if params[:admin]

    poll = PollService.create(
      params: fake_poll_params(
        topic_id: (discussion.topic_id unless params[:standalone]),
        group_id: group.id,
        poll_type: params[:poll_type],
        hide_results: (params[:hide_results] || :off),
        draft: params[:draft],
        anonymous: !!params[:anonymous]),
      actor: actor)

    if params[:guest]
      recipients = {recipient_emails: [user.email], notify_recipients: true}
      PollService.invite(poll: poll, params: recipients, actor: actor)
    end

    {
      discussion: discussion,
      group: group,
      observer: user,
      poll: poll,
      title: poll.title,
      actor: actor
    }
  end

  def poll_vote_conversation_scenario(params)
    scenario = poll_created_scenario(params.merge(hide_results: 'off'))
    poll = scenario[:poll]
    actor = scenario[:actor]
    poll.topic.update!(max_depth: 2)
    stance = poll.stances.latest.find_by!(participant: actor)
    StanceService.update(stance: stance, actor: actor,
      params: {choice: poll.poll_options.first.name, reason: 'A vote ready for conversation'})
    reply = CommentService.create(comment: Comment.new(parent: stance, body: 'Existing reply under the vote'), actor: actor)
    CommentService.create(comment: Comment.new(parent: reply, body: 'Nested reply under the vote'), actor: actor)
    CommentService.create(comment: Comment.new(parent: poll, body: 'Direct comment under the poll'), actor: actor)
    CommentService.create(comment: Comment.new(parent: scenario[:discussion], body: 'Discussion comment outside the poll'), actor: actor)
    # Until-closed polls can contain conversations created before settings changed.
    poll.update!(hide_results: params[:hide_results])
    scenario
  end

  def poll_none_of_the_above_scenario(params)
    scenario = poll_created_scenario(params.merge(poll_type: "poll"))
    poll = scenario[:poll]
    poll.update!(show_none_of_the_above: true)
    stance = poll.stances.latest.find_by!(participant: scenario[:observer])
    StanceService.update(
      stance: stance,
      actor: scenario[:observer],
      params: { none_of_the_above: true, stance_choices_attributes: [] }
    )
    scenario
  end

  def poll_closed_scenario(params)
    observer = fake_user.tap(&:save!)
    group = create_group_with_members
    group.add_admin!(observer)
    poll = PollService.create(
      params: fake_poll_params(
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        group_id: group.id,
        draft: params[:draft]),
      actor: observer)
    stance = poll.stances.latest.find_by!(participant: observer)
    StanceService.update(stance: stance, actor: observer, params: cast_stance_params(poll))

    PollService.close(poll: poll, actor: observer)

    {
      observer: observer,
      group: group,
      actor: observer,
      title: poll.title,
      poll: poll
    }
  end

  def poll_legacy_anonymous_scenario(params)
    scenario = poll_closed_scenario(params.merge(anonymous: false))
    poll = scenario[:poll]
    option = poll.poll_options.first

    StanceChoice.where(stance_id: poll.stance_ids).delete_all
    Stance.where(poll_id: poll.id).delete_all
    poll.update_columns(
      anonymous: true,
      vote_count_eligible: 1,
      vote_count_uncast: 0
    )
    ballot = AnonymousBallot.create!(
      id: SecureRandom.uuid,
      poll: poll,
      anonymous_ballot_choices_attributes: [{poll_option: option, score: 1}]
    )
    LegacyAnonymousVoteReason.create!(
      anonymous_ballot: ballot,
      body: "A plain text reason retained from the legacy vote"
    )
    option.update_counts!
    poll.reload

    scenario
  end

  def poll_user_mentioned_scenario(params)
    scenario = poll_created_scenario(params)
    voter    = saved(fake_user)
    group_member = saved(fake_user)
    scenario[:poll].group.add_member!(voter)
    scenario[:poll].group.add_member!(group_member)

    stance = Stance.find_by(poll: scenario[:poll], participant: voter, latest: true)

    params = cast_stance_params(scenario[:poll])
    params[:reason] = "<p><span class='mention' data-mention-id='#{group_member.username}'>@#{group_member.name}</span></p>"
    params[:reason_format] = "html"

    StanceService.update(stance: stance, actor: voter, params: params)

    scenario[:actor] = voter

    scenario.merge(observer: group_member)
  end

  def poll_stance_created_scenario(params)
    scenario = poll_created_scenario(params)
    voter    = saved(fake_user)
    scenario[:poll].group.add_member!(voter)

    # Ensure author gets email notifications by setting topic reader volume to loud
    topic = scenario[:poll].topic
    TopicReader.find_or_create_by!(topic: topic, user: scenario[:poll].author).set_volume!(email: 'loud', push: 'quiet') if topic

    stance = Stance.find_by(poll: scenario[:poll], participant: voter, latest: true)
    topic_item = nil
    StanceService.update(stance: stance, actor: voter, params: cast_stance_params(scenario[:poll])) { |created_topic_item| topic_item = created_topic_item }
    scenario[:stance] = topic_item.itemable
    scenario[:actor] = topic_item.itemable.participant
    scenario[:real_actor] = voter

    scenario.merge(observer: scenario[:poll].author, voter: voter)
  end

  def poll_anonymous_scenario(params)
    scenario = poll_created_scenario(params)
    voter    = saved(fake_user)
    scenario[:poll].group.add_member!(voter)
    choices  =  [{poll_option_id: scenario[:poll].poll_option_ids[0]}]
    StanceService.create(stance: fake_stance(poll: scenario[:poll], stance_choices_attributes: choices), actor: voter)
    scenario[:actor] = voter

    scenario.merge(observer: scenario[:poll].author, voter: voter)
  end

  def poll_closing_soon_scenario(params)
    group = create_group_with_members
    non_voter  = saved(fake_user)
    group.add_member! non_voter
    actor      = group.admins.first
    discussion = DiscussionService.create(params: {group_id: group.id, title: Faker::Quote.yoda.truncate(150), private: true}, actor: actor)
    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        draft: params[:draft],
        notify_on_closing_soon: params[:notify_on_closing_soon] || 'voters',
        quorum_pct: 80,
        created_at: 6.days.ago.beginning_of_hour,
        closing_at: if params[:draft] then nil else 1.day.from_now.beginning_of_hour end),
      actor: actor)

    create_fake_stances(poll: poll)

    PollService.invite(poll: poll, params: {recipient_user_ids: [non_voter.id]}, actor: actor)
    PollService.publish_closing_soon

    {
      discussion: discussion,
      group: group,
      observer: non_voter,
      actor: actor,
      poll: poll,
      title: poll.title
    }
  end

  def poll_reminder_scenario(params)
    group = create_group_with_members
    non_voter  = saved(fake_user)
    group.add_member! non_voter
    actor      = group.admins.first
    discussion = DiscussionService.create(params: {group_id: group.id, title: Faker::Quote.yoda.truncate(150), private: true}, actor: actor)
    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        draft: params[:draft],
        notify_on_closing_soon: params[:notify_on_closing_soon] || 'voters',
        created_at: 6.days.ago.beginning_of_hour,
        closing_at: if params[:draft] then nil else 1.day.from_now.beginning_of_hour end),
      actor: actor)
    create_fake_stances(poll: poll)

    # Stance.create(poll: poll, participant: non_voter)
    PollService.invite(poll: poll, params: {recipient_user_ids: [non_voter.id]}, actor: actor)

    PollService.remind(poll: poll, params: {recipient_user_ids: [non_voter.id]}, actor: actor)

    {
      discussion: discussion,
      group: group,
      observer: non_voter,
      actor: actor,
      poll: poll,
      title: poll.title
    }
  end

  def poll_closing_soon_author_scenario(params)
    params[:notify_on_closing_soon] = 'author'
    scenario = poll_closing_soon_scenario(params)
    scenario.merge(observer: scenario[:poll].author)
  end

  def poll_closing_soon_with_vote_scenario(params)
    discussion = saved_discussion_with_created_topic_item(group: create_group_with_members)
    actor      = discussion.group.admins.first
    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        notify_on_closing_soon: :voters,
        quorum_pct: 28,
        closing_at: if params[:draft] then nil else 1.day.from_now.beginning_of_hour end),
      actor: actor)
    create_fake_stances(poll: poll)

    voter      = poll.stances.last.participant
    discussion.add_guest! voter, discussion.author
    PollService.invite(poll: poll, params: {recipient_user_ids: [voter.id]}, actor: actor)
    PollService.publish_closing_soon

    {
      discussion: discussion,
      group: discussion.group,
      observer: voter,
      actor: actor,
      title: poll.title,
      poll: poll
    }
  end

  def poll_expired_scenario(params)
    scenario = poll_expired_author_scenario(params)
    scenario.merge(observer: scenario[:actor])
  end

  def poll_expired_author_scenario(params)
    discussion = saved_discussion_with_created_topic_item(group: create_group_with_members)
    actor      = discussion.group.admins.first
    params[:discussion] = discussion
    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off)),
      actor: actor)
    create_fake_stances(poll: poll)
    poll.update_attribute(:closing_at, 1.day.ago)
    poll.group.add_member! poll.author
    PollService.expire_lapsed_polls
    {
      discussion: discussion,
      group: discussion.group,
      actor: actor,
      observer: poll.author,
      title: poll.title,
      poll: poll
    }
  end

  def poll_outcome_created_scenario(params)
    discussion = saved_discussion_with_created_topic_item(group: create_group_with_members)
    actor      = discussion.group.admins.first
    observer   = fake_user
    discussion.group.add_member! observer
    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        opened_at: 8.days.ago.beginning_of_hour,
        closed_at: 1.day.ago.beginning_of_hour,
        closing_at: 1.day.ago),
      actor: actor)
    create_fake_stances(poll: poll)

    if poll.poll_type == 'stv'
      poll.stv_results = StvCountService.count(poll)
      poll.save!
    end

    outcome    = fake_outcome(poll: poll)

    OutcomeService.create(outcome: outcome, actor: actor, params: {recipient_emails: [observer.email]})

    { discussion: discussion,
      group: discussion.group,
      observer: observer,
      actor: actor,
      outcome: outcome,
      title: poll.title,
      poll: poll}
  end

  def poll_outcome_review_due_scenario(params)
    discussion = saved_discussion_with_created_topic_item(group: create_group_with_members)
    actor      = discussion.group.admins.first
    observer   = fake_user
    discussion.group.add_member! observer
    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type],
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        opened_at: 8.days.ago.beginning_of_hour,
        closed_at: 1.day.ago.beginning_of_hour,
        closing_at: 1.day.ago),
      actor: actor)
    create_fake_stances(poll: poll)

    if poll.poll_type == 'stv'
      poll.stv_results = StvCountService.count(poll)
      poll.save!
    end

    outcome    = fake_outcome(poll: poll, author: poll.author, review_on: Date.today)

    NotificationService.create!(
      kind: "outcome_review_due",
      subject: outcome,
      actor: outcome.author
    )
    # OutcomeService.create(outcome: outcome, actor: actor, params: {recipient_emails: [observer.email]})

    { discussion: discussion,
      group: discussion.group,
      observer: poll.author,
      actor: actor,
      outcome: outcome,
      title: poll.title,
      poll: poll}
  end

  def poll_digest_scenario(params)
    discussion = saved_discussion_with_created_topic_item(group: create_group_with_members)
    scenario  = poll_expired_scenario(params)
    observer = fake_user.tap(&:save!)
    observer.email_catch_up_day = 7
    discussion.group.add_member! observer
    scenario[:discussion].group.add_member! observer
    poll = scenario[:poll]
    choices =  [{poll_option_id: poll.poll_option_ids[0]}]

    StanceService.create(stance: fake_stance(poll: poll, stance_choices_attributes: choices), actor: observer)
    DigestMailer.digest(observer.id).deliver_now

    scenario.merge(observer: observer)
  end

  def poll_scheduled_scenario(params)
    group = create_group_with_members
    actor = group.admins.first
    user  = saved(fake_user(time_zone: "America/New_York"))
    group.add_member! user

    discussion = DiscussionService.create(params: {group_id: group.id, title: "Some discussion", private: true}, actor: actor)

    poll = PollService.create(
      params: fake_poll_params(
        topic_id: discussion.topic_id,
        poll_type: params[:poll_type] || 'proposal',
        anonymous: !!params[:anonymous],
        hide_results: (params[:hide_results] || :off),
        weighted_voting: !!params[:weighted],
        opening_at: 3.days.from_now.beginning_of_hour,
        closing_at: 10.days.from_now.beginning_of_hour,
        specified_voters_only: true,
        notify_on_open: true),
      actor: actor)

    {
      discussion: discussion,
      group: group,
      observer: actor,
      poll: poll,
      title: poll.title,
      actor: actor
    }
  end

  def stv_vote_cast_scenario(params)
    scenario = poll_created_scenario(params.merge(poll_type: 'stv'))
    poll = scenario[:poll]
    voter = scenario[:observer]

    stance = Stance.find_by(poll: poll, participant: voter, latest: true)
    # Rank only the first 2 candidates, leaving the rest unranked
    choices = poll.poll_options.first(2).each_with_index.map do |opt, i|
      { poll_option_id: opt.id, score: i + 1 }
    end
    StanceService.update(stance: stance, actor: voter, params: { stance_choices_attributes: choices })

    scenario
  end

  def alternative_poll_option_selection(poll_option_ids, i)
    poll_option_ids.each_with_index.map {|id, j| {poll_option_id: id, score: (i+j)%3}}
  end

  def saved(obj)
    obj.tap(&:save!)
  end


end
