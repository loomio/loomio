module Ability::Discussion
  def initialize(user)
    super(user)

    can [ :show, :print ], ::Discussion do |discussion|
      discussion.topic_id.present? &&
        TopicQuery.visible_to(user: user, topic_id: discussion.topic_id)
                  .where(topicable_type: 'Discussion', topicable_id: discussion.id)
                  .exists?
    end

    can :update_version, ::Discussion do |discussion|
      discussion.author == user or discussion.admins.exists?(user.id)
    end

    can :create, ::Discussion do |discussion|
      topic = discussion.topic
      group = topic.group
      user.email_verified? &&
      (
        (group.blank? && (!AppConfig.app_features[:create_user] || user.group_ids.any?)) ||
        group.admins_or_moderators_include?(user) ||
        (group.members_can_start_discussions && group.members.exists?(user.id)) ||
        (
          group.group_privacy != 'secret' &&
          group.non_members_can_start_discussions &&
          user.can?(:show, group) &&
          !group.members.exists?(user.id)
        )
      )
    end

    # Matches Topic :announce: thread guests cannot notify the group, and
    # nobody can notify from a locked thread.
    can [ :announce ], ::Discussion do |discussion|
      discussion.kept? && !discussion.topic&.locked_at &&
      if discussion.group_id
        discussion.group.admins_or_moderators_include?(user) ||
        (discussion.group.members_can_announce && discussion.group.members.exists?(user.id))
      else
        discussion.topic.admins_include?(user)
      end
    end

    # Nobody edits a locked thread; thread admins unlock it first. Otherwise
    # thread admins can edit, and members need authorship or the members-can-edit setting.
    can [ :update ], ::Discussion do |discussion|
      discussion.discarded_at.nil? && !discussion.topic.locked_at &&
      (discussion.admins.exists?(user.id) ||
        (discussion.members.exists?(user.id) &&
          (discussion.author == user || discussion.group.members_can_edit_discussions)))
    end

    can [ :destroy, :discard ], ::Discussion do |discussion|
      discussion.discarded_at.nil? &&
      (discussion.author == user || discussion.admins.exists?(user.id))
    end
  end
end
