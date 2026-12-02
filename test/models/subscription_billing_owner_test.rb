require "test_helper"

class SubscriptionBillingOwnerTest < ActiveSupport::TestCase
  test "a free or trial subscription has no billing owner" do
    assert_equal "none", Subscription.new(plan: "trial", payment_method: "none").billing_owner
    assert_equal "none", Subscription.new(plan: "free", payment_method: "manual").billing_owner
  end

  test "Chargify owns a subscription with a Chargify reference or payment method" do
    assert_equal "chargify", Subscription.new(payment_method: "chargify").billing_owner
    assert_equal "chargify", Subscription.new(payment_method: "manual", chargify_subscription_id: 123).billing_owner
  end

  test "the native service owns a cut-over subscription that keeps its Chargify reference" do
    subscription = Subscription.new(payment_method: "loomio_subscriptions", chargify_subscription_id: 123)

    assert_equal "native", subscription.billing_owner
    assert subscription.billing_owner_native?
    refute subscription.billing_owner_chargify?
  end

  test "a group without a subscription has no billing owner and subgroups inherit the organisation's" do
    user = User.create!(name: "Owner", email: "owner-#{SecureRandom.hex(4)}@example.com", email_verified: true)
    group = Group.new(name: "Parent", group_privacy: "secret")
    group.creator = user
    group.save!
    subgroup = Group.new(name: "Child", group_privacy: "secret", parent: group)
    subgroup.creator = user
    subgroup.save!

    assert_equal "none", group.billing_owner

    group.update!(subscription: Subscription.create!(payment_method: "loomio_subscriptions"))

    assert_equal "native", subgroup.reload.billing_owner
  end

  test "a native product code has no Chargify plan level" do
    subscription = Subscription.new(plan: "connected-standard", payment_method: "loomio_subscriptions")

    assert_nil subscription.level
    assert_nil subscription.config
  end

  test "config reads this subscription's plan" do
    skip "requires the loomio_subs engine" unless Object.const_defined?(:SubscriptionService)

    Subscription.create!(plan: "trial")
    subscription = Subscription.new(plan: "free")

    assert_equal "free", subscription.config[:plan]
  end

  test "max_subgroups enforces 0, numeric cap, and nil unlimited" do
    user = User.create!(name: "Owner", email: "subcap-#{SecureRandom.hex(4)}@example.com", email_verified: true)
    group = Group.new(name: "Parent", group_privacy: "secret")
    group.creator = user
    group.save!
    group.add_admin!(user)

    sub = Subscription.create!(payment_method: "loomio_subscriptions", max_subgroups: 0)
    group.update!(subscription: sub)
    assert sub.subgroups_limit_reached?(group)
    refute user.ability.can?(:create, Group.new(parent: group))

    sub.update!(max_subgroups: 2)
    refute sub.subgroups_limit_reached?(group)
    assert user.ability.can?(:create, Group.new(parent: group))

    2.times do |i|
      child = Group.new(name: "Child #{i}", group_privacy: "secret", parent: group)
      child.creator = user
      child.save!
    end
    assert sub.subgroups_limit_reached?(group)
    refute user.ability.can?(:create, Group.new(parent: group))

    sub.update!(max_subgroups: nil)
    refute sub.subgroups_limit_reached?(group)
    assert user.ability.can?(:create, Group.new(parent: group))
  end
end
