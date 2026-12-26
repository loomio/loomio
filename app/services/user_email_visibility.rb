# Single authority for deciding whose email address an actor may see or
# prefix-search. Email visibility is scoped per target user rather than granted
# as a blanket controller flag for an entire response.
#
# An actor may see a target user's email when any of these holds:
# 1. Target is the actor themselves.
# 2. Target has an active membership in a group the actor administers
#    (memberships.admin = true, excluding moderators and discarded groups)
#    that is accepted, or belongs to an unverified invitee (email_verified = false).
# 3. Target is an unnamed, unverified placeholder invited by the actor as an
#    active thread/poll guest (TopicReader with guest = true and inviter_id = actor.id).
#    Because UserQuery.relations and cross-group NotificationAudienceService
#    exclude pending memberships, an actor can only become inviter_id on an
#    unnamed unverified guest by supplying their email address.
class UserEmailVisibility
  # Defers the visibility query until a serializer actually checks a user other
  # than the current user, avoiding database queries on hot paths like voting.
  class LazySet
    def initialize(actor:, user_ids:, users: nil)
      @actor = actor
      @user_ids = user_ids
      @users = users
    end

    def include?(user_id)
      @resolved ||= UserEmailVisibility.visible_user_ids(
        actor: @actor,
        user_ids: @user_ids,
        users: @users
      )
      @resolved.include?(user_id)
    end
  end

  def self.lazy_visible_user_ids(actor:, user_ids:, users: nil)
    LazySet.new(actor: actor, user_ids: user_ids, users: users)
  end

  def self.visible_user_ids(actor:, user_ids:, users: nil)
    return Set.new unless actor&.is_logged_in?

    candidate_ids = Array(user_ids).compact.map(&:to_i).uniq
    return Set.new if candidate_ids.empty?

    visible = Set.new
    visible << actor.id if candidate_ids.include?(actor.id)

    other_ids = candidate_ids - [ actor.id ]
    return visible if other_ids.empty?

    admin_group_ids = actor.adminable_group_ids
    if admin_group_ids.any?
      visible.merge(
        Membership.active.accepted
                  .where(group_id: admin_group_ids, user_id: other_ids)
                  .distinct.pluck(:user_id)
      )
    end

    remaining_ids = other_ids - visible.to_a
    return visible if remaining_ids.empty?

    unverified_ids, nameless_unverified_ids = classify_unverified_user_ids(remaining_ids, users: users)
    return visible if unverified_ids.empty?

    if admin_group_ids.any?
      visible.merge(
        Membership.active
                  .where(group_id: admin_group_ids, user_id: unverified_ids)
                  .distinct.pluck(:user_id)
      )
    end

    guest_candidate_ids = nameless_unverified_ids - visible.to_a
    if guest_candidate_ids.any?
      visible.merge(
        TopicReader.active.guests
                   .where(inviter_id: actor.id, user_id: guest_candidate_ids)
                   .distinct.pluck(:user_id)
      )
    end

    visible
  end

  def self.membership_email_disclosable_to_group_admin?(membership:, user: membership.user)
    membership.accepted_at.present? || !user.email_verified?
  end

  def self.visible_for_membership?(membership:, user:, actor_id:, admin_group_ids:)
    return false unless actor_id.present?
    return true if membership.user_id == actor_id

    Array(admin_group_ids).include?(membership.group_id) &&
      membership_email_disclosable_to_group_admin?(membership: membership, user: user)
  end

  # Search a User relation (or a relation joined to `users`) by name, username,
  # and email. Prefix email matching is restricted to target users whose email
  # the actor is permitted to see; exact email matching is opt-in for callers
  # with invitation rights.
  def self.search_users(query, actor:, exact_email_allowed: false, scope: User.all, admin_group_ids: nil)
    return scope if query.blank?

    escaped = ActiveRecord::Base.sanitize_sql_like(query.to_s)
    bindings = { first: "#{escaped}%", other: "% #{escaped}%" }
    clauses = [
      "users.name ilike :first",
      "users.name ilike :other",
      "users.username ilike :first"
    ]

    if actor&.is_logged_in?
      admin_group_ids = actor.adminable_group_ids if admin_group_ids.nil?
      bindings[:ev_actor_id] = actor.id
      clauses << "(users.email ilike :first AND users.id = :ev_actor_id)"

      if admin_group_ids.any?
        bindings[:ev_admin_group_ids] = admin_group_ids
        clauses << <<~SQL.squish
          (users.email ilike :first AND EXISTS (
            SELECT 1 FROM memberships ev_m
            WHERE ev_m.user_id = users.id
              AND ev_m.revoked_at IS NULL
              AND ev_m.group_id IN (:ev_admin_group_ids)
              AND (ev_m.accepted_at IS NOT NULL OR users.email_verified = FALSE)
          ))
        SQL
      end

      clauses << <<~SQL.squish
        (users.email ilike :first AND users.email_verified = FALSE AND (users.name IS NULL OR users.name = '') AND EXISTS (
          SELECT 1 FROM topic_readers ev_tr
          WHERE ev_tr.user_id = users.id
            AND ev_tr.revoked_at IS NULL
            AND ev_tr.guest = TRUE
            AND ev_tr.inviter_id = :ev_actor_id
        ))
      SQL

      exact_email = query.to_s.strip
      if exact_email_allowed && exact_email.include?("@")
        clauses << "LOWER(users.email) = LOWER(:exact)"
        bindings[:exact] = exact_email
      end
    end

    scope.where(clauses.join(" OR "), bindings)
  end

  def self.classify_unverified_user_ids(candidate_ids, users:)
    if users.nil?
      rows = User.unverified.where(id: candidate_ids).pluck(:id, :name)
      unverified_ids = rows.map(&:first)
      nameless_ids = rows.filter_map { |id, name| id if name.blank? }
      return [ unverified_ids, nameless_ids ]
    end

    users_by_id = Array(users).index_by(&:id)
    unverified_ids = []
    nameless_ids = []
    missing_ids = []
    candidate_ids.each do |id|
      if (user = users_by_id[id])
        next if user.email_verified?

        unverified_ids << id
        nameless_ids << id if user[:name].blank?
      else
        missing_ids << id
      end
    end
    if missing_ids.any?
      User.unverified.where(id: missing_ids).pluck(:id, :name).each do |id, name|
        unverified_ids << id
        nameless_ids << id if name.blank?
      end
    end
    [ unverified_ids, nameless_ids ]
  end
  private_class_method :classify_unverified_user_ids
end
