require "test_helper"

class Api::V1::GroupsControllerTest < ActionController::TestCase

  def setup
    @user = users(:user)
    @alien = users(:alien)
    @group = groups(:group)
    @subgroup = groups(:subgroup)
    @another_group = groups(:alien_group)
    @public_group = groups(:public_group)
  end

  # Index tests
  test "index returns groups by xids for authorized user" do
    sign_in @user
    @group.add_member!(@user)
    @subgroup.add_member!(@user)

    get :index, params: { xids: [@group, @subgroup].map(&:id).join('x') }

    assert_response :success
    json = JSON.parse(response.body)
    returned_ids = json['groups'].map { |h| h['id'] }

    assert_includes returned_ids, @group.id
    assert_includes returned_ids, @subgroup.id
  end

  test "index filters groups based on user permissions" do
    sign_in @alien

    get :index, params: { xids: [@group, @another_group, @public_group].map(&:id).join('x') }

    assert_response :success
    json = JSON.parse(response.body)
    returned_ids = json['groups'].map { |h| h['id'] }

    assert_includes returned_ids, @public_group.id
  end

  # Show tests - signed in member
  test "show returns group json for member" do
    sign_in @user
    @group.add_member!(@user)

    get :show, params: { id: @group.id }, format: :json

    assert_response :success
    json = JSON.parse(response.body)

    assert json['groups'].present?
    group_data = json['groups'][0]
    assert_equal @group.id, group_data['id']
    assert_equal @group.name, group_data['name']
  end

  test "show returns parent group information for subgroup" do
    sign_in @user
    @subgroup.add_member!(@user)

    get :show, params: { id: @subgroup.id }, format: :json

    assert_response :success
    json = JSON.parse(response.body)

    group_ids = json['groups'].map { |g| g['id'] }
    parent_ids = json['parent_groups'] ? json['parent_groups'].map { |g| g['id'] } : []
    all_ids = group_ids.concat(parent_ids)

    assert_includes all_ids, @subgroup.id
  end

  test "show returns the complete subscription field set of a public group when logged out" do
    get :show, params: { id: @public_group.id }, format: :json

    assert_response :success
    json = JSON.parse(response.body)
    group_data = json['groups'].find { |group| group['id'] == @public_group.id }

    assert_not_nil group_data
    assert_equal %w[allow_email_invitations allow_guests expires_at max_members max_subgroups max_threads members_count plan state trial_extended_at], group_data['subscription'].keys.sort
  end

  test "show returns the complete subscription field set of a public group to a logged in nonmember" do
    sign_in @alien

    get :show, params: { id: @public_group.id }, format: :json

    assert_response :success
    group_data = JSON.parse(response.body)['groups'].find { |group| group['id'] == @public_group.id }
    assert_equal %w[allow_email_invitations allow_guests expires_at max_members max_subgroups max_threads members_count plan state trial_extended_at], group_data['subscription'].keys.sort
  end

  test "reset_token rotates the shareable link token on a trial group" do
    @group.update!(subscription: Subscription.create!(plan: 'trial', state: 'active'))
    old_token = @group.token
    sign_in users(:admin)

    post :reset_token, params: { id: @group.id }, format: :json

    assert_response :success
    new_token = @group.reload.token
    assert_not_equal old_token, new_token
    group_data = JSON.parse(response.body)['groups'].find { |group| group['id'] == @group.id }
    assert_equal new_token, group_data['token']
  end

  test "show returns subscription details to an organization member" do
    @public_group.add_member!(@user)
    sign_in @user

    get :show, params: { id: @public_group.id }, format: :json

    assert_response :success
    group_data = JSON.parse(response.body)['groups'].find { |group| group['id'] == @public_group.id }
    assert group_data['subscription'].present?
  end

  test "show returns a disabled group and its subscription warning state to a member" do
    @public_group.add_member!(@user)
    @public_group.update!(subscription: Subscription.create!(plan: "free", state: "on_hold"))
    sign_in @user

    get :show, params: { id: @public_group.id }, format: :json

    assert_response :success
    group_data = JSON.parse(response.body)['groups'].find { |group| group['id'] == @public_group.id }
    assert_equal "on_hold", group_data.dig('subscription', 'state')
    assert_not group_data.key?('enabled')
  end

  test "show returns parent subscription details to a subgroup member" do
    subscription = Subscription.create!(owner: @user, plan: 'trial', max_members: 321)
    @group.update!(subscription: subscription)
    @subgroup.add_member!(@user)
    sign_in @user

    get :show, params: { id: @subgroup.id }, format: :json

    assert_response :success
    group_data = JSON.parse(response.body)['groups'].find { |group| group['id'] == @subgroup.id }
    assert_equal 321, group_data.dig('subscription', 'max_members')
  end

  test "show returns 403 for private group when logged out" do
    private_group = Group.create!(
      name: 'Private Group',
      handle: 'privategroup',
      is_visible_to_public: false,
      group_privacy: 'secret'
    )

    get :show, params: { id: private_group.id }, format: :json

    assert_response 403
  end

  # Create tests
  test "create creates a group" do
    sign_in @user

    assert_difference 'Group.count', 1 do
      post :create, params: {
        group: {
          name: "New Group",
          handle: "newgroup",
          description: "A new group"
        }
      }
    end

    assert_response :success
    json = JSON.parse(response.body)
    group_data = json['groups'][0]
    assert_equal "New Group", group_data['name']
    assert_equal "newgroup", group_data['handle']
  end

  test "create requires a signed-in user" do
    assert_no_difference "Group.count" do
      post :create, params: { group: { name: "New Group", handle: "newgroup-#{SecureRandom.hex(4)}" } }
    end

    assert_response 401
  end

  test "create does not accept a client-supplied subscription" do
    sign_in @user
    paid_subscription = subscriptions(:cleanup_active_paid)

    assert_no_difference "Group.count" do
      post :create, params: {
        group: {
          name: "New Group",
          handle: "newgroup-#{SecureRandom.hex(4)}",
          subscription_id: paid_subscription.id
        }
      }
    end

    assert_response :bad_request
  end

  test "create creates a group and adds creator as admin" do
    sign_in @user

    post :create, params: {
      group: {
        name: "Admin Test Group",
        handle: "admintestgroup",
        description: "Testing admin creation"
      }
    }

    assert_response :success
    json = JSON.parse(response.body)
    group_data = json['groups'][0]

    # Verify creator is in memberships and is an admin
    assert_equal 1, json['memberships'].length
    assert_equal true, json['memberships'][0]['admin']
  end

  # Update tests
  test "API cannot create a public subgroup under a secret parent" do
    sign_in users(:admin)

    %w[open closed].each do |privacy|
      assert_no_difference 'Group.count' do
        post :create, params: {group: {
          name: 'Public child of a secret parent', parent_id: @group.id,
          group_privacy: privacy
        }}
      end
      assert_response :unprocessable_entity
    end
  end

  test "API cannot make a subgroup public under a secret parent through presets or flags" do
    subgroup = groups(:parent_join_subgroup)
    sign_in users(:subgroup_user)

    [{group_privacy: 'open'}, {group_privacy: 'closed'}, {is_visible_to_public: true, discussion_privacy_options: 'private_only'}].each do |settings|
      put :update, params: {id: subgroup.id, group: settings}
      assert_response :unprocessable_entity
      assert_equal 'parent_members', subgroup.reload.group_privacy
      assert_not subgroup.is_visible_to_public?
    end
  end

  test "subgroup admin can select parent visible privacy under a public parent" do
    subgroup = groups(:parent_join_subgroup)
    subgroup.parent.update!(group_privacy: 'closed')
    subgroup.update!(group_privacy: 'closed', membership_granted_upon: 'approval')
    sign_in users(:subgroup_user)

    put :update, params: {id: subgroup.id, group: {group_privacy: 'parent_members', membership_granted_upon: 'request'}}

    assert_response :success
    data = JSON.parse(response.body)['groups'].find { |record| record['id'] == subgroup.id }
    assert_equal 'parent_members', data['group_privacy']
    assert_equal false, data['is_visible_to_public']
    assert_equal true, data['is_visible_to_parent_members']
    assert_equal 'request', subgroup.reload.membership_granted_upon
    assert_not users(:alien).can?(:show, subgroup)
  end

  test "ordinary parent member cannot change subgroup visibility or joining policy" do
    subgroup = groups(:parent_join_subgroup)
    sign_in users(:member_normal)

    put :update, params: {id: subgroup.id, group: {group_privacy: 'closed', membership_granted_upon: 'approval'}}

    assert_response :forbidden
    assert_equal 'parent_members', subgroup.reload.group_privacy
    assert_equal 'request', subgroup.membership_granted_upon
  end

  test "parent visible subgroup metadata is denied to signed out users and outsiders" do
    subgroup = groups(:parent_join_subgroup)
    subgroup.parent.update!(group_privacy: 'closed')
    get :show, params: {id: subgroup.id}, format: :json
    assert_response :forbidden

    sign_in users(:alien)
    get :show, params: {id: subgroup.id}, format: :json
    assert_response :forbidden

    sign_in users(:member_normal)
    get :show, params: {id: subgroup.id}, format: :json
    assert_response :success
    data = JSON.parse(response.body)['groups'].find { |record| record['id'] == subgroup.id }
    assert_equal 'parent_members', data['group_privacy']
  end

  test "update changes group attributes" do
    sign_in @user
    @group.add_admin!(@user)

    put :update, params: {
      id: @group.id,
      group: {
        name: "Updated Group Name"
      }
    }

    assert_response :success
    @group.reload
    assert_equal "Updated Group Name", @group.name
  end

  test "update without admin privilege returns 403" do
    sign_in @alien
    @group.add_member!(@alien)

    put :update, params: {
      id: @group.id,
      group: {
        name: "New Name"
      }
    }

    assert_response 403
  end

  test "update group privacy settings" do
    sign_in @user
    @group.add_admin!(@user)

    put :update, params: {
      id: @group.id,
      group: {
        group_privacy: "open",
        is_visible_to_public: true
      }
    }

    assert_response :success
    @group.reload
    assert_equal "open", @group.group_privacy
  end

  test "admin can enable nonmember discussion creation" do
    sign_in @user
    @group.add_admin!(@user)

    put :update, params: {
      id: @group.id,
      group: { non_members_can_start_discussions: true }
    }

    assert_response :success
    assert @group.reload.non_members_can_start_discussions?
    assert_equal true, JSON.parse(response.body).dig('groups', 0, 'non_members_can_start_discussions')
  end

  test "discarded groups cannot be exported" do
    @group.add_admin!(@user)
    @group.discard!
    sign_in @user

    assert_no_enqueued_jobs(only: GroupExportWorker) do
      post :export, params: { id: @group.id }
    end
    assert_response :forbidden

    assert_no_enqueued_jobs(only: GroupExportCsvWorker) do
      post :export_csv, params: { id: @group.id }
      post :export_members_csv, params: { id: @group.id }
      post :export_polls_csv, params: { id: @group.id }
    end
    assert_response :forbidden

    assert_no_enqueued_jobs(only: GroupExportXlsxWorker) do
      post :export_xlsx, params: { id: @group.id }
    end
    assert_response :forbidden

    assert_no_enqueued_jobs(only: GroupExportHtmlWorker) do
      post :export_html, params: { id: @group.id }
    end
    assert_response :forbidden
  end

  test "only group admins can queue members and polls CSV exports" do
    @group.add_member!(@user).update!(moderator: true)
    sign_in @user

    assert_no_enqueued_jobs(only: GroupExportCsvWorker) do
      post :export_members_csv, params: { id: @group.id }
    end
    assert_response :forbidden

    assert_no_enqueued_jobs(only: GroupExportCsvWorker) do
      post :export_polls_csv, params: { id: @group.id }
    end
    assert_response :forbidden

    @group.membership_for(@user).update!(moderator: false, admin: true)
    assert_enqueued_with(job: GroupExportCsvWorker, args: [@group.id, @user.id, nil, "members"]) do
      post :export_members_csv, params: { id: @group.id }
    end
    assert_response :success

    assert_enqueued_with(job: GroupExportCsvWorker, args: [@group.id, @user.id, nil, "polls"]) do
      post :export_polls_csv, params: { id: @group.id }
    end
    assert_response :success

    assert_enqueued_with(job: GroupExportXlsxWorker, args: [@group.id, @user.id]) do
      post :export_xlsx, params: { id: @group.id }
    end
    assert_response :success
  end

  test "only group admins can queue an HTML export" do
    @group.add_member!(@user)
    sign_in @user

    assert_no_enqueued_jobs(only: GroupExportHtmlWorker) do
      post :export_html, params: { id: @group.id }
    end
    assert_response :forbidden

    @group.add_admin!(@user)
    assert_enqueued_with(job: GroupExportHtmlWorker, args: [@group.id, @user.id]) do
      post :export_html, params: { id: @group.id }
    end
    assert_response :success
  end

  test "destroy warns and discards without scheduling permanent deletion" do
    @group.add_admin!(@user)
    sign_in @user

    assert_no_enqueued_jobs(only: DestroyGroupWorker) do
      assert_enqueued_with(job: ActionMailer::MailDeliveryJob) do
        delete :destroy, params: { id: @group.id }
      end
    end

    assert_response :success
    assert @group.reload.discarded?
    assert_equal @user.id, @group.discarded_by
  end

  test "outsiders cannot trigger deletion warnings" do
    group = topics(:discussion_topic).group
    sign_in @alien

    assert_no_enqueued_jobs(only: ActionMailer::MailDeliveryJob) do
      delete :destroy, params: { id: group.id }
    end

    assert_response :forbidden
    assert group.reload.kept?
  end

  test "group admin can save trial onboarding answers and preserves existing info" do
    @group.update!(info: { "how_did_you_hear_about_loomio" => "Word of mouth" })
    @group.add_admin!(@user)
    sign_in @user

    post :onboarding, params: {
      id: @group.id,
      pain_points: %w[too_many_meetings poor_decision_records unknown_pain decisions_get_stuck],
      description: "Board decisions between monthly meetings",
      trial_intent: "Approve the Q3 budget"
    }

    assert_response :success
    @group.reload
    assert_equal %w[too_many_meetings poor_decision_records], @group.info["pain_points"]
    assert_equal "Approve the Q3 budget", @group.info["trial_intent"]
    assert_equal "Word of mouth", @group.info["how_did_you_hear_about_loomio"]
    assert @group.info["onboarding_completed_at"].present?
    assert_equal "Board decisions between monthly meetings", @group.description
    assert_equal "md", @group.description_format

    json = JSON.parse(response.body)
    assert_equal true, json["groups"][0]["onboarding_completed"]
  end

  test "group admin can skip onboarding without overwriting existing description" do
    @group.update!(description: "Existing description")
    @group.add_admin!(@user)
    sign_in @user

    post :onboarding, params: { id: @group.id }

    assert_response :success
    @group.reload
    assert_equal "Existing description", @group.description
    assert @group.info["onboarding_completed_at"].present?
  end

  test "non-admin member cannot submit group onboarding" do
    @group.add_member!(@user)
    sign_in @user

    post :onboarding, params: { id: @group.id, trial_intent: "Unauthorized" }

    assert_response :forbidden
    assert_nil @group.reload.info["onboarding_completed_at"]
  end

  test "group admin can complete or skip onboarding on a legacy public trial group" do
    @group.update_columns(is_visible_to_public: true)
    @group.update!(subscription: Subscription.create!(plan: "trial", state: "active"))
    @group.add_admin!(@user)
    sign_in @user

    post :onboarding, params: { id: @group.id }

    assert_response :success
    assert @group.reload.info["onboarding_completed_at"].present?
  end

end
