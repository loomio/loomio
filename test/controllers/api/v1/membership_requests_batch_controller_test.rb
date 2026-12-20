require 'test_helper'

class Api::V1::MembershipRequestsBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:member)
    @group = groups(:group)
    @group.update!(membership_granted_upon: :request, members_can_add_members: false)
    sign_in_as(@admin)
  end

  test 'batch approve approves pending requests via select_all with exclusions' do
    req_one = create_request('applicant-one@example.com')
    req_two = create_request('applicant-two@example.com')
    req_three = create_request('applicant-three@example.com')

    assert_difference -> { Notification.where(kind: 'membership_request_approved').count }, 2 do
      post '/api/v1/membership_requests/approve', params: {
        select_all: true,
        filter_params: { group_id: @group.id },
        excluded_membership_request_ids: [req_three.id]
      }, as: :json
    end
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert req_one.reload.approved_at.present?
    assert req_two.reload.approved_at.present?
    assert_nil req_three.reload.approved_at
    assert @group.members_include?(req_one.requestor)
    assert @group.members_include?(req_two.requestor)
    refute @group.members_include?(req_three.requestor)
  end

  test 'batch decline sends shared decline reason and rejects blank reason' do
    req_one = create_request('decline-one@example.com')
    req_two = create_request('decline-two@example.com')

    post '/api/v1/membership_requests/decline', params: {
      membership_request_ids: [req_one.id, req_two.id],
      decline_reason: '   '
    }, as: :json
    assert_response :unprocessable_entity
    assert_nil req_one.reload.declined_at

    assert_difference -> { Notification.where(kind: 'membership_request_declined').count }, 2 do
      post '/api/v1/membership_requests/decline', params: {
        membership_request_ids: [req_one.id, req_two.id],
        decline_reason: 'Please include your unit number'
      }, as: :json
    end
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert_equal 'Please include your unit number', req_one.reload.decline_reason
    assert_equal 'Please include your unit number', req_two.reload.decline_reason
  end

  test 'batch ignore supports reciprocal unignore undo and refuses to unignore reasoned declines' do
    req_one = create_request('ignore-one@example.com')
    req_two = create_request('ignore-two@example.com')

    assert_no_difference -> { Notification.where(kind: 'membership_request_declined').count } do
      post '/api/v1/membership_requests/ignore', params: {
        membership_request_ids: [req_one.id, req_two.id]
      }, as: :json
    end
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert req_one.reload.declined_at.present?
    assert_nil req_one.decline_reason

    undo = body.dig('meta', 'undo')
    assert_equal 'membership_requests/unignore', undo['endpoint']
    assert_equal [req_one.id, req_two.id].sort, undo.dig('params', 'membership_request_ids')

    post "/api/v1/#{undo['endpoint']}", params: undo['params'], as: :json
    assert_response :success
    assert_nil req_one.reload.declined_at
    assert_nil req_one.responder_id
    assert_nil req_two.reload.declined_at

    # Reasoned decline cannot be unignored
    MembershipRequestService.decline(membership_request: req_one, actor: @admin, decline_reason: 'No thanks')
    post '/api/v1/membership_requests/unignore', params: {
      membership_request_ids: [req_one.id]
    }, as: :json
    assert_response :unprocessable_entity
    assert req_one.reload.declined_at.present?
  end

  test 'batch actions enforce all-or-nothing authorization' do
    req_one = create_request('auth-one@example.com')
    other_group = Group.create!(name: 'Other Group', membership_granted_upon: :request)
    other_req = create_request('auth-other@example.com', group: other_group)

    post '/api/v1/membership_requests/approve', params: {
      membership_request_ids: [req_one.id, other_req.id]
    }, as: :json
    assert_response :forbidden
    assert_nil req_one.reload.approved_at
    assert_nil other_req.reload.approved_at

    sign_in_as(@member)
    post '/api/v1/membership_requests/ignore', params: {
      membership_request_ids: [req_one.id]
    }, as: :json
    assert_response :forbidden
    assert_nil req_one.reload.declined_at
  end

  private

  def sign_in_as(user)
    user.update!(password: 'TestPassword123!', legal_accepted_at: Time.current)
    post '/api/v1/sessions', params: { user: { email: user.email, password: 'TestPassword123!' } }, as: :json
    assert_response :success
    refute response.parsed_body['incomplete']
  end

  def create_request(email, group: @group)
    applicant = User.create!(
      name: email.split('@').first.titleize,
      email: email,
      username: "u#{SecureRandom.hex(4)}",
      email_verified: true
    )
    MembershipRequest.create!(
      group: group,
      requestor: applicant,
      name: applicant.name,
      email: applicant.email,
      introduction: 'Looking forward to joining'
    )
  end
end
