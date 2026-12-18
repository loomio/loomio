class TopicQuery
  def self.start
    Topic
      .joins('LEFT JOIN groups ON topics.group_id = groups.id')
      .where(Topic.group_kept_condition)
      .where('topics.discarded_at': nil)
      .includes(:topicable)
  end

  def self.visible_to(chain: start,
                      user: LoggedOutUser.new,
                      group_ids: [],
                      tags: [],
                      or_subgroups: true,
                      only_direct: false,
                      exclude_direct: false,
                      only_unread: false,
                      topic_id: nil,
                      topic_ids: nil)
    visible_scope(
      chain: chain,
      user: user,
      group_ids: group_ids,
      tags: tags,
      or_subgroups: or_subgroups,
      only_direct: only_direct,
      exclude_direct: exclude_direct,
      only_unread: only_unread,
      public_group_ids: nil,
      topic_id: topic_id,
      topic_ids: topic_ids
    )
  end

  def self.relevant_to(chain: start,
                       user: LoggedOutUser.new,
                       group_ids: [],
                       public_group_ids: [],
                       tags: [],
                       or_subgroups: true,
                       only_direct: false,
                       exclude_direct: false,
                       only_unread: false)
    visible_scope(chain: chain, user: user, group_ids: group_ids, tags: tags, or_subgroups: or_subgroups, only_direct: only_direct, exclude_direct: exclude_direct, only_unread: only_unread, public_group_ids: public_group_ids.presence || group_ids)
  end

  def self.visible_scope(chain:,
                         user:,
                         group_ids:,
                         tags:,
                         or_subgroups:,
                         only_direct:,
                         exclude_direct: false,
                         only_unread:,
                         public_group_ids:,
                         topic_id: nil,
                         topic_ids: nil)
    return chain.none if user.deactivated_at.present?

    group_ids = Array(group_ids).compact.map(&:to_i)
    public_group_ids = Array(public_group_ids).compact.map(&:to_i) if public_group_ids

    uid = (user.id || 0).to_i
    # Logged-out topic_reader_token preview is limited to unaccepted guest
    # invitations for active, unverified non-members. Verified accounts and
    # already-accepted invitations must sign in rather than use a bearer URL.
    token_preview_sql = <<~SQL.squish
      (
        tr.token = ?
        AND tr.accepted_at IS NULL
        AND EXISTS (
          SELECT 1
          FROM users token_user
          WHERE token_user.id = tr.user_id
            AND token_user.email_verified = FALSE
            AND token_user.deactivated_at IS NULL
        )
        AND NOT EXISTS (
          SELECT 1
          FROM memberships token_membership
          WHERE token_membership.group_id = topics.group_id
            AND token_membership.user_id = tr.user_id
            AND token_membership.revoked_at IS NULL
        )
      )
    SQL
    topic_reader_join = if user.topic_reader_token
      Topic.sanitize_sql_array(["LEFT JOIN topic_readers tr ON tr.topic_id = topics.id AND (tr.user_id = ? OR #{token_preview_sql})", uid, user.topic_reader_token])
    else
      Topic.sanitize_sql_array(["LEFT JOIN topic_readers tr ON tr.topic_id = topics.id AND tr.user_id = ?", uid])
    end

    guest_topic_reader_join = if user.topic_reader_token
      Topic.sanitize_sql_array(["JOIN topic_readers tr ON tr.topic_id = topics.id AND (tr.user_id = ? OR #{token_preview_sql}) AND tr.revoked_at IS NULL AND tr.guest = TRUE", uid, user.topic_reader_token])
    else
      Topic.sanitize_sql_array(["JOIN topic_readers tr ON tr.topic_id = topics.id AND tr.user_id = ? AND tr.revoked_at IS NULL AND tr.guest = TRUE", uid])
    end

    # Arm 1: topics visible via group membership (the dominant path).
    # Separated from the guest arm so the planner can use the
    # (group_id, last_activity_at) index without being blocked by the OR.
    member_visibility = []
    member_visibility << "topics.private = false" unless public_group_ids
    member_visibility << "topics.private = false AND topics.group_id IN (:public_group_ids)" if public_group_ids&.any?
    member_visibility << "topics.group_id IN (:user_group_ids)"
    member_visibility << "groups.parent_members_can_see_discussions = TRUE AND groups.parent_id IN (:user_group_ids)" if or_subgroups
    # Authorization must see current memberships even when the user's cached
    # group IDs were loaded before revocation or expanded by another query.
    member_params = { user_group_ids: user.groups.select(:id) }
    member_params[:public_group_ids] = public_group_ids if public_group_ids&.any?

    arm1 = Topic.select("topics.*")
      .joins("LEFT JOIN groups ON topics.group_id = groups.id")
      .joins(topic_reader_join)
      .where(Topic.group_kept_condition)
      .where(discarded_at: nil)
      .where(member_visibility.join(" OR "), member_params)

    # Arm 2: topics the user has been explicitly invited to as a guest (rare).
    # Uses the (user_id, topic_id) WHERE guest = TRUE index for a near-instant lookup.
    arm2 = Topic.select("topics.*")
      .joins("LEFT JOIN groups ON topics.group_id = groups.id")
      .joins(guest_topic_reader_join)
      .where(Topic.group_kept_condition)
      .where(discarded_at: nil)

    arms = [arm1, arm2].map do |arm|
      arm = arm.where(Topic.arel_table[:id].eq(topic_id)) if topic_id
      arm = arm.where(id: topic_ids) unless topic_ids.nil?
      arm = arm.where("topics.group_id IN (?)", group_ids) if group_ids.any?
      arm = arm.where("topics.group_id IS NULL")            if only_direct
      arm = arm.where("topics.group_id IS NOT NULL")        if exclude_direct
      arm = arm.where("topics.tags @> ARRAY[?]::varchar[]", tags) if tags.any?
      if only_unread
        arm = arm
          .where("(tr.dismissed_at IS NULL) OR (tr.dismissed_at < topics.last_activity_at)")
          .where("tr.last_read_at IS NULL OR (tr.last_read_at < topics.last_activity_at)")
      end
      arm
    end

    Topic
      .from("(#{arms[0].to_sql} UNION #{arms[1].to_sql}) AS topics")
      .includes(:topicable)
  end

  def self.public_visibility_sql(public_group_ids)
    return "" unless public_group_ids.any?

    "(topics.private = false AND topics.group_id IN (:public_group_ids)) OR "
  end

  def self.filter(chain:, filter:)
    case filter
    when 'locked' then chain.where.not(locked_at: nil)
    when 'unlocked' then chain.where(locked_at: nil)
    else chain
    end.order(Arel.sql("topics.pinned_at IS NOT NULL DESC, topics.last_activity_at DESC"))
  end
end
