# frozen_string_literal: true

require "test_helper"

class Api::V1::CrmGroupsControllerTest < ActionDispatch::IntegrationTest
  test "mark_spam returns unauthorized without a matching CRM bearer token" do
    group = groups(:group)

    Crm::Config.stub(:api_token, "crm-secret-token") do
      post "/api/v1/groups/mark_spam", params: { group_id: group.id }, as: :json
      assert_response :unauthorized

      post "/api/v1/groups/mark_spam",
        params: { group_id: group.id },
        headers: { "Authorization" => "Bearer wrong-token" },
        as: :json
      assert_response :unauthorized
    end

    Crm::Config.stub(:api_token, "") do
      post "/api/v1/groups/mark_spam",
        params: { group_id: group.id },
        headers: { "Authorization" => "Bearer " },
        as: :json
      assert_response :unauthorized
    end

    assert group.reload.kept?
  end

  test "mark_spam discards parent org, tags spam, deactivates solo creator, and is idempotent" do
    spammer = User.create!(name: "CRM Spammer", email: "crm-spam-#{SecureRandom.hex(4)}@example.com")
    parent = Group.create!(name: "CRM Spam Org", creator: spammer)
    parent.add_admin!(spammer)
    subgroup = Group.create!(name: "CRM Spam Sub", parent: parent, creator: spammer)
    subgroup.add_admin!(spammer)

    Crm::Config.stub(:api_token, "crm-secret-token") do
      assert_enqueued_with(job: DeactivateUserWorker, args: [ spammer.id, nil ]) do
        post "/api/v1/groups/mark_spam",
          params: { group_id: subgroup.id },
          headers: { "Authorization" => "Bearer crm-secret-token" },
          as: :json
      end

      assert_response :success
      body = JSON.parse(response.body)
      assert_equal true, body["ok"]
      assert_equal parent.id, body["group_id"]
      assert_equal "spam", body["admin_tags"]
      assert_equal true, body["creator_deactivated"]
      assert_equal spammer.id, body["creator_id"]
      assert body["discarded_at"].present?
      assert parent.reload.discarded?
      assert subgroup.reload.discarded?

      # Idempotent when called again on an already-discarded group
      post "/api/v1/groups/mark_spam",
        params: { group_id: parent.id },
        headers: { "Authorization" => "Bearer crm-secret-token" },
        as: :json
      assert_response :success
      assert_equal "spam", parent.reload.admin_tags
    end
  end

  test "mark_spam returns not_found for unknown group" do
    Crm::Config.stub(:api_token, "crm-secret-token") do
      post "/api/v1/groups/mark_spam",
        params: { group_id: 999_999_999 },
        headers: { "Authorization" => "Bearer crm-secret-token" },
        as: :json
      assert_response :not_found
    end
  end
end
