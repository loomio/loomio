require 'test_helper'

class Api::V1::MembershipsControllerTest < ActionController::TestCase
  setup do
    @user = users(:user)
    @admin = users(:admin)
    @alien = users(:alien)
    @test_group = groups(:group)
    @subgroup = groups(:subgroup)
    sign_in @user
  end

  test "member lists omit email block status without querying suppressions for any role" do
    blocked = users(:member_normal)
    unblocked = users(:member_loud)
    EmailSuppressionService.record!(email: blocked.email, reason: 'complaint', source_key: 'test:member-list')
    memberships(:user_membership).update!(admin: true)
    queries = []
    callback = ->(_name, _start, _finish, _id, payload) { queries << payload[:sql] if payload[:sql].include?('email_suppressions') }

    [users(:member), @user, @admin].each do |viewer|
      sign_in viewer
      queries.clear
      ActiveSupport::Notifications.subscribed(callback, 'sql.active_record') do
        get :index, params: {group_id: @test_group.id, user_ids: [blocked.id, unblocked.id]}
      end
      assert_response :success
      assert_empty queries
      payloads = response.parsed_body.fetch('users').index_by { |user| user.fetch('id') }
      [blocked, unblocked].each do |user|
        payload = payloads.fetch(user.id)
        %w[email_delivery_blocked email_suppressions bounces_count complaints_count].each do |key|
          refute payload.key?(key), "unexpected #{key} for viewer #{viewer.id}"
        end
      end
    end
  end

  test "join group responds with the created membership" do
    group = Group.create!(
      name: "Open group #{SecureRandom.hex(4)}",
      group_privacy: "open",
      membership_granted_upon: "request"
    )
    sign_in @alien

    post :join_group, params: { group_id: group.id }

    assert_response :success
    membership = Membership.find_by!(group: group, user: @alien)
    assert_equal membership.id, JSON.parse(response.body).fetch("memberships").first.fetch("id")
  end

  # ===== Membership Creation Tests =====
  test "parent members can join leave and rejoin without approval or admin rights" do
    group = groups(:parent_join_subgroup)
    user = users(:member_normal)
    sign_in user

    assert_no_difference "MembershipRequest.count" do
      post :join_group, params: { group_id: group.id }
    end
    assert_response :success
    membership = group.membership_for(user)
    assert membership.accepted_at.present?
    assert_not membership.admin?
    json = response.parsed_body.fetch('memberships').first
    assert_equal membership.id, json.fetch('id')
    assert_nil json.fetch('revoked_at')

    delete :destroy, params: {id: membership.id}
    assert_response :success
    assert membership.reload.revoked_at.present?

    post :join_group, params: {group_id: group.id}
    assert_response :success
    assert_nil membership.reload.revoked_at
    assert_not membership.admin?
    json = response.parsed_body.fetch('memberships').first
    assert_equal membership.id, json.fetch('id')
    assert_nil json.fetch('revoked_at')
  end

  test "outsiders and revoked parent members cannot join a subgroup visible only to parent members" do
    group = groups(:parent_join_subgroup)

    %i[alien guest_normal former_member_loud non_guest_loud].each do |role|
      sign_in users(role)
      assert_no_difference "Membership.count" do
        post :join_group, params: {group_id: group.id}
      end
      assert_response :forbidden
    end
  end

  test "any verified active user can join a publicly visible subgroup with immediate joining" do
    group = groups(:parent_join_subgroup)
    group.parent.update!(group_privacy: 'closed')
    group.update!(is_visible_to_public: true)
    sign_in @alien

    post :join_group, params: {group_id: group.id}

    assert_response :success
    membership = group.membership_for(@alien)
    assert membership.accepted_at.present?
    assert_not membership.admin?
  end

  test "joining clears an earlier pending approval request" do
    group = groups(:parent_join_subgroup)
    user = users(:member_normal)
    request = MembershipRequest.create!(group: group, requestor: user, introduction: 'I can help')
    sign_in user

    post :join_group, params: {group_id: group.id}

    assert_response :success
    assert group.membership_for(user).present?
    assert_not MembershipRequest.exists?(request.id)
  end

  test "parent membership joining does not allow signed out users or bypass secret subgroup privacy" do
    group = groups(:parent_join_subgroup)
    sign_out @user
    post :join_group, params: {group_id: group.id}
    assert_response :forbidden

    sign_in users(:member_normal)
    group.update!(group_privacy: 'secret')
    post :join_group, params: {group_id: group.id}
    assert_response :forbidden
  end


  test 'sets the membership volume to user default' do
    new_group = Group.create!(
      name: 'New Group',
      handle: 'newgroup',
      is_visible_to_public: false
    )
    @user.update(volume_email_default: 'quiet', volume_push_default: 'normal')

    membership = Membership.create!(user: @user, group: new_group)

    assert_equal 'quiet', membership.volume_email
    assert_equal 'normal', membership.volume_push
  end

  # ===== Update Tests =====

  test 'updates membership title' do
    sign_in @admin
    member_user = User.create!(
      name: 'Member User',
      email: 'memberuser@example.com',
      email_verified: true,
      username: 'memberuser1'
    )
    @test_group.add_member!(member_user)
    m = @test_group.membership_for(member_user)

    post :update, params: { id: m.id, membership: { title: 'dr' } }

    assert_response :success
    assert_equal 'dr', m.reload.title
  end

  test 'member updates their own title without changing vote weight' do
    membership = @test_group.membership_for(@user)

    patch :update, params: {id: membership.id, membership: {title: 'Member'}}

    assert_response :success
    assert_equal 'Member', membership.reload.title
    assert_equal 1, membership.weight
  end

  # Vote weights are only edited together on the weights page, so the
  # per-member update rejects a weight even from a group admin.
  test 'membership update rejects a vote weight' do
    sign_in @admin
    membership = @test_group.membership_for(@user)

    patch :update, params: {id: membership.id, membership: {title: 'Chair', weight: '0.5'}}

    assert_response :bad_request
    assert_nil membership.reload.title
    assert_equal 1, membership.weight
  end

  test 'invalid weights are rejected by the bulk weight endpoints' do
    sign_in @admin
    membership = @test_group.membership_for(@user)

    patch :set_weights, params: {group_id: @test_group.id, weights: {membership.id => 'abc'}}
    assert_response :unprocessable_entity

    patch :reset_weights, params: {group_id: @test_group.id, weight: '1000000000'}
    assert_response :unprocessable_entity

    assert_equal 1, membership.reload.weight
  end

  test 'user_name updates name but not username' do
    sign_in @admin
    member_user = User.create!(
      name: '',
      email: 'pendingmember@example.com',
      email_verified: false,
      username: 'pendingmember'
    )
    @test_group.add_member!(member_user)

    post :user_name, params: { id: member_user.id, name: 'Pending Member', username: 'claimedhandle' }

    assert_response :success
    assert_equal 'Pending Member', member_user.reload.name
    assert_equal 'pendingmember', member_user.username
  end

  test 'coordinators can name verified nameless members and rename unverified named members' do
    coordinator = users(:member_normal)
    @test_group.add_admin!(coordinator)
    member = users(:member_loud)
    sign_in coordinator

    [{name: nil, email_verified: true}, {name: 'Invited name', email_verified: false}].each do |profile|
      member.update!(profile)

      post :user_name, params: {id: member.id, name: 'Member supplied name'}

      assert_response :success
      assert_equal 'Member supplied name', member.reload.name
    end
  end

  test 'coordinators cannot rename verified named members or people outside their groups' do
    coordinator = users(:member_normal)
    @test_group.add_admin!(coordinator)
    sign_in coordinator

    [[users(:member_loud), true], [users(:alien), false]].each do |member, verified|
      member.update!(email_verified: verified)
      original_name = member.name

      post :user_name, params: {id: member.id, name: 'Forbidden name'}

      assert_response :forbidden
      assert_equal original_name, member.reload.name
    end
  end

  test 'filtered membership lists expose peer emails only to group coordinators' do
    coordinator = users(:member_normal)
    member = users(:member_quiet)
    peer = users(:member_loud)
    @test_group.add_admin!(coordinator)
    membership = @test_group.membership_for(peer)

    [[coordinator, true], [member, false]].each do |actor, may_see_email|
      sign_in actor
      get :index, params: {group_id: @test_group.id, user_xids: peer.id.to_s}

      assert_response :success
      rows = response.parsed_body.fetch('memberships')
      assert_equal [membership.id], rows.map { |row| row.fetch('id') }
      if may_see_email
        assert_equal peer.email, rows.first.fetch('user_email')
      else
        assert_not rows.first.key?('user_email')
        assert_not rows.first.key?('weight')
        peer_user = response.parsed_body.fetch('users').find { |user| user.fetch('id') == peer.id }
        assert_not peer_user.key?('email')
      end
    end
  end

  # ===== Set Volume Tests =====

  test 'weight editor pages active memberships by name with a total' do
    sign_in @admin
    ordered_ids = @test_group.memberships.active.joins(:user).order('users.name, memberships.id').pluck(:id)

    get :weights, params: {group_id: @test_group.id, offset: 1, limit: 2}

    assert_response :success
    json = JSON.parse(response.body)
    assert_equal ordered_ids.length, json.fetch('total')
    assert_equal ordered_ids[1, 2], json.fetch('memberships').map { |row| row.fetch('id') }
    assert_equal %w[avatar_initials avatar_url delegate email id name title user_id weight], json.fetch('memberships').first.keys.sort
  end

  test 'weight editor filters by name or email' do
    sign_in @admin
    member = User.create!(name: 'Zebedee Quorum', email: 'zq-weights@example.com', email_verified: true)
    @test_group.add_member!(member)

    get :weights, params: {group_id: @test_group.id, q: 'Quorum'}
    json = JSON.parse(response.body)
    assert_equal 1, json.fetch('total')
    assert_equal [member.name], json.fetch('memberships').map { |row| row.fetch('name') }

    get :weights, params: {group_id: @test_group.id, q: 'zq-weights'}
    assert_equal [member.email], JSON.parse(response.body).fetch('memberships').map { |row| row.fetch('email') }
  end

  test 'group admin weight updates leave revoked memberships unchanged' do
    sign_in @admin
    revoked = @test_group.add_member!(User.create!(name: 'Former member', email: 'former-weights@example.com', email_verified: true))
    revoked.update!(revoked_at: Time.current, weight: 4)

    patch :set_weights, params: {group_id: @test_group.id, weights: {revoked.id => 2}}
    assert_equal 4, revoked.reload.weight

    patch :reset_weights, params: {group_id: @test_group.id, weight: '0.5'}
    assert_equal 4, revoked.reload.weight
  end

  test 'member cannot load the weight editor' do
    get :weights, params: {group_id: @test_group.id}

    assert_response :forbidden
  end

  test 'group admin updates membership vote weight' do
    sign_in @admin
    membership = @test_group.membership_for(@user)

    patch :set_weights, params: {group_id: @test_group.id, weights: {membership.id => 2}}

    assert_response :success
    assert_equal 2, membership.reload.weight
  end

  test 'group admin sets a fractional membership vote weight' do
    sign_in @admin
    membership = @test_group.membership_for(@user)

    patch :set_weights, params: {group_id: @test_group.id, weights: {membership.id => '0.5'}}

    assert_response :success
    assert_equal BigDecimal('0.5'), membership.reload.weight
  end

  test 'member cannot update their own membership vote weight' do
    membership = @test_group.membership_for(@user)

    patch :set_weights, params: {group_id: @test_group.id, weights: {membership.id => 0}}

    assert_response :forbidden
    assert_equal 1, membership.reload.weight
  end

  test 'group admin updates member weights together' do
    sign_in @admin
    first = @test_group.membership_for(@user)
    second = @test_group.membership_for(@admin)

    patch :set_weights, params: {group_id: @test_group.id, weights: {first.id => 0, second.id => 3}}

    assert_response :success
    assert_equal [0, 3], [first.reload.weight, second.reload.weight]
  end

  test 'member cannot update member weights together' do
    membership = @test_group.membership_for(@user)

    patch :set_weights, params: {group_id: @test_group.id, weights: {membership.id => 2}}

    assert_response :forbidden
    assert_equal 1, membership.reload.weight
  end

  test 'group admin resets every active member weight' do
    sign_in @admin
    @test_group.membership_for(@user).update!(weight: 2)

    patch :reset_weights, params: {group_id: @test_group.id, weight: '0.375'}

    assert_response :success
    assert @test_group.memberships.active.all? { |membership| membership.reload.weight == BigDecimal('0.375') }
  end

  test 'member cannot reset group member weights' do
    patch :reset_weights, params: {group_id: @test_group.id, weight: '0.5'}

    assert_response :forbidden
    assert_equal 1, @test_group.membership_for(@user).reload.weight
  end

  test 'reset stores weights at the column precision' do
    sign_in @admin

    patch :reset_weights, params: {group_id: @test_group.id, weight: '0.0001'}

    assert_response :success
    assert_equal 0, @test_group.membership_for(@user).reload.weight
  end

  test 'updates volume for single membership' do
    membership = @test_group.membership_for(@user)
    membership.set_volume!(email: 'quiet', push: 'quiet')

    second_membership = @subgroup.membership_for(@user)
    second_membership.set_volume!(email: 'quiet', push: 'quiet')

    put :set_volume, params: { id: membership.id, volume_email: 'loud', volume_push: 'normal' }

    membership.reload
    second_membership.reload

    assert_equal 'loud', membership.volume_email
    assert_equal 'normal', membership.volume_push
    assert_not_equal 'loud', second_membership.volume_email
  end

  test 'an unsubscribe token cannot change membership volume through the API' do
    membership = @test_group.membership_for(@user)
    original_volume = membership.volume_email
    sign_out

    put :set_volume, params: {id: membership.id, unsubscribe_token: @user.unsubscribe_token, volume_email: 'quiet'}, format: :json

    assert_response :forbidden
    assert_equal original_volume, membership.reload.volume_email
  end

  test 'updates email volume without changing push volume when push is omitted' do
    membership = @test_group.membership_for(@user)
    membership.set_volume!(email: 'quiet', push: 'normal')
    topic_reader = TopicReader.for(user: @user, topic: topics(:discussion_topic))
    topic_reader.set_volume!(email: 'quiet', push: 'normal')

    put :set_volume, params: { id: membership.id, volume_email: 'loud' }

    assert_response :success
    assert_equal 'loud', membership.reload.volume_email
    assert_equal 'normal', membership.volume_push
    assert_equal 'loud', topic_reader.reload.volume_email
    assert_equal 'normal', topic_reader.volume_push
  end

  test 'updates volume for all memberships when apply_to_all is true' do
    membership = @test_group.membership_for(@user)
    membership.set_volume!(email: 'quiet', push: 'quiet')

    second_membership = @subgroup.membership_for(@user)
    second_membership.set_volume!(email: 'quiet', push: 'quiet')

    put :set_volume, params: { id: membership.id, volume_email: 'loud', volume_push: 'normal', apply_to_all: true }

    membership.reload
    second_membership.reload

    assert_equal 'loud', membership.volume_email
    assert_equal 'normal', membership.volume_push
    assert_equal 'loud', second_membership.volume_email
    assert_equal 'normal', second_membership.volume_push
  end

  test 'rejects a missing volume without changing topic readers' do
    membership = @test_group.membership_for(@user)
    membership.set_volume!(email: 'quiet', push: 'quiet')
    topic_reader = TopicReader.for(user: @user, topic: topics(:discussion_topic))
    topic_reader.set_volume!(email: 'quiet', push: 'quiet')

    put :set_volume, params: { id: membership.id }

    assert_response :unprocessable_entity
    assert_equal ['is not a valid value'], response.parsed_body.dig('errors', 'volume_email')
    assert_equal 'quiet', membership.reload.volume_email
    assert_equal 'quiet', topic_reader.reload.volume_email
  end

  test 'group admins cannot change another members volumes' do
    membership = @test_group.membership_for(@user)
    sign_in @admin

    put :set_volume, params: { id: membership.id, volume_email: 'loud', volume_push: 'loud' }

    assert_response :forbidden
    assert_not_equal 'loud', membership.reload.volume_push
  end

  # ===== Index Tests =====

  test 'returns users filtered by group' do
    user1 = User.create!(
      name: 'User One',
      email: 'user1@example.com',
      email_verified: true,
      username: 'user1test'
    )
    user2 = User.create!(
      name: 'User Two',
      email: 'user2@example.com',
      email_verified: true,
      username: 'user2test'
    )
    @test_group.add_member!(user1)
    @test_group.add_member!(user2)

    get :index, params: { group_id: @test_group.id }, format: :json

    json = JSON.parse(response.body)
    assert_response :success
    assert_includes json.keys, 'users'
    assert_includes json.keys, 'memberships'
    assert_includes json.keys, 'groups'

    user_ids = json['users'].map { |u| u['id'] }
    group_ids = json['groups'].map { |g| g['id'] }

    assert_includes user_ids, user1.id
    assert_includes user_ids, user2.id
    assert_includes group_ids, @test_group.id

    own_membership = json['memberships'].find { |membership| membership['user_id'] == @user.id }
    other_membership = json['memberships'].find { |membership| membership['user_id'] == user1.id }
    assert own_membership.key?('volume_email')
    assert own_membership.key?('volume_push')
    refute other_membership.key?('volume_email')
    refute other_membership.key?('volume_push')
  end

  test 'search matches membership titles' do
    titled_user = User.create!(
      name: 'Plain Name',
      email: 'plain-name@example.com',
      email_verified: true,
      username: 'plainname'
    )
    untitled_user = User.create!(
      name: 'Other Person',
      email: 'other-person@example.com',
      email_verified: true,
      username: 'otherperson'
    )
    titled_membership = @test_group.add_member!(titled_user)
    @test_group.add_member!(untitled_user)
    titled_membership.update!(title: 'Working group facilitator')

    get :index, params: { group_id: @test_group.id, q: 'FACIL' }, format: :json

    json = JSON.parse(response.body)
    user_ids = json['users'].map { |u| u['id'] }

    assert_response :success
    assert_includes user_ids, titled_user.id
    refute_includes user_ids, untitled_user.id
  end

  test 'search does not match membership titles from another group' do
    other_group = Group.create!(
      name: 'Other Group',
      handle: 'other-title-group',
      is_visible_to_public: false
    )
    user = User.create!(
      name: 'Plain Other Title',
      email: 'plain-other-title@example.com',
      email_verified: true,
      username: 'plainothertitle'
    )
    @test_group.add_member!(user)
    other_membership = other_group.add_member!(user)
    other_membership.update!(title: 'External facilitator')

    get :index, params: { group_id: @test_group.id, q: 'facilitator' }, format: :json

    assert_response :success

    json = JSON.parse(response.body)
    user_ids = json.fetch('users', []).map { |u| u['id'] }

    refute_includes user_ids, user.id
  end

  test 'poll admin scope does not expose email addresses from other groups' do
    @test_group.membership_for(@user).update!(admin: true)
    source_poll = PollService.create(params: {
      title: "Membership scope source",
      poll_type: "proposal",
      group_id: @test_group.id,
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: @user)

    hex = SecureRandom.hex(4)
    owner = User.create!(
      name: "Membership scope owner",
      email: "membership-scope-owner-#{hex}@example.com",
      email_verified: true,
      username: "membershipscopeowner#{hex}"
    )
    victim = User.create!(
      name: "Membership scope victim",
      email: "membership-scope-victim-#{hex}@example.com",
      email_verified: true,
      username: "membershipscopevictim#{hex}"
    )
    target_group = Group.create!(
      name: "Membership target group",
      handle: "membership-target-scope-#{hex}",
      group_privacy: "secret",
      creator: owner
    )
    Membership.create!(group: target_group, user: owner, admin: true, accepted_at: Time.current)
    Membership.create!(group: target_group, user: @user, admin: false, accepted_at: Time.current)
    victim_membership = Membership.create!(
      group: target_group,
      user: victim,
      admin: false,
      accepted_at: Time.current
    )
    @user.reload

    sign_in @user
    get :index, params: {poll_id: source_poll.id, per: 2000}

    assert_response :success
    json = JSON.parse(response.body)
    serialized_membership = json.fetch('memberships').find { |membership| membership['id'] == victim_membership.id }
    assert_not_nil serialized_membership
    assert_not serialized_membership.key?('user_email')
    serialized_user = json.fetch('users').find { |user| user['id'] == victim.id }
    assert_not serialized_user.key?('email')
  end

  test 'parent administrators cannot list memberships of hidden subgroups' do
    @test_group.membership_for(@user).update!(admin: true)
    hidden_subgroup = Group.create!(
      name: 'Hidden membership subgroup',
      handle: "#{@test_group.handle}-hidden-membership-subgroup-#{SecureRandom.hex(4)}",
      parent: @test_group,
      group_privacy: 'secret',
      is_visible_to_parent_members: false
    )
    hidden_member = User.create!(
      name: 'Hidden subgroup member',
      email: "hidden-subgroup-member-#{SecureRandom.hex(4)}@example.com",
      email_verified: true,
      username: "hiddensubgroupmember#{SecureRandom.hex(4)}"
    )
    hidden_membership = Membership.create!(group: hidden_subgroup, user: hidden_member, accepted_at: Time.current)
    @user.reload

    get :index, params: {group_id: @test_group.id, subgroups: 'all', per: 2000}

    assert_response :success
    membership_ids = JSON.parse(response.body).fetch('memberships').map { |membership| membership['id'] }
    refute_includes membership_ids, hidden_membership.id
  end

  test 'responds with unauthorized for private groups when logged out' do
    private_group = Group.create!(
      name: 'Private Group',
      handle: 'privategroup',
      is_visible_to_public: false
    )

    sign_out @user

    get :index, params: { group_id: private_group.id }, format: :json

    assert_response 403
  end

  test 'does not allow access to unauthorized group' do
    cant_see_me = Group.create!(
      name: 'Unauthorized Group',
      handle: 'unauthorizedgroup',
      is_visible_to_public: false
    )

    get :index, params: { group_id: cant_see_me.id }, format: :json

    assert_response 403
  end

  # ===== For User Tests =====

  test 'returns visible groups for the given user' do
    alien_group = groups(:alien_group)
    alien_group.update!(listed_in_explore: true)

    get :for_user, params: { user_id: @alien.id }

    json = JSON.parse(response.body)
    group_ids = json['groups'].map { |g| g['id'] }

    assert_includes group_ids, alien_group.id
  end

  # ===== Save Experience Tests =====

  test 'successfully saves an experience' do
    experience_user = User.create!(
      name: 'Experience User',
      email: 'expuser@example.com',
      email_verified: true,
      username: 'expuser1'
    )
    membership = Membership.create!(user: experience_user, group: @test_group, accepted_at: 1.day.ago)

    sign_in experience_user

    post :save_experience, params: { id: membership.id, experience: :happiness }

    assert_response :success
    assert_equal true, membership.reload.experiences['happiness']
  end

  test 'responds with forbidden when user is logged out for save_experience' do
    experience_user = User.create!(
      name: 'Experience User',
      email: 'expuser2@example.com',
      email_verified: true,
      username: 'expuser2'
    )
    membership = Membership.create!(user: experience_user, group: @test_group, accepted_at: 1.day.ago)

    sign_out @user

    post :save_experience, params: { id: membership.id, experience: :happiness }

    assert_response 403
  end

  # ===== Delegate Tests =====

  test 'make_delegate updates the membership record' do
    sign_in @admin
    delegate_user = User.create!(
      name: 'Delegate User',
      email: 'delegateuser@example.com',
      email_verified: true,
      username: 'delegateuser1'
    )
    membership = @test_group.add_member!(delegate_user)

    assert_equal false, membership.delegate

    post :make_delegate, params: { id: membership.id }

    assert_response :success
    response_json = JSON.parse(response.body)
    assert_equal true, response_json['memberships'][0]['delegate']

    membership.reload
    assert_equal true, membership.delegate
  end

  test 'make_delegate records the change and actor in PaperTrail' do
    sign_in @admin
    membership = @test_group.membership_for(@user)

    assert_difference -> { membership.versions.count }, 1 do
      post :make_delegate, params: { id: membership.id }
    end

    version = membership.versions.last
    assert_equal [false, true], version.changeset['delegate']
    assert_equal @admin.id, version.whodunnit
  end

  test 'make_delegate only works for group admins' do
    delegate_user = User.create!(
      name: 'Delegate User',
      email: 'delegateuser2@example.com',
      email_verified: true,
      username: 'delegateuser2'
    )
    @test_group.add_member!(delegate_user)

    sign_in @alien
    membership = @test_group.add_member!(delegate_user)

    post :make_delegate, params: { id: membership.id }

    assert_response 403
    assert_equal false, membership.reload.delegate
  end

  test 'remove_delegate updates the membership record' do
    sign_in @admin
    delegate_user = User.create!(
      name: 'Delegate User',
      email: 'delegateuser3@example.com',
      email_verified: true,
      username: 'delegateuser3'
    )
    membership = @test_group.add_member!(delegate_user)
    membership.update(delegate: true)

    assert_equal true, membership.delegate

    post :remove_delegate, params: { id: membership.id }

    assert_response :success
    response_json = JSON.parse(response.body)
    assert_equal false, response_json['memberships'][0]['delegate']

    membership.reload
    assert_equal false, membership.delegate
  end

  test 'remove_delegate records the change and actor in PaperTrail' do
    sign_in @admin
    membership = @test_group.membership_for(@user)
    membership.update!(delegate: true)

    assert_difference -> { membership.versions.count }, 1 do
      post :remove_delegate, params: { id: membership.id }
    end

    version = membership.versions.last
    assert_equal [true, false], version.changeset['delegate']
    assert_equal @admin.id, version.whodunnit
  end

  test 'remove_delegate only works for group admins' do
    delegate_user = User.create!(
      name: 'Delegate User',
      email: 'delegateuser4@example.com',
      email_verified: true,
      username: 'delegateuser4'
    )
    membership = @test_group.add_member!(delegate_user)
    membership.update(delegate: true)

    sign_in @alien

    post :remove_delegate, params: { id: membership.id }

    assert_response 403
    assert_equal true, membership.reload.delegate
  end

  test 'people returns accepted co-members ordered by last_seen_at descending' do
    recent = User.create!(name: 'Recent Peer', email: 'recent-peer@example.test', email_verified: true, last_seen_at: 5.minutes.ago)
    older = User.create!(name: 'Older Peer', email: 'older-peer@example.test', email_verified: true, last_seen_at: 2.days.ago)
    outsider = User.create!(name: 'Outside User', email: 'outside-user@example.test', email_verified: true, last_seen_at: 1.minute.ago)
    bot_user = User.create!(name: 'Helper Bot', email: 'helper-bot@example.test', email_verified: true, bot: true, last_seen_at: 1.minute.ago)
    @test_group.add_member!(recent)
    @test_group.add_member!(older)
    @test_group.add_member!(bot_user)

    sign_in @user
    get :people

    assert_response :success
    json = JSON.parse(response.body)
    returned_ids = json['users'].map { |u| u['id'] }
    assert_includes returned_ids, recent.id
    assert_includes returned_ids, older.id
    assert_operator returned_ids.index(recent.id), :<, returned_ids.index(older.id)
    refute_includes returned_ids, @user.id
    refute_includes returned_ids, outsider.id
    refute_includes returned_ids, bot_user.id
    assert_not_nil json['users'].find { |u| u['id'] == recent.id }['last_seen_at']
    assert_operator json['recently_online_count'], :>=, 1

    get :people, params: { q: 'Recent' }
    assert_response :success
    filtered_json = JSON.parse(response.body)
    assert_equal [ recent.id ], filtered_json['users'].map { |u| u['id'] }
    assert_equal json['recently_online_count'], filtered_json['recently_online_count']
  end

  test "set_role lets group admins assign roles and filters moderators without exposing directory emails" do
    membership = memberships(:user_membership)
    moderator = users(:moderator)

    sign_in @admin
    patch :set_role, params: { id: membership.id, role: 'moderator' }
    assert_response :success
    json = response.parsed_body.fetch('memberships').first
    assert_equal true, json.fetch('moderator')
    assert_equal false, json.fetch('admin')

    get :index, params: { group_id: @test_group.id, filter: 'moderator' }
    assert_response :success
    returned_user_ids = response.parsed_body.fetch('memberships').map { |m| m.fetch('user_id') }
    assert_includes returned_user_ids, @user.id
    assert_includes returned_user_ids, moderator.id
    refute_includes returned_user_ids, @admin.id

    patch :set_role, params: { id: membership.id, role: 'invalid' }
    assert_response :bad_request

    # Moderators cannot see other members' emails or weights in the directory,
    # cannot escalate roles, and can step down themselves.
    sign_in moderator
    get :index, params: { group_id: @test_group.id, user_ids: [@admin.id, moderator.id] }
    assert_response :success
    by_user = response.parsed_body.fetch('memberships').index_by { |m| m.fetch('user_id') }
    refute by_user.fetch(@admin.id).key?('user_email')
    refute by_user.fetch(@admin.id).key?('weight')

    patch :set_role, params: { id: memberships(:moderator_membership).id, role: 'admin' }
    assert_response :forbidden

    patch :set_role, params: { id: membership.id, role: 'member' }
    assert_response :forbidden

    patch :set_role, params: { id: memberships(:moderator_membership).id, role: 'member' }
    assert_response :success
    assert_equal false, memberships(:moderator_membership).reload.moderator?
  end

  test "moderator can remove regular members via destroy only when allowed to add members, and never admins or moderators" do
    moderator = users(:moderator)
    regular_membership = memberships(:user_membership)
    admin_membership = memberships(:admin_membership)
    peer_mod_user = User.create!(name: "Peer Mod", email: "peer-mod-ctrl@example.com", email_verified: true)
    peer_mod_membership = Membership.create!(group: @test_group, user: peer_mod_user, accepted_at: Time.current, moderator: true)

    @test_group.update!(members_can_add_members: false, moderators_can_add_members: false)
    sign_in moderator

    delete :destroy, params: { id: regular_membership.id }
    assert_response :forbidden
    assert_nil regular_membership.reload.revoked_at

    @test_group.update!(moderators_can_add_members: true)

    delete :destroy, params: { id: admin_membership.id }
    assert_response :forbidden
    assert_nil admin_membership.reload.revoked_at

    delete :destroy, params: { id: peer_mod_membership.id }
    assert_response :forbidden
    assert_nil peer_mod_membership.reload.revoked_at

    delete :destroy, params: { id: regular_membership.id }
    assert_response :success
    assert regular_membership.reload.revoked_at.present?
  end

  test "index restricts email prefix search to admins and allows exact email lookup for non-admin inviters" do
    victim = User.create!(
      name: "Vera Member",
      username: "veramember",
      email: "member.secret@confidential.example.org",
      email_verified: true
    )
    Membership.create!(group: @test_group, user: victim, inviter: @admin, accepted_at: Time.current)

    # Regular member without invite permission cannot match by email prefix, exact email, or wildcards.
    @test_group.update!(members_can_add_members: false, moderators_can_add_members: false)
    sign_in @user
    [ "%@confidential.example.org", "member.secret", victim.email ].each do |probe|
      get :index, params: { group_id: @test_group.id, q: probe }
      assert_response :success
      assert_empty response.parsed_body.fetch("memberships"), "expected no match for non-inviter probe #{probe.inspect}"
    end

    get :index, params: { group_id: @test_group.id, q: "Vera" }
    assert_response :success
    assert_includes response.parsed_body.fetch("memberships").pluck("user_id"), victim.id

    # Non-admin with invite permission gets exact email lookup, but no prefix or wildcard oracle.
    @test_group.update!(moderators_can_add_members: true)
    sign_in users(:moderator)
    [ "%@confidential.example.org", "member.secret", "member.secret@" ].each do |probe|
      get :index, params: { group_id: @test_group.id, q: probe }
      assert_response :success
      assert_empty response.parsed_body.fetch("memberships"), "expected no prefix match for moderator probe #{probe.inspect}"
    end

    get :index, params: { group_id: @test_group.id, q: "MEMBER.SECRET@confidential.example.org" }
    assert_response :success
    assert_includes response.parsed_body.fetch("memberships").pluck("user_id"), victim.id

    # Group admin still gets prefix email search, while LIKE wildcards are escaped.
    sign_in @admin
    get :index, params: { group_id: @test_group.id, q: "member.secret" }
    assert_response :success
    assert_includes response.parsed_body.fetch("memberships").pluck("user_id"), victim.id

    get :index, params: { group_id: @test_group.id, q: "%@confidential.example.org" }
    assert_response :success
    assert_empty response.parsed_body.fetch("memberships")
  end

  test "pending verified memberships hide email in directory, search, and weights until accepted" do
    hex = SecureRandom.hex(4)
    verified_invitee = User.create!(
      name: "Pending Verified #{hex}",
      username: "pendingver#{hex}",
      email: "pending.ver.#{hex}@confidential.example.org",
      email_verified: true
    )
    unverified_invitee = User.create!(
      name: nil,
      username: "pendingunv#{hex}",
      email: "pending.unv.#{hex}@confidential.example.org",
      email_verified: false
    )
    Membership.create!(group: @test_group, user: verified_invitee, inviter: @admin, accepted_at: nil)
    Membership.create!(group: @test_group, user: unverified_invitee, inviter: @admin, accepted_at: nil)

    sign_in @admin
    get :index, params: { group_id: @test_group.id, user_xids: "#{verified_invitee.id}x#{unverified_invitee.id}" }
    assert_response :success
    by_user_id = response.parsed_body.fetch("memberships").index_by { |m| m["user_id"] }
    refute by_user_id.fetch(verified_invitee.id).key?("user_email")
    assert_equal unverified_invitee.email, by_user_id.fetch(unverified_invitee.id).fetch("user_email")

    get :index, params: { group_id: @test_group.id, q: "pending.ver.#{hex}" }
    assert_response :success
    assert_empty response.parsed_body.fetch("memberships")

    get :index, params: { group_id: @test_group.id, q: "pending.unv.#{hex}" }
    assert_response :success
    assert_equal [ unverified_invitee.id ], response.parsed_body.fetch("memberships").pluck("user_id")

    get :weights, params: { group_id: @test_group.id, q: "Pending Verified #{hex}" }
    assert_response :success
    weight_row = response.parsed_body.fetch("memberships").find { |m| m["user_id"] == verified_invitee.id }
    assert_not_nil weight_row
    assert_nil weight_row.fetch("email")

    get :weights, params: { group_id: @test_group.id, q: "pending.ver.#{hex}" }
    assert_response :success
    assert_empty response.parsed_body.fetch("memberships")

    # Non-admin inviter does not see emails of pending unverified invitees or accepted invitees they invited.
    accepted_invitee = User.create!(
      name: "Accepted Invitee #{hex}",
      username: "accinv#{hex}",
      email: "acc.inv.#{hex}@confidential.example.org",
      email_verified: true
    )
    Membership.create!(group: @test_group, user: accepted_invitee, inviter: @user, accepted_at: Time.current)
    @test_group.membership_for(unverified_invitee).update!(inviter: @user)

    sign_in @user
    get :index, params: { group_id: @test_group.id, user_xids: "#{unverified_invitee.id}x#{accepted_invitee.id}" }
    assert_response :success
    by_user_id_non_admin = response.parsed_body.fetch("memberships").index_by { |m| m["user_id"] }
    refute by_user_id_non_admin.fetch(unverified_invitee.id).key?("user_email")
    refute by_user_id_non_admin.fetch(accepted_invitee.id).key?("user_email")
    refute_includes response.body, unverified_invitee.email
    refute_includes response.body, accepted_invitee.email
  end
end
