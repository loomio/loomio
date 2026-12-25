class PollService
  BATCH_SYNC_SERIALIZE_LIMIT = 100
  BATCH_REMIND_AUDIENCES = %w[voters voters_uncast].freeze

  BatchResult = Struct.new(:polls, :updated_count, :undo, :extra_meta, :refresh, keyword_init: true) do
    def refresh?
      !!refresh
    end
  end

  def self.build(params:, actor:)
    params = params.to_h.with_indifferent_access
    topic_params = params.extract!(*DiscussionService::TOPIC_ATTRS)
    open_now = ActiveModel::Type::Boolean.new.cast(params.delete(:open_now))

    poll = Poll.new
    poll.assign_attributes_and_files(params)
    poll.opening_at = Time.current if open_now
    if poll.anonymous?
      poll.hide_results = :until_closed
      poll.stance_reason_required = :disabled
      poll.notify_on_closing_soon = :voters_uncast
    end
    poll.author = actor
    poll.prioritise_poll_options!

    # When private isn't explicitly sent (polls don't surface a privacy toggle),
    # derive it from the group's discussion_privacy_options so we don't create
    # a private topic in a group that only allows public threads.
    unless topic_params.key?(:private)
      gid = topic_params[:group_id]
      gid ||= poll.topic.group_id if poll.topic
      topic_params[:private] = TopicService.private_default(group_id: gid)
    end

    poll.tags_pending = Array(topic_params.delete(:tags))
    poll.topic ||= Topic.new topic_params.merge(topicable: poll)

    if poll.source_outcome_id
      source = Outcome.find(poll.source_outcome_id)
      actor.ability.authorize! :show, source.poll
      raise CanCan::AccessDenied unless poll.event? && source.poll.dates_as_options && source.poll_option_id && source.group_id == poll.topic.group_id
    end

    if !poll.opened_at &&
        poll.closing_at &&
        poll.closing_at > Time.current &&
        poll.opening_at.present? &&
        poll.opening_at <= Time.current
      poll.opened_at = poll.opening_at
    end

    poll
  end

  def self.create(params:, actor:, &on_topic_item)
    params = params.to_h.with_indifferent_access
    poll = build(params: params, actor: actor)
    actor.ability.authorize!(:create, poll)
    AttachmentPermissionService.authorize!(record: poll, actor: actor)
    poll.tags_pending = TagService.permitted_tag_names(poll.group, poll.tags_pending, actor)
    return poll unless TopicService.validate_topicable(poll)

    new_topic = poll.topic.new_record?
    has_recipients = params.values_at(:recipient_user_ids, :recipient_emails, :recipient_audience).any?(&:present?)
    has_explicit_recipients = params.values_at(:recipient_user_ids, :recipient_emails).any?(&:present?)

    topic_item = Poll.transaction do
      poll.save!
      if new_topic
        # The author joins a new standalone poll topic first, so a direct poll's
        # author is among the members who receive a stance and can vote. Adding
        # a poll to an existing thread leaves the author's TopicReader untouched.
        TopicReader.for(user: actor, topic: poll.topic).update(
          admin: true,
          guest: poll.topic.group.blank? || !poll.topic.group.members.exists?(actor.id),
          inviter_id: actor.id
        )
      end

      if has_recipients
        UserInviter.authorize!(
          user_ids: params[:recipient_user_ids],
          emails: params[:recipient_emails],
          audience: params[:recipient_audience],
          model: poll,
          actor: actor
        )
        TopicService.add_users(
          topic: poll.topic,
          actor: actor,
          user_ids: params[:recipient_user_ids],
          emails: params[:recipient_emails],
          audience: params[:recipient_audience],
          model: poll
        )
      end

      if poll.anonymous?
        initial_invited_at = poll.opened_at || Time.current
        if poll.specified_voters_only?
          create_anonymous_poll_voters(poll: poll, actor: actor, params: params, from_params: true, invited_at: initial_invited_at)
        else
          create_anonymous_poll_voters(poll: poll, actor: actor, params: {}, from_params: false, invited_at: initial_invited_at)
          create_anonymous_poll_voters(poll: poll, actor: actor, params: params, from_params: true, invited_at: initial_invited_at) if has_explicit_recipients
        end
      else
        create_anyone_can_vote_stances(poll) unless poll.specified_voters_only
        if has_recipients
          create_stances(
            poll: poll,
            actor: actor,
            user_ids: params[:recipient_user_ids],
            emails: params[:recipient_emails],
            include_actor: ActiveModel::Type::Boolean.new.cast(params[:include_actor]),
            audience: params[:recipient_audience]
          )
        end
      end
      poll.update_counts!

      Sentry.metrics.count("poll.create", attributes: { poll_type: poll.poll_type })
      topic_item = TopicItems::PollCreated.create!(
        itemable: poll,
        tags: poll.tags_pending,
        pinned: true
      )
      MentionNotificationService.create!(
        subject: topic_item,
        actor: actor
      )
      should_notify = params.key?(:notify_recipients) ? ActiveModel::Type::Boolean.new.cast(params[:notify_recipients]) : poll.notify_on_open
      if poll.opened_at && should_notify
        announce_poll_opened(
          poll,
          actor: actor,
          recipient_chatbot_ids: params[:recipient_chatbot_ids],
          recipient_message: params[:recipient_message]
        )
      end
      topic_item
    end
    publish_topic_if_active(poll)
    on_topic_item&.call(topic_item)
    poll
  end

  def self.update(poll:, params:, actor:, &on_topic_item)
    actor.ability.authorize! :update, poll
    UserInviter.authorize!(
      user_ids: params[:recipient_user_ids],
      emails: params[:recipient_emails],
      audience: params[:recipient_audience],
      model: poll,
      actor: actor
    )
    params = params.to_h.with_indifferent_access
    topic_params = params.extract!(*DiscussionService::TOPIC_ATTRS).slice(*DiscussionService::TOPIC_ATTRS_UPDATE)
    poll.topic_id = params[:topic_id] if params.key?(:topic_id)

    was_opened = false
    topic_item = poll.with_topic_lock do |current_poll|
      actor.ability.authorize! :update, current_poll
      # Apply edits to current state under the opening/voting lock, so a form
      # loaded before opening cannot change frozen settings after it opens.
      poll.reload
      actor.ability.authorize!(:update, poll.topic) if topic_params.any?
      AttachmentPermissionService.authorize_topic_settings!(topic: poll.topic, params: topic_params, actor: actor)
      AttachmentPermissionService.authorize!(record: poll, actor: actor, params: params)
      poll.assign_attributes_and_files(params.except(:poll_template_id, :poll_template_key, :source_outcome_id))
      if poll.will_save_change_to_anonymous? && poll.anonymous?
        poll.assign_attributes(hide_results: :until_closed, stance_reason_required: :disabled,
          notify_on_closing_soon: :voters_uncast)
      end
      actor.ability.authorize!(:update, poll.topic) if poll.will_save_change_to_topic_id?
      actor.ability.authorize! :update, poll
      poll.prioritise_poll_options!
      unless poll.valid?
        Sentry.metrics.count("poll.update_failed", attributes: { columns: poll.errors.attribute_names.join(',') })
        next
      end
      poll.topic.update!(topic_params) if topic_params.any? && poll.topic.persisted?
      EventPollService.prepare_update!(poll: poll, current_poll: current_poll)
      poll.save!
      poll.update_counts!

      was_opened = open_poll_if_ready(poll)

      PollGroupMembersAddedWorker.perform_later(poll.group_id) if poll.group_id

      users = UserInviter.where_or_create!(
        actor: actor,
        user_ids: params[:recipient_user_ids],
        emails: params[:recipient_emails],
        audience: params[:recipient_audience],
        model: poll
      )

      TopicService.add_readers(topic: poll.topic, actor: actor, users: users)

      recipient_context = {
        newly_mentioned_user_ids: poll.newly_mentioned_users.pluck(:id),
        mentioned_user_ids: poll.mentioned_users.pluck(:id),
        mentioned_group_user_ids: poll.mentioned_group_users.pluck(:id)
      }

      Sentry.metrics.count("poll.update", attributes: { poll_type: poll.poll_type })

      if params[:recipient_message].present?
        topic_item = TopicItems::PollEdited.create!(
          itemable: poll,
          user: actor
        )
      end
      if topic_item || users.any? || Array(params[:recipient_chatbot_ids]).compact.any?
        NotificationService.create!(
          kind: "poll_edited",
          subject: topic_item || poll,
          actor: actor,
          recipient_user_ids: users.pluck(:id),
          recipient_chatbot_ids: params[:recipient_chatbot_ids],
          recipient_audience: params[:recipient_audience],
          recipient_message: params[:recipient_message],
          recipient_context: recipient_context
        )
      end
      MentionNotificationService.create!(
        subject: topic_item || poll,
        actor: actor,
        already_notified_user_ids: users.pluck(:id)
      )
      topic_item
    end
    return poll if poll.errors.any?

    MessageChannelService.publish_topic_model(poll) unless topic_item
    publish_topic_if_active(poll) if was_opened
    on_topic_item&.call(topic_item) if topic_item
    poll
  end

  def self.invite(poll:, actor:, params:)
    actor.ability.authorize!(:add_voters, poll)
    UserInviter.authorize!(
      user_ids: params[:recipient_user_ids],
      emails: params[:recipient_emails],
      audience: params[:recipient_audience],
      model: poll,
      actor: actor,
    )

    stances = nil
    voters = nil
    notify_recipients = ActiveModel::Type::Boolean.new.cast(params[:notify_recipients])
    issue_votes_to_new_members = ActiveModel::Type::Boolean.new.cast(params[:issue_votes_to_new_members])

    poll.with_topic_lock do
      poll.lock!
      raise CanCan::AccessDenied if poll.anonymous? && !(poll.kept? && !poll.closed? && (poll.active? || !poll.opened?))

      TopicService.add_users(
        topic:  poll.topic,
        actor: actor,
        user_ids: params[:recipient_user_ids],
        emails: params[:recipient_emails],
        audience: params[:recipient_audience],
        model: poll,
      )

      if poll.anonymous?
        voters = create_anonymous_poll_voters(poll: poll, actor: actor, params: params, from_params: true)
        poll.update_counts!
      else
        stances = create_stances(
          poll: poll, actor: actor,
          user_ids: params[:recipient_user_ids],
          emails: params[:recipient_emails],
          include_actor: ActiveModel::Type::Boolean.new.cast(params[:include_actor]),
          audience: params[:recipient_audience]
        )
      end

      updates = {}
      if issue_votes_to_new_members && audience_includes_poll_home?(poll: poll, audience: params[:recipient_audience])
        updates[:specified_voters_only] = false
      end
      if !poll.opened? && params.key?(:notify_on_open)
        updates[:notify_on_open] = ActiveModel::Type::Boolean.new.cast(params[:notify_on_open])
      end
      poll.update!(updates) if updates.any?

      if notify_recipients && poll.opened? && !poll.anonymous?
        create_poll_announced_notification!(
          poll: poll,
          actor: actor,
          stances: stances,
          recipient_user_ids: params[:recipient_user_ids],
          recipient_chatbot_ids: params[:recipient_chatbot_ids],
          recipient_audience: params[:recipient_audience],
          recipient_message:  params[:recipient_message],
        )
      elsif notify_recipients && poll.opened? && poll.anonymous? && voters.any?
        create_poll_announced_notification!(
          poll: poll,
          actor: actor,
          stances: [],
          recipient_user_ids: voters.pluck(:voter_id),
          recipient_chatbot_ids: [],
          recipient_audience: nil,
          recipient_message: params[:recipient_message]
        )
      end
    end

    poll.anonymous? ? voters : stances
  end

  def self.audience_includes_poll_home?(poll:, audience:)
    kinds = NotificationAudienceService.normalize_kinds(audience)
    if poll.group_id
      kinds.include?("group") || kinds.include?("group-#{poll.group_id}")
    else
      kinds.include?("topic")
    end
  end
  private_class_method :audience_includes_poll_home?

  def self.create_anonymous_poll_voters(poll:, actor:, params:, from_params: nil, invited_at: Time.current)
    use_params = from_params.nil? ? poll.specified_voters_only? : from_params
    explicit_individual_invite = use_params && params.values_at(:recipient_user_ids, :recipient_emails).any?(&:present?)
    users = if use_params
      UserInviter.authorize!(
        user_ids: params[:recipient_user_ids],
        emails: params[:recipient_emails],
        audience: params[:recipient_audience],
        model: poll,
        actor: actor
      )
      UserInviter.where_or_create!(
        actor: actor,
        model: poll,
        user_ids: params[:recipient_user_ids],
        emails: params[:recipient_emails],
        audience: params[:recipient_audience],
        include_actor: ActiveModel::Type::Boolean.new.cast(params[:include_actor])
      )
    else
      poll.members.humans.where.not(id: poll.stances.revoked.select(:participant_id))
    end

    reinvite_ids = if explicit_individual_invite && !poll.closed?
      UserInviter.where_or_create!(
        actor: actor,
        model: poll,
        user_ids: params[:recipient_user_ids],
        emails: params[:recipient_emails]
      ).pluck(:id)
    else
      []
    end

    insert_anonymous_poll_voters(poll: poll, users: users, actor: actor, reinvite_user_ids: reinvite_ids, invited_at: invited_at)
  end

  def self.insert_anonymous_poll_voters(poll:, users:, actor:, reinvite_user_ids: [], invited_at: Time.current)
    target_ids = users.pluck(:id)
    return poll.anonymous_poll_voters.none if target_ids.empty?

    reinvited_ids = []
    if reinvite_user_ids.any?
      revoked_rows = poll.anonymous_poll_voters.revoked.where(voter_id: reinvite_user_ids & target_ids).to_a
      if revoked_rows.any?
        weights_by_user_id = poll.weighted_voting? ? poll.member_vote_weights_by_user_id(revoked_rows.map(&:voter_id)) : {}
        revoked_rows.each do |voter|
          voter.update!(
            revoked_at: nil,
            revoker_id: nil,
            inviter_id: actor.id,
            invited_at: invited_at,
            weight: weights_by_user_id.fetch(voter.voter_id, 1)
          )
          reinvited_ids << voter.voter_id
        end
      end
    end

    existing_voter_ids = poll.anonymous_poll_voters.where(voter_id: target_ids).pluck(:voter_id)
    new_users = users.where.not(id: existing_voter_ids).to_a
    if new_users.any?
      group_member_ids = poll.group_id ? poll.group.members.where(id: new_users.map(&:id)).pluck(:id).to_set : Set.new
      weights_by_user_id = poll.weighted_voting? ? poll.member_vote_weights_by_user_id(new_users.map(&:id)) : {}
      rows = new_users.map do |user|
        {
          poll_id: poll.id,
          voter_id: user.id,
          inviter_id: actor.id,
          invited_at: invited_at,
          group_member: group_member_ids.include?(user.id),
          ballot_submitted: false,
          weight: weights_by_user_id.fetch(user.id, 1)
        }
      end
      AnonymousPollVoter.insert_all(rows, unique_by: [:poll_id, :voter_id])
    end

    added_ids = new_users.map(&:id) + reinvited_ids
    poll.anonymous_poll_voters.active.where(voter_id: added_ids)
  end
  private_class_method :insert_anonymous_poll_voters

  def self.remind(poll:, actor:, params:)
    actor.ability.authorize! :remind, poll

    Poll.transaction do
      users = UserInviter.where_existing(
        user_ids: params[:recipient_user_ids],
        audience: params[:recipient_audience],
        model: poll,
        actor: actor
      )

      NotificationService.create!(
        kind: "poll_reminder",
        subject: poll,
        actor: actor,
        recipient_user_ids: users.pluck(:id),
        recipient_chatbot_ids: params[:recipient_chatbot_ids],
        recipient_audience: params[:recipient_audience],
        recipient_message: params[:recipient_message]
      )
    end
  end

  def self.create_stances(poll:, actor:, user_ids: [], emails: [], audience: nil, include_actor: false, bypass_inviter: false)
    poll.with_topic_lock do
      next Stance.none if poll.anonymous?

      existing_voter_ids = Stance.latest.where(poll_id: poll.id).pluck(:participant_id)

      users = if bypass_inviter
        User.active.where(id: user_ids).where.not(id: existing_voter_ids)
      else
        UserInviter.where_or_create!(
          actor: actor,
          model: poll,
          user_ids: user_ids,
          audience: audience,
          include_actor: include_actor,
          emails: emails
        ).where.not(id: existing_voter_ids)
      end
      next Stance.none unless users.exists?

      reinvited_user_ids = Stance.revoked.where(poll_id: poll.id).pluck(:participant_id) & users.pluck(:id)

      Stance.where(poll_id: poll.id, participant_id: reinvited_user_ids).each do |stance|
        stance.update(revoked_at: nil, revoker_id: nil, inviter_id: actor.id)
      end

      users_new = users.where.not(id: reinvited_user_ids).to_a
      weights_by_user_id = poll.weighted_voting? ? poll.member_vote_weights_by_user_id(users_new.map(&:id)) : {}

      now = Time.zone.now
      rows = users_new.map do |user|
        {
          participant_id: user.id,
          poll_id: poll.id,
          inviter_id: actor&.id,
          token: Stance.generate_unique_secure_token,
          weight: weights_by_user_id.fetch(user.id, 1),
          latest: true,
          reason_format: user.default_format,
          created_at: now,
          updated_at: now
        }
      end

      Stance.insert_all(rows) if rows.any?

      # New stances are already latest, and reinvitations retain their revision
      # flags. Resetting every response here locks unrelated votes and can
      # deadlock with concurrent membership/account changes.
      poll.update_counts!

      Stance.where(participant_id: users.pluck(:id), poll_id: poll.id, latest: true)
    end
  end

  def self.discard(poll:, actor:, &on_topic_item)
    actor.ability.authorize!(:destroy, poll)

    Sentry.metrics.count("poll.discard", attributes: { poll_type: poll.poll_type })
    poll.with_topic_lock do |current_poll|
      if poll.topic.topicable == poll
        # A standalone poll owns its topic, so discard from the topic down, as threads do.
        TopicService.discard_without_authorization(topic: poll.topic, actor: actor)
        poll.reload
      else
        poll.calendar_sequence = current_poll.calendar_sequence + 1 if poll.event?
        poll.update(discarded_at: Time.now, discarded_by: actor.id)
      end
      TopicItem.where(
        kind: [ "stance_created", "stance_updated" ],
        itemable_type: "Stance",
        itemable_id: poll.stances.select(:id)
      ).find_each(&:destroy!)
      poll.created_topic_item.update!(user_id: nil, child_count: 0, pinned: false)
      poll.topic.update_sequence_info!
    end

    MessageChannelService.publish_models([poll.created_topic_item], scope: {current_user: actor, current_user_id: actor.id}, group_id: poll.group_id)
    on_topic_item&.call(poll.created_topic_item)
    poll
  end

  def self.cancel_event(poll:, actor:)
    poll.with_topic_lock do
      poll.reload
      actor.ability.authorize! :destroy, poll
      raise ActiveRecord::RecordNotFound unless poll.event? && !poll.event_cancelled?

      poll.update!(event_cancelled_at: Time.current, closed_at: Time.current,
                   calendar_sequence: poll.calendar_sequence + 1)
      poll.update_counts!
      TopicItems::PollEdited.create!(itemable: poll, user: actor)
    end
    poll
  end

  def self.close(poll:, actor:, &on_topic_item)
    actor.ability.authorize! :close, poll
    topic_item = Poll.transaction do
      do_closing_work(poll: poll)
      TopicItems::PollClosedByUser.create!(
        itemable: poll,
        user: actor,
        created_at: poll.closed_at
      )
    end
    publish_topic_if_active(poll)
    on_topic_item&.call(topic_item)
    poll
  end

  def self.reopen(poll:, params:, actor:, &on_topic_item)
    actor.ability.authorize! :reopen, poll

    # Recheck the stored poll under the same topic lock used by poll edits.
    topic_item = poll.with_topic_lock do |current_poll|
      actor.ability.authorize! :reopen, current_poll
      poll.reload
      poll.assign_attributes(closing_at: params[:closing_at], closed_at: nil, opening_at: nil, opened_at: Time.now)
      if params.key?(:notify_on_closing_soon) && params[:notify_on_closing_soon].present? && !poll.anonymous?
        poll.notify_on_closing_soon = params[:notify_on_closing_soon]
      end
      poll.stv_results = nil if poll.poll_type == 'stv'
      if poll.valid?
        poll.save!

        # Reopening remains visible in the timeline but never repeats poll opening notifications.
        TopicItems::PollReopened.create!(itemable: poll, user: actor)
      else
        Sentry.metrics.count("poll.reopen_failed", attributes: { columns: poll.errors.attribute_names.join(',') })
        nil
      end
    end
    return poll unless topic_item

    publish_topic_if_active(poll)
    on_topic_item&.call(topic_item)
    poll
  end

  def self.publish_closing_soon(now: Time.current)
    hour_start = (now + 1.day).at_beginning_of_hour
    hour_finish = hour_start + 1.hour
    this_hour_tomorrow = hour_start..hour_finish
    Poll.closing_soon_not_published(this_hour_tomorrow).where(anonymous: false).each do |poll|
      NotificationService.create!(
        kind: "poll_closing_soon",
        subject: poll,
        actor: poll.author
      )
    end

    Poll.closing_soon_not_published(now..(now + 24.hours))
        .where(anonymous: true)
        .find_each do |poll|
      opening_at = poll.opening_at || poll.opened_at
      next unless opening_at && poll.closing_at - opening_at >= 24.hours
      next unless poll.anonymous_poll_voters.active.where(ballot_submitted: false).exists?

      NotificationService.create!(
        kind: "poll_closing_soon",
        subject: poll,
        actor: poll.author
      )
    end
  end

  def self.open_scheduled_polls
    Poll.kept
        .where(opened_at: nil, closed_at: nil)
        .where("opening_at <= ?", Time.current)
        .where("vote_count_eligible > 0")
        .select(:id).find_each do |poll|
          OpenScheduledPollWorker.perform_later(poll.id)
        end
  end

  # Members vote only through a stance (or anonymous voter record), so new
  # members get one in every unclosed poll, including scheduled and draft polls
  # that open later. Each new voter then receives the poll with their own voting
  # state, so they can vote without reloading. Runs in PollGroupMembersAddedWorker.
  def self.group_members_added(group_id)
    return if group_id.nil?

    Poll.kept.where(closed_at: nil).joins(:topic).where(topics: { group_id: group_id }, specified_voters_only: false).each do |poll|
      new_voter_ids = if poll.anonymous?
        Poll.transaction do
          poll.lock!
          voter_ids = create_anonymous_poll_voters(poll: poll, actor: poll.author, params: {}).pluck(:voter_id)
          poll.update_counts!
          voter_ids
        end
      else
        create_anyone_can_vote_stances(poll).pluck(:participant_id)
      end

      new_voter_ids.each do |user_id|
        MessageChannelService.publish_models([ poll ], user_id: user_id)
      end
    end
  end

  def self.create_anyone_can_vote_stances(poll)
    raise "only use on specified_voters_only=false" if poll.specified_voters_only
    return if poll.anonymous?

    member_ids = poll.members.humans.pluck(:id).uniq
    revoked_user_ids = poll.stances.revoked.pluck(:participant_id).uniq

    create_stances(
      poll: poll,
      actor: poll.author,
      user_ids: (member_ids - poll.voter_ids) - revoked_user_ids,
      bypass_inviter: true
    )
  end

  def self.group_members_removed(group_id, removed_user_ids, actor_id, revoked_at, preserve_cast_votes: false)
    Poll.active.joins(:topic).where(topics: { group_id: group_id }).each do |poll|
      stances = Stance.where(
        poll_id: poll.id,
        revoked_at: nil,
        participant_id: Array(removed_user_ids),
      )
      stances = stances.uncast if preserve_cast_votes
      stances.update_all(revoked_at: revoked_at, revoker_id: actor_id)
      poll.update_counts!
    end
  end

  def self.expire_lapsed_polls
    Poll.lapsed_but_not_closed.select(:id).find_each do |poll|
      CloseExpiredPollWorker.perform_later(poll.id)
    end
  end

  # Recheck the deadline under the voting/editing lock, then commit closing and
  # its notification together. Retries can repair a previously committed close;
  # realtime publication happens after this transaction completes.
  def self.expire(poll:)
    expired = poll.with_topic_lock do
      poll.lock!
      next false unless poll.kept? && (poll.opened? || poll.opening_at.present?) && poll.closing_at && poll.closing_at <= Time.current

      do_closing_work(poll: poll)

      # A reopened poll gets a new notification for its next voting period.
      notified = Notification.where(kind: 'poll_expired', subject: poll)
                             .where(created_at: poll.closing_at..).exists?
      if NotificationService.group_enabled?(poll) && !notified
        NotificationService.create!(kind: 'poll_expired', subject: poll, actor: poll.author)
      end
      true
    end
    publish_topic_if_active(poll) if expired
    poll
  end

  def self.do_closing_work(poll:)
    poll.with_topic_lock do
      poll.lock!
      next if poll.closed_at

      if poll.anonymous?
        poll.stv_results = StvCountService.count(poll) if poll.poll_type == "stv"
        poll.update!(closed_at: Time.current)
        poll.update_counts!
        next
      end

      if poll.topic && poll.hide_results == 'until_closed'
        stance_ids = poll.stances.latest.reject(&:body_is_blank?).map(&:id)
        stance_ids_with_items = TopicItem.where(
          kind: %w[stance_created stance_updated],
          itemable_type: "Stance",
          itemable_id: stance_ids
        ).pluck(:itemable_id)
        Stance.where(id: stance_ids - stance_ids_with_items).find_in_batches do |stances|
          items = stances.map do |stance|
            stance.poll = poll
            TopicItems::StanceCreated.new(itemable: stance, created_at: stance.cast_at || stance.created_at)
          end
          TopicItem.create_batch!(topic: poll.topic, items: items)
        end
        TopicService.repair(poll.topic_id)
      end

      if poll.poll_type == 'stv'
        poll.stv_results = StvCountService.count(poll)
      end

      poll.update(closed_at: Time.now)

      if poll.poll_type == 'stv'
        poll.save!  # persist stv_results in custom_fields
      end
    end
  end

  # def self.destroy(poll:, actor:)
  #   actor.ability.authorize! :destroy, poll
  #   poll.destroy
  #
  # end

  # Result scores are numbers in every output: whole numbers stay integers, and
  # weighted totals keep the three decimal places weights are stored with.
  # Exact decimal cross-multiplication avoids float rounding at strict > / < boundaries.
  def self.compare_share(numerator, denominator, operator, percent)
    return nil unless operator && percent

    lhs = denominator.positive? ? numerator.to_d * 100 : 0.to_d
    rhs = denominator.positive? ? percent.to_d * denominator.to_d : percent.to_d
    case operator
    when 'gte' then lhs >= rhs
    when 'gt'  then lhs > rhs
    when 'lte' then lhs <= rhs
    when 'lt'  then lhs < rhs
    end
  end
  private_class_method :compare_share

  def self.result_number(value)
    number = value.to_d.round(3)
    number.frac.zero? ? number.to_i : number.to_f
  end

  # Callers with a response cache pass preloaded voter IDs and weight sums.
  # Other callers leave them nil and read the current data here.
  def self.calculate_results(poll, poll_options, voter_ids_uncast: nil, voter_ids_none_of_the_above: nil,
                             vote_weight_eligible: nil, vote_weight_uncast: nil, vote_weight_none_of_the_above: nil)
    # Options may come from the record cache without their poll loaded; attach it
    # so each option's color and voter ids do not reload the poll.
    poll_options.each { |option| option.association(:poll).target = poll }
    return calculate_stv_results(poll, poll_options) if poll.poll_type == 'stv'

    sorted_poll_options = case poll.order_results_by
    when 'priority'
      poll_options.sort_by {|o| o.priority }
    else
      # when 'total_score_desc'
      poll_options.sort_by {|o| -(o.total_score)}
    end

    all_total_score = poll_options.sum(&:total_score)
    counted_total_score = poll_options.reject(&:exclude_from_votes_cast?).sum(&:total_score)
    excluded_option_names = sorted_poll_options.select(&:exclude_from_votes_cast?).map do |option|
      poll.poll_option_name_format == 'i18n' ? I18n.t("poll_#{poll.poll_type}_options.#{option.name}") : option.name
    end
    maximum_score = poll_options.map(&:total_score).max
    weighted_results = poll.weighted_voting?
    anonymous_weighted = poll.anonymous_weighted?
    hide_option_voter_percent = anonymous_weighted && !poll.one_point_choices?
    hide_option_average = anonymous_weighted && %w[dot_vote ranked_choice].include?(poll.poll_type)
    electorate_total = weighted_results ? (vote_weight_eligible || poll.vote_weight_eligible) : poll.vote_count_eligible

    l = sorted_poll_options.each_with_index.map do |option, index|
      option_name = poll.poll_option_name_format == 'i18n' ? "poll_#{poll.poll_type}_options."+option.name : option.name
      score_percent = if option.exclude_from_votes_cast?
        nil
      elsif counted_total_score > 0
        (option.total_score.to_d / counted_total_score) * 100
      else
        0.to_d
      end
      option_voters = weighted_results ? option.vote_weight : option.vote_count
      voter_percent = electorate_total > 0 ? (option_voters.to_d / electorate_total * 100) : 0.to_d

      test_result = if option.test_operator.present?
        if option.test_against == 'score_percent'
          option.exclude_from_votes_cast? ? nil : compare_share(option.total_score, counted_total_score, option.test_operator, option.test_percent)
        else
          compare_share(option_voters, electorate_total, option.test_operator, option.test_percent)
        end
      end

      {
        id: option.id,
        poll_id: option.poll_id,
        name: option_name,
        name_format: poll.poll_option_name_format,
        icon: option.icon,
        rank: index+1,
        score: result_number(option.total_score),
        unweighted_score: anonymous_weighted ? nil : (weighted_results ? option.unweighted_score : option.total_score.to_i),
        target_percent: ((option.icon == 'agree') && (poll.agree_target.to_i > 0)) ? ((option.total_score.to_f / poll.agree_target.to_f) * 100) : 0,
        score_percent: score_percent&.to_f,
        max_score_percent: all_total_score > 0 ? ((option.total_score / maximum_score) * 100).to_f : 0,
        voter_percent: hide_option_voter_percent ? nil : voter_percent.to_f,
        average: hide_option_average ? nil : (weighted_results ? option.weighted_average_score : option.average_score),
        scores_by_voter: option.scores_by_voter_for_results,
        voter_ids: option.result_voter_ids,
        vote_count: anonymous_weighted ? nil : option.vote_count,
        color: option.color,
        exclude_from_votes_cast: option.exclude_from_votes_cast?,
        test_operator: option.test_operator,
        test_against: option.test_against,
        test_percent: option.test_percent,
        test_requirement_key: poll.vote_share_requirement_key(option),
        test_excluded_names: (option.test_operator.present? && option.test_against == 'score_percent') ? excluded_option_names : [],
        test_result: test_result
      }.with_indifferent_access.freeze
    end

    if poll.show_none_of_the_above
      none_of_the_above_total = weighted_results ? (vote_weight_none_of_the_above || poll.vote_weight_none_of_the_above) : poll.vote_count_none_of_the_above
      none_of_the_above_score = weighted_results && poll.one_point_choices? ? result_number(none_of_the_above_total) : 0
      l.push(
        {
          id: 0,
          poll_id: poll.id,
          name: 'poll_common_form.none_of_the_above',
          name_format: 'i18n',
          rank: nil,
          score: none_of_the_above_score,
          unweighted_score: anonymous_weighted ? nil : 0,
          score_percent: 0,
          max_score_percent: 0,
          target_percent: anonymous_weighted ? 0 : (poll.vote_count_eligible > 0 ? (poll.vote_count_none_of_the_above.to_f / poll.vote_count_eligible.to_f * 100) : 0),
          voter_percent: electorate_total > 0 ? (none_of_the_above_total.to_d / electorate_total * 100).to_f : 0,
          average: 0,
          scores_by_voter: {},
          voter_ids: (voter_ids_none_of_the_above || poll.voters_none_of_the_above.ids).take(Poll::RESULT_VOTER_IDS_MAX),
          vote_count: anonymous_weighted ? nil : poll.vote_count_none_of_the_above,
          color: '#BBBBBB',
          test_result: nil
        }.with_indifferent_access.freeze
      )
    end

    if poll.results_include_uncast_row?
      uncast_total = weighted_results ? (vote_weight_uncast || poll.vote_weight_uncast) : poll.vote_count_uncast
      # Uncast weight is comparable to weighted votes, but not to points awarded
      # in multi-point polls. It remains excluded from percentages of votes cast.
      uncast_score = weighted_results && poll.one_point_choices? ? result_number(uncast_total) : 0
      l.push(
        {
          id: -1,
          poll_id: poll.id,
          name: poll.event? ? 'calendar.no_response' : 'poll_receipts_page.not_voted',
          name_format: 'i18n',
          rank: nil,
          score: uncast_score,
          unweighted_score: anonymous_weighted ? nil : 0,
          score_percent: nil,
          max_score_percent: 0,
          target_percent: poll.vote_count_eligible > 0 ? (poll.vote_count_uncast.to_f / poll.vote_count_eligible.to_f * 100) : 0,
          voter_percent: electorate_total > 0 ? (uncast_total.to_d / electorate_total * 100).to_f : 0,
          average: 0,
          scores_by_voter: {},
          voter_ids: (voter_ids_uncast || poll.voters_uncast.ids).take(Poll::RESULT_VOTER_IDS_MAX),
          vote_count: poll.vote_count_uncast,
          color: '#BBBBBB',
          test_result: nil
        }.with_indifferent_access.freeze
      )
    end
    l
  end

  # STV results are computed at close time and stored in custom_fields.
  # This method returns a simplified per-candidate result list for the
  # standard results serialization (the round-by-round data is served
  # separately via stv_results).
  def self.calculate_stv_results(poll, poll_options)
    stv = poll.stv_results || {}
    elected_ids = (stv['elected'] || []).map { |e| e['poll_option_id'] }
    tied_ids = (stv['tied'] || []).map { |e| e['poll_option_id'] }
    elected_rounds = (stv['elected'] || []).each_with_object({}) { |e, h| h[e['poll_option_id']] = e['round_elected'] }

    poll_options.map do |option|
      status = if elected_ids.include?(option.id)
                 'elected'
               elsif tied_ids.include?(option.id)
                 'tied'
               elsif poll.closed_at
                 'not_elected'
               else
                 'pending'
               end

      {
        id: option.id,
        poll_id: option.poll_id,
        name: option.name,
        name_format: poll.poll_option_name_format,
        icon: option.icon,
        rank: elected_ids.index(option.id)&.+(1),
        stv_status: status,
        round_elected: elected_rounds[option.id],
        score: result_number(option.total_score),
        unweighted_score: option.total_score.to_i,
        score_percent: 0,
        max_score_percent: 0,
        voter_percent: poll.vote_count_eligible > 0 ? ((option.vote_count.to_f / poll.vote_count_eligible.to_f) * 100) : 0,
        average: option.average_score,
        scores_by_voter: option.scores_by_voter_for_results,
        voter_ids: option.result_voter_ids,
        vote_count: option.vote_count,
        color: option.color,
        test_result: nil
      }.with_indifferent_access.freeze
    end
  end

  # Open or schedule an unopened poll atomically after adding any pending
  # recipients. Requires at least one voter and a future closing deadline.
  def self.open(poll:, actor:, params: {})
    actor.ability.authorize!(:open, poll)
    params = params.to_h.with_indifferent_access
    has_recipients = params.values_at(:recipient_user_ids, :recipient_emails, :recipient_audience, :recipient_chatbot_ids).any?(&:present?)
    if has_recipients
      UserInviter.authorize!(
        user_ids: params[:recipient_user_ids],
        emails: params[:recipient_emails],
        audience: params[:recipient_audience],
        model: poll,
        actor: actor
      )
    end

    notify_recipients = params.key?(:notify_recipients) ? ActiveModel::Type::Boolean.new.cast(params[:notify_recipients]) : true
    issue_votes_to_new_members = ActiveModel::Type::Boolean.new.cast(params[:issue_votes_to_new_members])
    requested_opening_at = params[:opening_at].present? ? Time.zone.parse(params[:opening_at].to_s) : nil
    if params[:opening_at].present? && requested_opening_at.nil?
      poll.errors.add(:opening_at, :invalid)
      return poll
    end
    scheduling = requested_opening_at.present? && requested_opening_at > Time.current

    opened_now = false
    poll.with_topic_lock do
      Poll.transaction(requires_new: true) do
        poll.reload
        poll.lock!
        actor.ability.authorize!(:open, poll)

        if has_recipients
          TopicService.add_users(
            topic: poll.topic,
            actor: actor,
            user_ids: params[:recipient_user_ids],
            emails: params[:recipient_emails],
            audience: params[:recipient_audience],
            model: poll
          )
          if poll.anonymous?
            create_anonymous_poll_voters(poll: poll, actor: actor, params: params, from_params: true)
          else
            create_stances(
              poll: poll, actor: actor,
              user_ids: params[:recipient_user_ids],
              emails: params[:recipient_emails],
              include_actor: ActiveModel::Type::Boolean.new.cast(params[:include_actor]),
              audience: params[:recipient_audience]
            )
          end
        end

        unless poll.voters_unmasked.exists?
          poll.errors.add(:base, I18n.t("poll.error.must_have_voters"))
          raise ActiveRecord::Rollback
        end

        if params.key?(:closing_at)
          poll.closing_at = params[:closing_at].present? ? Time.zone.parse(params[:closing_at].to_s) : nil
        end

        if params.key?(:notify_on_closing_soon) && params[:notify_on_closing_soon].present? && !poll.anonymous?
          poll.notify_on_closing_soon = params[:notify_on_closing_soon]
        end

        if poll.closing_at.nil? || poll.closing_at <= Time.current
          poll.errors.add(:closing_at, I18n.t("poll.error.must_be_in_the_future"))
          raise ActiveRecord::Rollback
        end

        if issue_votes_to_new_members && audience_includes_poll_home?(poll: poll, audience: params[:recipient_audience])
          poll.specified_voters_only = false
        end

        if scheduling
          poll.opening_at = requested_opening_at
          poll.notify_on_open = ActiveModel::Type::Boolean.new.cast(params[:notify_on_open]) if params.key?(:notify_on_open)
        else
          now = Time.current
          poll.opening_at = now
          poll.opened_at = now
          poll.notify_on_open = notify_recipients
        end

        raise ActiveRecord::Rollback unless poll.valid?

        poll.save!
        poll.update_counts!
        opened_now = poll.opened?

        if opened_now && notify_recipients
          announce_poll_opened(
            poll,
            actor: actor,
            recipient_chatbot_ids: params[:recipient_chatbot_ids],
            recipient_message: params[:recipient_message]
          )
        end
      end
    end

    publish_topic_if_active(poll) if opened_now && poll.errors.empty?
    poll
  end

  def self.set_anonymous_voter_weight(poll:, voter_id:, weight:, actor:)
    voter = nil
    poll.with_topic_lock do
      poll.reload
      poll.lock!
      actor.ability.authorize!(:manage_anonymous_voter_weights, poll)
      voter = poll.anonymous_poll_voters.active.find_by!(voter_id: voter_id)
      voter.update!(weight: VoteWeight.parse!(weight))
      poll.update_counts!
    end
    voter
  end

  def self.open_poll_if_ready(poll)
    # Share the topic-then-poll lock order with voting, editing and closing.
    # Recheck persisted times so a queued job respects rescheduling and discard.
    poll.with_topic_lock do
      poll.lock!
      next false if poll.opened? || poll.closed? || poll.discarded?
      next false unless poll.closing_at && poll.closing_at > Time.current
      next false unless poll.opening_at.present? && poll.opening_at <= Time.current
      next false unless poll.voters_unmasked.exists?

      poll.update!(opened_at: Time.current)
      announce_poll_opened(poll) if poll.notify_on_open
      true
    end
  end

  def self.publish_topic_if_active(poll)
    MessageChannelService.publish_topic_model(poll.topic, exclude_types: ['group'])
  end

  def self.announce_poll_opened(poll, actor: poll.author, recipient_chatbot_ids: [], recipient_message: nil)
    if poll.anonymous?
      recipient_user_ids = poll.anonymous_poll_voters.active.where.not(voter_id: actor.id).pluck(:voter_id)
      return if recipient_user_ids.empty? && Array(recipient_chatbot_ids).compact.empty?

      create_poll_announced_notification!(
        poll: poll,
        actor: actor,
        stances: [],
        recipient_user_ids: recipient_user_ids,
        recipient_chatbot_ids: Array(recipient_chatbot_ids).compact,
        recipient_message: recipient_message
      )
      return
    end

    stances = poll.stances.latest.where.not(participant_id: actor.id)
    return if stances.empty? && Array(recipient_chatbot_ids).compact.empty?

    create_poll_announced_notification!(
      poll: poll,
      actor: actor,
      stances: stances,
      recipient_chatbot_ids: Array(recipient_chatbot_ids).compact,
      recipient_message: recipient_message
    )
  end

  def self.create_poll_announced_notification!(poll:, actor:, stances: [],
                                               recipient_user_ids: [], recipient_chatbot_ids: [],
                                               recipient_audience: nil, recipient_message: nil,
                                               **)
    stance_recipient_ids = Array(stances).filter_map(&:participant_id)
    NotificationService.create!(
      kind: "poll_announced",
      subject: poll.created_topic_item || poll,
      actor: actor,
      recipient_user_ids: (stance_recipient_ids + Array(recipient_user_ids)).uniq,
      recipient_chatbot_ids: recipient_chatbot_ids,
      recipient_audience: recipient_audience,
      recipient_message: recipient_message
    )
  end

  def self.remind_preview_batch(selection:, actor:)
    ids = selection.authorize!(:remind)
    if ids.empty?
      return {
        polls_count: 0,
        active_polls_count: 0,
        inactive_polls_count: 0,
        anonymous_polls_count: 0,
        voters_count: 0,
        uncast_voters_count: 0
      }
    end

    polls = Poll.where(id: ids).order(:id).to_a
    active_polls = polls.select(&:active?)
    anonymous_polls_count = active_polls.count(&:anonymous?)

    voter_ids = Set.new
    uncast_ids = anonymous_polls_count.zero? ? Set.new : nil

    active_polls.each do |poll|
      voter_ids.merge(poll.voters_unmasked.active.humans.where.not(id: actor.id).pluck(:id))
      if uncast_ids
        uncast_ids.merge(poll.voters_uncast_unmasked.active.humans.where.not(id: actor.id).pluck(:id))
      end
    end

    {
      polls_count: polls.size,
      active_polls_count: active_polls.size,
      inactive_polls_count: polls.size - active_polls.size,
      anonymous_polls_count: anonymous_polls_count,
      voters_count: voter_ids.size,
      uncast_voters_count: uncast_ids&.size
    }
  end

  def self.remind_batch(selection:, params:, actor:)
    ids = selection.authorize!(:remind)
    return empty_batch_result if ids.empty?

    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    audience = raw[:recipient_audience].to_s
    unless BATCH_REMIND_AUDIENCES.include?(audience)
      poll = Poll.new
      poll.errors.add(:base, I18n.t("errors.remind_invalid_audience"))
      raise ActiveRecord::RecordInvalid, poll
    end

    polls = Poll.where(id: ids).order(:id).to_a
    inactive_poll = polls.find { |poll| !poll.active? }
    if inactive_poll
      inactive_poll.errors.add(:base, I18n.t("errors.remind_inactive_poll"))
      raise ActiveRecord::RecordInvalid, inactive_poll
    end

    if audience == "voters_uncast"
      anonymous_poll = polls.find(&:anonymous?)
      if anonymous_poll
        anonymous_poll.errors.add(:base, I18n.t("errors.remind_anonymous_uncast"))
        raise ActiveRecord::RecordInvalid, anonymous_poll
      end
    end

    message = raw[:recipient_message].to_s.strip.presence
    notified_user_ids = Set.new
    reminded_polls_count = 0

    Poll.transaction do
      polls.each do |poll|
        recipient_ids = if audience == "voters_uncast"
          poll.voters_uncast_unmasked.active.humans.where.not(id: actor.id).pluck(:id)
        else
          poll.voters_unmasked.active.humans.where.not(id: actor.id).pluck(:id)
        end
        next if recipient_ids.empty?

        NotificationService.create!(
          kind: "poll_reminder",
          subject: poll,
          actor: actor,
          recipient_user_ids: recipient_ids,
          recipient_audience: audience,
          recipient_message: message
        )
        notified_user_ids.merge(recipient_ids)
        reminded_polls_count += 1
      end
    end

    BatchResult.new(
      polls: [],
      updated_count: reminded_polls_count,
      undo: nil,
      extra_meta: { notified_users_count: notified_user_ids.size },
      refresh: false
    )
  end

  def self.close_batch(selection:, actor:)
    ids = selection.authorize!(:close)
    return empty_batch_result if ids.empty?

    closed_ids = []
    Poll.where(id: ids).includes(:topic).order(:id).each do |poll|
      poll.with_topic_lock do |current_poll|
        next if current_poll.closed_at.present?
        actor.ability.authorize!(:close, current_poll)
        do_closing_work(poll: current_poll)
        TopicItems::PollClosedByUser.create!(
          itemable: current_poll,
          user: actor,
          created_at: current_poll.closed_at
        )
        closed_ids << current_poll.id
      end
      publish_topic_if_active(poll.reload)
    end

    build_batch_result(ids: ids, updated_count: closed_ids.size, undo: nil)
  end

  def self.discard_batch(selection:, actor:)
    ids = selection.authorize!(:destroy)
    return empty_batch_result if ids.empty?

    discarded_at = Time.current.change(usec: 0)
    changed_ids = []

    Poll.where(id: ids).includes(:topic).order(:id).each do |poll|
      poll.with_topic_lock do |current_poll|
        next if current_poll.discarded_at.present?
        actor.ability.authorize!(:destroy, current_poll)
        Sentry.metrics.count("poll.discard", attributes: { poll_type: current_poll.poll_type })

        if current_poll.topic.topicable_type == "Poll" && current_poll.topic.topicable_id == current_poll.id
          PaperTrail.request(whodunnit: actor.id) do
            current_poll.topic.update!(discarded_at: discarded_at, discarded_by: actor.id)
          end
        end

        attrs = { discarded_at: discarded_at, discarded_by: actor.id }
        attrs[:calendar_sequence] = current_poll.calendar_sequence + 1 if current_poll.event?
        current_poll.update!(attrs)
        changed_ids << current_poll.id
      end
    end

    if changed_ids.any?
      ActiveRecord.after_all_transactions_commit do
        changed_ids.each { |poll_id| ReindexPollWorker.perform_later(poll_id) }
      end
      publish_polls_by_ids(changed_ids, actor_id: actor.id)
    end

    undo = if changed_ids.any?
      {
        method: "patch",
        path: "undiscard",
        params: { poll_ids: changed_ids, discarded_at: discarded_at.iso8601 }
      }
    end
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.undiscard_batch(selection:, params: {}, actor:)
    ids = selection.authorize!(:undiscard)
    return empty_batch_result if ids.empty?

    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    expected_discarded_at = raw[:discarded_at].present? ? Time.zone.parse(raw[:discarded_at].to_s) : nil
    restored_ids = []

    Poll.where(id: ids).includes(:topic).order(:id).each do |poll|
      poll.with_topic_lock do |current_poll|
        next if current_poll.discarded_at.nil?
        if expected_discarded_at && (current_poll.discarded_at.to_i != expected_discarded_at.to_i || current_poll.discarded_by != actor.id)
          next
        end

        if current_poll.topic.topicable_type == "Poll" && current_poll.topic.topicable_id == current_poll.id && current_poll.topic.discarded_at.present?
          PaperTrail.request(whodunnit: actor.id) do
            current_poll.topic.update!(discarded_at: nil, discarded_by: nil)
          end
        end

        attrs = { discarded_at: nil, discarded_by: nil }
        attrs[:calendar_sequence] = current_poll.calendar_sequence + 1 if current_poll.event?
        current_poll.update!(attrs)
        restored_ids << current_poll.id
      end
    end

    if restored_ids.any?
      ActiveRecord.after_all_transactions_commit do
        restored_ids.each { |poll_id| ReindexPollWorker.perform_later(poll_id) }
      end
      publish_polls_by_ids(restored_ids, actor_id: actor.id)
    end

    undo = restored_ids.any? ? { method: "delete", path: "discard", params: { poll_ids: restored_ids } } : nil
    build_batch_result(ids: ids, updated_count: restored_ids.size, undo: undo)
  end

  def self.empty_batch_result
    BatchResult.new(polls: [], updated_count: 0, undo: nil, extra_meta: {}, refresh: false)
  end
  private_class_method :empty_batch_result

  def self.build_batch_result(ids:, updated_count:, undo:, extra_meta: {})
    if ids.size > BATCH_SYNC_SERIALIZE_LIMIT
      BatchResult.new(polls: [], updated_count: updated_count, undo: undo, extra_meta: extra_meta, refresh: true)
    else
      polls = Poll.where(id: ids).includes(:poll_options, :author, :topic).order(:id).to_a
      BatchResult.new(polls: polls, updated_count: updated_count, undo: undo, extra_meta: extra_meta, refresh: false)
    end
  end
  private_class_method :build_batch_result

  def self.publish_polls_by_ids(poll_ids, actor_id: nil)
    return if poll_ids.empty?

    poll_ids.each_slice(BATCH_SYNC_SERIALIZE_LIMIT) do |slice_ids|
      polls = Poll.where(id: slice_ids).includes(:topic).to_a
      polls.group_by(&:group_id).each do |group_id, group_polls|
        if group_id
          MessageChannelService.publish_models(group_polls, group_id: group_id, user_id: actor_id)
        elsif actor_id
          MessageChannelService.publish_models(group_polls, user_id: actor_id)
        end
      end
    end
  end
  private_class_method :publish_polls_by_ids
end
