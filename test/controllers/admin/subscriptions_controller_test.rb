require "test_helper"

if defined?(LoomioSubs)
class Admin::SubscriptionsControllerTest < ActionController::TestCase
  setup do
    @admin = users(:admin)
    @subscription = Subscription.create!(
      owner: @admin,
      plan: "trial",
      state: "active",
      payment_method: "manual",
      chargify_subscription_id: 12345
    )
  end

  test "index redirects unauthenticated and non-admin users" do
    get :index
    assert_redirected_to dashboard_path

    sign_in users(:user)
    get :index
    assert_redirected_to dashboard_path
  end

  test "admin can filter subscriptions from the top of the index" do
    Subscription.create!(owner: users(:user), plan: "free", state: "canceled")
    sign_in @admin

    get :index, params: { chargify_id: @subscription.chargify_subscription_id, page: 1, commit: "Search" }

    assert_response :success
    assert_includes response.body, "12345"
    refute_includes response.body, "canceled"
    assert_operator response.body.index("Subscription ID"), :<, response.body.index("admin-table")
  end

  test "admin can show edit and update a subscription" do
    sign_in @admin
    @subscription.update!(expires_at: Time.zone.parse("2026-10-06T23:58:49Z"))

    get :show, params: { id: @subscription.id }
    assert_response :success
    assert_includes response.body, "Refresh from Chargify"
    assert_includes response.body, 'data-confirm="Refresh this subscription from Chargify?"'

    get :edit, params: { id: @subscription.id }
    assert_response :success
    document = Nokogiri::HTML(response.body)
    assert_equal SubscriptionService::PLANS.keys.map(&:to_s), select_values(document, "subscription_plan")
    assert_equal Subscription::PAYMENT_METHODS, select_values(document, "subscription_payment_method")
    assert_equal Subscription::STATES, select_values(document, "subscription_state")
    expires_at_field = document.at_css("#subscription_expires_at")
    assert_equal "text", expires_at_field["type"]
    assert_equal @subscription.expires_at, Time.iso8601(expires_at_field["value"])
    assert_includes response.body, "Save and refresh from Chargify"

    expires_at = "2026-10-07T00:59:00Z"
    put :update, params: { id: @subscription.id, subscription: { plan: "community", max_members: 200, expires_at: expires_at } }
    assert_redirected_to admin_subscription_path(@subscription)
    assert_equal "community", @subscription.reload.plan
    assert_equal 200, @subscription.max_members
    assert_equal Time.zone.parse(expires_at), @subscription.expires_at
  end

  test "Chargify subscription ID links to its admin page" do
    sign_in @admin
    previous_app_name = ENV["CHARGIFY_APP_NAME"]
    ENV["CHARGIFY_APP_NAME"] = "test-app"

    get :show, params: { id: @subscription.id }

    document = Nokogiri::HTML(response.body)
    link = document.at_css(".admin-definition-list a[href='https://test-app.chargify.com/subscriptions/12345']")
    assert_equal "12345", link&.text
    assert_equal "_blank", link["target"]
    assert_equal "noopener noreferrer", link["rel"]
  ensure
    ENV["CHARGIFY_APP_NAME"] = previous_app_name
  end

  test "native subscription links to Loomio Subscriptions and hides Chargify link" do
    sign_in @admin
    group = groups(:group)
    @subscription.update!(
      plan: "maxio-product-3725481",
      payment_method: "loomio_subscriptions",
      billing_service_subscription_id: "sub_abc123",
      chargify_subscription_id: 20418028,
      info: {
        "billing_service_product_name" => "Gold",
        "billing_service_currency" => "USD",
        "billing_service_recurring_amount_cents" => 1900,
        "billing_service_interval_count" => 1,
        "billing_service_interval_unit" => "month"
      }
    )
    group.update!(subscription: @subscription)

    get :show, params: { id: @subscription.id }
    assert_response :success
    document = Nokogiri::HTML(response.body)
    assert_includes response.body, "Gold (USD 19.00 / month)"
    assert document.at_css("a[href='https://subscriptions.loomio.com/admin/subscriptions/sub_abc123']")
    assert document.at_css("a[href^='https://subscriptions.loomio.com/admin/accounts?q=']")
    refute document.at_css("a[href*='chargify.com']")
    refute_includes response.body, "Refresh from Chargify"

    get :index, params: { chargify_id: "sub_abc123" }
    assert_response :success
    assert_includes response.body, "https://subscriptions.loomio.com/admin/subscriptions/sub_abc123"
  end

  test "admin can update the Chargify ID and refresh in one action" do
    sign_in @admin
    payload = { "subscription" => { "state" => "active" } }
    fetched_id = nil
    updated = nil

    service = Object.new
    service.define_singleton_method(:chargify_get) do |id|
      fetched_id = id
      payload
    end
    service.define_singleton_method(:update) { |subscription:, params:| updated = [ subscription, params ] }

    @controller.stub(:subscription_service, service) do
      put :update, params: {
        id: @subscription.id,
        subscription: { chargify_subscription_id: 67890 },
        refresh_from_chargify: "1"
      }
    end

    assert_equal 67890, @subscription.reload.chargify_subscription_id
    assert_equal 67890, fetched_id
    assert_equal [ @subscription, payload ], updated
    assert_redirected_to admin_subscription_path(@subscription)
    assert_equal "Subscription updated and refreshed from Chargify", flash[:notice]
  end

  test "subscription update rejects unpermitted attributes" do
    sign_in @admin

    assert_raises(ActionController::UnpermittedParameters) do
      put :update, params: { id: @subscription.id, subscription: { lead_status: "not permitted" } }
    end

    refute_equal "not permitted", @subscription.reload.lead_status
  end

  test "editing a natively billed subscription keeps its product code" do
    sign_in @admin
    @subscription.update!(plan: "connected-standard", payment_method: "loomio_subscriptions")

    get :edit, params: { id: @subscription.id }
    document = Nokogiri::HTML(response.body)
    assert document.at_css("#subscription_plan")["disabled"]
    assert_equal [ "connected-standard" ], select_values(document, "subscription_plan")
    refute_includes response.body, "Save and refresh from Chargify"

    put :update, params: { id: @subscription.id, subscription: { plan: "trial", max_members: 50 } }

    assert_redirected_to admin_subscription_path(@subscription)
    assert_equal "connected-standard", @subscription.reload.plan
    assert_equal 50, @subscription.max_members
  end

  test "a natively billed subscription is not refreshed from Chargify" do
    sign_in @admin
    @subscription.update!(plan: "connected-standard", payment_method: "loomio_subscriptions")

    post :refresh, params: { id: @subscription.id }

    assert_redirected_to admin_subscription_path(@subscription)
    assert_equal "connected-standard", @subscription.reload.plan
    assert_not_requested :any, /chargify\.com/
  end

  test "subscription update shows validation errors" do
    sign_in @admin
    original_owner_id = @subscription.owner_id

    put :update, params: { id: @subscription.id, subscription: { owner_id: User.maximum(:id) + 1 } }

    assert_response :unprocessable_entity
    assert_equal original_owner_id, @subscription.reload.owner_id
    assert_includes response.body, "Subscription could not be updated"
    assert_includes response.body, "Owner must exist"
  end

  test "admin can refresh a Chargify subscription" do
    sign_in @admin
    payload = { "subscription" => { "state" => "active" } }
    updated = nil

    service = Object.new
    service.define_singleton_method(:chargify_get) { |_id| payload }
    service.define_singleton_method(:update) { |subscription:, params:| updated = [ subscription, params ] }

    @controller.stub(:subscription_service, service) do
      post :refresh, params: { id: @subscription.id }
    end

    assert_equal [ @subscription, payload ], updated
    assert_redirected_to admin_subscription_path(@subscription)
  end

  test "non-admin cannot update or refresh a subscription" do
    sign_in users(:user)

    put :update, params: { id: @subscription.id, subscription: { plan: "free" } }
    assert_redirected_to dashboard_path
    assert_equal "trial", @subscription.reload.plan

    called = false
    service = Object.new
    service.define_singleton_method(:chargify_get) { |_id| called = true }

    @controller.stub(:subscription_service, service) do
      post :refresh, params: { id: @subscription.id }
    end
    refute called
    assert_redirected_to dashboard_path
  end

  private

  def select_values(document, id)
    document.css("select##{id} option").map { |option| option["value"] }
  end
end
else
class Admin::SubscriptionsControllerTest < ActionDispatch::IntegrationTest
  test "subscription admin routes are unavailable without loomio_subs" do
    assert_raises(ActionController::RoutingError) do
      Rails.application.routes.recognize_path("/admin/subscriptions", method: :get)
    end
  end
end
end
