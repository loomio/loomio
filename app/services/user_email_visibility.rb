# Single authority for deciding whose email address an actor may see or
# prefix-search: self, accepted or unverified members of groups the actor
# administers, or unnamed unverified thread/poll guests the actor invited.
class UserEmailVisibility
  ADMIN_MEMBERSHIP_SQL = <<~SQL.squish.freeze
    EXISTS (
      SELECT 1 FROM memberships ev_m
      WHERE ev_m.user_id = users.id
        AND ev_m.revoked_at IS NULL
        AND ev_m.group_id IN (:ev_admin_group_ids)
        AND (ev_m.accepted_at IS NOT NULL OR users.email_verified = FALSE)
    )
  SQL

  INVITED_GUEST_SQL = <<~SQL.squish.freeze
    users.email_verified = FALSE AND (users.name IS NULL OR users.name = '') AND EXISTS (
      SELECT 1 FROM topic_readers ev_tr
      WHERE ev_tr.user_id = users.id
        AND ev_tr.revoked_at IS NULL
        AND ev_tr.guest = TRUE
        AND ev_tr.inviter_id = :ev_actor_id
    )
  SQL

  class LazySet
    def initialize(&loader) = (@loader = loader)
    def include?(id) = (@set ||= @loader.call).include?(id)
  end

  def self.lazy_visible_user_ids(actor:, user_ids:, users: nil)
    LazySet.new { visible_user_ids(actor: actor, user_ids: user_ids, users: users) }
  end

  def self.visible_user_ids(actor:, user_ids:, users: nil)
    return Set.new unless actor&.is_logged_in?

    ids = Array(user_ids).compact.map(&:to_i).uniq
    return Set.new if ids.empty?

    visible = ids.include?(actor.id) ? Set[actor.id] : Set.new
    other_ids = ids - [ actor.id ]
    return visible if other_ids.empty?

    admin_group_ids = actor.adminable_group_ids
    if admin_group_ids.empty? && users
      users_by_id = Array(users).index_by(&:id)
      return visible if other_ids.all? { |id| users_by_id[id]&.email_verified? }
    end

    visible.merge(visible_users_scope(actor: actor, admin_group_ids: admin_group_ids).where(id: other_ids).pluck(:id))
  end

  def self.visible_for_membership?(membership:, user: membership.user, actor_id: nil, admin_group_ids:)
    return true if actor_id.present? && membership.user_id == actor_id

    Array(admin_group_ids).include?(membership.group_id) &&
      (membership.accepted_at.present? || !user.email_verified?)
  end

  def self.search_users(query, actor:, exact_email_allowed: false, scope: User.all)
    return scope if query.blank?

    escaped = ActiveRecord::Base.sanitize_sql_like(query.to_s)
    bindings = { first: "#{escaped}%", other: "% #{escaped}%" }
    clauses = [
      "users.name ilike :first",
      "users.name ilike :other",
      "users.username ilike :first"
    ]

    if actor&.is_logged_in?
      admin_group_ids = actor.adminable_group_ids
      bindings[:ev_actor_id] = actor.id
      clauses << "(users.email ilike :first AND users.id = :ev_actor_id)"
      if admin_group_ids.any?
        bindings[:ev_admin_group_ids] = admin_group_ids
        clauses << "(users.email ilike :first AND #{ADMIN_MEMBERSHIP_SQL})"
      end
      clauses << "(users.email ilike :first AND #{INVITED_GUEST_SQL})"

      exact_email = query.to_s.strip
      if exact_email_allowed && exact_email.include?("@")
        clauses << "LOWER(users.email) = LOWER(:exact)"
        bindings[:exact] = exact_email
      end
    end

    scope.where(clauses.join(" OR "), bindings)
  end

  def self.visible_users_scope(actor:, admin_group_ids:)
    bindings = { ev_actor_id: actor.id }
    clauses = [ "(#{INVITED_GUEST_SQL})" ]
    if admin_group_ids.any?
      bindings[:ev_admin_group_ids] = admin_group_ids
      clauses.unshift(ADMIN_MEMBERSHIP_SQL)
    end
    User.where(clauses.join(" OR "), bindings)
  end
  private_class_method :visible_users_scope
end
