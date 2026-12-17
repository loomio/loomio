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

  def self.search(chain: start, params:)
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
      chain = chain.where("users.name ilike :first OR users.name ilike :last OR
                           users.email ilike :first OR
                           users.username ilike :first OR
                           memberships.title ilike :contains",
                           first: "#{query}%",
                           last: "% #{query}%",
                           contains: "%#{query}%")
    end

    chain
  end
end
