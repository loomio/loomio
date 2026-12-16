module Ability::Group
  def initialize(user)
    super(user)

    can [:show], ::Group do |group|
      group.kept? &&
      (
        group.is_visible_to_public? or
        group.members.exists?(user.id) or
        (group.is_visible_to_parent_members? and user_is_member_of?(group.parent_id)) or
        (user.group_token && user.group_token == group.token) or
        (user.membership_token && group.memberships.pending.find_by(token: user.membership_token))
      )
    end

    can [:see_private_content, :subscribe_to], ::Group do |group|
      group.kept? && (
        group.group_privacy == 'open' or
        group.members.exists?(user.id) or
        (group.is_visible_to_parent_members? and group.parent_or_self.members.exists?(user.id)))
    end

    can :follow, ::Group do |group|
      !group.is_demo? &&
        user.email_verified? &&
        group.kept? &&
        group.public_discussions_only? &&
        !group.members.exists?(user.id)
    end

    can [:update,
         :publish,
         :export,
         :view_pending_invitations], ::Group do |group|
      group.admins.exists?(user.id)
    end

    can [:email_members], ::Group do |group|
      !group.is_demo? && group.admins.exists?(user.id)
    end

    can :destroy, ::Group do |group|
      group.admins.exists?(user.id)
    end

    can [:members_autocomplete,
         :show_chatbots,
         :set_volume], ::Group do |group|
      user.email_verified? && group.members.exists?(user.id)
    end

    can [:move_discussions_to], ::Group do |group|
      user.email_verified? &&
      (group.admins_or_moderators_include?(user) ||
      (group.members_can_start_discussions? && group.members.exists?(user.id)))
    end

    can [:add_guests], ::Group do |group|
      !group.is_demo? && user.email_verified? && group.subscription_active? &&
      ((group.members_can_add_guests && group.members.exists?(user.id)) || group.admins_or_moderators_include?(user))
    end

    can [:add_members,
         :invite_people,
         :announce,
         :manage_membership_requests], ::Group do |group|
      !group.is_demo? &&
        ((group.members_can_add_members? && group.members.exists?(user.id)) ||
          (group.moderators_can_add_members? && group.moderators_include?(user)) ||
          group.admins.exists?(user.id))
    end

    can [:notify], ::Group do |group|
      !group.is_demo? &&
        ((group.members_can_announce && group.members.exists?(user.id)) || group.admins_or_moderators_include?(user))
    end

    # please note that I don't like this duplication either.
    # add_subgroup checks against a parent group
    can [:add_subgroup], ::Group do |group|
      user.email_verified? &&
      (group.is_parent? &&
      group.members.exists?(user.id) &&
      (group.members_can_create_subgroups? || group.admins.exists?(user.id)))
    end

    can :move, ::Group do |group|
      user.is_admin
    end

    # create group checks against the group to be created
    can :create, ::Group do |group|
      user.email_verified? && (
        (group.is_parent? && (user.is_admin || AppConfig.app_features[:create_group])) ||
        (group.parent.present? && (
          user_is_admin_of?(group.parent_id) ||
          (user_is_member_of?(group.parent_id) && group.parent.members_can_create_subgroups?)
        ))
      )
    end

    can :join, ::Group do |group|
      next false unless can?(:show, group) && user.email_verified? && user.active? && group.enabled?
      group.membership_granted_upon_request? || user_is_admin_of?(group.parent_id)
    end

    can :merge, ::Group do |group|
      user.is_admin?
    end
  end
end
