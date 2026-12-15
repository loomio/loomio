require 'test_helper'

class Api::V1::DemosControllerTest < ActionController::TestCase
  setup do
    @loomio_demo_groups = ENV["LOOMIO_DEMO_GROUPS"]
    @loomio_public_demo_groups = ENV["LOOMIO_PUBLIC_DEMO_GROUPS"]
    ENV["LOOMIO_DEMO_GROUPS"] = "1"
    ENV.delete("LOOMIO_PUBLIC_DEMO_GROUPS")
  end

  teardown do
    ENV["LOOMIO_DEMO_GROUPS"] = @loomio_demo_groups
    ENV["LOOMIO_PUBLIC_DEMO_GROUPS"] = @loomio_public_demo_groups
  end

  test "clone is rate limited per user" do
    sign_in users(:user)

    ThrottleService.stub(:can?, false) do
      DemoService.stub(:take_demo, ->(*) { flunk('rate-limited requests must not clone a demo') }) do
        post :clone
      end
    end

    assert_response :too_many_requests
  end

  test "clone requires a signed-in user" do
    DemoService.stub(:take_demo, ->(*) { flunk("signed-out requests must not claim a demo") }) do
      post :clone
    end

    assert_response :unauthorized
  end

  test "clone provisions and returns a demo group" do
    user = users(:user)
    group = groups(:group)
    sign_in user

    assert_enqueued_with(job: RefillDemoQueueWorker, args: [ DemoService::DEFAULT_TEMPLATE_KEY ]) do
      DemoService.stub(:take_demo, ->(actor, template_key:) { assert_equal user, actor; assert_equal DemoService::DEFAULT_TEMPLATE_KEY, template_key; group }) do
        post :clone
      end
    end

    assert_response :success
    assert_equal group.id, response.parsed_body.fetch("groups").first.fetch("id")
  end

  test "clone is unavailable when LOOMIO_DEMO_GROUPS is not set" do
    ENV.delete("LOOMIO_DEMO_GROUPS")
    sign_in users(:user)

    DemoService.stub(:take_demo, ->(*) { flunk("disabled demos must not provision a group") }) do
      post :clone
    end

    assert_response :not_found
  end

  test "demo groups and public demo groups are opt-in via env vars" do
    assert AppConfig.app_features[:demos]
    refute AppConfig.app_features[:public_demos]

    ENV["LOOMIO_PUBLIC_DEMO_GROUPS"] = "1"
    assert AppConfig.app_features[:public_demos]

    ENV.delete("LOOMIO_DEMO_GROUPS")
    refute AppConfig.app_features[:demos]
  end
end
