class MembershipQuery
  def self.start
    Membership.includes(:group, :user, :inviter).joins(:group).joins(:user).active
  end

  def self.visible_to(user: , chain: start)
    chain.where(
      "memberships.group_id IN (:group_ids) OR
       (groups.parent_id IN (:admin_group_ids) AND groups.is_visible_to_parent_members = TRUE)",
      group_ids: user.group_ids,
      admin_group_ids: user.adminable_group_ids
    )
  end

  def self.search(chain: start, params:, actor: nil)
    if group = Group.find_by(id: params[:group_id])
      group_ids = case params[:subgroups]
        when 'mine', 'all'
          group.id_and_subgroup_ids
        else
          [group.id]
        end
      chain = chain.where(group_id: group_ids)
    end

    if params[:user_ids]
      chain = chain.where('memberships.user_id': params[:user_ids])
    end

    case params[:filter]
    when 'admin'
      chain = chain.admin
    when 'moderator'
      chain = chain.moderators
    when 'delegate'
      chain = chain.delegates
    when 'pending'
      chain = chain.pending
    when 'accepted'
      chain = chain.accepted
    end

    query = params[:q].to_s
    if query.length > 0
      escaped = ActiveRecord::Base.sanitize_sql_like(query)
      conditions = [
        "users.name ilike :first",
        "users.name ilike :last",
        "users.username ilike :first",
        "memberships.title ilike :contains"
      ]
      bindings = {
        first: "#{escaped}%",
        last: "% #{escaped}%",
        contains: "%#{escaped}%"
      }

      email_conditions, email_bindings = email_search_conditions(query: query, group_ids: group_ids, actor: actor)
      conditions.concat(email_conditions)
      bindings.merge!(email_bindings)

      chain = chain.where(conditions.join(" OR "), bindings)
    end

    chain
  end

  # Prefix email search matches MembershipSerializer / UserEmailVisibility:
  # own row, accepted members of groups the actor administers, or unverified
  # invitees in those groups. Non-admin inviters can still look up an existing
  # member by exact email address without gaining a character-by-character
  # prefix oracle.
  def self.email_search_conditions(query:, group_ids:, actor:)
    return [ [], {} ] unless actor&.is_logged_in?

    conditions = [ "(memberships.user_id = :actor_id AND users.email ilike :first)" ]
    bindings = { actor_id: actor.id }

    admin_group_ids = actor.adminable_group_ids
    if admin_group_ids.any?
      conditions << "(memberships.group_id IN (:admin_group_ids) AND (memberships.accepted_at IS NOT NULL OR users.email_verified = FALSE) AND users.email ilike :first)"
      bindings[:admin_group_ids] = admin_group_ids
    end

    exact_email = query.strip
    if exact_email.include?("@")
      candidate_group_ids = (group_ids || actor.group_ids) - admin_group_ids
      invitable_group_ids = Group.where(id: candidate_group_ids)
                                 .select { |candidate| actor.can?(:invite_people, candidate) }
                                 .map(&:id)
      if invitable_group_ids.any?
        conditions << "(memberships.group_id IN (:invitable_group_ids) AND LOWER(users.email) = LOWER(:exact_email))"
        bindings[:invitable_group_ids] = invitable_group_ids
        bindings[:exact_email] = exact_email
      end
    end

    [ conditions, bindings ]
  end
  private_class_method :email_search_conditions
end
