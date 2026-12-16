# Determines whether two active users share a kept group or non-discarded topic
# relationship that permits starting direct contact. Expired (read-only) groups
# stay kept so co-members can still message each other, while discarded groups,
# discarded topics, and revoked memberships or guest readers do not grant access.
class ContactableQuery
  class << self
    def contactable(user:, actor:)
      return false unless actor&.id && user&.id && actor.active? && user.active?

      shared_membership_group?(actor.id, user.id) ||
        shared_guest_topic?(actor.id, user.id) ||
        guest_and_member_on_topic?(guest_id: user.id, member_id: actor.id) ||
        guest_and_member_on_topic?(guest_id: actor.id, member_id: user.id) ||
        member_and_requestor_on_group?(member_id: actor.id, requestor_id: user.id) ||
        member_and_requestor_on_group?(member_id: user.id, requestor_id: actor.id)
    end

    private

    def shared_membership_group?(actor_id, user_id)
      Group.kept
        .joins("INNER JOIN memberships m_actor ON m_actor.group_id = groups.id")
        .joins("INNER JOIN memberships m_user ON m_user.group_id = groups.id")
        .where(
          m_actor: { user_id: actor_id, revoked_at: nil },
          m_user: { user_id: user_id, revoked_at: nil }
        )
        .exists?
    end

    def shared_guest_topic?(actor_id, user_id)
      Topic.not_discarded
        .left_joins(:group)
        .group_kept
        .joins("INNER JOIN topic_readers tr_actor ON tr_actor.topic_id = topics.id")
        .joins("INNER JOIN topic_readers tr_user ON tr_user.topic_id = topics.id")
        .where(
          tr_actor: { user_id: actor_id, guest: true, revoked_at: nil },
          tr_user: { user_id: user_id, guest: true, revoked_at: nil }
        )
        .exists?
    end

    # When shared_membership_group? is false, the only remaining way two users
    # share a topic is via at least one active guest TopicReader (direct or group).
    def guest_and_member_on_topic?(guest_id:, member_id:)
      Topic.not_discarded
        .joins(:group)
        .merge(Group.kept)
        .joins("INNER JOIN topic_readers tr ON tr.topic_id = topics.id")
        .joins("INNER JOIN memberships m ON m.group_id = topics.group_id")
        .where(
          tr: { user_id: guest_id, guest: true, revoked_at: nil },
          m: { user_id: member_id, revoked_at: nil }
        )
        .exists?
    end

    def member_and_requestor_on_group?(member_id:, requestor_id:)
      Group.enabled
        .joins("INNER JOIN membership_requests mr ON mr.group_id = groups.id")
        .joins("INNER JOIN memberships m ON m.group_id = groups.id")
        .where(
          mr: { requestor_id: requestor_id, approved_at: nil, declined_at: nil },
          m: { user_id: member_id, revoked_at: nil }
        )
        .exists?
    end
  end
end
