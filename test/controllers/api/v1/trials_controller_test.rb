require 'test_helper'

class Api::V1::TrialsControllerTest < ActionController::TestCase
  setup do
    @original_turnstile_secret = ENV['TURNSTILE_SECRET_KEY']
  end

  teardown do
    ENV['TURNSTILE_SECRET_KEY'] = @original_turnstile_secret
  end

  test "turnstile required: rejects trial creation without token" do
    ENV['TURNSTILE_SECRET_KEY'] = 'test-secret'
    assert_no_difference 'User.count' do
      post :create, params: { user_name: "Jim", user_email: "jim-captcha@example.com", group_name: "x", group_category: "boards" }
    end
    assert_response :forbidden
  end

  test "turnstile required: accepts trial creation with valid token" do
    ENV['TURNSTILE_SECRET_KEY'] = 'test-secret'
    WebMock.stub_request(:post, TurnstileService::SITEVERIFY_URL).
      to_return(status: 200, body: { success: true }.to_json, headers: { 'Content-Type' => 'application/json' })
    assert_difference 'User.count', 1 do
      post :create, params: {
        user_name: "Jim", user_email: "jim-cf-ok@example.com",
        group_name: "Jim group", group_category: "boards",
        group_description: "Make decisions",
        group_how_did_you_hear_about_loomio: "test",
        user_email_newsletter: true, user_legal_accepted: true,
        turnstile_token: "cf-ok"
      }
    end
    assert_response :success
  end

  test "turnstile required: rejects when Cloudflare says no" do
    ENV['TURNSTILE_SECRET_KEY'] = 'test-secret'
    WebMock.stub_request(:post, TurnstileService::SITEVERIFY_URL).
      to_return(status: 200, body: { success: false }.to_json, headers: { 'Content-Type' => 'application/json' })
    assert_no_difference 'User.count' do
      post :create, params: {
        user_name: "Jim", user_email: "jim-cf-bad@example.com",
        group_name: "x", group_category: "boards",
        turnstile_token: "cf-bad"
      }
    end
    assert_response :forbidden
  end

  test "turnstile not required: signed in user creates group without token" do
    ENV['TURNSTILE_SECRET_KEY'] = 'test-secret'
    user = User.create!(name: "Signed In", email: "signed-in-trial@example.com", email_verified: true)
    sign_in(user)

    assert_no_difference 'User.count' do
      assert_difference 'Group.count', 1 do
        post :create, params: {
          group_name: "Signed In Group",
          group_description: "Make decisions"
        }
      end
    end
    assert_response :success
    group = user.adminable_groups.find_by!(name: "Signed In Group")
    assert_equal "/#{group.handle}", JSON.parse(response.body)['group_path']
  end

  test "invalid email returns error" do
    post :create, params: {
      user_email: "invalid_email",
      user_name: "normal name"
    }
    assert_response :unprocessable_entity
    assert_includes JSON.parse(response.body)["errors"]["user_email"], "Not a valid email"
  end

  test "creates a trial with the locale sent by the signup page" do
    assert_difference ['User.count', 'Group.count'], 1 do
      post :create, params: {
        locale: 'ru',
        user_name: 'Alex',
        user_email: 'alex-locale@example.com',
        user_email_newsletter: false,
        user_legal_accepted: false,
        group_name: 'Council'
      }
      assert_response :success
    end

    user = User.find_by!(email: 'alex-locale@example.com')
    group = user.adminable_groups.first
    assert_equal 'Council', group.name
    assert_equal "/#{group.handle}", JSON.parse(response.body)['group_path']
  end

  test "creates a trial when newsletter and legal params are omitted" do
    assert_difference ['User.count', 'Group.count'], 1 do
      post :create, params: {
        user_name: 'Sam',
        user_email: 'sam-minimal@example.com',
        group_name: 'Sam Group',
        group_category: 'board'
      }
      assert_response :success
    end

    user = User.find_by!(email: 'sam-minimal@example.com')
    assert_equal false, user.email_newsletter
    assert_nil user.legal_accepted_at
  end

  test "rejects unexpected trial attributes even when a locale is supplied" do
    assert_no_difference ['User.count', 'Group.count'] do
      post :create, params: {
        locale: 'ru',
        user_name: 'Alex',
        user_email: 'alex-unexpected@example.com',
        group_name: 'Council',
        admin: true
      }
    end

    assert_response :bad_request
  end

  test "existing email returns error" do
    User.create!(email: "verified@example.com", email_verified: true)
    post :create, params: {
      user_email: "verified@example.com",
      user_name: "normal name"
    }
    assert_response :unprocessable_entity
    assert_includes JSON.parse(response.body)["errors"]["user_email"], "Email address is already registered"
  end

  test "creates new user and group without a category and sends login email" do
    post :create, params: {
      user_name: "Jimmy",
      user_email: "jimmy@example.com",
      group_name: "Jim group",
      group_description: "Make decisions",
      group_how_did_you_hear_about_loomio: "I work there",
      user_email_newsletter: true,
      user_legal_accepted: true
    }
    assert_response :success
    
    user = User.find_by(email: 'jimmy@example.com')
    assert_equal "Jimmy", user.name
    assert user.email_newsletter
    
    group = user.adminable_groups.first
    assert_equal "/#{group.handle}", JSON.parse(response.body)['group_path']
    assert_equal "Jim group", group.name
    assert_equal "jim-group", group.handle
    assert_includes group.description, "Make decisions"
    assert_nil group.category
    assert_equal "I work there", group.info['how_did_you_hear_about_loomio']
  end
end
