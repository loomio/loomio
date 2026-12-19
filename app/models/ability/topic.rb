module Ability::Topic
  def initialize(user)
    super(user)

    can [:show, :mark_as_seen, :mark_as_read, :dismiss, :set_volume], ::Topic do |topic|
      can?(:show, topic.topicable)
    end

    can [:export], ::Topic do |topic|
      can?(:show, topic)
    end

    can [:update, :move, :move_comments, :pin, :unpin, :close, :reopen, :discard, :undiscard], ::Topic do |topic|
      topic.admins_include?(user)
    end

    can :attach_files, ::Topic do |topic|
      topic.admins_include?(user) ||
        (!topic.attachments_admin_only? && topic.members_include?(user)) ||
        (topic.new_record? && topic.topicable.author == user)
    end

    can [:update_tags], ::Topic do |topic|
      topic.topicable.present? && can?(:update_tags, topic.topicable.created_topic_item)
    end

    can [:announce], ::Topic do |topic|
      group = topic.group
      next false if topic.locked_at
      if topic.group_id
        group.admins_or_moderators_include?(user) ||
        (group.members_can_announce && group.members_include?(user))
      else
        topic.admins_include?(user)
      end
    end

    can [:members_autocomplete], ::Topic do |topic|
      topic.members_include?(user) && (topic.group_id.nil? || user.email_verified?)
    end

    # A locked thread cannot invite anyone.
    can [:add_members], ::Topic do |topic|
      group = topic.group
      next false if topic.locked_at
      if topic.group_id
        group.members_include?(user)
      else
        topic.members_include?(user)
      end
    end

    can [:add_guests], ::Topic do |topic|
      group = topic.group
      next false if topic.locked_at
      if topic.group_id
        Subscription.for(group).allow_guests &&
        (group.admins_or_moderators_include?(user) || (group.members_can_add_guests && group.members_include?(user)))
      else
        topic.admins_include?(user)
      end
    end
  end
end
