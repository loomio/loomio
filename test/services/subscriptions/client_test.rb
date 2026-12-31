require "test_helper"

class Subscriptions::ClientTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(name: "Subscriber", email: "subscriber@example.com", username: "subscriber", email_verified: true)
    @group = Group.new(name: "Example Cooperative", group_privacy: "secret")
    @group.creator = @user
    @group.save!
  end

  test "creates a customer session with organization and user context" do
    stub_request(:post, "https://subscriptions.example/api/v1/sessions").to_return(
      status: 201,
      body: JSON.generate(url: "https://subscriptions.example/session/grant"),
      headers: { "Content-Type" => "application/json" }
    )

    url = Subscriptions::Client.new(
      base_url: "https://subscriptions.example",
      api_token: "client.token"
    ).create_session(
      group: @group,
      user: @user,
      callback_url: "https://loomio.example/api/s1/webhook",
      return_url: "https://loomio.example/g/#{@group.key}"
    )

    assert_equal "https://subscriptions.example/session/grant", url
    assert_requested(:post, "https://subscriptions.example/api/v1/sessions") do |sent|
      body = JSON.parse(sent.body).fetch("session")
      sent.headers.fetch("Authorization") == "Bearer client.token" &&
        body.dig("target", "kind") == "group" &&
        body.dig("target", "group_id") == @group.key &&
        body.dig("organization", "id") == @group.key &&
        body.dig("organization", "members_count") == @group.org_members_count &&
        body.dig("user", "email") == @user.email &&
        body.fetch("billing_owner") == "none"
    end
  end

  test "rejects a redirect URL on another origin" do
    stub_request(:post, "https://subscriptions.example/api/v1/sessions").to_return(
      status: 201,
      body: JSON.generate(url: "https://attacker.example/session/grant"),
      headers: { "Content-Type" => "application/json" }
    )

    assert_raises Subscriptions::Client::Error do
      Subscriptions::Client.new(
        base_url: "https://subscriptions.example",
        api_token: "client.token"
      ).create_session(
        group: @group,
        user: @user,
        callback_url: "https://loomio.example/api/s1/webhook",
        return_url: "https://loomio.example/g/#{@group.key}"
      )
    end
  end

  test "asks the service to cancel billing for a deleted group" do
    stub_request(:post, "https://subscriptions.example/api/v1/target_cancellations").to_return(
      status: 200,
      body: JSON.generate(status: "canceled"),
      headers: { "Content-Type" => "application/json" }
    )

    status = client.cancel_target(group: @group)

    assert_equal "canceled", status
    assert_requested(:post, "https://subscriptions.example/api/v1/target_cancellations") do |sent|
      sent.headers.fetch("Authorization") == "Bearer client.token" &&
        JSON.parse(sent.body) == {
          "target" => { "kind" => "group", "group_id" => @group.key },
          "reason" => "target_deleted"
        }
    end
  end

  test "reports a failed or unrecognised target cancellation" do
    stub_request(:post, "https://subscriptions.example/api/v1/target_cancellations")
      .to_return({ status: 503, body: "{}" }, { status: 200, body: JSON.generate(status: "maybe") })

    2.times do
      assert_raises(Subscriptions::Client::Error) { client.cancel_target(group_key: @group.key) }
    end
  end

  test "distinguishes a rejected credential from other failures" do
    stub_request(:post, "https://subscriptions.example/api/v1/target_cancellations").to_return(status: 401, body: "{}")

    assert_raises(Subscriptions::Client::Unauthorized) { client.cancel_target(group_key: @group.key) }
  end

  test "requires the configured service URL to be an origin" do
    assert_raises Subscriptions::Client::Error do
      Subscriptions::Client.new(
        base_url: "https://subscriptions.example/customer",
        api_token: "client.token"
      )
    end
  end

  private

  def client
    Subscriptions::Client.new(base_url: "https://subscriptions.example", api_token: "client.token")
  end
end
