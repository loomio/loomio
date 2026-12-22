# Permanent destruction of discarded groups, subgroups, threads, and inactive orphan accounts.
module PurgeService
  INACTIVE_ORPHAN_USER_BATCH_SIZE = 2_000
  INACTIVE_ORPHAN_USER_LIMIT = 30_000
  INACTIVE_ORPHAN_USER_RETENTION = 90.days
  DISCARDED_GROUP_DESTRUCTION_LIMIT = 500

  USER_REFERENCES = {
    anonymous_poll_voters: %i[voter_id inviter_id revoker_id],
    bookmarks: %i[user_id],
    chatbots: %i[author_id],
    comments: %i[user_id discarded_by],
    discussion_templates: %i[author_id discarded_by hider_id],
    discussions: %i[author_id discarded_by],
    email_suppressions: %i[cleared_by_id],
    group_follows: %i[user_id],
    topic_items: %i[user_id],
    groups: %i[creator_id],
    member_email_aliases: %i[user_id author_id],
    membership_requests: %i[requestor_id responder_id],
    memberships: %i[user_id inviter_id revoker_id],
    notifications: %i[actor_id],
    outcomes: %i[author_id],
    omniauth_identities: %i[user_id],
    poll_templates: %i[author_id discarded_by hider_id],
    polls: %i[author_id discarded_by],
    reactions: %i[user_id],
    stances: %i[participant_id inviter_id revoker_id redactor_id],
    subscriptions: %i[owner_id],
    tasks_users: %i[user_id],
    topic_readers: %i[user_id inviter_id revoker_id],
    topics: %i[locker_id discarded_by],
    users: %i[deactivator_id]
  }.freeze

  # Destroy accounts outside the retention period only when they have no
  # durable association with the application. Administrators are always kept;
  # their removal requires an explicit administrative action.
  def self.destroy_inactive_orphan_users(
    inactive_before: INACTIVE_ORPHAN_USER_RETENTION.ago,
    limit: INACTIVE_ORPHAN_USER_LIMIT,
    batch_size: INACTIVE_ORPHAN_USER_BATCH_SIZE
  )
    count = 0
    processed = 0
    after_id = nil

    while processed < limit
      remaining = [ batch_size, limit - processed ].min
      user_ids = if after_id
        inactive_orphan_user_ids(inactive_before: inactive_before, limit: remaining, after_id: after_id)
      else
        inactive_orphan_user_ids(inactive_before: inactive_before, limit: remaining)
      end
      break if user_ids.empty?

      user_ids.each do |id|
        ActiveRecord::Base.transaction(requires_new: true) do
          locked = User.where(id: id).lock("FOR UPDATE SKIP LOCKED").pick(:id)
          next unless locked

          user = inactive_orphan_users(inactive_before: inactive_before).where(id: id).first
          next unless user

          PaperTrail::Version.where(item_type: "User", item_id: user.id).delete_all
          PgSearch::Document.where(author_id: user.id).delete_all
          PaperTrail.request(enabled: false) { user.destroy! }
          count += 1
        end
      end

      processed += user_ids.length
      break if user_ids.length < remaining
      after_id = user_ids.last
    end

    puts "Destroyed #{count} inactive orphan users" if count.positive? && !Rails.env.test?
  end

  def self.inactive_orphan_user_ids(
    inactive_before: INACTIVE_ORPHAN_USER_RETENTION.ago,
    limit: INACTIVE_ORPHAN_USER_BATCH_SIZE,
    after_id: nil
  )
    scope = inactive_orphan_users(inactive_before: inactive_before)
    scope = scope.where("users.id > ?", after_id) if after_id
    scope.order(:id).limit(limit).pluck(:id)
  end

  def self.inactive_orphan_users(inactive_before: INACTIVE_ORPHAN_USER_RETENTION.ago)
    inactive_users = User.where(is_admin: false).where(
      "GREATEST(created_at, current_sign_in_at, last_sign_in_at, last_seen_at) < :cutoff",
      cutoff: inactive_before
    )
    scope = USER_REFERENCES.reduce(inactive_users) do |scope, (table, columns)|
      columns.reduce(scope) do |column_scope, column|
        column_scope.where("NOT EXISTS (SELECT 1 FROM #{table} purge_references WHERE purge_references.#{column} = users.id)")
      end
    end
    scope.where(<<~SQL.squish)
      NOT EXISTS (
        SELECT 1 FROM notification_deliveries
        WHERE notification_deliveries.recipient_type = 'User'
          AND notification_deliveries.recipient_id = users.id
      )
      AND NOT EXISTS (
        SELECT 1 FROM active_storage_attachments
        WHERE record_type = 'User' AND record_id = users.id
      )
      AND NOT EXISTS (
        SELECT 1 FROM notifications
        WHERE recipient_user_ids @> ARRAY[users.id]::integer[]
      )
    SQL
  end

  def self.deletable_discarded_groups(now: Time.current)
    delay_days = AppConfig.discarded_group_deletion_after_days
    return Group.none unless delay_days

    discarded_before = now - delay_days.days
    Group.discarded.parents_only.where(discarded_at: ..discarded_before)
         .where(discarded_group_tree_deletable_sql, cutoff: discarded_before, now: now)
  end

  def self.deletable_discarded_subgroups(now: Time.current)
    delay_days = AppConfig.discarded_subgroup_deletion_after_days
    return Group.none unless delay_days

    discarded_before = now - delay_days.days
    Group.discarded.where.not(parent_id: nil).where(discarded_at: ..discarded_before)
         .where("EXISTS (SELECT 1 FROM groups parent WHERE parent.id = groups.parent_id AND parent.discarded_at IS NULL)")
         .where(discarded_group_tree_deletable_sql, cutoff: discarded_before, now: now)
  end

  def self.deletable_discarded_threads(now: Time.current)
    delay_days = AppConfig.discarded_thread_deletion_after_days
    return Topic.none unless delay_days

    discarded_before = now - delay_days.days
    Topic.where.not(discarded_at: nil).where(discarded_at: ..discarded_before).where(<<~SQL.squish)
      topics.group_id IS NULL OR EXISTS (
        SELECT 1 FROM groups g WHERE g.id = topics.group_id AND g.discarded_at IS NULL
      )
    SQL
  end

  def self.discarded_group_tree_deletable_sql
    <<~SQL.squish
      NOT EXISTS (
        SELECT 1 FROM subscriptions s
        WHERE s.id = groups.subscription_id
          AND (s.chargify_subscription_id IS NOT NULL OR s.billing_service_subscription_id IS NOT NULL)
          AND s.state IN ('active', 'pending', 'past_due', 'on_hold')
          AND (s.expires_at IS NULL OR s.expires_at > :now)
      )
      AND NOT EXISTS (
        SELECT 1 FROM groups child
        WHERE child.parent_id = groups.id
          AND (child.discarded_at IS NULL OR child.discarded_at > :cutoff
               OR (child.subscription_id IS NOT NULL AND child.subscription_id IS DISTINCT FROM groups.subscription_id))
      )
    SQL
  end
  private_class_method :discarded_group_tree_deletable_sql

  def self.destroy_discarded_groups(now: Time.current, root_ids: nil)
    return 0 unless AppConfig.discarded_group_deletion_after_days

    dispatch_destruction_jobs(worker: DestroyGroupWorker, scope: deletable_discarded_groups(now: now), ids: root_ids)
  end

  def self.destroy_discarded_subgroups(now: Time.current, subgroup_ids: nil)
    return 0 unless AppConfig.discarded_subgroup_deletion_after_days

    dispatch_destruction_jobs(worker: DestroyGroupWorker, scope: deletable_discarded_subgroups(now: now), ids: subgroup_ids)
  end

  def self.destroy_discarded_threads(now: Time.current, topic_ids: nil)
    return 0 unless AppConfig.discarded_thread_deletion_after_days

    dispatch_destruction_jobs(worker: DestroyTopicWorker, scope: deletable_discarded_threads(now: now), ids: topic_ids)
  end

  def self.dispatch_destruction_jobs(worker:, scope:, ids: nil)
    SolidQueue::Job.transaction do
      connection = SolidQueue::Job.connection
      next 0 unless connection.select_value("SELECT pg_try_advisory_xact_lock(hashtextextended('loomio_discarded_group_dispatch', 0))")

      pending = SolidQueue::Job.where(queue_name: "group_destruction", finished_at: nil)
      remaining = DISCARDED_GROUP_DESTRUCTION_LIMIT - pending.count
      next 0 unless remaining.positive?

      queued_ids = pending.where(class_name: worker.name).map { |job| job.arguments.fetch("arguments").first }
      records = scope.where.not(id: queued_ids)
      records = records.where(id: ids) if ids
      records.order(:discarded_at, :id).limit(remaining).count do |record|
        worker.perform_later(record.id, record.discarded_at.iso8601(6))
      end
    end
  end
  private_class_method :dispatch_destruction_jobs

  def self.topic_version_record_ids(topic_ids)
    discussions = Discussion.where(topic_id: topic_ids)
    polls = Poll.where(topic_id: topic_ids)
    stances = Stance.where(poll_id: polls.select(:id))
    outcomes = Outcome.where(poll_id: polls.select(:id))
    comment_ids = TopicItem.where(topic_id: topic_ids, itemable_type: "Comment").distinct.pluck(:itemable_id)

    record_ids = { Topic => topic_ids, Comment => comment_ids }
    [discussions, polls, stances, outcomes].each do |scope|
      record_ids[scope.klass] = scope.ids
    end
    record_ids
  end

  def self.delete_anonymous_ballots_for_topics!(topic_ids)
    # Votes are immutable during normal use. Only purge ballots belonging to
    # the polls in this deletion transaction, under the same lock as voting.
    poll_ids = Poll.where(topic_id: topic_ids).order(:id).lock.ids
    ballots = AnonymousBallot.where(poll_id: poll_ids)
    ballot_ids = ballots.select(:id)
    AnonymousBallotChoice.where(anonymous_ballot_id: ballot_ids).delete_all
    LegacyAnonymousVoteReason.where(anonymous_ballot_id: ballot_ids).delete_all
    AnonymousOptionTally.where(poll_id: poll_ids).delete_all
    ballots.delete_all
  end

  # Deep reply chains (e.g. 2,800+ nested comments) overflow Ruby's call stack
  # when destroyed recursively through Comment#child_comments. Clear timeline
  # items first so individual comment destructions do not rebuild topic
  # sequences, then destroy comments iteratively from deepest leaves upward.
  def self.destroy_comments_for_topics!(topic_ids)
    return if topic_ids.empty?

    ordered_ids, cyclic_ids = bottom_up_comment_ids_for_topics(topic_ids)

    topic_item_ids = TopicItem.where(topic_id: topic_ids).select(:id)
    Notification.where(subject_type: "TopicItem", subject_id: topic_item_ids).find_each(&:destroy!)
    TopicItem.where(topic_id: topic_ids).delete_all

    return if ordered_ids.empty?

    if cyclic_ids.any?
      Comment.where(id: cyclic_ids, parent_type: "Comment", parent_id: cyclic_ids)
             .update_all(parent_type: nil, parent_id: nil)
    end

    ordered_ids.each_slice(200) do |batch|
      comments_by_id = Comment.where(id: batch).index_by(&:id)
      batch.each do |comment_id|
        comment = comments_by_id[comment_id]
        next unless comment

        PaperTrail.request(enabled: false) { comment.destroy! }
      end
    end
  end

  def self.bottom_up_comment_ids_for_topics(topic_ids)
    ids = Array(topic_ids).map(&:to_i).uniq
    return [ [], [] ] if ids.empty?

    sql = ActiveRecord::Base.sanitize_sql_array([ <<~SQL.squish, { topic_ids: ids } ])
      WITH RECURSIVE seed_comments AS (
        SELECT c.id
        FROM comments c
        JOIN discussions d ON c.parent_type = 'Discussion' AND c.parent_id = d.id
        WHERE d.topic_id IN (:topic_ids)
        UNION
        SELECT c.id
        FROM comments c
        JOIN polls p ON c.parent_type = 'Poll' AND c.parent_id = p.id
        WHERE p.topic_id IN (:topic_ids)
        UNION
        SELECT c.id
        FROM comments c
        JOIN stances s ON c.parent_type = 'Stance' AND c.parent_id = s.id
        JOIN polls p ON s.poll_id = p.id
        WHERE p.topic_id IN (:topic_ids)
        UNION
        SELECT c.id
        FROM comments c
        JOIN outcomes o ON c.parent_type = 'Outcome' AND c.parent_id = o.id
        JOIN polls p ON o.poll_id = p.id
        WHERE p.topic_id IN (:topic_ids)
        UNION
        SELECT ti.itemable_id AS id
        FROM topic_items ti
        WHERE ti.topic_id IN (:topic_ids) AND ti.itemable_type = 'Comment' AND ti.itemable_id IS NOT NULL
      ),
      tree AS (
        SELECT c.id, 1 AS depth, ARRAY[c.id] AS path
        FROM comments c
        JOIN seed_comments s ON s.id = c.id
        WHERE c.parent_type IS DISTINCT FROM 'Comment'
           OR NOT EXISTS (SELECT 1 FROM seed_comments p WHERE p.id = c.parent_id)
        UNION ALL
        SELECT child.id, tree.depth + 1, tree.path || child.id
        FROM comments child
        JOIN tree ON child.parent_type = 'Comment' AND child.parent_id = tree.id
        WHERE NOT child.id = ANY(tree.path)
      ),
      ranked AS (
        SELECT id, MAX(depth) AS max_depth FROM tree GROUP BY id
        UNION ALL
        SELECT s.id, 0 AS max_depth FROM seed_comments s
        WHERE NOT EXISTS (SELECT 1 FROM tree WHERE tree.id = s.id)
      )
      SELECT id, max_depth FROM ranked ORDER BY max_depth DESC, id DESC
    SQL

    rows = ActiveRecord::Base.connection.select_rows(sql)
    ordered_ids = rows.map { |id, _| id.to_i }
    cyclic_ids = rows.select { |_, depth| depth.to_i == 0 }.map { |id, _| id.to_i }
    [ ordered_ids, cyclic_ids ]
  end
  private_class_method :bottom_up_comment_ids_for_topics

  def self.delete_destroyed_versions!(record_ids)
    record_ids.each do |model, ids|
      ids.each_slice(1_000) do |batch|
        # Preserve history for any record that survived the cascade. This also
        # includes events filtered out of the normal history view.
        survivors = model.unscoped.where(id: batch).select(:id)
        PaperTrail::Version.where(item_type: model.polymorphic_name, item_id: batch).where.not(item_id: survivors).delete_all
      end
    end
  end
end
