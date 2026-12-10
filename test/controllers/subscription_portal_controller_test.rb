require "test_helper"

class SubscriptionPortalControllerTest < ActionController::TestCase
  setup do
    @controller = SubscriptionPortalController.new
    @routes = Rails.application.routes
    @url_previous = ENV["LOOMIO_SUBSCRIPTIONS_URL"]
    @token_previous = ENV["LOOMIO_SUBSCRIPTIONS_API_TOKEN"]
    ENV["LOOMIO_SUBSCRIPTIONS_URL"] = "https://subscriptions.example"
    ENV["LOOMIO_SUBSCRIPTIONS_API_TOKEN"] = "client.token"

    suffix = SecureRandom.hex(4)
    @user = User.create!(name: "Coordinator", email: "coordinator-#{suffix}@example.com",
      username: "coordinator-#{suffix}", email_verified: true)
    @group = Group.new(name: "Example Cooperative", group_privacy: "secret")
    @group.creator = @user
    @group.save!
    @group.add_admin!(@user)
    sign_in @user
  end

  teardown do
    restore_env("LOOMIO_SUBSCRIPTIONS_URL", @url_previous)
    restore_env("LOOMIO_SUBSCRIPTIONS_API_TOKEN", @token_previous)
  end

  test "redirects an organization coordinator to the subscription service" do
    stub_portal_session

    get :show, params: { group_id: @group.id, format: :json }

    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "manages a Loomio subscription through the hosted customer portal" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions"))
    stub_portal_session

    get :manage, params: { group_id: @group.id, format: :json }

    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "manages a Chargify subscription through the existing upgrade flow" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "chargify", chargify_subscription_id: 123))

    get :manage, params: { group_id: @group.id }

    assert_redirected_to "/upgrade/#{@group.id}"
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  test "shows custom-managed subscription status page without self-service switch for manual/barter/paypal plans" do
    @group.update!(subscription: Subscription.create!(
      owner: @user,
      plan: "medium-monthly",
      payment_method: "manual"
    ))

    get :manage, params: { group_id: @group.id }

    assert_response :success
    assert_includes response.body, "Subscription managed by Loomio"
    assert_includes response.body, "Medium Monthly"
    assert_includes response.body, "contact@loomio.org"
    refute_includes response.body, "Move to a current paid plan"
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"

    # Even with self_service=1, manual/barter/paypal plans must get in touch
    get :show, params: { group_id: @group.id, self_service: "1" }
    assert_response :success
    assert_includes response.body, "Subscription managed by Loomio"
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  test "shows free or lifetime plan status with option to move to a current paid plan" do
    @group.update!(subscription: Subscription.create!(
      owner: @user,
      plan: "maxio-product-5972894",
      payment_method: "loomio_subscriptions",
      info: { "billing_service_product_name" => "Community Lifetime" }
    ))

    get :manage, params: { group_id: @group.id }

    assert_response :success
    assert_includes response.body, "Your lifetime plan"
    assert_includes response.body, "Community Lifetime"
    assert_includes response.body, "Move to a current paid plan"
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"

    stub_portal_session
    get :show, params: { group_id: @group.id, self_service: "1" }
    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "ignores stale chargify_subscription_id on free plan with payment_method none" do
    @group.update!(subscription: Subscription.create!(
      owner: @user,
      plan: "free",
      payment_method: "none",
      chargify_subscription_id: 999
    ))

    get :show, params: { group_id: @group.id }

    assert_response :success
    assert_includes response.body, "Your free plan"
    assert_includes response.body, "Move to a current paid plan"

    stub_portal_session
    get :show, params: { group_id: @group.id, self_service: "1" }
    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "sends a free trial group hitting manage to the native subscription service" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "none", plan: "trial"))
    stub_portal_session

    get :manage, params: { group_id: @group.id }

    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "a coordinator with one enabled organization goes directly to its portal" do
    get :index

    assert_redirected_to subscription_portal_group_path(@group.id)
  end

  test "starts native checkout for a group without a billing owner" do
    stub_portal_session

    get :show, params: { group_id: @group.id }

    assert_redirected_to "https://subscriptions.example/session/grant"
    assert_requested(:post, "https://subscriptions.example/api/v1/sessions") do |request|
      JSON.parse(request.body).dig("session", "billing_owner") == "none"
    end
  end

  test "hands a natively billed group to the service with its owner" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions",
      chargify_subscription_id: 123))
    stub_portal_session

    get :show, params: { group_id: @group.id }

    assert_redirected_to "https://subscriptions.example/session/grant"
    assert_requested(:post, "https://subscriptions.example/api/v1/sessions") do |request|
      JSON.parse(request.body).dig("session", "billing_owner") == "native"
    end
  end

  test "keeps a Chargify-billed group on its existing upgrade flow" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "manual",
      chargify_subscription_id: 123))

    get :show, params: { group_id: @group.id }

    assert_redirected_to "/upgrade/#{@group.id}"
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  test "manages a cut-over subscription natively" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions",
      chargify_subscription_id: 123))
    stub_portal_session

    get :manage, params: { group_id: @group.id }

    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "registers again and retries once when the service rejects the session" do
    ENV.delete("LOOMIO_SUBSCRIPTIONS_API_TOKEN")
    stub_request(:post, "https://subscriptions.example/api/v1/sessions").to_return(
      { status: 401, body: "{}" },
      { status: 201, body: JSON.generate(url: "https://subscriptions.example/session/grant") }
    )
    registration = stub_request(:post, "https://subscriptions.example/api/v1/loomio_host_registrations")
      .to_return(status: 200, body: JSON.generate(status: "active"))

    with_memory_cache do
      get :show, params: { group_id: @group.id }
    end

    assert_redirected_to "https://subscriptions.example/session/grant"
    assert_requested registration, times: 2
    assert_requested :post, "https://subscriptions.example/api/v1/sessions", times: 2
  end

  test "reports the service as unavailable when the retried session is still rejected" do
    ENV.delete("LOOMIO_SUBSCRIPTIONS_API_TOKEN")
    stub_request(:post, "https://subscriptions.example/api/v1/sessions").to_return(status: 401, body: "{}")
    stub_request(:post, "https://subscriptions.example/api/v1/loomio_host_registrations")
      .to_return(status: 200, body: JSON.generate(status: "active"))

    with_memory_cache do
      get :show, params: { group_id: @group.id }
    end

    assert_response :bad_gateway
    assert_requested :post, "https://subscriptions.example/api/v1/sessions", times: 2
  end
  test "lists subscription links when the coordinator administers several organizations" do
    @group.update!(subscription: Subscription.create!(
      owner: @user,
      plan: "maxio-product-5972894",
      info: { "billing_service_product_name" => "Loomio Community (monthly)" },
      expires_at: 1.month.from_now
    ))
    other_group = Group.new(name: "Other Cooperative", group_privacy: "secret")
    other_group.creator = @user
    other_group.save!
    other_group.add_admin!(@user)

    get :index

    assert_response :success
    assert_select "a[href='#{subscription_portal_group_path(@group.id)}']", @group.full_name
    assert_select "a[href='#{subscription_portal_group_path(other_group.id)}']", other_group.full_name
    assert_includes response.body, "Loomio Community (monthly)"
  end

  test "allows coordinators of expired or past-due groups to reach subscription portal and management" do
    @group.update!(subscription: Subscription.create!(
      owner: @user,
      payment_method: "loomio_subscriptions",
      expires_at: 2.days.ago
    ))
    refute Group.enabled.exists?(@group.id)
    stub_portal_session

    get :index
    assert_redirected_to subscription_portal_group_path(@group.id)

    get :show, params: { group_id: @group.id }
    assert_redirected_to "https://subscriptions.example/session/grant"

    get :manage, params: { group_id: @group.id }
    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "allows the subscription billing owner to access and manage billing even without group admin" do
    suffix = SecureRandom.hex(4)
    billing_owner = User.create!(name: "Treasurer", email: "treasurer-#{suffix}@example.com",
      username: "treasurer-#{suffix}", email_verified: true)
    @group.add_member!(billing_owner)
    @group.update!(subscription: Subscription.create!(
      owner: billing_owner,
      payment_method: "loomio_subscriptions"
    ))
    sign_in billing_owner
    stub_portal_session

    get :index
    assert_redirected_to subscription_portal_group_path(@group.id)

    get :show, params: { group_id: @group.id }
    assert_redirected_to "https://subscriptions.example/session/grant"

    get :manage, params: { group_id: @group.id }
    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "allows any group member to start a new subscription when the group has no billing owner" do
    suffix = SecureRandom.hex(4)
    member = User.create!(name: "Member", email: "buyer-#{suffix}@example.com",
      username: "buyer-#{suffix}", email_verified: true)
    @group.add_member!(member)
    sign_in member
    stub_portal_session

    get :show, params: { group_id: @group.id }
    assert_redirected_to "https://subscriptions.example/session/grant"
  end

  test "shows a friendly admin-or-billing-owner error page to a non-admin member on a paid group" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions"))
    suffix = SecureRandom.hex(4)
    other = User.create!(name: "Member", email: "member-#{suffix}@example.com",
      username: "member-#{suffix}", email_verified: true)
    @group.add_member!(other)
    sign_in other

    get :show, params: { group_id: @group.id }
    assert_response :forbidden
    assert_includes response.body, "Admin or billing owner access required"
    assert_includes response.body, other.email
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  test "does not send a non-coordinator to the subscription service for a paid group" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions"))
    suffix = SecureRandom.hex(4)
    other = User.create!(name: "Member", email: "member-#{suffix}@example.com",
      username: "member-#{suffix}", email_verified: true)
    @group.add_member!(other)
    sign_in other

    get :show, params: { group_id: @group.id, format: :json }

    assert_response :forbidden
  end

  test "does not expose either management flow to a non-coordinator" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions"))
    suffix = SecureRandom.hex(4)
    other = User.create!(name: "Member", email: "member-#{suffix}@example.com",
      username: "member-#{suffix}", email_verified: true)
    @group.add_member!(other)
    sign_in other

    get :manage, params: { group_id: @group.id, format: :json }

    assert_response :forbidden
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  test "returns not found to a user who is not a member of the group" do
    suffix = SecureRandom.hex(4)
    outsider = User.create!(name: "Outsider", email: "outsider-#{suffix}@example.com",
      username: "outsider-#{suffix}", email_verified: true)
    sign_in outsider

    get :show, params: { group_id: @group.id }

    assert_response :not_found
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  test "requires a Loomio session before choosing a management flow" do
    @group.update!(subscription: Subscription.create!(owner: @user, payment_method: "loomio_subscriptions"))
    sign_out

    get :manage, params: { group_id: @group.id }

    assert_redirected_to dashboard_path
    assert_not_requested :post, "https://subscriptions.example/api/v1/sessions"
  end

  private

  def stub_portal_session
    stub_request(:post, "https://subscriptions.example/api/v1/sessions").to_return(
      status: 201,
      body: JSON.generate(url: "https://subscriptions.example/session/grant"),
      headers: { "Content-Type" => "application/json" }
    )
  end

  def with_memory_cache
    cache_previous = Rails.cache
    Rails.cache = ActiveSupport::Cache::MemoryStore.new
    yield
  ensure
    Rails.cache = cache_previous
  end

  def restore_env(name, value)
    value.nil? ? ENV.delete(name) : ENV[name] = value
  end
end
