module Ability::Membership
  def initialize(user)
    super(user)

    can :show, ::Membership do |membership|
      membership.user_id == user.id || membership.group.admins.exists?(user.id) || membership.inviter_id == user.id
    end

    can [:update], ::Membership do |membership|
      membership.user_id == user.id || membership.group.admins.exists?(user.id)
    end

    can :set_weight, ::Membership do |membership|
      membership.group.admins.exists?(user.id)
    end

    can [:make_admin], ::Membership do |membership|
      membership.group.admins.exists?(user.id) ||
      (user_is_member_of?(membership.group_id) && membership.user == user && membership.group.admin_memberships.count == 0) ||
      (user_is_admin_of?(membership.group.parent_id) && user == membership.user)
    end

    can [:make_moderator], ::Membership do |membership|
      membership.group.admins.exists?(user.id)
    end

    can [:remove_moderator], ::Membership do |membership|
      membership.user == user || user_is_admin_of?(membership.group_id)
    end

    can [:make_delegate, :remove_delegate], ::Membership do |membership|
      membership.group.admins.exists?(user.id)
    end

    can :resend, ::Membership do |membership|
      !membership.accepted_at? && user_is_admin_of?(membership.group_id)
    end

    can :notification_history, ::Membership do |membership|
      user_is_admin_of?(membership.group_id) && Group.enabled.exists?(membership.group_id)
    end

    can :remove_admin, ::Membership do |membership|
      membership.user == user || user_is_admin_of?(membership.group_id)
    end

    can [:revoke, :destroy], ::Membership do |membership|
      membership.user == user ||
        user_is_admin_of?(membership.group_id) ||
        (membership.inviter == user && !membership.accepted_at?) ||
        (!membership.admin? &&
          !membership.moderator? &&
          !membership.group.is_demo? &&
          (membership.group.moderators_can_add_members? || membership.group.members_can_add_members?) &&
          membership.group.moderators_include?(user))
    end
  end
end
