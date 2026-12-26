require "test_helper"

class UserEmailVisibilityTest < ActiveSupport::TestCase
  setup do
    @admin = users(:admin)
    @moderator = users(:moderator)
    @member = users(:user)
    @group = groups(:group)
    @other_group = groups(:alien_group)
  end

  test "logged out and nil actors cannot see or prefix-search any emails" do
    [ nil, LoggedOutUser.new ].each do |actor|
      assert_empty UserEmailVisibility.visible_user_ids(actor: actor, user_ids: [ @admin.id, @member.id ])
      refute UserEmailVisibility.visible_for_membership?(
        membership: @group.membership_for(@member),
        user: @member,
        actor_id: actor&.id,
        admin_group_ids: []
      )

      assert_empty UserEmailVisibility.search_users(@member.email[0, 6], actor: actor).where(id: @member.id)
      assert_empty UserEmailVisibility.search_users(@member.email, actor: actor, exact_email_allowed: true).where(id: @member.id)
      assert_includes UserEmailVisibility.search_users(@member.name, actor: actor).pluck(:id), @member.id
    end
  end

  test "group admins see accepted members and unverified invitees only in kept groups they administer" do
    hex = SecureRandom.hex(4)
    accepted_own = create_user!("Accepted Own #{hex}", "own.accepted.#{hex}@example.test", verified: true)
    pending_verified_own = create_user!("Pending Verified #{hex}", "own.pending.v.#{hex}@example.test", verified: true)
    pending_unverified_own = create_user!("Pending Unverified #{hex}", "own.pending.u.#{hex}@example.test", verified: false)
    revoked_own = create_user!("Revoked Own #{hex}", "own.revoked.#{hex}@example.test", verified: true)
    peer_other_group = create_user!("Peer Other #{hex}", "other.peer.#{hex}@example.test", verified: true)
    discarded_member = create_user!("Discarded Member #{hex}", "discarded.mem.#{hex}@example.test", verified: true)

    @group.add_member!(accepted_own, inviter: @admin)
    Membership.create!(group: @group, user: pending_verified_own, inviter: @admin, accepted_at: nil)
    Membership.create!(group: @group, user: pending_unverified_own, inviter: @admin, accepted_at: nil)
    @group.add_member!(revoked_own, inviter: @admin).update!(revoked_at: Time.current)

    @other_group.add_member!(@admin)
    @other_group.add_member!(peer_other_group)

    discarded_group = Group.create!(name: "Discarded #{hex}", handle: "discarded-#{hex}", group_privacy: "secret", creator: @admin)
    discarded_group.add_admin!(@admin)
    discarded_group.add_member!(discarded_member, inviter: @admin)
    discarded_group.update!(discarded_at: Time.current)

    candidate_ids = [
      @admin.id,
      accepted_own.id,
      pending_verified_own.id,
      pending_unverified_own.id,
      revoked_own.id,
      peer_other_group.id,
      discarded_member.id
    ]
    visible = UserEmailVisibility.visible_user_ids(actor: @admin, user_ids: candidate_ids)

    assert_includes visible, @admin.id
    assert_includes visible, accepted_own.id
    assert_includes visible, pending_unverified_own.id
    refute_includes visible, pending_verified_own.id
    refute_includes visible, revoked_own.id
    refute_includes visible, peer_other_group.id
    refute_includes visible, discarded_member.id

    # Prefix email search mirrors visibility strictly per user and escapes LIKE wildcards.
    assert_includes UserEmailVisibility.search_users("own.accepted.#{hex}", actor: @admin).pluck(:id), accepted_own.id
    assert_includes UserEmailVisibility.search_users("own.pending.u.#{hex}", actor: @admin).pluck(:id), pending_unverified_own.id
    assert_empty UserEmailVisibility.search_users("own.pending.v.#{hex}", actor: @admin)
    assert_empty UserEmailVisibility.search_users("own.revoked.#{hex}", actor: @admin)
    assert_empty UserEmailVisibility.search_users("other.peer.#{hex}", actor: @admin)
    assert_empty UserEmailVisibility.search_users("discarded.mem.#{hex}", actor: @admin)
    assert_empty UserEmailVisibility.search_users("%@example.test", actor: @admin)

    # Exact email lookup works only when explicitly enabled.
    assert_empty UserEmailVisibility.search_users(peer_other_group.email, actor: @admin, exact_email_allowed: false)
    assert_includes UserEmailVisibility.search_users(peer_other_group.email.upcase, actor: @admin, exact_email_allowed: true).pluck(:id), peer_other_group.id
  end

  test "non-admin inviters see only unnamed unverified topic guests they invited, not membership invitees or named users" do
    hex = SecureRandom.hex(4)
    verified_invitee = create_user!("Verified Invitee #{hex}", "ver.inv.#{hex}@example.test", verified: true)
    unverified_member_invitee = create_user!(nil, "unv.mem.#{hex}@example.test", verified: false)
    named_unverified_guest = create_user!("Named Unverified #{hex}", "named.guest.#{hex}@example.test", verified: false)
    unnamed_unverified_guest = create_user!(nil, "unnamed.guest.#{hex}@example.test", verified: false)

    Membership.create!(group: @group, user: verified_invitee, inviter: @moderator, accepted_at: nil)
    Membership.create!(group: @group, user: unverified_member_invitee, inviter: @moderator, accepted_at: nil)
    topics(:direct_topic).add_guest!(named_unverified_guest, @moderator)
    topics(:direct_topic).add_guest!(unnamed_unverified_guest, @moderator)

    candidate_ids = [
      @moderator.id,
      @admin.id,
      verified_invitee.id,
      unverified_member_invitee.id,
      named_unverified_guest.id,
      unnamed_unverified_guest.id
    ]
    visible = UserEmailVisibility.visible_user_ids(actor: @moderator, user_ids: candidate_ids)

    assert_equal Set[ @moderator.id, unnamed_unverified_guest.id ], visible
    assert_includes UserEmailVisibility.search_users("unnamed.guest.#{hex}", actor: @moderator).pluck(:id), unnamed_unverified_guest.id
    assert_empty UserEmailVisibility.search_users("unv.mem.#{hex}", actor: @moderator)
    assert_empty UserEmailVisibility.search_users("named.guest.#{hex}", actor: @moderator)
    assert_empty UserEmailVisibility.search_users("ver.inv.#{hex}", actor: @moderator)
  end

  test "lazy_visible_user_ids defers queries until another user is checked and skips queries for non-admins with verified loaded users" do
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") do |_name, _started, _finished, _id, payload|
      queries << payload[:sql] unless payload[:name].in?([ "SCHEMA", "TRANSACTION" ]) || payload[:cached]
    end

    lazy_admin = UserEmailVisibility.lazy_visible_user_ids(
      actor: @admin,
      user_ids: [ @admin.id, @member.id ],
      users: [ @admin, @member ]
    )
    assert_empty queries
    assert lazy_admin.include?(@member.id)
    assert_not_empty queries

    queries.clear
    visible = UserEmailVisibility.visible_user_ids(
      actor: @member,
      user_ids: [ @member.id, @admin.id ],
      users: [ @member, @admin ]
    )
    assert_equal Set[ @member.id ], visible
    refute queries.any? { |sql| sql.include?('FROM "users"') }, "expected no users query for non-admin with verified loaded users"
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  private

  def create_user!(name, email, verified:)
    User.create!(
      name: name,
      email: email,
      username: "u#{SecureRandom.hex(5)}",
      email_verified: verified
    )
  end
end
