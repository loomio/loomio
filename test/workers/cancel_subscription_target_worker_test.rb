require "test_helper"

class CancelSubscriptionTargetWorkerTest < ActiveJob::TestCase
  setup do
    @url_previous = ENV["LOOMIO_SUBSCRIPTIONS_URL"]
    @token_previous = ENV["LOOMIO_SUBSCRIPTIONS_API_TOKEN"]
    ENV["LOOMIO_SUBSCRIPTIONS_URL"] = "https://subscriptions.example"
    ENV["LOOMIO_SUBSCRIPTIONS_API_TOKEN"] = "client.token"

    @user = User.create!(name: "Coordinator", email: "coordinator-#{SecureRandom.hex(4)}@example.com",
      email_verified: true)
    @group = Group.new(name: "Example Cooperative", group_privacy: "secret")
    @group.creator = @user
    @group.save!
    @group.add_admin!(@user)
  end

  teardown do
    restore_env("LOOMIO_SUBSCRIPTIONS_URL", @url_previous)
    restore_env("LOOMIO_SUBSCRIPTIONS_API_TOKEN", @token_previous)
  end

  test "discarding a natively billed group asks the service to cancel it" do
    @group.update!(subscription: Subscription.create!(payment_method: "loomio_subscriptions"))

    assert_enqueued_with(job: CancelSubscriptionTargetWorker, args: [ @group.key ]) do
      GroupService.discard(group: @group, actor: @user)
    end
  end

  test "discarding a Chargify-billed or unbilled group leaves the service alone" do
    other = Group.new(name: "Other Cooperative", group_privacy: "secret")
    other.creator = @user
    other.save!
    other.add_admin!(@user)
    other.update!(subscription: Subscription.create!(payment_method: "chargify", chargify_subscription_id: 123))
    # With the loomio_subs engine loaded, Chargify is asked to cancel its own subscription.
    chargify_app_previous = ENV["CHARGIFY_APP_NAME"]
    chargify_key_previous = ENV["CHARGIFY_API_KEY"]
    ENV["CHARGIFY_APP_NAME"] = "test-app"
    ENV["CHARGIFY_API_KEY"] = "test-key"
    stub_request(:delete, "https://test-app.chargify.com/subscriptions/123.json").to_return(status: 200, body: "{}")

    assert_no_enqueued_jobs(only: CancelSubscriptionTargetWorker) do
      GroupService.discard(group: @group, actor: @user)
      GroupService.discard(group: other, actor: @user)
    end
  ensure
    restore_env("CHARGIFY_APP_NAME", chargify_app_previous)
    restore_env("CHARGIFY_API_KEY", chargify_key_previous)
  end

  test "posts the target cancellation" do
    request = stub_request(:post, "https://subscriptions.example/api/v1/target_cancellations")
      .to_return(status: 200, body: JSON.generate(status: "none"))

    CancelSubscriptionTargetWorker.perform_now(@group.key)

    assert_requested request
  end

  test "retries a failed cancellation" do
    stub_request(:post, "https://subscriptions.example/api/v1/target_cancellations").to_return(status: 503, body: "{}")

    assert_enqueued_with(job: CancelSubscriptionTargetWorker, args: [ @group.key ]) do
      CancelSubscriptionTargetWorker.perform_now(@group.key)
    end
  end

  private

  def restore_env(name, value)
    value.nil? ? ENV.delete(name) : ENV[name] = value
  end
end
