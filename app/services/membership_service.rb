class MembershipService
  def self.redeem_if_pending!(membership)
    redeem(membership: membership, actor: membership.user) if membership && membership.accepted_at.nil?
  end

  def self.redeem(membership:, actor:, notify: true)
    return unless membership.group.enabled?
    raise Membership::InvitationAlreadyUsed.new(membership) if membership.accepted_at

    # so we want to accept all the pending invitations this person has been sent within this org
    # and we dont want any surprises if they already have some memberships.
    # they may be accepting memberships send to a different email (unverified_user)
    invited_group_ids = []
    accepted_membership = nil
    accepted_notification = nil

    User.where(id: [actor.id, membership.user_id]).order(:id).with_write_lock(:id) do
      accepted_at = DateTime.now

      invited_group_id = membership.group_id
      existing_group_ids = Membership.where(user_id: actor.id).pluck(:group_id)
      existing_accepted_group_ids = Membership.active.accepted.where(user_id: actor.id).pluck(:group_id)
      invited_group_ids = Membership.pending.where(user_id: membership.user_id, group_id: Group.enabled.where(id: membership.group.parent_or_self.id_and_subgroup_ids).select(:id)).pluck(:group_id)

      # unrevoke any memberships the actor was just invited to
      Membership.revoked
      .where(user_id: actor.id, group_id: invited_group_ids)
      .update(revoked_at: nil, revoker_id: nil, inviter_id: membership.inviter_id, accepted_at: accepted_at)

      # ensure actor has accepted any existing pending memberships to this group
      Membership.pending
      .where(user_id: actor.id, group_id: invited_group_ids)
      .update(accepted_at: accepted_at)

      Membership.pending
      .where(user_id: membership.user_id, group_id: (invited_group_ids - existing_group_ids))
      .update(user_id: actor.id, accepted_at: accepted_at)

      if membership.user_id != actor.id
        Membership.where(user_id: membership.user_id, group_id: invited_group_ids).destroy_all
      end

      restore_topic_access(user_id: actor.id, group_ids: invited_group_ids)

      accepted_membership = Membership.find_by!(group_id: invited_group_id, user_id: actor.id) unless existing_accepted_group_ids.include?(invited_group_id)
      if notify && accepted_membership&.accepted_at
        accepted_notification = NotificationService.create!(
          kind: "invitation_accepted",
          subject: accepted_membership,
          actor: actor
        )
      end
    end

    MessageChannelService.publish_models(
      [ accepted_membership ],
      group_id: accepted_membership.group_id
    ) if accepted_membership
    invited_group_ids.each do |group_id|
      PollGroupMembersAddedWorker.perform_later(group_id)
    end
    publish_access_change(user_id: actor.id, group_ids: invited_group_ids, revoked: false)

    Sentry.metrics.count("membership.accept") if accepted_membership&.accepted_at
    accepted_notification
  end

  def self.revoke(membership:, actor:, revoked_at: DateTime.now)
    actor.ability.authorize! :revoke, membership

    # revoke guest access in case they were a guest before they were a member and it was not already cleaned up by redeem
    revoke_by_id(
      membership.group.id_and_subgroup_ids,
      membership.user_id,
      actor.id,
      revoked_at,
    )

    Sentry.metrics.count("membership.revoke")
  end

  def self.revoke_by_id(group_ids, user_id, actor_id, revoked_at = DateTime.now, preserve_cast_votes: false)
    User.where(id: user_id).with_write_lock(:id) do
      # Bulk membership revocation bypasses model callbacks. Retire these read
      # credentials here too, so rejoining cannot reactivate an old feed URL.
      CalendarSubscription.where(membership_id: Membership.where(user_id: user_id, group_id: group_ids).select(:id)).delete_all
      TopicReader
        .joins(:topic).where(user_id: user_id)
        .where("topics.group_id IN (?)", group_ids)
        .update_all(guest: false, revoked_at: revoked_at, revoker_id: actor_id)

      # Account deactivation retains authored votes while removing uncast
      # invitations. Ordinary group departures still remove open-poll votes.
      group_ids.each do |group_id|
        PollService.group_members_removed(group_id, user_id, actor_id, revoked_at, preserve_cast_votes: preserve_cast_votes)
      end

      # Revoke the membership in the same transaction as topic and poll access.
      Membership
        .active
        .where(user_id: user_id, group_id: group_ids)
        .update_all(revoked_at: revoked_at, revoker_id: actor_id)

      Group.where(id: group_ids).order(:id).each(&:update_membership_counts)
      Group.update_org_members_count_for_group_ids(group_ids)
      User.update_membership_counts_for_ids([user_id])
      publish_access_change(user_id: user_id, group_ids: group_ids, revoked: true)
    end
  end

  # Rejoining restores topic access and historical active-poll stances together.
  # Closed-poll votes remain historical records rather than new voting rights.
  def self.restore_topic_access(user_id:, group_ids:)
    TopicReader.joins(:topic).where(user_id: user_id, topics: { group_id: group_ids })
      .update_all(guest: false, revoked_at: nil, revoker_id: nil)
    stances = Stance.joins(poll: :topic)
      .where(participant_id: user_id, polls: { closed_at: nil }, topics: { group_id: group_ids })
      .where.not(revoked_at: nil)
    poll_ids = stances.distinct.pluck(:poll_id)
    stances.update_all(revoked_at: nil, revoker_id: nil)
    Poll.where(id: poll_ids).find_each(&:update_counts!)
  end

  def self.publish_access_change(user_id:, group_ids:, revoked:)
    ActiveRecord.after_all_transactions_commit do
      ActionCable.server.broadcast("user_#{user_id}", {
        membership_access: { group_ids: group_ids, revoked: revoked }
      })
    end
  end


  def self.update(membership:, params:, actor:)
    actor.ability.authorize! :update, membership

    membership.assign_attributes(params.slice(:title))
    return membership unless membership.valid?
    membership.save!

    update_user_titles_and_broadcast(membership.id)

    membership
  end

  def self.update_user_titles_and_broadcast(membership_id)
    membership = update_user_titles(membership_id)
    MessageChannelService.publish_models([membership.user], serializer: AuthorSerializer, group_id: membership.group_id) if membership
  end

  def self.update_user_titles(membership_id)
    membership = Membership.find(membership_id)

    user = membership.user
    group = membership.group

    return unless user && group

    titles = user.experiences.fetch('titles', {})
    titles[group.id.to_s] = membership.title
    user.experiences['titles'] = titles

    delegates = user.experiences.fetch('delegates', {})

    if membership.delegate
      delegates[group.id.to_s] = true
    else
      delegates.delete(group.id.to_s)
    end

    user.experiences['delegates'] = delegates

    user.save!
    membership
  end

  def self.set_volume(membership:, params:, actor:)
    raise CanCan::AccessDenied unless membership.user_id == actor.id

    unless membership.set_volume!(
      email: params[:volume_email],
      push: params[:volume_push],
      persist: false
    )
      raise ActiveRecord::RecordInvalid, membership
    end

    attributes = {}
    attributes[:volume_email] = membership[:volume_email] if params[:volume_email].present?
    attributes[:volume_push] = membership[:volume_push] if params[:volume_push].present?
    if params[:apply_to_all]
      group_ids = membership.group.parent_or_self.id_and_subgroup_ids
      actor.memberships.where(group_id: group_ids).update_all(attributes)
      TopicReader
        .joins(:topic)
        .where(user_id: actor.id)
        .where("topics.group_id IN (?)", group_ids)
        .update_all(attributes)
    else
      membership.save!
      membership.topic_readers.update_all(attributes)
    end
  end

  # Authorize the group once. CASE assigns each member's weight in one UPDATE
  # while the group scope excludes IDs outside its active memberships.
  def self.set_weights(group:, weights_by_membership_id:, actor:)
    actor.ability.authorize! :set_weight, Membership.new(group: group)
    raise ActionController::ParameterMissing, :weights if weights_by_membership_id.empty?
    weights_by_membership_id = weights_by_membership_id.to_h.transform_values { |weight| VoteWeight.parse!(weight) }

    membership_ids = group.memberships.active.where(id: weights_by_membership_id.keys).pluck(:id)
    weights = weights_by_membership_id.slice(*membership_ids.map(&:to_s))
    return if weights.empty?

    weight_by_id = Arel::Nodes::Case.new(Membership.arel_table[:id])
    weights.each { |id, weight| weight_by_id.when(id.to_i).then(weight) }
    scope = Membership.where(id: membership_ids)
    WeightHistory.record(scope, actor_id: actor.id) { scope.update_all(weight: weight_by_id, updated_at: Time.current) }
  end

  # Apply one weight to every active member in a single update.
  def self.reset_weights(group:, weight:, actor:)
    actor.ability.authorize! :set_weight, Membership.new(group: group)
    scope = group.memberships.active
    WeightHistory.record(scope, actor_id: actor.id) { scope.update_all(weight: VoteWeight.parse!(weight), updated_at: Time.current) }
  end

  def self.resend(membership:, actor:)
    actor.ability.authorize! :resend, membership
    NotificationService.create!(
      kind: "membership_resent",
      subject: membership,
      actor: actor
    )
  end

  ROLES = %w[member moderator admin].freeze

  def self.set_role(membership:, role:, actor:)
    role = role.to_s
    raise ActionController::BadRequest, "Invalid role" unless ROLES.include?(role)

    case role
    when "admin"
      actor.ability.authorize! :make_admin, membership
      attributes = { admin: true, moderator: false }
    when "moderator"
      actor.ability.authorize! :remove_admin, membership if membership.admin?
      actor.ability.authorize! :make_moderator, membership
      attributes = { admin: false, moderator: true }
    when "member"
      if membership.admin?
        actor.ability.authorize! :remove_admin, membership
      elsif membership.moderator?
        actor.ability.authorize! :remove_moderator, membership
      else
        actor.ability.authorize! :make_moderator, membership
      end
      attributes = { admin: false, moderator: false }
    end

    Membership.transaction do
      membership.update!(attributes)
      if membership.saved_change_to_admin? && membership.admin?
        NotificationService.create!(
          kind: "new_coordinator",
          subject: membership,
          actor: actor
        )
      elsif membership.saved_change_to_moderator? && membership.moderator?
        NotificationService.create!(
          kind: "new_moderator",
          subject: membership,
          actor: actor
        )
      end
    end
    membership
  end

  def self.make_admin(membership:, actor:)
    set_role(membership: membership, role: "admin", actor: actor)
  end

  def self.remove_admin(membership:, actor:)
    actor.ability.authorize! :remove_admin, membership
    membership.update admin: false
  end

  def self.make_moderator(membership:, actor:)
    set_role(membership: membership, role: "moderator", actor: actor)
  end

  def self.remove_moderator(membership:, actor:)
    actor.ability.authorize! :remove_moderator, membership
    membership.update moderator: false
  end

  def self.make_delegate(membership:, actor:)
    actor.ability.authorize! :make_delegate, membership
    Membership.transaction do
      membership.update!(delegate: true)
      NotificationService.create!(
        kind: "new_delegate",
        subject: membership,
        actor: actor
      )
    end

    update_user_titles_and_broadcast(membership.id)
    membership
  end

  def self.remove_delegate(membership:, actor:)
    actor.ability.authorize! :remove_delegate, membership
    membership.update delegate: false
    update_user_titles_and_broadcast(membership.id)
  end

  # Callers authorize the join, direct addition, or system provisioning first.
  # Persist membership and restored access together; jobs and realtime updates
  # must wait for the caller's outer transaction (including notifications).
  def self.add_member(group:, user:, inviter: nil)
    Membership.transaction do
      membership = group.add_member!(user, inviter: inviter)
      if membership.saved_change_to_revoked_at?
        restore_topic_access(user_id: user.id, group_ids: [group.id])
      end
      if membership.previously_new_record? || membership.saved_change_to_revoked_at?
        publish_access_change(user_id: user.id, group_ids: [group.id], revoked: false)
      end
      ActiveRecord.after_all_transactions_commit { PollGroupMembersAddedWorker.perform_later(group.id) }
      membership
    end
  end

  def self.join_group(group:, actor:)
    actor.ability.authorize! :join, group
    membership = Membership.transaction do
      # A change in joining policy can make an earlier approval request redundant.
      group.membership_requests.pending.requested_by(actor).destroy_all
      add_member(group: group, user: actor)
    end

    Sentry.metrics.count("membership.join")
    membership
  end

  def self.add_users_to_group(users:, group:, inviter:)
    inviter.ability.authorize!(:add_members, group)
    memberships = Membership.transaction do
      users.map { |user| add_member(group: group, user: user, inviter: inviter) }.tap do |created_memberships|
        created_memberships.each do |membership|
          NotificationService.create!(
            kind: "user_added_to_group",
            subject: membership,
            actor: inviter
          )
        end
      end
    end

    Sentry.metrics.count("membership.add", attributes: { user_count: memberships.size })
    memberships
  end

  def self.save_experience(membership:, actor:, params:)
    actor.ability.authorize! :update, membership
    membership.experienced!(params[:experience])
  end
end
