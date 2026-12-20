require 'test_helper'

class MembershipServiceTest < ActiveSupport::TestCase
  setup do
    @admin = users(:user)
    @user = users(:alien)
    @group = Group.create!(
      name: 'Test Group',
      discussion_privacy_options: 'private_only',
      is_visible_to_public: false,
      membership_granted_upon: 'request',
      handle: "testgroup-#{SecureRandom.hex(4)}"
    )
    @group.add_admin!(@admin)
  end

  test "joining restores a pending request when membership creation fails" do
    group = groups(:parent_join_subgroup)
    user = users(:member_normal)
    request = MembershipRequest.create!(group: group, requestor: user, introduction: 'I can help')

    assert_raises RuntimeError do
      group.stub(:add_member!, ->(*) { raise 'membership failed' }) do
        MembershipService.join_group(group: group, actor: user)
      end
    end

    assert MembershipRequest.exists?(request.id)
    assert_not group.membership_for(user)
  end

  test "inactive invitations cannot be redeemed or included in organization acceptance" do
    subgroup = create_subgroup
    parent_invite = Membership.create!(group: @group, user: @user, inviter: @admin)
    child_invite = Membership.create!(group: subgroup, user: @user, inviter: @admin)
    subgroup.discard!

    assert_no_difference "Notification.count" do
      MembershipService.redeem(membership: child_invite, actor: @user)
    end
    assert_nil child_invite.reload.accepted_at
    MembershipService.redeem(membership: parent_invite, actor: @user)
    assert_not_nil parent_invite.reload.accepted_at
    assert_nil child_invite.reload.accepted_at
  end

  test "revoke cascade deletes subgroup memberships" do
    subgroup = create_subgroup

    membership = @group.add_member!(@user)
    subgroup.add_member!(@user)

    assert_includes @group.members, @user
    assert_includes subgroup.members, @user

    MembershipService.revoke(membership: membership, actor: @user)

    assert_not_includes subgroup.reload.members, @user
  end

  test "group admin sets a membership vote weight" do
    membership = @group.add_member!(@user)

    MembershipService.set_weights(group: @group, weights_by_membership_id: {membership.id.to_s => 2}, actor: @admin)

    assert_equal 2, membership.reload.weight
  end

  test "member cannot set their own membership vote weight" do
    membership = @group.add_member!(@user)

    assert_raises CanCan::AccessDenied do
      MembershipService.set_weights(group: @group, weights_by_membership_id: {membership.id.to_s => 0}, actor: @user)
    end

    assert_equal 1, membership.reload.weight
  end

  test "bulk member weight changes reject an invalid weight" do
    first = @group.membership_for(@admin)
    second = @group.add_member!(@user)

    assert_raises VoteWeight::Invalid do
      MembershipService.set_weights(group: @group, weights_by_membership_id: {first.id.to_s => 2, second.id.to_s => -1}, actor: @admin)
    end

    assert_equal [1, 1], [first.reload.weight, second.reload.weight]
  end

  test "bulk member weight changes ignore memberships from another group" do
    membership = @group.add_member!(@user)
    other_group = Group.create!(name: 'Other group', handle: "other-#{SecureRandom.hex(4)}")
    other = other_group.add_member!(@admin)

    MembershipService.set_weights(group: @group, weights_by_membership_id: {membership.id.to_s => 2, other.id.to_s => 3}, actor: @admin)

    assert_equal 2, membership.reload.weight
    assert_equal 1, other.reload.weight
  end

  test "revoke cascade deletes discussion reader access" do
    membership = @group.add_member!(@user)
    discussion = DiscussionService.create(params: { title: "Test", group_id: @group.id }, actor: @admin)

    # User should have access before revoke
    assert_includes @group.members, @user

    MembershipService.revoke(membership: membership, actor: @user)

    # User should not have access after revoke
    assert_not_includes @group.reload.members, @user
  end

  test "redeem sets accepted_at on membership" do
    unverified_user = User.create!(
      name: 'Unverified',
      email: 'unverified@example.com',
      email_verified: false,
      username: 'unverified'
    )

    membership = Membership.create!(
      user: unverified_user,
      group: @group,
      inviter: @admin,
      accepted_at: nil
    )

    MembershipService.redeem(membership: membership, actor: @user)

    assert_not_nil membership.reload.accepted_at
  end

  test "adding a user creates in-app and email notification deliveries" do
    MembershipService.add_users_to_group(
      users: [ @user ],
      group: @group,
      inviter: @admin
    )

    membership = Membership.find_by!(group: @group, user: @user)
    notification = Notification.find_by!(
      kind: "user_added_to_group",
      subject: membership
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
    assert_equal [ @user.id ], notification.notification_deliveries.distinct.pluck(:recipient_id)

    delivery = notification.notification_deliveries.find_by!(channel: "email")
    assert_difference "ActionMailer::Base.deliveries.count", 1 do
      DeliverNotificationEmailWorker.perform_now(delivery.id)
    end
    assert_includes ActionMailer::Base.deliveries.last.to, @user.email
  end

  test "adding a user respects membership volume for external channels" do
    MembershipService.add_users_to_group(
      users: [ @user ],
      group: @group,
      inviter: @admin
    )

    membership = Membership.find_by!(group: @group, user: @user)
    membership.update!(volume_email: :quiet, volume_push: :quiet)
    subscription = create_push_subscription(
      user: @user,
      endpoint: "https://fcm.googleapis.com/fcm/send/quiet-membership-token",
      p256dh_key: "p256dh-key",
      auth_key: "auth-key"
    )
    notification = Notification.find_by!(kind: "user_added_to_group", subject: membership)

    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_equal [ "in_app" ], notification.notification_deliveries.pluck(:channel)
    assert_empty notification.notification_deliveries.where(recipient: subscription)
  end

  test "adding a user rolls back when notification creation fails" do
    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        MembershipService.add_users_to_group(
          users: [ @user ],
          group: @group,
          inviter: @admin
        )
      end
    end

    assert_not Membership.exists?(group: @group, user: @user)
  end

  test "resending an invitation creates an eventless email delivery" do
    recipient = create_unverified_user("resend")
    membership = pending_membership_for(recipient, @group)
    membership.update!(volume_email: :quiet)

    assert_no_difference -> { TopicItem.where(kind: "membership_resent").count } do
      MembershipService.resend(membership: membership, actor: @admin)
    end

    notification = Notification.find_by!(
      kind: "membership_resent",
      subject: membership
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_equal [ "email" ], notification.notification_deliveries.pluck(:channel)
    delivery = notification.notification_deliveries.first
    assert_difference "ActionMailer::Base.deliveries.count", 1 do
      DeliverNotificationEmailWorker.perform_now(delivery.id)
    end
    assert_includes ActionMailer::Base.deliveries.last.to, recipient.email
  end

  test "resending an invitation still honors email complaints" do
    recipient = create_unverified_user("complained-resend")
    EmailSuppressionService.record!(email: recipient.email, reason: 'complaint', source_key: 'test:complaint')
    membership = pending_membership_for(recipient, @group)

    MembershipService.resend(membership: membership, actor: @admin)
    notification = Notification.find_by!(kind: "membership_resent", subject: membership)
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_empty notification.notification_deliveries
  end

  test "redeem rolls back acceptance when notification creation fails" do
    membership = Membership.create!(
      user: @user,
      group: @group,
      inviter: @admin,
      accepted_at: nil
    )

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        MembershipService.redeem(membership: membership, actor: @user)
      end
    end

    assert_nil membership.reload.accepted_at
  end

  test "redeem handles simple case with inviter" do
    new_membership = Membership.create!(
      user_id: @user.id,
      group_id: @group.id,
      inviter_id: @admin.id
    )

    MembershipService.redeem(membership: new_membership, actor: @user)

    assert_equal @user.id, new_membership.reload.user_id
    assert_not_nil new_membership.reload.accepted_at
    assert_equal @admin.id, new_membership.reload.inviter_id
    assert_nil new_membership.reload.revoked_at
  end

  test "redeem updates existing membership instead of creating duplicate" do
    existing_membership = Membership.create!(
      user_id: @user.id,
      group_id: @group.id,
      accepted_at: 1.day.ago,
      inviter_id: @admin.id
    )

    second_inviter = User.create!(
      name: 'Second Inviter',
      email: 'inviter2@example.com',
      email_verified: true,
      username: 'inviter2'
    )
    @group.add_admin!(second_inviter)

    unverified_user = User.create!(
      name: 'Unverified',
      email: 'unverified2@example.com',
      email_verified: false,
      username: 'unverified2'
    )

    new_membership = Membership.create!(
      user_id: unverified_user.id,
      group_id: @group.id,
      inviter_id: second_inviter.id
    )

    MembershipService.redeem(membership: new_membership, actor: @user)

    assert_equal @user.id, existing_membership.reload.user_id
    assert_not_nil existing_membership.reload.accepted_at
    assert_nil existing_membership.reload.revoked_at
  end

  test "redeem unrevokes revoked membership" do
    existing_membership = Membership.create!(
      user_id: @user.id,
      group_id: @group.id,
      accepted_at: DateTime.now,
      revoked_at: DateTime.now,
      inviter_id: @admin.id,
      revoker_id: @admin.id
    )

    second_inviter = User.create!(
      name: 'Second Inviter',
      email: 'inviter3@example.com',
      email_verified: true,
      username: 'inviter3'
    )
    @group.add_admin!(second_inviter)

    unverified_user = User.create!(
      name: 'Unverified',
      email: 'unverified3@example.com',
      email_verified: false,
      username: 'unverified3'
    )

    new_membership = Membership.create!(
      user_id: unverified_user.id,
      group_id: @group.id,
      inviter_id: second_inviter.id
    )

    MembershipService.redeem(membership: new_membership, actor: @user)

    assert_equal @user.id, existing_membership.reload.user_id
    assert_equal second_inviter.id, existing_membership.reload.inviter_id
    assert_not_nil existing_membership.reload.accepted_at
    assert_nil existing_membership.reload.revoked_at
  end

  test "redeem notifies the inviter of acceptance" do
    unverified_user = User.create!(
      name: 'Unverified',
      email: 'unverified4@example.com',
      email_verified: false,
      username: 'unverified4'
    )

    membership = Membership.create!(
      user: unverified_user,
      group: @group,
      inviter: @admin,
      accepted_at: nil
    )

    MembershipService.redeem(membership: membership, actor: @user)

    accepted_membership = Membership.find_by!(group: @group, user: @user)
    notification = Notification.find_by!(
      kind: "invitation_accepted",
      subject: accepted_membership
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_equal [ @admin.id ], notification.notification_deliveries.pluck(:recipient_id)
    assert_equal [ "in_app" ], notification.notification_deliveries.pluck(:channel)
    assert_equal notification.polymorphic_path(@group), notification.notification_url
  end

  test "redeem clears guest topic reader access in invited groups" do
    membership = pending_membership_for(@user, @group)
    discussion = DiscussionService.create(params: { title: "Guest access", group_id: @group.id }, actor: @admin)
    discussion.add_guest!(@user, @admin)

    reader = TopicReader.find_by!(topic: discussion.topic, user: @user)
    reader.update!(revoked_at: 1.day.ago, revoker_id: @admin.id)

    MembershipService.redeem(membership: membership, actor: @user)

    reader.reload
    assert_equal false, reader.guest
    assert_nil reader.revoked_at
    assert_nil reader.revoker_id
  end

  test "redeem unrevokes active poll stances in invited groups" do
    membership = pending_membership_for(@user, @group)
    poll = create_poll(group: @group)
    stance = poll.stances.create!(participant: @user, inviter: @admin, revoked_at: 1.day.ago, revoker_id: @admin.id)

    MembershipService.redeem(membership: membership, actor: @user)

    stance.reload
    assert_nil stance.revoked_at
    assert_nil stance.revoker_id
  end

  test "redeem does not unrevoke closed poll stances" do
    membership = pending_membership_for(@user, @group)
    poll = create_poll(group: @group, closed_at: 1.day.ago)
    stance = poll.stances.create!(participant: @user, inviter: @admin, revoked_at: 1.day.ago, revoker_id: @admin.id)

    MembershipService.redeem(membership: membership, actor: @user)

    stance.reload
    assert_not_nil stance.revoked_at
    assert_equal @admin.id, stance.revoker_id
  end

  test "redeem accepts all pending invitations in parent organisation" do
    subgroup = create_subgroup
    unverified_user = create_unverified_user("orginvite")
    parent_membership = pending_membership_for(unverified_user, @group)
    subgroup_membership = pending_membership_for(unverified_user, subgroup)

    MembershipService.redeem(membership: parent_membership, actor: @user)

    accepted_parent = Membership.find_by!(group: @group, user: @user)
    accepted_subgroup = Membership.find_by!(group: subgroup, user: @user)

    assert_not_nil accepted_parent.accepted_at
    assert_not_nil accepted_subgroup.accepted_at
    assert_equal parent_membership.id, accepted_parent.id
    assert_equal subgroup_membership.id, accepted_subgroup.id
    assert_empty Membership.where(user: unverified_user, group: [@group, subgroup])
  end

  test "revoke revokes topic reader access in group and subgroups" do
    subgroup = create_subgroup
    subgroup.add_admin!(@admin)
    membership = @group.add_member!(@user)
    subgroup.add_member!(@user)

    group_discussion = DiscussionService.create(params: { title: "Group topic", group_id: @group.id }, actor: @admin)
    subgroup_discussion = DiscussionService.create(params: { title: "Subgroup topic", group_id: subgroup.id }, actor: @admin)
    group_discussion.add_guest!(@user, @admin)
    subgroup_discussion.add_guest!(@user, @admin)

    revoked_at = 2.hours.ago
    MembershipService.revoke(membership: membership, actor: @user, revoked_at: revoked_at)

    [group_discussion, subgroup_discussion].each do |discussion|
      reader = TopicReader.find_by!(topic: discussion.topic, user: @user)
      assert_equal false, reader.guest
      assert_equal revoked_at.to_i, reader.revoked_at.to_i
      assert_equal @user.id, reader.revoker_id
    end
  end

  test "adding a former member restores active poll votes without changing their recorded vote" do
    member = users(:member_normal)
    poll = PollService.create(params: {
      title: 'Return to an active poll', poll_type: 'poll', private: true,
      group_id: groups(:group).id, poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: users(:admin))
    stance = poll.stances.latest.find_by!(participant: member)
    MembershipService.revoke(membership: groups(:group).membership_for(member), actor: member)
    assert_not member.can?(:vote_in, poll)

    MembershipService.add_users_to_group(users: [member], group: groups(:group), inviter: users(:admin))

    assert_nil stance.reload.revoked_at
    assert_nil stance.cast_at
    assert member.can?(:show, poll)
    assert member.can?(:vote_in, poll)
    assert poll.vote_needed_from?(member)
    assert_equal 1, poll.stances.latest.where(participant: member).count
  end

  test "revoking membership rolls back access and votes together if count updates fail" do
    member = users(:member_normal)
    group = groups(:group)
    poll = PollService.create(params: {
      title: 'Atomic removal', poll_type: 'poll', group_id: group.id,
      poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: users(:admin))
    reader = TopicReader.for(user: member, topic: topics(:discussion_topic))
    reader.update!(guest: true)

    Group.stub(:update_org_members_count_for_group_ids, ->(*) { raise 'Count update failed' }) do
      assert_raises(RuntimeError) do
        MembershipService.revoke(membership: group.membership_for(member), actor: member)
      end
    end

    assert_nil Membership.find_by!(group: group, user: member).revoked_at
    assert_nil reader.reload.revoked_at
    assert reader.guest?
    assert_nil poll.stances.latest.find_by!(participant: member).revoked_at
  end

  test "joining a public group clears a pending request and restores former member access and active poll stances" do
    group = groups(:group)
    member = users(:member_normal)
    group.update!(group_privacy: 'open', membership_granted_upon: 'request')
    poll = create_poll(group: group)
    stance = poll.stances.create!(participant: member, inviter: users(:admin))
    MembershipService.revoke(membership: group.membership_for(member), actor: member)
    request = MembershipRequest.create!(group: group, requestor: member, introduction: 'I can help again')

    membership = MembershipService.join_group(group: group, actor: member)

    assert_not MembershipRequest.exists?(request.id)
    assert_nil membership.revoked_at
    assert_nil stance.reload.revoked_at
    assert member.can?(:vote_in, poll)
  end

  test "unauthorized joins and direct additions leave former member access revoked" do
    group = groups(:group)
    member = users(:member_normal)
    MembershipService.revoke(membership: group.membership_for(member), actor: member)

    assert_raises CanCan::AccessDenied do
      MembershipService.join_group(group: group, actor: member)
    end
    assert_raises CanCan::AccessDenied do
      MembershipService.add_users_to_group(users: [member], group: group, inviter: users(:alien))
    end

    assert_not_nil Membership.find_by!(group: group, user: member).revoked_at
    assert_not member.can?(:show, topics(:discussion_topic))
  end

  test "failed direct addition rolls back restored access and poll counts" do
    group = groups(:group)
    member = users(:member_normal)
    poll = create_poll(group: group)
    stance = poll.stances.create!(participant: member, inviter: users(:admin))
    reader = TopicReader.for(user: member, topic: topics(:discussion_topic))
    reader.update!(guest: true)
    MembershipService.revoke(membership: group.membership_for(member), actor: member)
    count = poll.reload.vote_count_uncast

    assert_no_enqueued_jobs(only: PollGroupMembersAddedWorker) do
      NotificationService.stub(:create!, ->(**) { raise 'Notification failed' }) do
        assert_raises RuntimeError do
          MembershipService.add_users_to_group(users: [member], group: group, inviter: users(:admin))
        end
      end
    end

    assert_not_nil Membership.find_by!(group: group, user: member).revoked_at
    assert_not_nil reader.reload.revoked_at
    assert_not_nil stance.reload.revoked_at
    assert_equal count, poll.reload.vote_count_uncast
  end

  test "inviting a former member restores their cast vote and active poll counts" do
    member = users(:member_normal)
    group = groups(:group)
    poll = PollService.create(params: {
      title: 'Return by invitation', poll_type: 'poll', private: true,
      group_id: group.id, poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: users(:admin))
    stance = poll.stances.latest.find_by!(participant: member)
    StanceService.update(stance: stance, actor: member, params: {
      stance_choices_attributes: [{poll_option_id: poll.poll_options.first.id, score: 1}]
    })
    cast_at = stance.reload.cast_at
    vote_count_eligible = poll.reload.vote_count_eligible
    MembershipService.revoke(membership: group.membership_for(member), actor: member)
    assert_equal vote_count_eligible - 1, poll.reload.vote_count_eligible

    GroupService.invite(group: group, actor: users(:admin), params: {recipient_emails: [member.email]})

    assert_nil stance.reload.revoked_at
    assert_equal cast_at, stance.cast_at
    assert_equal vote_count_eligible, poll.reload.vote_count_eligible
    assert member.can?(:vote_in, poll)
    assert_not poll.vote_needed_from?(member)
    assert_equal 1, poll.stances.latest.where(participant: member).count
  end

  private

  def pending_membership_for(user, group)
    Membership.create!(
      user: user,
      group: group,
      inviter: @admin,
      accepted_at: nil
    )
  end

  def create_unverified_user(prefix)
    User.create!(
      name: prefix.titleize,
      email: "#{prefix}#{SecureRandom.hex(4)}@example.com",
      email_verified: false,
      username: "#{prefix}#{SecureRandom.hex(4)}"
    )
  end

  def create_subgroup
    Group.create!(
      name: "Subgroup #{SecureRandom.hex(4)}",
      parent: @group,
      group_privacy: 'parent_members',
      handle: "#{@group.handle}-#{SecureRandom.hex(4)}"
    )
  end

  def create_poll(group:, closed_at: nil)
    PollService.create(params: {
      title: "Membership poll #{SecureRandom.hex(4)}",
      poll_type: "proposal",
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 3.days.from_now,
      group_id: group.id,
      specified_voters_only: true
    }, actor: @admin).tap do |poll|
      poll.update!(closed_at: closed_at) if closed_at
    end
  end
end
