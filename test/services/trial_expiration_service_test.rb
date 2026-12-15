# frozen_string_literal: true

require "test_helper"

class TrialExpirationServiceTest < ActiveSupport::TestCase
  test "discard_empty_groups! discards expired unused trial groups without error" do
    subscription = Subscription.create!(plan: "trial", state: "active", expires_at: 90.days.ago)
    group = Group.create!(
      name: "Expired Empty Trial #{SecureRandom.hex(4)}",
      creator: users(:user),
      group_privacy: "secret",
      subscription: subscription
    )

    result = TrialExpirationService.discard_empty_groups!(plan: :trial, before: 60.days.ago)

    assert_operator result[:discarded_roots], :>=, 1
    assert_not_nil group.reload.discarded_at
  end
end
