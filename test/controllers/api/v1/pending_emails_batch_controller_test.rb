require 'test_helper'

class Api::V1::PendingEmailsBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:member_normal)
    @admin.update_column(:legal_accepted_at, Time.current)
    @member.update_column(:legal_accepted_at, Time.current)
    @group = groups(:group)
    hex = SecureRandom.hex(4)
    @other_group = Group.create!(name: "Other #{hex}", handle: "other#{hex}", group_privacy: 'secret')
  end

  def sign_in_as(user)
    user.update!(password: 'TestPassword123!', legal_accepted_at: Time.current)
    post '/api/v1/sessions', params: { user: { email: user.email, password: 'TestPassword123!' } }, as: :json
    assert_response :success
    refute response.parsed_body['incomplete'], "sign_in_as(#{user.email}) returned incomplete"
  end

  test 'batch block blocks multiple pending emails and clears notifications' do
    e1 = create_pending_email(group: @group, headers: { from: 'spam1@example.test', subject: 'Spam 1' })
    e2 = create_pending_email(group: @group, headers: { from: 'spam2@example.test', subject: 'Spam 2' })
    n1 = NotificationService.create!(kind: 'unknown_sender', subject: e1, actor: nil)

    sign_in_as(@admin)
    assert_difference -> { MemberEmailAlias.where(group_id: @group.id, user_id: nil).count }, 2 do
      post '/api/v1/pending_emails/block', params: { pending_email_ids: [e1.id, e2.id] }, as: :json
    end

    assert_response :success
    assert_equal 2, response.parsed_body.dig('meta', 'updated_count')
    assert_equal 2, response.parsed_body.fetch('pending_emails').length
    assert e1.reload.blocked?
    assert e2.reload.blocked?
    refute Notification.exists?(n1.id)
  end

  test 'batch block fails all-or-nothing when any pending email belongs to an unauthorized group' do
    e1 = create_pending_email(group: @group, headers: { from: 'spam1@example.test', subject: 'Spam 1' })
    e2 = create_pending_email(group: @other_group, headers: { from: 'spam2@example.test', subject: 'Spam 2' })

    sign_in_as(@admin)
    assert_no_difference 'MemberEmailAlias.count' do
      post '/api/v1/pending_emails/block', params: { pending_email_ids: [e1.id, e2.id] }, as: :json
    end

    assert_response :forbidden
    refute e1.reload.blocked?
    refute e2.reload.blocked?
  end

  test 'batch block rejects non-admins and handles empty selection cleanly' do
    e1 = create_pending_email(group: @group, headers: { from: 'spam1@example.test', subject: 'Spam 1' })

    sign_in_as(@member)
    post '/api/v1/pending_emails/block', params: { pending_email_ids: [e1.id] }, as: :json
    assert_response :forbidden

    sign_in_as(@admin)
    post '/api/v1/pending_emails/block', params: { pending_email_ids: [] }, as: :json
    assert_response :success
    assert_equal 0, response.parsed_body.dig('meta', 'updated_count')
  end

  test 'batch destroy_alias deletes multiple aliases and enforces all-or-nothing auth' do
    a1 = MemberEmailAlias.create!(email: 'a1@example.test', group_id: @group.id, user_id: @admin.id, author_id: @admin.id)
    a2 = MemberEmailAlias.create!(email: 'a2@example.test', group_id: @group.id, user_id: nil, author_id: @admin.id)
    other = MemberEmailAlias.create!(email: 'other@example.test', group_id: @other_group.id, user_id: nil, author_id: @admin.id)

    sign_in_as(@admin)
    assert_no_difference 'MemberEmailAlias.count' do
      delete '/api/v1/pending_emails/destroy_alias', params: { alias_ids: [a1.id, other.id] }, as: :json
    end
    assert_response :forbidden

    assert_difference 'MemberEmailAlias.count', -2 do
      delete '/api/v1/pending_emails/destroy_alias', params: { alias_ids: [a1.id, a2.id] }, as: :json
    end
    assert_response :success
    assert_equal 2, response.parsed_body.dig('meta', 'updated_count')
    refute MemberEmailAlias.exists?(a1.id)
    refute MemberEmailAlias.exists?(a2.id)
  end
end
