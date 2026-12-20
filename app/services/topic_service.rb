class TopicService
  class IntegrityError < StandardError; end

  BATCH_CHUNK_SIZE = 50
  BATCH_SYNC_SERIALIZE_LIMIT = 100

  BatchResult = Struct.new(:topics, :updated_count, :undo, :queued, :refresh, keyword_init: true) do
    def queued?
      !!queued
    end

    def refresh?
      !!refresh
    end
  end

  def self.private_default(group_id:)
    group = Group.find_by(id: group_id)
    group ? !group.public_discussions_only? : true
  end

  def self.validate_topicable(topicable)
    topicable_valid = topicable.valid?
    topic_valid = topicable.topic.valid?
    topicable.topic.errors.each do |error|
      topicable.errors.add(error.attribute, error.message)
    end
    topicable_valid && topic_valid
  end

  def self.invite(topic:, actor:, params:)
    UserInviter.authorize!(user_ids: params[:recipient_user_ids],
                           emails: params[:recipient_emails],
                           audience: params[:recipient_audience],
                           model: topic,
                           actor: actor)

    topic.with_write_lock do
      users = add_users(topic: topic,
                        actor: actor,
                        user_ids: params[:recipient_user_ids],
                        emails: params[:recipient_emails],
                        audience: params[:recipient_audience])

      recipient_user_ids = users.pluck(:id)
      # Guests vote only through a stance, so they get one in every unclosed
      # poll, including scheduled and draft polls that open later.
      stances_by_poll_id = topic.polls.kept.where(closed_at: nil, specified_voters_only: false).each_with_object({}) do |poll, memo|
        memo[poll.id] = PollService.create_anyone_can_vote_stances(poll)
      end

      if topic.topicable_type == "Discussion"
        NotificationService.create!(
          kind: "discussion_announced",
          subject: topic.topicable.created_topic_item,
          actor: actor,
          recipient_user_ids: recipient_user_ids,
          recipient_chatbot_ids: params[:recipient_chatbot_ids],
          recipient_audience: params[:recipient_audience],
          recipient_message: params[:recipient_message]
        )
      elsif topic.topicable_type == "Poll"
        PollService.create_poll_announced_notification!(
          poll: topic.topicable,
          actor: actor,
          stances: stances_by_poll_id[topic.topicable_id] || [],
          recipient_user_ids: recipient_user_ids,
          recipient_chatbot_ids: params[:recipient_chatbot_ids],
          recipient_audience: params[:recipient_audience],
          recipient_message: params[:recipient_message]
        )
      else
        raise "Cannot announce topicable type #{topic.topicable_type}"
      end
    end
  end

  def self.update(topic:, params:, actor:)
    actor.ability.authorize! :update, topic
    params = params.to_h.with_indifferent_access
    topic.assign_attributes(params.except(:tags))
    rearrange = topic.max_depth_changed?
    return topic unless topic.valid?

    Topic.transaction do
      topic.save!
      update_tags(topic: topic, tags: params[:tags], actor: actor) if params.key?(:tags)
    end
    RepairTopicWorker.perform_later(topic.id) if rearrange
    topic
  end

  def self.update_tags(topic:, tags:, actor:)
    TopicItemService.update_tags(topic_item: topic.topicable.created_topic_item, tags: tags, actor: actor)
    topic.reload
  end

  def self.update_tags_batch(selection:, params:, actor:, allow_async: true)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    entries = normalize_tag_entries(raw, selection: selection, actor: actor)
    return empty_batch_result if entries.empty?

    all_ids = entries.flat_map { |entry| entry[:topic_ids] }.uniq.sort
    if allow_async && all_ids.size > BATCH_SYNC_SERIALIZE_LIMIT
      TopicBatchActionWorker.perform_later("update_tags", actor.id, serialize_tag_worker_payload(entries))
      return build_batch_result(ids: all_ids, updated_count: all_ids.size, undo: nil, queued: true)
    end

    changed_ids = []
    changed_itemables = []
    gained_by_tag = Hash.new { |h, k| h[k] = [] }
    lost_by_tag = Hash.new { |h, k| h[k] = [] }
    permitted_cache = {}
    now = Time.current

    entries.each do |entry|
      entry[:topic_ids].each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
        chunk_changed_ids = []
        Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
          topics_by_id = topics.index_by(&:id)
          groups_by_id = Group.where(id: topics.filter_map(&:group_id).uniq).index_by(&:id)
          root_items_by_topic_id = load_root_topic_items(topics)

          topics.each do |topic|
            root_item = root_items_by_topic_id[topic.id]
            next unless root_item&.taggable?

            group = topic.group_id ? groups_by_id[topic.group_id] : NullGroup.new
            current_tags = TagService.clean_tag_names(root_item.tags)

            new_tags = if entry[:mode] == :replace
              cache_key = [group.id, :replace, entry[:tags]]
              permitted_cache[cache_key] ||= TagService.permitted_tag_names(group, entry[:tags], actor)
            else
              add_key = [group.id, :add, entry[:add_tags]]
              permitted_add = permitted_cache[add_key] ||= TagService.permitted_tag_names(group, entry[:add_tags], actor)
              remove_keys = entry[:remove_tags].map { |name| TagService.normalized_tag_name(name) }.to_set
              kept = current_tags.reject { |name| remove_keys.include?(TagService.normalized_tag_name(name)) }
              TagService.clean_tag_names(kept + permitted_add)
            end

            next if new_tags == current_tags

            root_item.update_columns(tags: new_tags, updated_at: now)
            chunk_changed_ids << topic.id
            changed_itemables << [root_item.itemable_type, root_item.itemable_id]

            old_set = current_tags.to_set
            new_set = new_tags.to_set
            (new_set - old_set).each { |tag| gained_by_tag[tag] << topic.id }
            (old_set - new_set).each { |tag| lost_by_tag[tag] << topic.id }
          end

          TagService.refresh_topic_tags!(chunk_changed_ids) if chunk_changed_ids.any?
        end
        changed_ids.concat(chunk_changed_ids)
      end
    end

    if changed_itemables.any?
      ActiveRecord.after_all_transactions_commit do
        changed_itemables.uniq.each do |itemable_type, itemable_id|
          ReindexSearchDocumentWorker.perform_later(itemable_type, itemable_id)
        end
      end
    end

    publish_topics_by_ids(changed_ids.uniq, actor_id: actor.id)
    undo = build_tags_undo(gained_by_tag, lost_by_tag)
    build_batch_result(ids: all_ids, updated_count: changed_ids.uniq.size, undo: undo)
  end

  def self.lock(topic:, actor:)
    lock_batch(selection: TopicSelection.from_records(topic, actor: actor), actor: actor)
    topic.reload
  end

  def self.lock_batch(selection:, actor:)
    ids = selection.authorize!(:update)
    return empty_batch_result if ids.empty?

    validate_no_active_polls!(ids)

    now = Time.current
    changed_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
        validate_no_active_polls!(topics.map(&:id))
        PaperTrail.request(whodunnit: actor.id) do
          topics.each do |topic|
            next if topic.locked_at.present?
            topic.update!(locked_at: now, locker_id: actor.id)
            changed_ids << topic.id
          end
        end
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id)
    undo = changed_ids.any? ? { method: "patch", path: "unlock", params: { topic_ids: changed_ids } } : nil
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.unlock(topic:, actor:)
    unlock_batch(selection: TopicSelection.from_records(topic, actor: actor), actor: actor)
    topic.reload
  end

  def self.unlock_batch(selection:, actor:)
    ids = selection.authorize!(:update)
    return empty_batch_result if ids.empty?

    changed_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
        PaperTrail.request(whodunnit: actor.id) do
          topics.each do |topic|
            next if topic.locked_at.nil?
            topic.update!(locked_at: nil, locker_id: nil)
            changed_ids << topic.id
          end
        end
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id)
    undo = changed_ids.any? ? { method: "patch", path: "lock", params: { topic_ids: changed_ids } } : nil
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.move(topic:, params:, actor:, &on_topic_item)
    direct = ActiveModel::Type::Boolean.new.cast(params[:make_direct])
    destination = direct ? NullGroup.new : ModelLocator.new(:group, params).locate!
    destination.present? && actor.ability.authorize!(:move_discussions_to, destination)
    actor.ability.authorize! :move, topic

    topic_item = topic.with_write_lock do
      actor.ability.authorize! :move, topic
      destination.present? && actor.ability.authorize!(:move_discussions_to, destination)
      move_locked_topic!(
        topic: topic,
        destination: destination,
        direct: direct,
        retain_members: ActiveModel::Type::Boolean.new.cast(params[:retain_members_as_guests]),
        actor: actor
      )
    end
    ActiveRecord.after_all_transactions_commit do
      if topic.topicable_type == 'Discussion'
        ReindexDiscussionWorker.perform_later(topic.topicable_id)
      else
        ReindexPollWorker.perform_later(topic.topicable_id)
      end
    end
    on_topic_item&.call(topic_item)
    topic
  end

  def self.move_batch(selection:, params:, actor:, allow_async: true)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    entries = normalize_move_entries(raw, selection: selection, actor: actor)
    return empty_batch_result if entries.empty?

    all_ids = entries.flat_map { |entry| entry[:topic_ids] }.uniq.sort
    if allow_async && all_ids.size > BATCH_SYNC_SERIALIZE_LIMIT
      TopicBatchActionWorker.perform_later("move", actor.id, serialize_move_worker_payload(entries))
      return build_batch_result(ids: all_ids, updated_count: all_ids.size, undo: nil, queued: true)
    end

    moved_ids = []
    undo_groups = Hash.new { |h, k| h[k] = [] }
    source_group_ids = Set.new
    destination_group_ids = Set.new
    reindex_targets = []

    entries.each do |entry|
      direct = entry[:direct]
      destination = direct ? NullGroup.new : Group.find(entry[:group_id])
      retain_members = entry[:retain_members]

      entry[:topic_ids].each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
        Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
          destination.present? && actor.ability.authorize!(:move_discussions_to, destination)
          if direct
            validate_no_anonymous_polls_for_direct!(topics.map(&:id))
          end

          topics.each do |topic|
            actor.ability.authorize!(:move, topic)
            target_group_id = destination.present? ? destination.id : nil
            target_private = resolve_target_privacy(topic, destination, entry)
            next if topic.group_id == target_group_id && topic.private == target_private

            old_group_id = topic.group_id
            old_private = topic.private

            move_locked_topic!(
              topic: topic,
              destination: destination,
              direct: direct,
              retain_members: retain_members,
              actor: actor,
              target_private: target_private,
              enqueue_group_worker: false
            )

            moved_ids << topic.id
            undo_groups[[old_group_id, old_private]] << topic.id
            source_group_ids.add(old_group_id) if old_group_id
            destination_group_ids.add(target_group_id) if target_group_id
            reindex_targets << [topic.topicable_type, topic.topicable_id]
          end
        end
      end
    end

    ActiveRecord.after_all_transactions_commit do
      destination_group_ids.each { |gid| PollGroupMembersAddedWorker.perform_later(gid) }
      reindex_targets.uniq.each do |topicable_type, topicable_id|
        if topicable_type == "Discussion"
          ReindexDiscussionWorker.perform_later(topicable_id)
        else
          ReindexPollWorker.perform_later(topicable_id)
        end
      end
    end

    publish_topics_by_ids(moved_ids.uniq, actor_id: actor.id, extra_group_ids: source_group_ids.to_a)
    undo = build_move_undo(undo_groups)
    build_batch_result(ids: all_ids, updated_count: moved_ids.uniq.size, undo: undo)
  end

  def self.move_access_batch(selection:, params:, actor:)
    ids = selection.authorize!(:move)
    return {
      topics_count: 0,
      members_losing_access_count: 0,
      can_retain_members_as_guests: false,
      anonymous_poll_topics_count: 0,
      private_to_public_count: 0
    } if ids.empty?

    direct = ActiveModel::Type::Boolean.new.cast(params[:make_direct])
    any_locked = Topic.where(id: ids).where.not(locked_at: nil).exists?

    if direct
      anonymous_poll_topics_count = Topic.where(id: ids).with_anonymous_polls.count
      losing_count = 0
      if anonymous_poll_topics_count == 0
        losing_user_ids = Set.new
        Topic.where(id: ids).where.not(group_id: nil).includes(:topicable).find_each do |topic|
          participant_ids = direct_participant_ids(topic: topic, actor: actor)
          losing_user_ids.merge(topic.members.where.not(id: participant_ids).pluck(:id))
        end
        losing_count = losing_user_ids.size
      end

      return {
        topics_count: ids.size,
        members_losing_access_count: losing_count,
        can_retain_members_as_guests: !any_locked,
        anonymous_poll_topics_count: anonymous_poll_topics_count,
        private_to_public_count: 0
      }
    end

    destination = ModelLocator.new(:group, params).locate!
    actor.ability.authorize!(:move_discussions_to, destination)
    destination_member_ids = destination.members.pluck(:id).to_set

    source_topics = Topic.where(id: ids).where.not(group_id: destination.id)
    source_group_ids = source_topics.where.not(group_id: nil).distinct.pluck(:group_id)
    losing_user_ids = Set.new

    if source_group_ids.any?
      source_member_ids = Membership.active
                                    .joins(:user)
                                    .merge(User.active)
                                    .where(group_id: source_group_ids)
                                    .distinct
                                    .pluck(:user_id)
      losing_user_ids.merge(source_member_ids.reject { |uid| destination_member_ids.include?(uid) })
    end

    private_to_public_count = if destination.public_discussions_only?
      source_topics.where(private: true).count
    else
      0
    end

    target = Topic.new(group: destination, locked_at: any_locked ? Time.current : nil)
    {
      topics_count: ids.size,
      members_losing_access_count: losing_user_ids.size,
      can_retain_members_as_guests: !any_locked && actor.can?(:add_guests, target),
      anonymous_poll_topics_count: 0,
      private_to_public_count: private_to_public_count
    }
  end

  # Count participation access, including members who can still read through
  # parent-group visibility. Direct conversion retains contributors by default;
  # other current members and guests can be kept through the same explicit choice.
  def self.move_access(topic:, params:, actor:)
    actor.ability.authorize!(:move, topic)
    if ActiveModel::Type::Boolean.new.cast(params[:make_direct])
      validate_direct_move!(topic: topic)
      return {
        members_losing_access_count: topic.members.where.not(id: direct_participant_ids(topic:, actor:)).count,
        # The mover becomes a direct-thread admin. Execution checks the real
        # destination topic's guest permission after conversion, inside the lock.
        can_retain_members_as_guests: !topic.locked_at
      }
    end

    destination = ModelLocator.new(:group, params).locate!
    actor.ability.authorize!(:move_discussions_to, destination)
    target = Topic.new(group: destination, locked_at: topic.locked_at)
    {
      members_losing_access_count: members_losing_access(topic: topic, destination: destination).count,
      can_retain_members_as_guests: actor.can?(:add_guests, target)
    }
  end

  def self.members_losing_access(topic:, destination:)
    topic.members
      .where.not(id: destination.members.select(:id))
      .where.not(id: topic.topic_readers.guests.select(:user_id))
  end
  private_class_method :members_losing_access

  def self.direct_participant_ids(topic:, actor:)
    direct_participant_ids = topic.items.where.not(user_id: nil).distinct.pluck(:user_id)
    direct_participant_ids.concat(
      topic.polls
        .where(anonymous: false)
        .joins(:stances)
        .merge(Stance.latest.cast)
        .pluck("stances.participant_id")
    )

    topic.items
      .where.not(itemable_type: nil, itemable_id: nil)
      .distinct
      .pluck(:itemable_type, :itemable_id)
      .group_by(&:first)
      .each_value do |itemables|
        direct_participant_ids.concat(
          Reaction.where(
            reactable_type: itemables.first.first,
            reactable_id: itemables.map(&:last)
          ).pluck(:user_id)
        )
      end

    direct_participant_ids.concat([actor.id, topic.topicable.author_id])
    # Historical contributions must not restore access revoked before the move.
    topic.members.where(id: direct_participant_ids.compact.uniq).pluck(:id)
  end

  def self.validate_direct_move!(topic:)
    if topic.has_anonymous_polls?
      topic.errors.add(:base, I18n.t("errors.direct_thread_anonymous_poll"))
      raise ActiveRecord::RecordInvalid, topic
    end
  end
  private_class_method :validate_direct_move!

  def self.direct_participants_retain!(topic:, actor:, retain_members: false)
    validate_direct_move!(topic: topic)
    direct_participant_ids = direct_participant_ids(topic:, actor:)
    # Snapshot current access before revoking readers. Reading alone must not
    # silently become an invitation, and revoked guests must stay excluded.
    direct_participant_ids |= topic.members.pluck(:id) if retain_members
    direct_admin_ids = [actor.id, topic.topicable.author_id].compact.uniq
    direct_revoked_at = Time.current

    topic.topic_readers
      .where.not(user_id: direct_participant_ids)
      .update_all(
        admin: false,
        revoked_at: direct_revoked_at,
        revoker_id: actor.id
      )

    direct_participant_ids.each do |user_id|
      reader = TopicReader.find_or_create_for!(user: User.find(user_id), topic:)
      reader.assign_attributes(
        admin: direct_admin_ids.include?(user_id),
        guest: true,
        inviter_id: reader.inviter_id || actor.id,
        revoked_at: nil,
        revoker_id: nil
      )
      reader.save!
    end

  end

  def self.pin(topic:, actor:)
    pin_batch(selection: TopicSelection.from_records(topic, actor: actor), actor: actor)
    topic.reload
  end

  def self.pin_batch(selection:, actor:)
    ids = selection.authorize!(:pin)
    return empty_batch_result if ids.empty?

    validate_pinnable!(ids)

    now = Time.current
    changed_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
        validate_pinnable!(topics.map(&:id))
        unpinned_ids = topics.select { |t| t.pinned_at.nil? }.map(&:id)
        if unpinned_ids.any?
          Topic.where(id: unpinned_ids).update_all(pinned_at: now, updated_at: now)
          changed_ids.concat(unpinned_ids)
        end
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id)
    undo = changed_ids.any? ? { method: "patch", path: "unpin", params: { topic_ids: changed_ids } } : nil
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.unpin(topic:, actor:)
    unpin_batch(selection: TopicSelection.from_records(topic, actor: actor), actor: actor)
    topic.reload
  end

  def self.unpin_batch(selection:, actor:)
    ids = selection.authorize!(:unpin)
    return empty_batch_result if ids.empty?

    now = Time.current
    changed_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
        pinned_ids = topics.select { |t| t.pinned_at.present? }.map(&:id)
        if pinned_ids.any?
          Topic.where(id: pinned_ids).update_all(pinned_at: nil, updated_at: now)
          changed_ids.concat(pinned_ids)
        end
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id)
    undo = changed_ids.any? ? { method: "patch", path: "pin", params: { topic_ids: changed_ids } } : nil
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.update_reader(topic:, params:, actor:)
    set_volume_batch(
      selection: TopicSelection.from_records(topic, actor: actor),
      params: params,
      actor: actor
    )
    TopicReader.find_by(topic_id: topic.id, user_id: actor.id)
  end

  def self.set_volume_batch(selection:, params:, actor:)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    entries = normalize_volume_entries(raw, selection: selection, actor: actor)
    return empty_batch_result if entries.empty?

    all_ids = entries.flat_map { |entry| entry[:topic_ids] }.uniq.sort
    prior_by_group = Hash.new { |h, k| h[k] = [] }
    changed_ids = []
    now = Time.current

    defaults_by_topic_id = reader_volume_defaults(all_ids, actor)
    existing_by_topic_id = TopicReader.where(user_id: actor.id, topic_id: all_ids).index_by(&:topic_id)

    entries.each do |entry|
      entry[:topic_ids].each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
        to_update_ids = []
        to_insert = []

        chunk_ids.each do |topic_id|
          reader = existing_by_topic_id[topic_id]
          default_email, default_push = defaults_by_topic_id.fetch(topic_id)
          prev_email = reader&.volume_email || default_email
          prev_push = reader&.volume_push || default_push
          new_email = entry[:volume_email] || prev_email
          new_push = entry[:volume_push] || prev_push
          next if prev_email == new_email && prev_push == new_push

          changed_ids << topic_id
          prior_by_group[[prev_email, prev_push]] << topic_id

          if reader
            to_update_ids << topic_id
          else
            to_insert << {
              user_id: actor.id,
              topic_id: topic_id,
              token: TopicReader.generate_unique_secure_token,
              volume_email: new_email,
              volume_push: new_push,
              created_at: now,
              updated_at: now
            }
          end
        end

        if to_update_ids.any?
          updates = { updated_at: now }
          updates[:volume_email] = TopicReader.volume_emails.fetch(entry[:volume_email]) if entry[:volume_email]
          updates[:volume_push] = TopicReader.volume_pushes.fetch(entry[:volume_push]) if entry[:volume_push]
          TopicReader.where(user_id: actor.id, topic_id: to_update_ids).update_all(updates)
        end

        if to_insert.any?
          update_cols = [:updated_at]
          update_cols << :volume_email if entry[:volume_email]
          update_cols << :volume_push if entry[:volume_push]
          TopicReader.upsert_all(
            to_insert,
            unique_by: [:topic_id, :user_id],
            update_only: update_cols
          )
        end
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id, user_only: true)
    undo = build_volume_undo(prior_by_group)
    build_batch_result(ids: all_ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.mark_as_seen(topic:, actor:)
    actor.ability.authorize! :mark_as_seen, topic
    reader = TopicReader.find_or_create_for!(topic: topic, user: actor)
    reader.viewed!([[0, 0]])
    MessageChannelService.publish_models([topic.topicable], group_id: topic.group_id)
    MessageChannelService.publish_models([topic.topicable], user_id: actor.id)
  end

  def self.mark_as_read_simple_params(discussion_id, ranges, actor_id)
    discussion = Discussion.find(discussion_id)
    actor = User.find(actor_id)
    return unless actor.ability.can?(:mark_as_read, discussion.topic)

    mark_as_read(topic: discussion.topic, params: {ranges: ranges}, actor: actor)
  end

  def self.mark_as_read(topic:, params:, actor:)
    actor.ability.authorize! :mark_as_read, topic
    sequence_ids = RangeSet.ranges_to_list(RangeSet.to_ranges(params[:ranges]))
    NotificationService.viewed_topic_items(actor_id: actor.id, topic_id: topic.id, sequence_ids: sequence_ids)
    reader = TopicReader.find_or_create_for!(topic: topic, user: actor)
    reader.viewed!(params[:ranges])
    MessageChannelService.publish_models([topic.topicable], group_id: topic.group_id)
    MessageChannelService.publish_models([topic.topicable], user_id: actor.id)
  end

  def self.dismiss(topic:, actor:, params: {})
    dismiss_batch(selection: TopicSelection.from_records(topic, actor: actor), actor: actor)
    TopicReader.find_by(user_id: actor.id, topic_id: topic.id)
  end

  def self.dismiss_batch(selection:, actor:)
    ids = selection.authorize!(:dismiss)
    return empty_batch_result if ids.empty?

    now = Time.current
    changed_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      topics_by_id = Topic.where(id: chunk_ids).pluck(:id, :group_id, :last_activity_at).each_with_object({}) do |(id, gid, last_act), h|
        h[id] = { group_id: gid, last_activity_at: last_act }
      end
      existing_by_topic_id = TopicReader.where(user_id: actor.id, topic_id: chunk_ids).index_by(&:topic_id)
      defaults_by_topic_id = nil

      to_update_ids = []
      to_insert = []

      chunk_ids.each do |topic_id|
        info = topics_by_id[topic_id]
        next unless info

        reader = existing_by_topic_id[topic_id]
        already_dismissed = reader&.dismissed_at.present? &&
                            (info[:last_activity_at].nil? || reader.dismissed_at >= info[:last_activity_at])
        next if already_dismissed

        changed_ids << topic_id
        if reader
          to_update_ids << topic_id
        else
          defaults_by_topic_id ||= reader_volume_defaults(chunk_ids, actor)
          email, push = defaults_by_topic_id.fetch(topic_id)
          to_insert << {
            user_id: actor.id,
            topic_id: topic_id,
            token: TopicReader.generate_unique_secure_token,
            volume_email: email,
            volume_push: push,
            dismissed_at: now,
            created_at: now,
            updated_at: now
          }
        end
      end

      if to_update_ids.any?
        TopicReader.where(user_id: actor.id, topic_id: to_update_ids).update_all(dismissed_at: now, updated_at: now)
      end

      if to_insert.any?
        TopicReader.upsert_all(
          to_insert,
          unique_by: [:topic_id, :user_id],
          update_only: [:dismissed_at, :updated_at]
        )
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id, user_only: true)
    undo = changed_ids.any? ? { method: "patch", path: "recall", params: { topic_ids: changed_ids } } : nil
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.recall(topic:, actor:, params: {})
    recall_batch(selection: TopicSelection.from_records(topic, actor: actor), actor: actor)
    TopicReader.find_by(user_id: actor.id, topic_id: topic.id)
  end

  def self.recall_batch(selection:, actor:)
    ids = selection.authorize!(:dismiss)
    return empty_batch_result if ids.empty?

    now = Time.current
    changed_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      dismissed_ids = TopicReader.where(user_id: actor.id, topic_id: chunk_ids)
                                 .where.not(dismissed_at: nil)
                                 .pluck(:topic_id)
      next if dismissed_ids.empty?

      TopicReader.where(user_id: actor.id, topic_id: dismissed_ids).update_all(dismissed_at: nil, updated_at: now)
      changed_ids.concat(dismissed_ids)
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id, user_only: true)
    undo = changed_ids.any? ? { method: "patch", path: "dismiss", params: { topic_ids: changed_ids } } : nil
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.discard(topic:, actor:)
    actor.ability.authorize! :discard, topic
    discard_without_authorization(topic: topic, actor: actor)
  end

  def self.discard_batch(selection:, actor:, allow_async: true)
    ids = selection.authorize!(:discard)
    return empty_batch_result if ids.empty?

    if allow_async && ids.size > BATCH_SYNC_SERIALIZE_LIMIT
      TopicBatchActionWorker.perform_later("discard", actor.id, { "topic_ids" => ids })
      return build_batch_result(ids: ids, updated_count: ids.size, undo: nil, queued: true)
    end

    discarded_at = Time.current.change(usec: 0)
    changed_ids = []
    reindex_discussion_ids = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
        topics.each do |topic|
          next if topic.discarded_at.present?
          topicable = discard_locked_topic!(topic: topic, actor: actor, discarded_at: discarded_at)
          changed_ids << topic.id
          reindex_discussion_ids << topicable.id if topicable.is_a?(Discussion)
        end
      end
    end

    if reindex_discussion_ids.any?
      ActiveRecord.after_all_transactions_commit do
        reindex_discussion_ids.uniq.each { |discussion_id| ReindexDiscussionWorker.perform_later(discussion_id) }
      end
    end

    publish_topics_by_ids(changed_ids, actor_id: actor.id)
    undo = if changed_ids.any?
      {
        method: "patch",
        path: "undiscard",
        params: { topic_ids: changed_ids, discarded_at: discarded_at.iso8601 }
      }
    end
    build_batch_result(ids: ids, updated_count: changed_ids.size, undo: undo)
  end

  def self.undiscard_batch(selection:, params: {}, actor:, allow_async: true)
    ids = selection.authorize!(:undiscard)
    return empty_batch_result if ids.empty?

    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    expected_discarded_at = raw[:discarded_at].present? ? Time.zone.parse(raw[:discarded_at].to_s) : nil

    if allow_async && ids.size > BATCH_SYNC_SERIALIZE_LIMIT
      payload = { "topic_ids" => ids }
      payload["discarded_at"] = expected_discarded_at.iso8601 if expected_discarded_at
      TopicBatchActionWorker.perform_later("undiscard", actor.id, payload)
      return build_batch_result(ids: ids, updated_count: ids.size, undo: nil, queued: true)
    end

    restored_ids = []
    reindex_targets = []

    ids.each_slice(BATCH_CHUNK_SIZE) do |chunk_ids|
      Topic.where(id: chunk_ids).order(:id).with_write_lock do |topics|
        topics.each do |topic|
          next if topic.discarded_at.nil?
          if expected_discarded_at && (topic.discarded_at.to_i != expected_discarded_at.to_i || topic.discarded_by != actor.id)
            next
          end

          topic_discarded_at = topic.discarded_at
          topic_discarded_by = topic.discarded_by
          topicable = topic.topicable

          PaperTrail.request(whodunnit: actor.id) do
            topic.update!(discarded_at: nil, discarded_by: nil)
          end

          matching_polls = topic.polls.where(discarded_at: topic_discarded_at, discarded_by: topic_discarded_by)
          matching_polls.where(poll_type: "event").find_each do |poll|
            poll.update!(discarded_at: nil, discarded_by: nil, calendar_sequence: poll.calendar_sequence + 1)
          end
          unless topicable.is_a?(Poll) && topicable.event?
            if topicable.discarded_at.present?
              topicable.update!(discarded_at: nil, discarded_by: nil)
            end
          else
            topicable.reload
          end
          matching_polls.where.not(discarded_at: nil).update_all(discarded_at: nil, discarded_by: nil)

          restored_ids << topic.id
          reindex_targets << [topic.topicable_type, topic.topicable_id]
        end
      end
    end

    if reindex_targets.any?
      ActiveRecord.after_all_transactions_commit do
        reindex_targets.uniq.each do |topicable_type, topicable_id|
          if topicable_type == "Discussion"
            ReindexDiscussionWorker.perform_later(topicable_id)
          else
            ReindexPollWorker.perform_later(topicable_id)
          end
        end
      end
    end

    publish_topics_by_ids(restored_ids, actor_id: actor.id)
    undo = restored_ids.any? ? { method: "delete", path: "discard", params: { topic_ids: restored_ids } } : nil
    build_batch_result(ids: ids, updated_count: restored_ids.size, undo: undo)
  end

  def self.discard_without_authorization(topic:, actor:)
    discarded_at = Time.current.change(usec: 0)
    topicable = topic.with_lock do
      discard_locked_topic!(topic: topic, actor: actor, discarded_at: discarded_at)
    end
    ActiveRecord.after_all_transactions_commit do
      ReindexDiscussionWorker.perform_later(topicable.id) if topicable.is_a?(Discussion)
    end
    topicable
  end

  def self.discard_locked_topic!(topic:, actor:, discarded_at:)
    topicable = topic.topicable
    PaperTrail.request(whodunnit: actor.id) do
      topic.update!(discarded_at: discarded_at, discarded_by: actor.id)
    end
    topic.polls.where(poll_type: 'event', discarded_at: nil).find_each do |poll|
      poll.update!(discarded_at: discarded_at, discarded_by: actor.id,
                   calendar_sequence: poll.calendar_sequence + 1)
    end
    unless topicable.is_a?(Poll) && topicable.event?
      topicable.update!(discarded_at: discarded_at, discarded_by: actor.id)
    else
      topicable.reload
    end
    topic.polls.where(discarded_at: nil).update_all(discarded_at: discarded_at, discarded_by: actor.id)
    topicable
  end
  private_class_method :discard_locked_topic!

  def self.moved_discussion_privacy_for(topic, destination)
    case destination.discussion_privacy_options
    when 'public_only'  then false
    when 'private_only' then true
    else                     topic.private
    end
  end

  def self.mark_digest_as_read(user_id, time_start_i, time_finish_i)
    user = User.find_by!(id: user_id)
    time_start  = Time.at(time_start_i).utc
    time_finish = Time.at(time_finish_i).utc
    time_range = time_start..time_finish

    TopicQuery.relevant_to(
      user: user,
      public_group_ids: user.group_follows.pluck(:group_id),
      only_unread: true,
      or_subgroups: false
    )
      .where("topics.last_activity_at > ?", time_start).each do |topic|
      sequence_ids = topic.items.where("topic_items.created_at": time_range).pluck(:sequence_id)
      TopicReader.find_or_create_for!(user: user, topic: topic).viewed!(sequence_ids)
    end
  end

  def self.legacy_misordered_poll_created_topic_ids
    TopicItem
      .joins("INNER JOIN topic_items later_comments ON later_comments.topic_id = topic_items.topic_id")
      .where("topic_items.kind = ?", 'poll_created')
      .where("later_comments.kind = ?", 'new_comment')
      .where("topic_items.topic_id IS NOT NULL")
      .where("topic_items.sequence_id > later_comments.sequence_id")
      .where("topic_items.created_at < later_comments.created_at")
      .distinct
      .pluck(:topic_id)
  end

  def self.enqueue_legacy_poll_created_resequence
    legacy_misordered_poll_created_topic_ids.tap do |topic_ids|
      topic_ids.each do |topic_id|
        ResequenceLegacyPollCreatedTopicWorker.perform_later(topic_id)
      end
    end.length
  end

  def self.resequence_chronologically(topic_id)
    topic = Topic.find_by(id: topic_id)
    return unless topic

    Topic.transaction do
      repair(topic.id)
      topic.reload

      root_topic_item = topic.topicable.created_topic_item
      next unless root_topic_item

      topic_item_ids = TopicItem.where(topic_id: topic.id)
                       .where.not(id: root_topic_item.id)
                       .order(:created_at, :id)
                       .pluck(:id)

      TopicItem.where(topic_id: topic.id).update_all(sequence_id: nil, position: 0, position_key: nil)
      TopicItem.where(id: root_topic_item.id).update_all(sequence_id: 0, position: 0, depth: 0, parent_id: nil, position_key: '00000', topic_id: topic.id)

      topic_item_ids.each.with_index(1) do |topic_item_id, sequence_id|
        TopicItem.where(id: topic_item_id).update_all(sequence_id: sequence_id)
      end

      repair(topic.id)
    end
  end

  def self.repair(topic_id)
    topic = Topic.find_by(id: topic_id)
    return unless topic
    topicable = topic.topicable
    return unless topicable

    Topic.where(id: topic.id).with_write_lock(:id) do |ids|
      next if ids.empty?
      repair_topic(topic, topicable)
    end
  end

  def self.repair_topic(topic, topicable)
    # ensure topicable.created_topic_item exists
    unless topicable.created_topic_item
      TopicItem.insert!(
        kind: topicable.created_topic_item_kind.to_s,
        user_id: topicable.author_id,
        topic_id: topic.id,
        itemable_id: topicable.id,
        itemable_type: topicable.class.name,
        created_at: topicable.created_at
      )
      topicable.reload
    end

    created_topic_item = topicable.created_topic_item
    duplicate_created_topic_items = TopicItem.where(
      itemable: topicable,
      kind: topicable.created_topic_item_kind.to_s,
      topic_id: topic.id
    )
                                    .where.not(id: created_topic_item.id)
    TopicItem.where(parent_id: duplicate_created_topic_items.select(:id)).update_all(parent_id: created_topic_item.id)
    duplicate_created_topic_items.destroy_all
    TopicItem.where(topic_id: topic.id, sequence_id: 0).where.not(id: created_topic_item.id).update_all(sequence_id: nil, position: 0, position_key: nil)
    created_topic_item.update_columns(sequence_id: 0, position: 0, depth: 0, parent_id: nil, position_key: '00000', topic_id: topic.id)

    TopicItem.where(topic_id: topic.id, sequence_id: nil).where.not(id: created_topic_item.id).order(:id).each(&:set_sequence_id!)

    # rebuild ancestry of topic_items based on itemable relationships
    items = TopicItem.where(topic_id: topic.id).where.not(id: created_topic_item.id).order(:sequence_id)
    items.update_all(parent_id: created_topic_item.id, position: 0, position_key: nil, depth: 1)
    items.reload.compact.each(&:set_parent_and_depth!)

    parent_ids = items.pluck(:parent_id).compact.uniq

    reset_child_positions(created_topic_item.id, "00000")
    TopicItem.where(id: parent_ids).order(:depth).each do |parent_topic_item|
      parent_topic_item.reload
      reset_child_positions(parent_topic_item.id, parent_topic_item.position_key)
    end

    ActiveRecord::Base.connection.execute(
      "UPDATE topic_items
       SET child_count = (
        SELECT count(children.id) FROM topic_items children
        WHERE children.parent_id = topic_items.id
      )
      WHERE topic_id = #{topic.id.to_i}")

    created_topic_item.reload.update_columns(
      child_count: created_topic_item.children.count
    )
    topic.update_sequence_info!

    # Repair can change which contribution occupies the root sequence.
    TagService.refresh_topic_tags!([topic.id])

    # ensure all the topic_readers have valid read_ranges values
    TopicReader.where(topic_id: topic.id).each do |reader|
      reader.update_columns(
        read_ranges_string: RangeSet.serialize(
          RangeSet.intersect_ranges(reader.read_ranges, topic.ranges)
        )
      )
    end
  end

  private_class_method :repair_topic

  def self.verify_integrity!(topic_id)
    topic_items = TopicItem.where(topic_id: topic_id).to_a
    topic_items_by_id = topic_items.index_by(&:id)
    child_counts = topic_items.group_by(&:parent_id).transform_values(&:length)
    failures = []

    topic_items.each do |topic_item|
      expected_child_count = child_counts.fetch(topic_item.id, 0)
      failures << "topic_item #{topic_item.id} child_count" unless topic_item.child_count == expected_child_count
      failures << "topic_item #{topic_item.id} sequence_id" if topic_item.sequence_id.nil?
      failures << "topic_item #{topic_item.id} position" if topic_item.position.nil?
      failures << "topic_item #{topic_item.id} position_key" if topic_item.position_key.blank?

      if topic_item.parent_id
        parent = topic_items_by_id[topic_item.parent_id]
        failures << "topic_item #{topic_item.id} parent" unless parent
        failures << "topic_item #{topic_item.id} depth" if parent && topic_item.depth != parent.depth + 1
        failures << "topic_item #{topic_item.id} position ancestry" if parent && !topic_item.position_key.to_s.start_with?("#{parent.position_key}-")
      end
    end

    return if failures.empty?

    raise IntegrityError, "Topic #{topic_id} repair failed: #{failures.join(', ')}"
  end

  def self.reset_child_positions(parent_id, parent_position_key)
    parent_id = parent_id.to_i
    position_key_sql = if parent_position_key.nil?
      "CONCAT(REPEAT('0',5-LENGTH(CONCAT(t.seq))), t.seq)"
    else
      quoted_prefix = ActiveRecord::Base.connection.quote("#{parent_position_key}-")
      "CONCAT(#{quoted_prefix}, CONCAT(REPEAT('0',5-LENGTH(CONCAT(t.seq) ) ), t.seq) )"
    end
    ActiveRecord::Base.connection.execute(
      "UPDATE topic_items SET position = t.seq, position_key = #{position_key_sql}
        FROM (
          SELECT id AS id, row_number() OVER(ORDER BY sequence_id) AS seq
          FROM topic_items
          WHERE parent_id = #{parent_id}
        ) AS t
      WHERE topic_items.id = t.id and
            topic_items.position is distinct from t.seq")
    SequenceService.drop_seq!('events_position', parent_id)
  end

  def self.repair_all
    Topic.pluck(:id).each do |id|
      RepairTopicWorker.perform_later(id)
    end
  end

  def self.extract_link_preview_urls(topic)
    urls = topic.topicable.respond_to?(:link_previews) ? topic.topicable.link_previews.map { |lp| lp['url'] } : []
    topic.items.each do |topic_item|
      if topic_item.itemable.present? && topic_item.itemable.respond_to?(:link_previews)
        urls.concat(topic_item.itemable.link_previews.map {|lp| lp['url']})
      end
    end
    urls.compact.uniq
  end

  def self.add_users(topic:, actor:, user_ids:, emails:, audience:, model: topic)
    users = UserInviter.where_or_create!(actor: actor,
                                         user_ids: user_ids,
                                         emails: emails,
                                         model: model,
                                         audience: audience)

    add_readers(topic: topic, actor: actor, users: users)
  end

  # Grant resolved invitees topic access with the same guest status and volume
  # defaults across discussion and poll invitations. Audience notification
  # permission does not itself authorize granting new guest access.
  def self.add_readers(topic:, actor:, users:)
    if users.where.not(id: topic.members.select(:id)).exists?
      actor.ability.authorize!(:add_guests, topic)
    end

    volume_by_user_id = {}

    if topic.group_id
      Membership.active.where(group_id: topic.group_id,
                              user_id: users.pluck(:id)).find_each do |membership|
        volume_by_user_id[membership.user_id] = [
          membership.volume_email || membership.user.volume_email_default,
          membership.volume_push || membership.user.volume_push_default
        ]
      end
    end

    # Reading a visible thread creates a non-guest reader. Inviting that person
    # later must grant access on the existing row, preserving delivery settings,
    # read history and admin status. Renew revoked guest invitations as well.
    guest_user_ids = users.pluck(:id) - volume_by_user_id.keys
    TopicReader.where(topic_id: topic.id, user_id: guest_user_ids)
      .where('guest = FALSE OR revoked_at IS NOT NULL')
      .update_all(guest: true, inviter_id: actor.id, accepted_at: nil,
                  revoked_at: nil, revoker_id: nil, updated_at: Time.current)

    TopicReader.
      where(topic_id: topic.id, user_id: users.map(&:id)).
      where("revoked_at is not null").update_all(revoked_at: nil, revoker_id: nil)

    rows = users.map do |user|
      email, push = volume_by_user_id.fetch(
        user.id,
        [ user.volume_email_default, user.volume_push_default ]
      )
      {
        user_id: user.id,
        topic_id: topic.id,
        inviter_id: actor&.id,
        token: TopicReader.generate_unique_secure_token,
        guest: !volume_by_user_id.key?(user.id),
        admin: false,
        volume_email: email,
        volume_push: push
      }
    end

    TopicReader.insert_all(rows) if rows.any?

    users
  end

  def self.empty_batch_result
    BatchResult.new(topics: [], updated_count: 0, undo: nil, queued: false, refresh: false)
  end
  private_class_method :empty_batch_result

  def self.build_batch_result(ids:, updated_count:, undo:, queued: false)
    if queued
      return BatchResult.new(topics: [], updated_count: updated_count, undo: nil, queued: true, refresh: true)
    end

    if ids.size > BATCH_SYNC_SERIALIZE_LIMIT
      BatchResult.new(topics: [], updated_count: updated_count, undo: undo, queued: false, refresh: true)
    else
      topics = Topic.where(id: ids).includes(:topicable).order(:id).to_a
      BatchResult.new(topics: topics, updated_count: updated_count, undo: undo, queued: false, refresh: false)
    end
  end
  private_class_method :build_batch_result

  def self.validate_no_active_polls!(topic_ids)
    return if topic_ids.empty?

    blocked_topic_id = Poll.active.where(topic_id: topic_ids).limit(1).pick(:topic_id)
    return unless blocked_topic_id

    topic = Topic.find(blocked_topic_id)
    topic.errors.add(:base, I18n.t("errors.lock_thread_open_polls"))
    raise ActiveRecord::RecordInvalid, topic
  end
  private_class_method :validate_no_active_polls!

  def self.validate_pinnable!(topic_ids)
    return if topic_ids.empty?

    locked_topic = Topic.where(id: topic_ids).where.not(locked_at: nil).first
    if locked_topic
      locked_topic.errors.add(:base, I18n.t("errors.pin_locked_thread"))
      raise ActiveRecord::RecordInvalid, locked_topic
    end

    direct_topic = Topic.where(id: topic_ids, group_id: nil).first
    if direct_topic
      direct_topic.errors.add(:base, I18n.t("errors.pin_direct_thread"))
      raise ActiveRecord::RecordInvalid, direct_topic
    end
  end
  private_class_method :validate_pinnable!

  def self.reader_volume_defaults(topic_ids, actor)
    group_id_by_topic_id = Topic.where(id: topic_ids).pluck(:id, :group_id).to_h
    group_ids = group_id_by_topic_id.values.compact.uniq
    memberships_by_group_id = if group_ids.any?
      actor.memberships.where(group_id: group_ids).index_by(&:group_id)
    else
      {}
    end

    topic_ids.each_with_object({}) do |topic_id, memo|
      membership = memberships_by_group_id[group_id_by_topic_id[topic_id]]
      memo[topic_id] = [
        membership&.volume_email || actor.volume_email_default,
        membership&.volume_push || actor.volume_push_default
      ]
    end
  end
  private_class_method :reader_volume_defaults

  def self.normalize_volume_entries(raw, selection:, actor:)
    if raw[:volumes].present?
      Array(raw[:volumes]).filter_map do |entry|
        entry = entry.to_h.with_indifferent_access
        sub_selection = TopicSelection.from_params({ topic_ids: entry[:topic_ids] }, actor: actor)
        ids = sub_selection.authorize!(:set_volume)
        next if ids.empty?

        email, push = validate_volume_values!(entry[:volume_email], entry[:volume_push])
        { topic_ids: ids, volume_email: email, volume_push: push }
      end
    else
      ids = selection.authorize!(:set_volume)
      return [] if ids.empty?

      email, push = validate_volume_values!(raw[:volume_email], raw[:volume_push])
      [{ topic_ids: ids, volume_email: email, volume_push: push }]
    end
  end
  private_class_method :normalize_volume_entries

  def self.validate_volume_values!(email, push)
    email_str = email.present? ? email.to_s : nil
    push_str = push.present? ? push.to_s : nil
    invalid = (email_str.nil? && push_str.nil?) ||
              (email_str && !TopicReader.volume_emails.key?(email_str)) ||
              (push_str && !TopicReader.volume_pushes.key?(push_str))
    if invalid
      reader = TopicReader.new
      reader.errors.add(:volume_email, I18n.t(:"activerecord.errors.messages.invalid"))
      raise ActiveRecord::RecordInvalid, reader
    end
    [email_str, push_str]
  end
  private_class_method :validate_volume_values!

  def self.build_volume_undo(prior_by_group)
    return nil if prior_by_group.empty?

    if prior_by_group.size == 1
      (email, push), topic_ids = prior_by_group.first
      {
        method: "patch",
        path: "set_volume",
        params: { topic_ids: topic_ids.sort, volume_email: email, volume_push: push }
      }
    else
      volumes = prior_by_group.map do |(email, push), topic_ids|
        { topic_ids: topic_ids.sort, volume_email: email, volume_push: push }
      end
      {
        method: "patch",
        path: "set_volume",
        params: { volumes: volumes }
      }
    end
  end
  private_class_method :build_volume_undo

  def self.move_locked_topic!(topic:, destination:, direct:, retain_members:, actor:, target_private: nil, enqueue_group_worker: true)
    members_to_retain = members_losing_access(topic: topic, destination: destination) if retain_members && !direct
    direct_participants_retain!(topic: topic, actor: actor, retain_members: retain_members) if direct

    PaperTrail.request(whodunnit: actor.id) do
      topic.update!(
        group_id: destination.present? ? destination.id : nil,
        private: target_private.nil? ? moved_discussion_privacy_for(topic, destination) : target_private
      )
    end
    PgSearch::Document.where(topic_id: topic.id).update_all(group_id: topic.group_id)

    if destination.present?
      # Active members of the destination group inherit access via membership,
      # so clear stale guest flags (e.g. from a direct thread or prior guest
      # invite) and any prior reader revocation.
      topic.topic_readers
        .where(user_id: Membership.active.where(group_id: destination.id).select(:user_id))
        .where("guest = TRUE OR revoked_at IS NOT NULL")
        .update_all(guest: false, revoked_at: nil, revoker_id: nil, updated_at: Time.current)
    end

    if retain_members
      actor.ability.authorize!(:add_guests, topic)
      unless direct
        members_to_retain.in_batches(of: 500) do |users|
          add_readers(topic: topic, actor: actor, users: users)
        end
      end
    end

    PollGroupMembersAddedWorker.perform_later(topic.group_id) if enqueue_group_worker && topic.group_id
    TopicItems::DiscussionMoved.create!(
      itemable: topic.topicable,
      user: actor,
      created_at: Time.current
    )
  end
  private_class_method :move_locked_topic!

  def self.resolve_target_privacy(topic, destination, entry)
    case destination.discussion_privacy_options
    when "public_only"  then false
    when "private_only" then true
    else
      entry.key?(:private) && !entry[:private].nil? ? ActiveModel::Type::Boolean.new.cast(entry[:private]) : topic.private
    end
  end
  private_class_method :resolve_target_privacy

  def self.validate_no_anonymous_polls_for_direct!(topic_ids)
    return if topic_ids.empty?

    blocked_topic = Topic.where(id: topic_ids).with_anonymous_polls.first
    return unless blocked_topic

    blocked_topic.errors.add(:base, I18n.t("errors.direct_thread_anonymous_poll"))
    raise ActiveRecord::RecordInvalid, blocked_topic
  end
  private_class_method :validate_no_anonymous_polls_for_direct!

  def self.normalize_move_entries(raw, selection:, actor:)
    entries = if raw[:moves].present?
      Array(raw[:moves]).filter_map do |item|
        item = item.to_h.with_indifferent_access
        sub_selection = TopicSelection.from_params({ topic_ids: item[:topic_ids] }, actor: actor)
        ids = sub_selection.authorize!(:move)
        next if ids.empty?

        direct = ActiveModel::Type::Boolean.new.cast(item[:make_direct])
        destination = direct ? NullGroup.new : ModelLocator.new(:group, item).locate!
        destination.present? && actor.ability.authorize!(:move_discussions_to, destination)
        validate_no_anonymous_polls_for_direct!(ids) if direct

        entry = {
          topic_ids: ids,
          direct: direct,
          group_id: destination.present? ? destination.id : nil,
          retain_members: ActiveModel::Type::Boolean.new.cast(item[:retain_members_as_guests])
        }
        entry[:private] = item[:private] if item.key?(:private)
        entry
      end
    else
      ids = selection.authorize!(:move)
      return [] if ids.empty?

      direct = ActiveModel::Type::Boolean.new.cast(raw[:make_direct])
      destination = direct ? NullGroup.new : ModelLocator.new(:group, raw).locate!
      destination.present? && actor.ability.authorize!(:move_discussions_to, destination)
      validate_no_anonymous_polls_for_direct!(ids) if direct
      retain_members = ActiveModel::Type::Boolean.new.cast(raw[:retain_members_as_guests])
      if retain_members && destination.present?
        actor.ability.authorize!(:add_guests, Topic.new(group: destination))
      end

      [{
        topic_ids: ids,
        direct: direct,
        group_id: destination.present? ? destination.id : nil,
        retain_members: retain_members
      }]
    end
    entries
  end
  private_class_method :normalize_move_entries

  def self.serialize_move_worker_payload(entries)
    {
      "moves" => entries.map do |entry|
        hash = {
          "topic_ids" => entry[:topic_ids],
          "make_direct" => entry[:direct],
          "group_id" => entry[:group_id],
          "retain_members_as_guests" => entry[:retain_members]
        }
        hash["private"] = entry[:private] if entry.key?(:private)
        hash
      end
    }
  end
  private_class_method :serialize_move_worker_payload

  def self.build_move_undo(undo_groups)
    return nil if undo_groups.empty?

    moves = undo_groups.map do |(orig_group_id, orig_private), tids|
      entry = { topic_ids: tids.sort, private: orig_private }
      if orig_group_id
        entry[:group_id] = orig_group_id
      else
        entry[:make_direct] = true
      end
      entry
    end
    { method: "patch", path: "move", params: { moves: moves } }
  end
  private_class_method :build_move_undo

  def self.load_root_topic_items(topics)
    topic_ids = topics.map(&:id)
    return {} if topic_ids.empty?

    items = TopicItem.where(topic_id: topic_ids, kind: %w[new_discussion poll_created]).to_a
    expected = topics.each_with_object({}) { |t, h| h[t.id] = [t.topicable_type, t.topicable_id] }
    items.each_with_object({}) do |item, h|
      next unless expected[item.topic_id] == [item.itemable_type, item.itemable_id]
      h[item.topic_id] ||= item
    end
  end
  private_class_method :load_root_topic_items

  def self.normalize_tag_entries(raw, selection:, actor:)
    if raw[:operations].present?
      Array(raw[:operations]).filter_map do |op|
        op = op.to_h.with_indifferent_access
        sub_selection = TopicSelection.from_params({ topic_ids: op[:topic_ids] }, actor: actor)
        ids = sub_selection.authorize!(:update_tags)
        next if ids.empty?

        if op.key?(:tags) && !op.key?(:add_tags) && !op.key?(:remove_tags)
          { topic_ids: ids, mode: :replace, tags: TagService.clean_tag_names(op[:tags]) }
        else
          {
            topic_ids: ids,
            mode: :delta,
            add_tags: TagService.clean_tag_names(op[:add_tags]),
            remove_tags: TagService.clean_tag_names(op[:remove_tags])
          }
        end
      end
    else
      ids = selection.authorize!(:update_tags)
      return [] if ids.empty?

      if raw.key?(:tags) && !raw.key?(:add_tags) && !raw.key?(:remove_tags)
        [{ topic_ids: ids, mode: :replace, tags: TagService.clean_tag_names(raw[:tags]) }]
      else
        [{
          topic_ids: ids,
          mode: :delta,
          add_tags: TagService.clean_tag_names(raw[:add_tags]),
          remove_tags: TagService.clean_tag_names(raw[:remove_tags])
        }]
      end
    end
  end
  private_class_method :normalize_tag_entries

  def self.serialize_tag_worker_payload(entries)
    {
      "operations" => entries.map do |entry|
        if entry[:mode] == :replace
          { "topic_ids" => entry[:topic_ids], "tags" => entry[:tags] }
        else
          { "topic_ids" => entry[:topic_ids], "add_tags" => entry[:add_tags], "remove_tags" => entry[:remove_tags] }
        end
      end
    }
  end
  private_class_method :serialize_tag_worker_payload

  def self.build_tags_undo(gained_by_tag, lost_by_tag)
    ops_by_ids = Hash.new { |h, k| h[k] = { add_tags: [], remove_tags: [] } }
    gained_by_tag.each do |tag, tids|
      ops_by_ids[tids.uniq.sort][:remove_tags] << tag
    end
    lost_by_tag.each do |tag, tids|
      ops_by_ids[tids.uniq.sort][:add_tags] << tag
    end
    return nil if ops_by_ids.empty?

    if ops_by_ids.size == 1
      tids, change = ops_by_ids.first
      params = { topic_ids: tids }
      params[:add_tags] = change[:add_tags].sort if change[:add_tags].any?
      params[:remove_tags] = change[:remove_tags].sort if change[:remove_tags].any?
      { method: "patch", path: "tags", params: params }
    else
      operations = ops_by_ids.map do |tids, change|
        op = { topic_ids: tids }
        op[:add_tags] = change[:add_tags].sort if change[:add_tags].any?
        op[:remove_tags] = change[:remove_tags].sort if change[:remove_tags].any?
        op
      end
      { method: "patch", path: "tags", params: { operations: operations } }
    end
  end
  private_class_method :build_tags_undo

  def self.publish_topics_by_ids(topic_ids, actor_id: nil, user_only: false, extra_group_ids: [])
    return if topic_ids.empty?

    topic_ids.each_slice(BATCH_SYNC_SERIALIZE_LIMIT) do |slice_ids|
      topics = Topic.where(id: slice_ids).includes(:topicable).to_a
      next if topics.empty?

      if user_only
        MessageChannelService.publish_models(topics, user_id: actor_id) if actor_id
      else
        topics.group_by(&:group_id).each do |group_id, group_topics|
          if group_id
            MessageChannelService.publish_models(group_topics, group_id: group_id, user_id: actor_id)
          else
            # Direct topics have no group channel; publish to active guests and actor.
            recipient_ids = TopicReader.guests.where(topic_id: group_topics.map(&:id)).distinct.pluck(:user_id)
            recipient_ids |= [actor_id].compact
            recipient_ids.each do |uid|
              MessageChannelService.publish_models(group_topics, user_id: uid)
            end
          end
        end

        extra_group_ids.compact.uniq.each do |old_group_id|
          moved_out = topics.reject { |t| t.group_id == old_group_id }
          MessageChannelService.publish_models(moved_out, group_id: old_group_id) if moved_out.any?
        end
      end
    end
  end
  private_class_method :publish_topics_by_ids
end
