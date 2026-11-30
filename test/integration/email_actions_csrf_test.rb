require 'test_helper'

class EmailActionsCsrfTest < ActionDispatch::IntegrationTest
  setup do
    @forgery_before = ActionController::Base.allow_forgery_protection
    ActionController::Base.allow_forgery_protection = true

    hex = SecureRandom.hex(4)
    @user = User.create!(name: "csrfuser#{hex}", email: "csrfuser#{hex}@example.com", username: "csrfuser#{hex}", email_verified: true, email_catch_up_day: 7)
    @author = User.create!(name: "csrfauthor#{hex}", email: "csrfauthor#{hex}@example.com", username: "csrfauthor#{hex}", email_verified: true)
    @group = Group.create!(name: "csrfgroup#{hex}", group_privacy: 'secret', creator: @author)
    @group.add_member!(@user)
    @group.add_member!(@author)
    @discussion = DiscussionService.create(params: { title: "CSRF Discussion #{hex}", group_id: @group.id }, actor: @author)
  end

  teardown do
    ActionController::Base.allow_forgery_protection = @forgery_before
  end

  test "submitting the catch-up form with its rendered authenticity token succeeds" do
    get email_actions_catch_up_path(unsubscribe_token: @user.unsubscribe_token)
    assert_response :success
    assert_equal 'same-origin', response.headers['Referrer-Policy']

    token = Nokogiri::HTML(response.body).at_css("form.email-action-form input[name='authenticity_token']")&.[]('value')
    assert token.present?, "Expected authenticity_token input in catch-up form"

    post email_actions_set_catch_up_path,
      params: {
        _method: 'put',
        authenticity_token: token,
        unsubscribe_token: @user.unsubscribe_token,
        email_catch_up_day: 'never'
      },
      headers: { 'Origin' => 'http://www.example.com' }

    assert_redirected_to email_actions_catch_up_path(unsubscribe_token: @user.unsubscribe_token)
    assert_nil @user.reload.email_catch_up_day
  end

  test "submitting the catch-up form without an authenticity token is rejected" do
    post email_actions_set_catch_up_path,
      params: {
        _method: 'put',
        unsubscribe_token: @user.unsubscribe_token,
        email_catch_up_day: 'never'
      },
      headers: { 'Origin' => 'http://www.example.com' }

    assert_response :unprocessable_entity
    assert_equal 7, @user.reload.email_catch_up_day
  end

  test "submitting the thread unsubscribe form with its rendered authenticity token succeeds" do
    get email_actions_unsubscribe_path(topic_id: @discussion.topic.id, unsubscribe_token: @user.unsubscribe_token)
    assert_response :success
    assert_equal 'same-origin', response.headers['Referrer-Policy']

    token = Nokogiri::HTML(response.body).at_css("form.notification-settings-form input[name='authenticity_token']")&.[]('value')
    assert token.present?, "Expected authenticity_token input in unsubscribe form"

    post email_actions_set_discussion_volume_path,
      params: {
        _method: 'put',
        authenticity_token: token,
        topic_id: @discussion.topic.id,
        unsubscribe_token: @user.unsubscribe_token,
        volume_email: 'quiet'
      },
      headers: { 'Origin' => 'http://www.example.com' }

    assert_redirected_to email_actions_unsubscribe_path(topic_id: @discussion.topic.id, unsubscribe_token: @user.unsubscribe_token)
    assert_equal 'quiet', TopicReader.find_by!(topic_id: @discussion.topic.id, user_id: @user.id).volume_email
  end
end
