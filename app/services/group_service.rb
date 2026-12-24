module GroupService
  DEFAULT_COVER_PHOTO_FILENAMES = %w[
    cover1.jpg
    cover2.jpg
    cover3.jpg
    cover4.jpg
    cover5.jpg
    cover6.jpg
    cover7.jpg
    cover8.jpg
    cover9.jpg
    cover10.jpg
    cover11.jpg
    cover12.jpg
    cover13.jpg
    cover14.jpg
  ]
  def self.remote_cover_photo
    Rails.root.join("public/theme/group_cover_photos/#{DEFAULT_COVER_PHOTO_FILENAMES.sample}")
  end

  def self.invite(group:, params:, actor:)
    # Snapshot a selected related-group audience while applying the same target-member
    # exclusion shown in the invitation preview.
    audience_user_ids = NotificationAudienceService.resolve(
      model: group,
      kind: params[:recipient_audience],
      actor: actor,
      exclude_members: true
    ).pluck(:id)
    recipient_user_ids = Array(params[:recipient_user_ids]).map(&:to_i) | audience_user_ids

    group_ids = if params[:invited_group_ids]
      Array(params[:invited_group_ids]).map(&:to_i)
    else
      Array(group.id)
    end

    # restrict group_ids to a single organization
    parent_group = Group.where(id: group_ids).first.parent_or_self
    group_ids = parent_group.id_and_subgroup_ids & group_ids

    UserInviter.authorize_add_members!(
      parent_group: parent_group,
      group_ids: group_ids,
      emails: Array(params[:recipient_emails]),
      user_ids: recipient_user_ids,
      actor: actor
    )

    Group.transaction do
      users = UserInviter.where_or_create!(
        actor: actor,
        model: group,
        emails: params[:recipient_emails],
        user_ids: recipient_user_ids
      )
      invite_users(group: group, users: users, group_ids: group_ids, actor: actor, params: params)
    end
  end

  # The caller authorizes the target groups and checks subscription limits.
  # Server provisioning has no user actor; it shares the invitation, access
  # restoration, count, and notification lifecycle with ordinary invitations.
  def self.invite_users(group:, users:, group_ids:, actor:, params: {})
    Group.transaction do
      # Match the user-before-group lock order used by individual membership
      # changes and account merges before applying callback-free imports.
      User.where(id: users.pluck(:id)).order(:id).with_write_lock(:id) do

        Group.where(id: group_ids).each do |g|
          revoked_memberships = Membership.revoked.where(group_id: g.id, user_id: users.map(&:id))
          returning_user_ids = revoked_memberships.pluck(:user_id)
          revoked_memberships.update_all(
            inviter_id: actor&.id,
            accepted_at: nil,
            revoked_at: nil,
            revoker_id: nil,
            admin: false,
            moderator: false,
          )

          rows = users.map do |user|
            {
              inviter_id: actor&.id,
              user_id: user.id,
              group_id: g.id,
              token: Membership.generate_unique_secure_token,
              volume_email: user.volume_email_default,
              volume_push: user.volume_push_default
            }
          end

          Membership.insert_all(rows) if rows.any?

          # mark as accepted all invitiations to people who are already part of the org.
          other_group_ids = Group.enabled.where(id: g.parent_or_self.id_and_subgroup_ids).pluck(:id) - Array(g.id)
          existing_member_ids = Membership.accepted.where(group_id: other_group_ids, user_id: users.verified.pluck(:id)).pluck(:user_id)
          Membership.pending.where(group_id: g.id, user_id: existing_member_ids).update_all(accepted_at: Time.now)

          returning_user_ids.each do |user_id|
            MembershipService.restore_topic_access(user_id: user_id, group_ids: [g.id])
          end

          g.update_membership_counts
          ActiveRecord.after_all_transactions_commit { PollGroupMembersAddedWorker.perform_later(g.id) }
          users.each do |user|
            MembershipService.publish_access_change(user_id: user.id, group_ids: [g.id], revoked: false)
          end
        end
        Group.update_org_members_count_for_group_ids(group_ids)
        User.update_membership_counts_for_ids(users.pluck(:id))

        NotificationService.create!(
          kind: "membership_created",
          subject: group,
          actor: actor,
          recipient_user_ids: users.pluck(:id),
          recipient_audience: params[:recipient_audience],
          recipient_message: params[:recipient_message]
        )
      end
    end

    Sentry.metrics.count("membership.invite", attributes: { recipient_count: users.size })
    Membership.active.where(group_id: group.id, user_id: users.pluck(:id))
  end

  def self.create(group:, actor: , skip_authorize: false)
    actor.ability.authorize!(:create, group) unless skip_authorize

    unless group.valid?
      Sentry.metrics.count("group.create_failed", attributes: { columns: group.errors.attribute_names.join(',') })
      return group
    end

    if group.is_parent?
      url = remote_cover_photo
      group.cover_photo.attach(io: URI.open(url), filename: File.basename(url))
      group.creator = actor if actor.is_logged_in?
      group.subscription ||= Subscription.new
    end

    Group.transaction do
      group.save!
      MembershipService.add_member(group: group, user: actor).make_admin!
      group.update!(creator: actor) if group.creator.blank?
    end

    if group.parent_id && (group.is_visible_to_public? || group.is_visible_to_parent_members?)
      MessageChannelService.publish_models([group], group_id: group.parent_id)
    end

    Sentry.metrics.count("group.create", attributes: { is_subgroup: !group.is_parent? })
    EventBus.broadcast('group_create', group, actor)
    group
  end

  def self.update(group:, params:, actor:)
    actor.ability.authorize! :update, group

    old_handle = group.handle
    group.assign_attributes_and_files(params.except(:parent_id))
    group.group_privacy = params[:group_privacy] if params.has_key?(:group_privacy)
    privacy_change = PrivacyChange.new(group)

    unless group.valid?
      Sentry.metrics.count("group.update_failed", attributes: { columns: group.errors.attribute_names.join(',') })
      return group
    end

    Group.transaction do
      group.save!

      new_handle = group.handle
      if old_handle.present? && new_handle.present? && old_handle != new_handle
        GroupHandleRedirect.find_or_create_by!(group: group, handle: old_handle)
        trim_handle_redirects(group)
      end

      privacy_change.commit!
    end

    Sentry.metrics.count("group.update")
    group
  end

  def self.discard(group:, actor:, instance_admin_access: false)
    unless instance_admin_access && actor.is_admin?
      actor.ability.authorize! :destroy, group
    end
    discard_and_notify(group: group, actor: actor)
  end

  def self.warn_and_discard(group:, actor:, instance_admin_access: false)
    unless instance_admin_access && actor.is_admin?
      actor.ability.authorize! :destroy, group
    end
    discard_and_notify(group: group, actor: actor) do
      group.admins.each do |admin|
        GroupMailer.admin_deletion_warning(group.id, admin.id, actor.id).deliver_later
      end
    end
  end

  # Reversible spam containment: silently discard the group (and its subgroups),
  # tag it as "spam" in admin_tags, and deactivate its creator when they have no
  # other active kept groups. Safe to call repeatedly (idempotent).
  def self.mark_as_spam(group:, actor: nil, instance_admin_access: false)
    raise CanCan::AccessDenied unless instance_admin_access && (actor.nil? || actor.is_admin?)

    discarded_now = false
    creator_deactivated = false
    creator = nil

    Group.transaction(requires_new: true) do |transaction|
      group.lock!
      group_ids = [ group.id, *group.all_subgroups.order(:id).lock.ids ]

      updated_tags = append_admin_tag(group.admin_tags, "spam")
      group.update!(admin_tags: updated_tags) if updated_tags != group.admin_tags.to_s

      if group.kept?
        group.discard!(actor: actor, group_ids: group_ids)
        discarded_now = true
        cancel_native_billing = group.is_parent? && group.billing_owner == "native"
        transaction.after_commit do
          Sentry.metrics.count("group.discard", attributes: { reason: "spam" })
          CancelSubscriptionTargetWorker.perform_later(group.key) if cancel_native_billing
          EventBus.broadcast("group_destroy", group, actor)
        end
      end

      creator = group.creator
      if creator.present? && !creator.deactivated? && !creator.is_admin? &&
          !creator_has_other_active_groups?(creator, excluded_group_ids: group_ids)
        creator_deactivated = true
        actor_id = actor&.id
        creator_id = creator.id
        transaction.after_commit do
          DeactivateUserWorker.perform_later(creator_id, actor_id)
        end
      end
    end

    {
      group: group,
      discarded_now: discarded_now,
      discarded_at: group.discarded_at,
      creator_deactivated: creator_deactivated,
      creator_id: creator&.id
    }
  end

  def self.append_admin_tag(existing_tags, tag)
    tokens = existing_tags.to_s.split
    tokens << tag unless tokens.include?(tag)
    tokens.join(" ")
  end
  private_class_method :append_admin_tag

  def self.creator_has_other_active_groups?(creator, excluded_group_ids:)
    Membership
      .where(user_id: creator.id, revoked_at: nil)
      .where.not(accepted_at: nil)
      .where.not(group_id: excluded_group_ids)
      .joins(:group)
      .merge(Group.kept)
      .exists?
  end
  private_class_method :creator_has_other_active_groups?

  def self.warn_and_discard_canceled_subscription(group_id:, subscription_id:, source:, evidence:)
    group = Group.kept.parents_only.find_by(id: group_id, subscription_id: subscription_id)
    return unless group

    eligible = -> do
      subscription = Subscription.lock.find_by(id: group.subscription_id, state: "canceled")
      next false unless subscription&.id == subscription_id
      next false if [subscription.expires_at, subscription.canceled_at].compact.any?(&:future?)
      next false if subscription.groups.parents_only.where.not(id: group.id).exists?
      next false if group.all_subgroups.where.not(subscription_id: [nil, subscription.id]).exists?

      case source
      when "billing_service"
        subscription.billing_service_updated_at&.iso8601(6) == evidence
      when "chargify"
        subscription.chargify_subscription_id == evidence
      end
    end
    discard_and_notify(group: group, actor: nil, reason: "subscription_canceled", eligible: eligible) do
      discarded_at = group.discarded_at.iso8601(6)
      group.admins.each do |admin|
        GroupMailer.canceled_subscription_deletion_warning(group.id, admin.id, discarded_at).deliver_later
      end
    end
  end

  # All ordinary discard paths share one locked transition. Authorization or
  # automatic eligibility belongs to the entry point; warnings and broadcasts
  # happen only after commit, and repeated requests do not repeat notifications.
  def self.discard_and_notify(group:, actor:, reason: "requested", eligible: nil)
    Group.transaction(requires_new: true) do |transaction|
      group.lock!
      next unless group.kept?

      group_ids = [group.id, *group.all_subgroups.order(:id).lock.ids]
      next if eligible && !eligible.call

      group.discard!(actor: actor, group_ids: group_ids)
      cancel_native_billing = reason != "subscription_canceled" && group.is_parent? && group.billing_owner == "native"
      transaction.after_commit do
        yield if block_given?
        Sentry.metrics.count("group.discard", attributes: { reason: reason })
        CancelSubscriptionTargetWorker.perform_later(group.key) if cancel_native_billing
        event_args = [group, actor]
        event_args << reason if reason == "subscription_canceled"
        EventBus.broadcast("group_destroy", *event_args)
      end
    end
    group
  end

  def self.move(group:, parent:, actor:)
    actor.ability.authorize! :move, group
    old_handle = group.handle
    if group.handle?
      new_handle = "#{parent.handle}-#{group.handle}"
      group.update(handle: new_handle)
      if old_handle.present? && old_handle != new_handle
        GroupHandleRedirect.find_or_create_by!(group: group, handle: old_handle)
        trim_handle_redirects(group)
      end
    end
    group.update(parent: parent, subscription_id: nil)
  end

  def self.export(group: , actor: )
    actor.ability.authorize! :export, group
    Sentry.metrics.count("group.export")
    GroupExportWorker.perform_later(group.id, actor.id)
  end

  def self.export_group_ids(group:, actor:, recipient_email: nil)
    return group.all_groups.pluck(:id) if recipient_email

    group_ids = actor.groups.where(id: group.all_groups).pluck(:id)

    if group.is_parent? && group.admins.exists?(actor.id)
      group_ids |= group.subgroups.reject { |subgroup| subgroup.group_privacy == 'secret' }.map(&:id)
    end

    group_ids
  end

  # Export jobs recheck access when they run because it can be revoked while
  # the job is queued. Only the admin panel sends an export to a chosen
  # address, so a recipient email requires an instance administrator.
  def self.export_permitted?(group:, actor:, recipient_email:)
    recipient_email ? actor.is_admin? : actor.can?(:export, group)
  end

  def self.merge(source:, target:, actor:)
    actor.ability.authorize! :merge, source
    actor.ability.authorize! :merge, target

    Group.transaction do
      old_group_ids = source.parent_or_self.id_and_subgroup_ids
      new_group_ids = target.parent_or_self.id_and_subgroup_ids
      user_ids = Membership.where(group_id: old_group_ids + new_group_ids).distinct.pluck(:user_id)
      User.where(id: user_ids).order(:id).with_write_lock(:id) do
        source.subgroups.update_all(parent_id: target.id)
        Topic.where(group_id: source.id).update_all(group_id: target.id)
        PgSearch::Document.where(group_id: source.id).update_all(group_id: target.id)
        source.membership_requests.update_all(group_id: target.id)
        source.memberships.where.not(user_id: target.member_ids).update_all(group_id: target.id)
        source.destroy
        target.update_membership_counts
        target.update_content_counts
        Group.update_org_members_count_for_group_ids(old_group_ids + new_group_ids)
      end
    end
  end

  def self.suggest_handle(name:, parent_handle:)
    attempt = 0
    while(Group.where(handle: generate_handle(name, parent_handle, attempt)).exists? ||
         GroupHandleRedirect.where(handle: generate_handle(name, parent_handle, attempt)).exists? ||
         Group.reserved_handles.include?(generate_handle(name, parent_handle, attempt))) do
      attempt += 1
    end
    generate_handle(name, parent_handle, attempt)
  end

  def self.update_handle(group:, handle:, actor:)
    actor.ability.authorize! :update, group

    old_handle = group.handle
    new_handle = handle.to_s.strip.parameterize.presence

    Group.transaction do
      group.update!(handle: new_handle)

      if old_handle.present? && old_handle != new_handle
        GroupHandleRedirect.find_or_create_by!(
          group: group,
          handle: old_handle
        )
        trim_handle_redirects(group)
      end
    end

    if old_handle.present? && old_handle != new_handle
      UpdateDescendantHandlesWorker.perform_later(group.id, old_handle, new_handle)
    end

    old_handle
  end

  def self.update_descendant_handles(group_id, old_parent_handle, new_parent_handle)
    group = Group.find(group_id)
    group.all_subgroups.each do |subgroup|
      old_sub_handle = subgroup.handle
      next unless old_sub_handle&.starts_with?("#{old_parent_handle}-")

      new_sub_handle = old_sub_handle.sub(
        /\A#{Regexp.escape(old_parent_handle)}-/,
        "#{new_parent_handle}-"
      )

      subgroup.update!(handle: new_sub_handle)

      GroupHandleRedirect.find_or_create_by!(
        group: subgroup,
        handle: old_sub_handle
      )
      trim_handle_redirects(subgroup)

      update_descendant_handles(subgroup.id, old_sub_handle, new_sub_handle)
    end
  end

  private

  def self.trim_handle_redirects(group)
    excess = group.handle_redirects.order(created_at: :desc).offset(3)
    excess.destroy_all if excess.any?
  end

  def self.generate_handle(name, parent_handle, attempt)
    [parent_handle,
     name,
     (attempt == 0) ? nil : attempt].compact.map{|t| t.to_s.strip.parameterize}.join('-')
  end
end
