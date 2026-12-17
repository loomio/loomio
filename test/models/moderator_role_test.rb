require "test_helper"

class ModeratorRoleTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @subgroup = groups(:subgroup)
    @admin = users(:admin)
    @moderator = users(:moderator)
    @member = users(:user)
    @alien = users(:alien)
    @topic = topics(:discussion_topic)
    @discussion = @topic.discussion
  end

  test "membership enforces single role at validation and database levels" do
    membership = memberships(:moderator_membership)
    membership.admin = true
    assert_not membership.valid?

    assert_raises(ActiveRecord::StatementInvalid) do
      Membership.where(id: membership.id).update_all(admin: true, moderator: true)
    end
  end

  test "moderator can start threads and polls when member permissions are disabled" do
    @group.update!(
      members_can_start_discussions: false,
      members_can_raise_motions: false,
      members_can_announce: false,
      members_can_add_guests: false,
      members_can_create_tags: false,
      members_can_create_templates: false
    )

    mod_discussion = DiscussionService.build(params: { group_id: @group.id, title: "Mod thread" }, actor: @moderator)
    member_discussion = DiscussionService.build(params: { group_id: @group.id, title: "Member thread" }, actor: @member)
    assert @moderator.can?(:create, mod_discussion)
    assert_not @member.can?(:create, member_discussion)

    mod_poll = PollService.build(params: { group_id: @group.id, title: "Mod poll", poll_type: "proposal" }, actor: @moderator)
    member_poll = PollService.build(params: { group_id: @group.id, title: "Member poll", poll_type: "proposal" }, actor: @member)
    assert @moderator.can?(:create, mod_poll)
    assert_not @member.can?(:create, member_poll)

    assert @moderator.can?(:move_discussions_to, @group)
    assert_not @member.can?(:move_discussions_to, @group)
    assert @moderator.can?(:notify, @group)
    assert_not @member.can?(:notify, @group)
    assert @moderator.can?(:add_guests, @group)
    assert_not @member.can?(:add_guests, @group)
    assert TagService.can_create_tag?(@group, @moderator)
    assert_not TagService.can_create_tag?(@group, @member)

    discussion_template = DiscussionTemplate.new(group: @group)
    poll_template = PollTemplate.new(group: @group)
    assert @moderator.can?(:create, discussion_template)
    assert_not @member.can?(:create, discussion_template)
    assert @moderator.can?(:create, poll_template)
    assert_not @member.can?(:create, poll_template)
  end

  test "moderator is thread admin across all group threads and comments" do
    comment = CommentService.create(comment: Comment.new(parent: @discussion, body: "Member comment"), actor: @member)
    admin_comment = CommentService.create(comment: Comment.new(parent: @discussion, body: "Admin comment"), actor: @admin)

    assert @topic.admins_include?(@moderator)
    assert @moderator.can?(:update, @topic)
    assert @moderator.can?(:pin, @topic)
    assert @moderator.can?(:move, @topic)
    assert @moderator.can?(:discard, @topic)
    assert @moderator.can?(:discard, comment)
    assert @moderator.can?(:destroy, comment)
    assert_not @member.can?(:update, @topic)
    assert_not @member.can?(:discard, admin_comment)
  end

  test "locked thread blocks moderator from creating polls or editing until unlocked" do
    @topic.update!(locked_at: Time.current, locker: @admin)
    poll = PollService.build(params: { topic_id: @topic.id, title: "Locked poll", poll_type: "proposal" }, actor: @moderator)

    assert_not @moderator.can?(:create, poll)
    assert_not @moderator.can?(:update, @discussion)
    assert @moderator.can?(:update, @topic)
  end

  test "moderator cannot perform group admin actions or escalate roles" do
    @group.update!(members_can_add_members: false, moderators_can_add_members: false)
    target_membership = memberships(:user_membership)

    assert_not @moderator.can?(:update, @group)
    assert_not @moderator.can?(:destroy, @group)
    assert_not @moderator.can?(:export, @group)
    assert_not @moderator.can?(:add_subgroup, @group)
    assert_not @moderator.can?(:set_weight, target_membership)
    assert_not @moderator.can?(:make_admin, target_membership)
    assert_not @moderator.can?(:make_moderator, target_membership)
    assert_not @moderator.can?(:make_delegate, target_membership)
    assert_not @moderator.can?(:revoke, target_membership)
    assert_not @moderator.can?(:create, Tag.new(group: @group))

    assert_raises(CanCan::AccessDenied) do
      MembershipService.set_role(membership: memberships(:moderator_membership), role: "admin", actor: @moderator)
    end
    assert_raises(CanCan::AccessDenied) do
      MembershipService.set_role(membership: target_membership, role: "moderator", actor: @moderator)
    end
  end

  test "moderator who can add members can remove regular members and pending invitations but not admins or moderators" do
    @group.update!(members_can_add_members: false, moderators_can_add_members: false)
    regular_membership = memberships(:user_membership)
    admin_membership = memberships(:admin_membership)
    other_moderator_user = User.create!(name: "Peer Mod", email: "peer-mod@example.com", email_verified: true)
    other_moderator_membership = Membership.create!(group: @group, user: other_moderator_user, accepted_at: Time.current, moderator: true)
    invitee = User.create!(email: "pending-invitee@example.com", email_verified: false)
    pending_invitation = Membership.create!(group: @group, user: invitee, inviter: @admin, accepted_at: nil)

    assert_not @moderator.can?(:revoke, regular_membership)
    assert_not @moderator.can?(:revoke, pending_invitation)
    assert_raises(CanCan::AccessDenied) do
      MembershipService.revoke(membership: regular_membership, actor: @moderator)
    end

    @group.update!(moderators_can_add_members: true)
    regular_membership.reload
    pending_invitation.reload

    assert @moderator.can?(:revoke, regular_membership)
    assert @moderator.can?(:destroy, regular_membership)
    assert @moderator.can?(:revoke, pending_invitation)
    assert_not @moderator.can?(:revoke, admin_membership)
    assert_not @moderator.can?(:remove_admin, admin_membership)
    assert_not @moderator.can?(:revoke, other_moderator_membership)
    assert_not @moderator.can?(:remove_moderator, other_moderator_membership)

    assert_raises(CanCan::AccessDenied) do
      MembershipService.revoke(membership: admin_membership, actor: @moderator)
    end
    assert_raises(CanCan::AccessDenied) do
      MembershipService.revoke(membership: other_moderator_membership, actor: @moderator)
    end

    MembershipService.revoke(membership: regular_membership, actor: @moderator)
    assert regular_membership.reload.revoked_at.present?
    assert_equal @moderator.id, regular_membership.revoker_id

    MembershipService.revoke(membership: pending_invitation, actor: @moderator)
    assert pending_invitation.reload.revoked_at.present?

    # Legacy groups with members_can_add_members enabled also grant moderators
    # removal rights without allowing regular members to remove other members.
    @group.update!(members_can_add_members: true, moderators_can_add_members: false)
    another_regular = memberships(:member_normal_membership)
    assert @moderator.can?(:revoke, another_regular)
    assert_not @moderator.can?(:revoke, admin_membership)
    assert_not users(:member_loud).can?(:revoke, another_regular)

    # Demo groups disallow member addition and therefore also moderator removal.
    @group.update!(subscription: Subscription.create!(plan: "demo", state: "active"))
    another_regular.reload
    assert_not @moderator.can?(:revoke, another_regular)
  end

  test "parent group moderator has no elevated access in subgroups" do
    assert_not @subgroup.admins_include?(@moderator)
    assert_not @subgroup.moderators_include?(@moderator)
    assert_not @moderator.can?(:update, @subgroup)
    assert_not @moderator.can?(:join, @subgroup)
    assert_not TagService.can_create_tag?(@subgroup, @moderator)
  end

  test "moderators_can_add_members controls member intake and request notifications" do
    @group.update!(members_can_add_members: false, moderators_can_add_members: false)
    request = MembershipRequest.create!(group: @group, requestor: @alien, introduction: "Please let me in")

    assert_not @moderator.can?(:add_members, @group)
    assert_not @moderator.can?(:invite_people, @group)
    assert_not @moderator.can?(:manage_membership_requests, @group)
    assert_not @moderator.can?(:approve, request)

    notification = Notification.create!(kind: "membership_requested", subject: request, actor: @alien)
    recipients_without = NotificationDeliveryRouter.for(notification).recipients_by_channel.values.flatten.map(&:id).uniq
    assert_not_includes recipients_without, @moderator.id

    @group.update!(moderators_can_add_members: true)
    assert @moderator.can?(:add_members, @group)
    assert @moderator.can?(:invite_people, @group)
    assert @moderator.can?(:manage_membership_requests, @group)
    assert @moderator.can?(:approve, request)
    assert_not @member.can?(:add_members, @group)

    recipients_with = NotificationDeliveryRouter.for(notification).recipients_by_channel.values.flatten.map(&:id).uniq
    assert_includes recipients_with, @moderator.id
  end

  test "set_role transitions roles atomically, notifies on promotion, and allows self-demotion" do
    membership = memberships(:user_membership)

    assert_difference -> { Notification.where(kind: "new_moderator", subject: membership).count }, 1 do
      MembershipService.set_role(membership: membership, role: "moderator", actor: @admin)
    end
    membership.reload
    assert_equal "moderator", membership.role
    assert membership.moderator?
    assert_not membership.admin?

    assert_difference -> { Notification.where(kind: "new_coordinator", subject: membership).count }, 1 do
      MembershipService.set_role(membership: membership, role: "admin", actor: @admin)
    end
    membership.reload
    assert_equal "admin", membership.role
    assert membership.admin?
    assert_not membership.moderator?

    # Self-demotion from moderator to member is allowed without group admin role.
    mod_membership = memberships(:moderator_membership)
    MembershipService.set_role(membership: mod_membership, role: "member", actor: @moderator)
    mod_membership.reload
    assert_equal "member", mod_membership.role
  end

  test "revocation and rejoin or re-invite clears moderator role" do
    mod_membership = memberships(:moderator_membership)
    MembershipService.revoke(membership: mod_membership, actor: @admin)
    assert_not @group.moderators_include?(@moderator)
    assert_not @topic.admins_include?(@moderator)

    rejoined = @group.add_member!(@moderator, inviter: @admin)
    assert_not rejoined.moderator?
    assert_not rejoined.admin?

    # Re-invite path also clears moderator.
    rejoined.make_moderator!
    MembershipService.revoke(membership: rejoined, actor: @admin)
    GroupService.invite_users(group: @group, users: User.where(id: @moderator.id), group_ids: [@group.id], actor: @admin)
    rejoined.reload
    assert_not rejoined.moderator?
    assert_not rejoined.admin?
  end

  test "server membership service supports moderator and rejects admin plus moderator" do
    membership = memberships(:user_membership)
    assert_difference -> { Notification.where(kind: "new_moderator", subject: membership).count }, 1 do
      ServerMembershipService.update(membership: membership, params: { moderator: true })
    end
    assert membership.reload.moderator?
    assert_not membership.admin?

    ServerMembershipService.update(membership: membership, params: { admin: true })
    assert membership.reload.admin?
    assert_not membership.moderator?

    assert_raises(ServerMembershipService::InvalidParameters) do
      ServerMembershipService.update(membership: membership, params: { admin: true, moderator: true })
    end
  end

  test "null group and logged out user satisfy moderator interface" do
    null_group = NullGroup.new
    logged_out = LoggedOutUser.new

    assert_not null_group.moderators_include?(@moderator)
    assert_not null_group.admins_or_moderators_include?(@moderator)
    assert_not null_group.moderators_can_add_members
    assert_empty null_group.moderators
    assert_not logged_out.is_moderator_of?(@group)
  end
end
