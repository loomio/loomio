# frozen_string_literal: true

require "test_helper"

class Api::V1::SubscriptionsControllerTest < ActionDispatch::IntegrationTest
  test "approve_email_invitations enables invitations and applies default 500 max_members on nil-cap trials" do
    group = groups(:group)
    group.update!(subscription: Subscription.create!(plan: "trial", state: "active", max_members: nil, allow_email_invitations: false))

    Crm::Config.stub(:api_token, "crm-secret-token") do
      post "/api/v1/subscriptions/approve_email_invitations",
        params: { group_id: group.id },
        headers: { "Authorization" => "Bearer crm-secret-token" },
        as: :json
    end

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal true, body["ok"]
    assert_equal true, body["allow_email_invitations"]
    assert_equal TrialService::DEFAULT_MAX_MEMBERS, body["max_members"]

    subscription = group.subscription.reload
    assert_equal true, subscription.allow_email_invitations
    assert_equal 500, subscription.max_members
  end

  test "approve_email_invitations preserves an existing custom trial max_members" do
    group = groups(:group)
    group.update!(subscription: Subscription.create!(plan: "trial", state: "active", max_members: 1000, allow_email_invitations: false))

    Crm::Config.stub(:api_token, "crm-secret-token") do
      post "/api/v1/subscriptions/approve_email_invitations",
        params: { group_id: group.id },
        headers: { "Authorization" => "Bearer crm-secret-token" },
        as: :json
    end

    assert_response :success
    assert_equal 1000, group.subscription.reload.max_members
  end

  test "approve_email_invitations leaves max_members untouched on non-trial subscriptions" do
    group = groups(:group)
    group.update!(subscription: Subscription.create!(plan: "pro", state: "active", max_members: nil, allow_email_invitations: false))

    Crm::Config.stub(:api_token, "crm-secret-token") do
      post "/api/v1/subscriptions/approve_email_invitations",
        params: { group_id: group.id },
        headers: { "Authorization" => "Bearer crm-secret-token" },
        as: :json
    end

    assert_response :success
    assert_equal true, group.subscription.reload.allow_email_invitations
    assert_nil group.subscription.max_members
  end
end
