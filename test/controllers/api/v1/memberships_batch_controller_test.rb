require 'test_helper'

class Api::V1::MembershipsBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:member)
    @user = users(:user)
    @group = groups(:group)
    @group.add_member!(@member) unless @group.members_include?(@member)
    @group.add_member!(@user) unless @group.members_include?(@user)
    @member_membership = @group.membership_for(@member)
    @user_membership = @group.membership_for(@user)
    @admin_membership = @group.membership_for(@admin)
    sign_in_as(@admin)
  end

  test 'batch resend sends reminders for pending invitations via select_all and rejects accepted members' do
    pending_one = create_pending_membership('pending-one@example.com')
    pending_two = create_pending_membership('pending-two@example.com')
    pending_three = create_pending_membership('pending-three@example.com')

    assert_difference -> { Notification.where(kind: 'membership_resent').count }, 2 do
      post '/api/v1/memberships/resend', params: {
        select_all: true,
        filter_params: { group_id: @group.id, filter: 'pending' },
        excluded_membership_ids: [pending_three.id]
      }, as: :json
    end
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')

    # All-or-nothing: including an accepted membership fails with 403
    assert_no_difference -> { Notification.where(kind: 'membership_resent').count } do
      post '/api/v1/memberships/resend', params: {
        membership_ids: [pending_one.id, @member_membership.id]
      }, as: :json
    end
    assert_response :forbidden
  end

  test 'batch set_role updates roles with reciprocal undo and enforces sole-admin guard' do
    @member_membership.update!(admin: false, moderator: false)
    @user_membership.update!(admin: false, moderator: true)

    patch '/api/v1/memberships/set_role', params: {
      membership_ids: [@member_membership.id, @user_membership.id],
      role: 'admin'
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert @member_membership.reload.admin?
    assert @user_membership.reload.admin?

    undo = body.dig('meta', 'undo')
    assert_equal 'memberships/set_role', undo['endpoint']
    assert_equal({ @member_membership.id.to_s => 'member', @user_membership.id.to_s => 'moderator' }, undo.dig('params', 'roles'))

    # Execute undo: restores each member's distinct prior role without sending promotion emails
    assert_no_difference -> { Notification.where(kind: %w[new_coordinator new_moderator]).count } do
      patch "/api/v1/#{undo['endpoint']}", params: undo['params'], as: :json
    end
    assert_response :success
    assert_equal 'member', @member_membership.reload.role
    assert_equal 'moderator', @user_membership.reload.role

    # Sole-admin guard: demoting the only admin in the group returns 422
    @group.admin_memberships.where.not(id: @admin_membership.id).update_all(admin: false)
    patch '/api/v1/memberships/set_role', params: {
      membership_ids: [@admin_membership.id],
      role: 'member'
    }, as: :json
    assert_response :unprocessable_entity
    assert @admin_membership.reload.admin?
  end

  test 'batch set_delegate toggles delegate flag and supports reciprocal undo' do
    @member_membership.update!(delegate: false)
    @user_membership.update!(delegate: true)

    patch '/api/v1/memberships/set_delegate', params: {
      membership_ids: [@member_membership.id, @user_membership.id],
      delegate: true
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert @member_membership.reload.delegate?
    assert @user_membership.reload.delegate?

    undo = body.dig('meta', 'undo')
    assert_equal 'memberships/set_delegate', undo['endpoint']
    assert_equal({ @member_membership.id.to_s => false, @user_membership.id.to_s => true }, undo.dig('params', 'delegates'))

    patch "/api/v1/#{undo['endpoint']}", params: undo['params'], as: :json
    assert_response :success
    refute @member_membership.reload.delegate?
    assert @user_membership.reload.delegate?
  end

  test 'batch set_title updates titles across members with reciprocal undo and enforces authorization' do
    @member_membership.update!(title: 'Old Member Title')
    @user_membership.update!(title: '')

    patch '/api/v1/memberships/set_title', params: {
      membership_ids: [@member_membership.id, @user_membership.id],
      title: 'Board Member'
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert_equal 'Board Member', @member_membership.reload.title
    assert_equal 'Board Member', @user_membership.reload.title

    undo = body.dig('meta', 'undo')
    assert_equal 'memberships/set_title', undo['endpoint']
    assert_equal({ @member_membership.id.to_s => 'Old Member Title', @user_membership.id.to_s => '' }, undo.dig('params', 'titles'))

    patch "/api/v1/#{undo['endpoint']}", params: undo['params'], as: :json
    assert_response :success
    assert_equal 'Old Member Title', @member_membership.reload.title
    assert_equal '', @user_membership.reload.title

    # Regular member cannot set title on another member
    sign_in_as(@member)
    patch '/api/v1/memberships/set_title', params: {
      membership_ids: [@member_membership.id, @user_membership.id],
      title: 'Hacked'
    }, as: :json
    assert_response :forbidden
    assert_equal 'Old Member Title', @member_membership.reload.title
  end

  test 'batch revoke removes members and blocks removing the sole admin while members remain' do
    @group.admin_memberships.where.not(id: @admin_membership.id).update_all(admin: false)

    # Sole-admin guard
    delete '/api/v1/memberships/revoke', params: {
      membership_ids: [@admin_membership.id]
    }, as: :json
    assert_response :unprocessable_entity
    assert_nil @admin_membership.reload.revoked_at

    # Removing two regular members succeeds
    delete '/api/v1/memberships/revoke', params: {
      membership_ids: [@member_membership.id, @user_membership.id]
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert_not_nil @member_membership.reload.revoked_at
    assert_not_nil @user_membership.reload.revoked_at
  end

  test 'batch revoke enforces all-or-nothing authorization for non-admins' do
    sign_in_as(@member)
    delete '/api/v1/memberships/revoke', params: {
      membership_ids: [@member_membership.id, @user_membership.id]
    }, as: :json
    assert_response :forbidden
    assert_nil @member_membership.reload.revoked_at
    assert_nil @user_membership.reload.revoked_at
  end

  test 'batch add_to_subgroup adds accepted parent members, skips existing members, and rejects pending invites' do
    subgroup = groups(:subgroup)
    subgroup.add_admin!(@admin) unless subgroup.admins_include?(@admin)
    subgroup.memberships.where(user_id: @member.id).update_all(revoked_at: Time.current)
    subgroup.add_member!(@user) unless subgroup.members_include?(@user)

    post '/api/v1/memberships/add_to_subgroup', params: {
      membership_ids: [@member_membership.id, @user_membership.id],
      subgroup_id: subgroup.id
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 1, body.dig('meta', 'added_count')
    assert_equal 1, body.dig('meta', 'already_member_count')
    assert subgroup.members_include?(@member)

    # Pending invitations cannot be added to a subgroup
    pending_invite = create_pending_membership('pending-sub@example.com')
    post '/api/v1/memberships/add_to_subgroup', params: {
      membership_ids: [pending_invite.id],
      subgroup_id: subgroup.id
    }, as: :json
    assert_response :unprocessable_entity
  end

  private

  def create_pending_membership(email)
    invited_user = User.create!(name: email, email: email)
    Membership.create!(group: @group, user: invited_user, inviter: @admin, accepted_at: nil)
  end

  def sign_in_as(user)
    user.update!(password: 'TestPassword123!')
    post '/api/v1/sessions', params: { user: { email: user.email, password: 'TestPassword123!' } }, as: :json
    assert_response :success
  end
end
