require "test_helper"

class ContactableQueryTest < ActiveSupport::TestCase
  test "active co-members, topic guests, and direct guests are contactable while revoked, non-guest, inactive, unrelated, and admin roles are not" do
    member = users(:member_normal)
    other_member = users(:member_loud)
    guest = users(:guest_normal)
    other_guest = users(:guest_loud)

    assert ContactableQuery.contactable(actor: member, user: other_member)
    assert ContactableQuery.contactable(actor: member, user: guest)
    assert ContactableQuery.contactable(actor: guest, user: member)
    assert ContactableQuery.contactable(actor: guest, user: other_guest)
    assert ContactableQuery.contactable(actor: member, user: users(:former_member_guest))
    assert ContactableQuery.contactable(actor: users(:former_member_guest), user: member)

    assert_not ContactableQuery.contactable(actor: member, user: users(:former_member_loud))
    assert_not ContactableQuery.contactable(actor: users(:former_member_loud), user: member)
    assert_not ContactableQuery.contactable(actor: member, user: users(:former_guest_loud))
    assert_not ContactableQuery.contactable(actor: users(:former_guest_loud), user: member)
    assert_not ContactableQuery.contactable(actor: guest, user: users(:former_guest_loud))
    assert_not ContactableQuery.contactable(actor: member, user: users(:non_guest_loud))
    assert_not ContactableQuery.contactable(actor: guest, user: users(:non_guest_loud))
    assert_not ContactableQuery.contactable(actor: member, user: users(:inactive_member_loud))
    assert_not ContactableQuery.contactable(actor: users(:inactive_member_loud), user: member)
    assert_not ContactableQuery.contactable(actor: guest, user: users(:inactive_guest_loud))
    assert_not ContactableQuery.contactable(actor: member, user: users(:alien_quiet))
    assert_not ContactableQuery.contactable(actor: users(:server_admin), user: member)
    assert_not ContactableQuery.contactable(actor: LoggedOutUser.new, user: member)
    assert_not ContactableQuery.contactable(actor: member, user: LoggedOutUser.new)
  end

  test "kept groups with expired or canceled subscriptions preserve contact between co-members and group topic guests" do
    group = groups(:group)
    subscription = Subscription.create!(plan: "standard-loomio-plan", state: "active", expires_at: 1.day.ago)
    group.update!(subscription: subscription)
    assert_not group.reload.enabled?

    member = users(:member_normal)
    other_member = users(:member_loud)
    guest = users(:guest_normal)

    assert ContactableQuery.contactable(actor: member, user: other_member)
    assert ContactableQuery.contactable(actor: member, user: guest)
    assert ContactableQuery.contactable(actor: guest, user: member)

    subscription.update!(state: "canceled", expires_at: nil)
    assert_not group.reload.enabled?
    assert ContactableQuery.contactable(actor: member, user: other_member)
    assert ContactableQuery.contactable(actor: member, user: guest)
  end

  test "discarded groups and discarded direct topics do not grant contact permission" do
    member = users(:member_normal)
    other_member = users(:member_loud)
    guest = users(:guest_normal)
    other_guest = users(:guest_loud)

    groups(:group).discard!
    assert_not ContactableQuery.contactable(actor: member, user: other_member)
    assert_not ContactableQuery.contactable(actor: member, user: guest)
    assert ContactableQuery.contactable(actor: guest, user: other_guest)

    topics(:direct_topic).update!(discarded_at: Time.current)
    assert_not ContactableQuery.contactable(actor: guest, user: other_guest)
  end

  test "pending membership requests allow member-requestor contact only on enabled groups and not between requestors or after decline" do
    group = groups(:group)
    member = users(:member_normal)
    requestor = users(:orphan_user)
    other_requestor = users(:orphan_recent_user)

    request = MembershipRequest.create!(group: group, requestor: requestor, name: requestor.name, email: requestor.email)
    other_request = MembershipRequest.create!(group: group, requestor: other_requestor, name: other_requestor.name, email: other_requestor.email)

    assert ContactableQuery.contactable(actor: member, user: requestor)
    assert ContactableQuery.contactable(actor: requestor, user: member)
    assert_not ContactableQuery.contactable(actor: requestor, user: other_requestor)

    subscription = Subscription.create!(plan: "standard-loomio-plan", state: "active", expires_at: 1.day.ago)
    group.update!(subscription: subscription)
    assert_not ContactableQuery.contactable(actor: member, user: requestor)

    subscription.update!(expires_at: 1.day.from_now)
    assert ContactableQuery.contactable(actor: member, user: requestor)

    request.update!(declined_at: Time.current, responder: users(:admin))
    assert_not ContactableQuery.contactable(actor: member, user: requestor)

    other_request.update!(approved_at: Time.current, responder: users(:admin))
    assert_not ContactableQuery.contactable(actor: member, user: other_requestor)
  end
end
