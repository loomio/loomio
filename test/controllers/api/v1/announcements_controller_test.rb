require 'test_helper'

class Api::V1::AnnouncementsControllerTest < ActionController::TestCase
  inline_jobs "history for topic includes users in response",
              "poll create as admin can add group member",
              "poll create as admin can add group member with notification",
              "anonymous poll create returns and notifies only newly added voters",
              "topic create as admin can add member",
              "topic create as admin can add multiple members",
              "outcome create member can add members when permission enabled",
              "group create with existing member notification",
              "group create invites to subgroup"
  setup do
    @admin = users(:admin)
    @alien = users(:alien)
    @group = groups(:group)
    @discussion = discussions(:discussion)
    sign_in @admin
  end

  # Count tests
  test "direct discussion recipient previews enforce group membership when public signup is enabled" do
    actor = users(:guest_normal)
    assert_empty actor.group_ids
    AppConfig.stub(:app_features, AppConfig.app_features.merge(create_user: true)) do
      [actor, users(:user)].each do |user|
        sign_in user
        assert_no_difference ["Discussion.count", "Topic.count", "Notification.count"] do
          get :search, params: {q: @admin.username}
          assert_response user == actor ? :forbidden : :success

          get :count, params: {recipient_emails_cmr: "invitee@example.com"}
          assert_response user == actor ? :forbidden : :success
        end
      end
    end
  end

  test "direct discussion recipient previews allow verified guests when public signup is disabled" do
    actor = users(:guest_normal)
    assert_empty actor.group_ids
    sign_in actor
    AppConfig.stub(:app_features, AppConfig.app_features.merge(create_user: false)) do
      get :search, params: {q: @admin.username}
      assert_response :success

      get :count, params: {recipient_emails_cmr: "invitee@example.com"}
      assert_response :success
    end
  end

  test "direct discussion recipient previews require verified sign in" do
    actor = users(:guest_normal)
    actor.update!(email_verified: false)
    sign_in actor
    AppConfig.stub(:app_features, AppConfig.app_features.merge(create_user: false)) do
      get :search, params: {q: @admin.username}
      assert_response :forbidden
      get :count, params: {recipient_emails_cmr: "invitee@example.com"}
      assert_response :forbidden

      sign_out actor
      get :search, params: {q: @admin.username}
      assert_response :unauthorized
      get :count, params: {recipient_emails_cmr: "invitee@example.com"}
      assert_response :unauthorized
    end
  end

  test "new discussion previews offer and expand the current group without creating a thread" do
    @group.update!(members_can_announce: true, members_can_add_members: false)
    sign_in users(:user)
    target = { group_id: @group.id }
    audience = "group"
    expected_ids = @group.members.active.humans.where.not(id: users(:user).id).pluck(:id).sort

    assert_no_difference ["Discussion.count", "Topic.count", "Notification.count"] do
      get :available_audiences, params: target
      assert_response :success
      assert_includes JSON.parse(response.body).fetch("audiences").pluck("id"), audience

      get :audience, params: target.merge(recipient_audience: audience)
      assert_response :success
      assert_equal expected_ids, JSON.parse(response.body).fetch("users").pluck("id").sort

      get :count, params: target.merge(recipient_audience: audience)
      assert_response :success
      assert_equal expected_ids.size, JSON.parse(response.body).fetch("count")

      get :search, params: target.merge(q: @admin.username)
      assert_response :success
      assert_includes JSON.parse(response.body).fetch("users").pluck("id"), @admin.id
    end
  end

  test "new discussion previews enforce group notification permission" do
    @group.update!(members_can_announce: false)
    sign_in users(:user)
    target = { group_id: @group.id }
    audience = "group"

    get :available_audiences, params: target
    assert_response :success
    refute_includes JSON.parse(response.body).fetch("audiences").pluck("id"), audience

    [:audience, :count].each do |action|
      get action, params: target.merge(recipient_audience: audience)
      assert_response :forbidden
    end
  end

  test "new discussion previews deny nonmembers even when they can start public group threads" do
    group = groups(:public_group)
    group.update!(non_members_can_start_discussions: true)
    sign_in @alien

    [:available_audiences, :audience, :count, :search].each do |action|
      get action, params: { group_id: group.id, recipient_audience: "group", q: @admin.username }
      assert_response :forbidden
    end
  end

  test "new discussion previews require sign in and reject unrelated audiences" do
    get :audience, params: { group_id: @group.id, recipient_audience: "group-#{groups(:alien_group).id}" }
    assert_response :not_found

    sign_out @admin
    get :available_audiences, params: { group_id: @group.id }
    assert_response :unauthorized
  end

  test "count returns a count of recipients" do
    hex = SecureRandom.hex(4)
    bill = User.create!(name: "bill#{hex}", email: "bill#{hex}@example.com", username: "bill#{hex}")
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    get :count, params: {
      recipient_emails_cmr: ["bill#{hex}@example.com", "new#{hex}@example.com"].join(','),
      recipient_user_xids: [bill.id].join('x'),
      recipient_audience: 'group',
      discussion_id: @discussion.id
    }

    assert_response :success
    json = JSON.parse(response.body)
    assert json['count'] > 0
  end

  test "count is denied to a public-group non-member" do
    sign_in @alien

    get :count, params: { group_id: groups(:public_group).id }

    assert_response :forbidden
  end

  test "count requires sign in" do
    sign_out @admin

    get :count, params: { group_id: groups(:public_group).id }

    assert_response :unauthorized
  end

  test "count permits group members who cannot add members" do
    @group.update!(members_can_add_members: false)
    sign_in users(:user)

    get :count, params: { group_id: @group.id }

    assert_response :success
    assert_equal 0, JSON.parse(response.body)['count']
  end

  test "count permits an existing member email without guest permission" do
    @group.update!(members_can_add_guests: false, members_can_add_members: false)
    sign_in users(:user)

    get :count, params: {
      group_id: @group.id,
      recipient_emails_cmr: users(:member).email
    }

    assert_response :success
    assert_equal 1, JSON.parse(response.body)['count']
  end

  test "count denies a guest email without guest permission" do
    @group.update!(members_can_add_guests: false)
    sign_in users(:user)

    get :count, params: {
      group_id: @group.id,
      recipient_emails_cmr: 'guest@example.com'
    }

    assert_response :forbidden
  end

  test "count permits group audience when member can announce but cannot add members" do
    @group.update!(members_can_add_members: false, members_can_announce: true)
    sign_in users(:user)

    get :count, params: {
      group_id: @group.id,
      recipient_audience: 'group'
    }

    assert_response :success
    assert_operator JSON.parse(response.body)['count'], :>, 0
  end

  test "count denies group audience when member cannot announce" do
    @group.update!(members_can_add_members: true, members_can_announce: false)
    sign_in users(:user)

    get :count, params: {
      group_id: @group.id,
      recipient_audience: 'group'
    }

    assert_response :forbidden
  end

  test "count supports a new direct discussion without a target model" do
    get :count, params: {
      recipient_user_xids: users(:user).id
    }

    assert_response :success
    assert_equal 1, JSON.parse(response.body)['count']
  end

  test "count does not expose an unrelated user id" do
    get :count, params: {
      group_id: @group.id,
      recipient_user_xids: @alien.id
    }

    assert_response :success
    assert_equal 0, JSON.parse(response.body)['count']
  end

  test "direct discussion count does not expose an unrelated user id" do
    get :count, params: { recipient_user_xids: @alien.id }

    assert_response :success
    assert_equal 0, JSON.parse(response.body)['count']
  end

  test "search is denied to a public-group non-member" do
    sign_in @alien

    get :search, params: {group_id: groups(:public_group).id, q: @admin.username}

    assert_response :forbidden
  end

  test "search supports a new direct discussion without a target model" do
    get :search, params: { q: 'User' }

    assert_response :success
    user_ids = JSON.parse(response.body)['users'].map { |user| user['id'] }
    assert_includes user_ids, users(:user).id
    refute_includes user_ids, @alien.id
  end

  test "search requires sign in" do
    sign_out @admin

    get :search, params: { q: users(:user).username }

    assert_response :unauthorized
  end

  test "direct discussion search requires permission to create a direct discussion" do
    user = User.create!(
      email: "unverified-#{SecureRandom.hex(4)}@example.com",
      email_verified: false
    )
    sign_in user

    get :search, params: { q: users(:user).username }

    assert_response :forbidden
  end

  test "audience is denied to a public-group non-member" do
    sign_in @alien

    get :audience, params: {
      group_id: groups(:public_group).id,
      recipient_audience: 'group'
    }

    assert_response :forbidden
  end

  test "available audiences are denied to a public-group non-member" do
    sign_in @alien

    get :available_audiences, params: { group_id: groups(:public_group).id }

    assert_response :forbidden
  end

  test "available audiences require sign in" do
    sign_out @admin

    get :available_audiences, params: { group_id: groups(:public_group).id }

    assert_response :unauthorized
  end

  test "available audiences support a discussion topic without a poll" do
    get :available_audiences, params: { topic_id: @discussion.topic_id }

    assert_response :success
    audience_ids = JSON.parse(response.body).fetch("audiences").pluck("id")
    assert_includes audience_ids, "group-#{@group.id}"
    refute_includes audience_ids, "voters"
    refute_includes audience_ids, "topic"
  end

  test "available audiences for a poll in a group thread omit the thread audience" do
    poll = create_test_poll

    get :available_audiences, params: { poll_id: poll.id }

    assert_response :success
    audience_ids = JSON.parse(response.body).fetch("audiences").pluck("id")
    assert_includes audience_ids, "group-#{@group.id}"
    refute_includes audience_ids, "topic"
  end

  test "available audiences support a direct discussion" do
    discussion = DiscussionService.create(
      params: {
        title: "Direct discussion audiences",
        recipient_user_ids: [@alien.id]
      },
      actor: @admin
    )

    get :available_audiences, params: { discussion_id: discussion.id, include_actor: 1 }

    assert_response :success
    audiences = JSON.parse(response.body).fetch("audiences")
    audience_ids = audiences.pluck("id")
    topic_audience = audiences.find { |audience| audience["id"] == "topic" }

    assert_includes audience_ids, "topic"
    assert_equal "topic", topic_audience.fetch("kind")
    refute audience_ids.any? { |id| id.start_with?("group-") }
  end

  test "available audiences for a subgroup include parent members who are not already in the subgroup" do
    subgroup = groups(:subgroup)

    get :available_audiences, params: { group_id: subgroup.id, exclude_members: 1 }

    assert_response :success
    audiences = JSON.parse(response.body).fetch("audiences")
    parent_audience = audiences.find { |audience| audience["id"] == "group-#{@group.id}" }
    expected_parent_member_ids = @group.members.where.not(id: subgroup.members.select(:id)).pluck(:id).sort

    assert_equal @group.name, parent_audience.fetch("name")
    assert_equal expected_parent_member_ids.length, parent_audience.fetch("size")
    refute audiences.any? { |audience| audience["id"] == "group-#{subgroup.id}" }

    get :audience, params: {
      group_id: subgroup.id,
      recipient_audience: "group-#{@group.id}",
      exclude_members: 1
    }

    assert_response :success
    assert_equal expected_parent_member_ids, JSON.parse(response.body).fetch("users").pluck("id").sort
  end

  test "available audiences for a parent group include members of its subgroups" do
    subgroup = groups(:subgroup)

    get :available_audiences, params: { group_id: @group.id, exclude_members: 1 }

    assert_response :success
    audiences = JSON.parse(response.body).fetch("audiences")
    subgroup_audience = audiences.find { |audience| audience["id"] == "group-#{subgroup.id}" }

    assert_equal subgroup.name, subgroup_audience.fetch("name")
    assert_equal 1, subgroup_audience.fetch("size")
    refute_includes audiences.pluck("id"), "group"
    refute audiences.any? { |audience| audience["id"] == "group-#{@group.id}" }
  end

  test "available audiences exclude empty groups" do
    empty_group = Group.create!(
      name: "Empty audience group",
      parent: @group,
      handle: "testgroup-empty-audience-#{SecureRandom.hex(4)}",
      group_privacy: "secret"
    )

    get :available_audiences, params: { discussion_id: @discussion.id }

    assert_response :success
    audience_ids = JSON.parse(response.body).fetch("audiences").pluck("id")
    refute_includes audience_ids, "group-#{empty_group.id}"
    refute_includes audience_ids, "delegates-#{empty_group.id}"
  end

  test "group audiences do not expose a related group whose members the actor cannot browse" do
    hex = SecureRandom.hex(4)
    sibling = Group.create!(
      name: "Private sibling #{hex}",
      parent: @group,
      handle: "testgroup-private-sibling-#{hex}",
      group_privacy: "secret"
    )
    sibling.add_member!(@alien)

    get :available_audiences, params: { group_id: groups(:subgroup).id, exclude_members: 1 }

    assert_response :success
    audience_ids = JSON.parse(response.body).fetch("audiences").pluck("id")
    refute_includes audience_ids, "group-#{sibling.id}"

    get :audience, params: {
      group_id: groups(:subgroup).id,
      recipient_audience: "group-#{sibling.id}",
      exclude_members: 1
    }

    assert_response :forbidden
  end

  test "group audiences cannot resolve a group from another organization" do
    get :audience, params: {
      group_id: groups(:subgroup).id,
      recipient_audience: "group-#{groups(:alien_group).id}",
      exclude_members: 1
    }

    assert_response :not_found
  end

  test "group audiences cannot resolve the destination group" do
    subgroup = groups(:subgroup)

    get :audience, params: {
      group_id: subgroup.id,
      recipient_audience: "group-#{subgroup.id}",
      exclude_members: 1
    }

    assert_response :not_found
  end

  test "count ignores obsolete recipient usernames" do
    get :count, params: {
      group_id: @group.id,
      recipient_usernames: @alien.username
    }

    assert_response :success
    assert_equal 0, JSON.parse(response.body)['count']
  end

  # History tests
  test "history responds with topic_item history" do
    get :history, params: { group_id: @group.id }
    assert_response :success
  end

  test "history for topic includes users in response" do
    member = users(:user)
    topic = @discussion.topic
    TopicService.invite(
      topic: topic,
      actor: @admin,
      params: { recipient_user_ids: [ member.id ] }
    )

    get :history, params: { topic_id: topic.id }

    assert_response :success
    json = JSON.parse(response.body)
    assert json['data'].any?
    assert json['users'].any?
    assert_includes json['users'].map { |u| u['id'] }, member.id
  end

  test "history for topic denied to non-members" do
    sign_in @alien

    get :history, params: { topic_id: @discussion.topic.id }

    assert_response :forbidden
  end

  test "history for public topic denied to non-members" do
    sign_in @alien

    get :history, params: { topic_id: topics(:public_discussion_topic).id }

    assert_response :forbidden
  end

  test "history for public group denied to non-members" do
    sign_in @alien

    get :history, params: { group_id: groups(:public_group).id }

    assert_response :forbidden
  end

  test "history for public group requires sign in" do
    sign_out @admin

    get :history, params: { group_id: groups(:public_group).id }

    assert_response :unauthorized
  end

  test "history for topic includes user_mentioned notifications" do
    member = users(:user)
    topic = @discussion.topic
    parent_topic_item = TopicItem.find_by(kind: 'new_discussion', topic: @discussion.topic)
    comment = Comment.create!(body: "hello", parent: parent_topic_item, user: @admin)
    comment.create_missing_created_topic_item!
    notification = Notification.create!(
      kind: "user_mentioned",
      subject: comment,
      actor: @admin
    )
    NotificationDelivery.create!(
      notification: notification,
      recipient: member,
      channel: "in_app",
      delivered_at: Time.current
    )

    get :history, params: { topic_id: topic.id }

    assert_response :success
    json = JSON.parse(response.body)
    mention_notification = json['data'].find { |e| e['kind'] == 'user_mentioned' }
    assert mention_notification, "expected user_mentioned notification in history"
    assert_includes mention_notification['notifications'].map { |n| n['user_id'] }, member.id
  end

  test "history includes eventless poll announcements" do
    member = users(:user)
    poll = create_test_poll
    notification = NotificationService.create!(
      kind: "poll_announced",
      subject: poll,
      actor: @admin,
      recipient_user_ids: [ member.id ]
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    get :history, params: { poll_id: poll.id }

    assert_response :success
    entry = JSON.parse(response.body)["data"].find { |item| item["id"] == "notification_#{notification.id}" }
    assert entry
    assert_equal "poll_announced", entry["kind"]
    assert_equal [ member.id ], entry["notifications"].map { |state| state["user_id"] }
  end

  test "anonymous poll history hides viewed state for eventless announcements" do
    member = users(:user)
    poll = create_test_poll(anonymous: true)
    notification = NotificationService.create!(
      kind: "poll_announced",
      subject: poll,
      actor: @admin,
      recipient_user_ids: [ member.id ]
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    notification.notification_deliveries.find_by!(channel: "in_app", recipient: member)
                .update!(viewed_at: Time.current)

    get :history, params: { poll_id: poll.id }

    body = JSON.parse(response.body)
    entry = body["data"].find { |item| item["id"] == "notification_#{notification.id}" }
    assert_response :success
    assert_equal false, body["allow_viewed"]
    assert_equal false, entry["notifications"].first["viewed"]
  end

  test "users notified count is calculated as a distinct database aggregate" do
    member = users(:user)
    poll = create_test_poll
    2.times do
      notification = Notification.create!(
        kind: "poll_announced",
        subject: poll,
        actor: @admin
      )
      NotificationDelivery.create!(
        notification: notification,
        recipient: member,
        channel: "in_app"
      )
    end

    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") do |_name, _started, _finished, _id, payload|
      queries << payload[:sql] unless payload[:name].in?([ "SCHEMA", "TRANSACTION" ]) || payload[:cached]
    end

    get :users_notified_count, params: { poll_id: poll.id }

    assert_response :success
    assert_equal 1, JSON.parse(response.body)["count"]
    count_query = queries.find { |sql| sql.match?(/COUNT\(DISTINCT .*recipient_id.*\)/) }
    assert count_query, "expected the recipient count to use COUNT(DISTINCT ...)"
    refute_match(/IN \(SELECT .*notifications/, count_query)
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  test "topic notification history keeps polymorphic subject lookups in indexed branches" do
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") do |_name, _started, _finished, _id, payload|
      queries << payload[:sql] unless payload[:name].in?([ "SCHEMA", "TRANSACTION" ]) || payload[:cached]
    end

    get :users_notified_count, params: { topic_id: @discussion.topic_id }

    assert_response :success
    notification_query = queries.find { |sql| sql.include?("UNION ALL") && sql.include?("notifications") }
    assert notification_query, "expected notification subjects to use UNION ALL branches"
    refute_match(/subject_type[^)]* OR /, notification_query)
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  test "anonymous poll history and counts do not expose closing-reminder recipients" do
    member = users(:user)
    poll = create_test_poll(anonymous: true)
    notification = NotificationService.create!(
      kind: "poll_closing_soon",
      subject: poll,
      actor: @admin
    )
    NotificationDelivery.create!(
      notification: notification,
      recipient: member,
      channel: "in_app",
      delivered_at: Time.current
    )

    get :history, params: { poll_id: poll.id }
    assert_response :success
    assert_empty JSON.parse(response.body)["data"]

    get :users_notified_count, params: { poll_id: poll.id }
    assert_response :success
    assert_equal 0, JSON.parse(response.body)["count"]
  end

  test "search existing only filters target members" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "Existing #{hex}", email: "existing#{hex}@example.com", username: "existing#{hex}")
    non_member = User.create!(name: "Existing Outsider #{hex}", email: "outsider#{hex}@example.com", username: "outsider#{hex}")
    @group.add_member!(member)

    get :search, params: { group_id: @group.id, q: "Existing", existing_only: 1 }

    assert_response :success
    user_ids = JSON.parse(response.body)['users'].map { |user| user['id'] }
    assert_includes user_ids, member.id
    refute_includes user_ids, non_member.id
  end

  # -- Poll announcement tests --

  def create_test_poll(**extra)
    PollService.create(params: {
      title: "Test Poll",
      poll_type: "proposal",
      group_id: @group.id,
      specified_voters_only: true,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 5.days.from_now
    }.merge(extra), actor: @admin)
  end

  test "poll invite search excludes existing voters when requested" do
    poll = create_test_poll
    voter = users(:user)
    PollService.invite(poll: poll, actor: @admin, params: {recipient_user_ids: [voter.id], notify_recipients: false})

    get :search, params: {poll_id: poll.id, q: voter.username, exclude_members: 1}

    assert_response :success
    refute_includes JSON.parse(response.body).fetch('users').pluck('id'), voter.id

    get :search, params: {poll_id: poll.id, q: voter.username}

    assert_includes JSON.parse(response.body).fetch('users').pluck('id'), voter.id
  end

  test "anonymous poll invite search excludes existing voters when requested" do
    poll = create_test_poll(anonymous: true)
    voter = users(:user)
    PollService.invite(poll: poll, actor: @admin, params: {recipient_user_ids: [voter.id], notify_recipients: false})

    get :search, params: {poll_id: poll.id, q: voter.username, exclude_members: 1}

    assert_response :success
    refute_includes JSON.parse(response.body).fetch('users').pluck('id'), voter.id
  end

  test "anonymous poll voter filtering is denied to ordinary participants" do
    poll = create_test_poll(anonymous: true)
    PollService.invite(poll: poll, actor: @admin, params: {recipient_user_ids: [users(:user).id], notify_recipients: false})
    sign_in users(:user)

    get :search, params: {poll_id: poll.id, q: @admin.username, exclude_members: 1}

    assert_response :forbidden

    get :search, params: {poll_id: poll.id, q: @admin.username}

    assert_response :forbidden

    get :search, params: {poll_id: poll.id, q: @admin.username, existing_only: 1}

    assert_response :forbidden
  end

  test "audience voters works for anonymous polls" do
    poll = create_test_poll(anonymous: true, specified_voters_only: false)
    get :audience, params: {poll_id: poll.id, recipient_audience: 'voters'}
    assert_response :success
  end


  test "audience voters still works for non-anonymous polls" do
    poll = create_test_poll(specified_voters_only: false)
    get :audience, params: { poll_id: poll.id, recipient_audience: 'voters' }
    assert_response :success
  end

  test "poll create can add group members when members_can_add_guests=false" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)
    poll = create_test_poll

    @group.update(members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { poll_id: poll.id, recipient_user_ids: [member.id] }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal member.id, json['stances'][0]['participant_id']
  end

  test "count supports topic audience for polls" do
    poll = create_test_poll

    get :count, params: {
      poll_id: poll.id,
      recipient_audience: 'topic',
      include_actor: '1'
    }

    assert_response :success
    assert_equal 1, JSON.parse(response.body)['count']
  end

  test "poll create with topic audience allows poll author even when members_can_announce is false" do
    poll = create_test_poll
    @group.update!(members_can_announce: false)
    Membership.find_by!(user_id: @admin.id, group_id: @group.id).update!(admin: false)

    post :create, params: {
      poll_id: poll.id,
      recipient_audience: 'topic',
      include_actor: '1'
    }

    assert_response :success
  end

  test "poll create rejects a regular member who cannot manage the poll even when members_can_announce is true" do
    poll = create_test_poll
    @group.update!(members_can_announce: true)
    sign_in users(:user)

    post :create, params: {
      poll_id: poll.id,
      recipient_audience: 'topic',
      include_actor: '1'
    }

    assert_response :forbidden
  end

  test "poll create supports topic audience" do
    poll = create_test_poll

    post :create, params: {
      poll_id: poll.id,
      recipient_audience: 'topic',
      include_actor: '1'
    }

    assert_response :success
    assert_includes JSON.parse(response.body)['stances'].map { |stance| stance['participant_id'] }, @admin.id
  end

  test "poll create cannot invite guests when members_can_add_guests=false" do
    poll = create_test_poll

    @group.update(members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { poll_id: poll.id, recipient_emails: ['jim@example.com'] }
    assert_response :forbidden
  end

  test "poll create can invite guests when members_can_add_guests=true" do
    poll = create_test_poll

    @group.update(members_can_add_guests: true)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { poll_id: poll.id, recipient_emails: ['jim@example.com'] }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 1, json['stances'].length
  end

  test "anonymous poll create returns and notifies only newly added voters" do
    poll = create_test_poll(anonymous: true)
    existing_voter = users(:user)
    new_voter = @group.members.humans.where.not(id: [ @admin.id, existing_voter.id ]).first!
    PollService.invite(
      poll: poll,
      actor: @admin,
      params: { recipient_user_ids: [ existing_voter.id ] }
    )
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(
        anonymous_ballot_choices_attributes: [{ poll_option_id: poll.poll_options.first.id }]
      ),
      actor: existing_voter
    )

    post :create, params: {
      poll_id: poll.id,
      recipient_user_ids: [ existing_voter.id, new_voter.id ],
      notify_recipients: true
    }

    assert_response :success
    assert_equal [ new_voter.id ], JSON.parse(response.body).fetch("users").pluck("id")
    assert_equal 1, poll.anonymous_poll_voters.where(voter_id: existing_voter.id).count
    assert_equal 1, poll.anonymous_poll_voters.where(voter_id: new_voter.id).count

    notification = Notification.about(poll).where(kind: "poll_announced").order(:id).last!
    assert_equal [ new_voter.id ], notification.recipient_user_ids
    assert_equal [ new_voter.id ], notification.notification_deliveries
                                                  .where(channel: "in_app")
                                                  .pluck(:recipient_id)
    assert_not notification.notification_deliveries.exists?(recipient: existing_voter)
  end

  test "poll create can invite a voter after an anonymous ballot is submitted" do
    poll = create_test_poll(anonymous: true)
    voter = users(:user)
    PollService.invite(
      poll: poll,
      actor: @admin,
      params: { recipient_user_ids: [voter.id] }
    )
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(
        anonymous_ballot_choices_attributes: [{ poll_option_id: poll.poll_options.first.id }]
      ),
      actor: voter
    )

    post :create, params: { poll_id: poll.id, recipient_emails: ['late-voter@example.com'] }

    assert_response :success
    assert_equal 1, JSON.parse(response.body)['users'].length
    assert poll.anonymous_poll_voters.joins(:voter).exists?(users: { email: 'late-voter@example.com' })
    assert_equal 1, poll.reload.vote_count_uncast
  end

  test "poll create reports the invitation rate limit" do
    poll = create_test_poll
    error = ThrottleService::LimitReached.new('Throttled')
    trial_limit = ENV['TRIAL_INVITATIONS_RATE_LIMIT']
    paid_limit = ENV['PAID_INVITATIONS_RATE_LIMIT']
    ENV['TRIAL_INVITATIONS_RATE_LIMIT'] = '500'
    ENV['PAID_INVITATIONS_RATE_LIMIT'] = '50000'

    ThrottleService.stub(:limit!, ->(**) { raise error }) do
      post :create, params: { poll_id: poll.id, recipient_emails: ['jim@example.com'] }
    end

    assert_response :too_many_requests
    assert_equal I18n.t('errors.invitation_rate_limit_reached_contact_support'), JSON.parse(response.body).dig('flash', 'error')
  ensure
    if trial_limit.nil?
      ENV.delete('TRIAL_INVITATIONS_RATE_LIMIT')
    else
      ENV['TRIAL_INVITATIONS_RATE_LIMIT'] = trial_limit
    end
    if paid_limit.nil?
      ENV.delete('PAID_INVITATIONS_RATE_LIMIT')
    else
      ENV['PAID_INVITATIONS_RATE_LIMIT'] = paid_limit
    end
  end

  test "poll author can invite and notify own group and delegates when members_can_announce=false" do
    hex = SecureRandom.hex(4)
    delegate_member = User.create!(name: "del#{hex}", email: "del#{hex}@example.com", username: "del#{hex}")
    other_member = User.create!(name: "mem#{hex}", email: "mem#{hex}@example.com", username: "mem#{hex}")
    @group.add_member!(delegate_member)
    @group.add_member!(other_member)
    Membership.find_by!(user: delegate_member, group: @group).update!(delegate: true)

    poll = create_test_poll
    @group.update!(members_can_announce: false)
    Membership.find_by!(user_id: @admin.id, group_id: @group.id).update!(admin: false)

    post :create, params: {
      poll_id: poll.id,
      recipient_audience: "delegates-#{@group.id}",
      include_actor: true,
      notify_recipients: true,
      issue_votes_to_new_members: true
    }
    assert_response :success
    assert_equal [ delegate_member.id ], poll.reload.voter_ids
    assert poll.specified_voters_only, "inviting delegates must not enable auto-issuing to new group members"

    post :create, params: {
      poll_id: poll.id,
      recipient_audience: "group-#{@group.id}",
      include_actor: true,
      notify_recipients: false,
      issue_votes_to_new_members: true
    }
    assert_response :success
    assert_not poll.reload.specified_voters_only, "inviting own group with issue_votes_to_new_members enables auto-issuing"
    assert_includes poll.voter_ids, other_member.id
    assert_includes poll.voter_ids, @admin.id
  end

  test "poll author cannot invite another subgroup when its members_can_announce is false" do
    hex = SecureRandom.hex(4)
    subgroup = Group.create!(name: "Locked Sub #{hex}", parent: @group, group_privacy: @group.group_privacy,
                             handle: "#{@group.handle}-locked-#{hex}", members_can_announce: false)
    subgroup.add_member!(@admin, inviter: @admin)
    poll = create_test_poll

    @group.update!(members_can_announce: false)
    Membership.find_by!(user_id: @admin.id, group_id: @group.id).update!(admin: false)

    post :create, params: { poll_id: poll.id, recipient_audience: "group-#{subgroup.id}" }
    assert_response :forbidden
  end

  test "scheduled anonymous poll allows inviting voters before opening and stores notify_on_open" do
    poll = create_test_poll(
      anonymous: true,
      hide_results: "until_closed",
      stance_reason_required: "disabled",
      notify_on_closing_soon: "voters_uncast",
      opening_at: 1.day.from_now,
      closing_at: 5.days.from_now,
      notify_on_open: true
    )

    assert_no_difference "Notification.count" do
      post :create, params: {
        poll_id: poll.id,
        recipient_audience: "group-#{@group.id}",
        include_actor: true,
        notify_recipients: true,
        notify_on_open: false,
        issue_votes_to_new_members: true
      }
    end

    assert_response :success
    poll.reload
    assert_includes poll.anonymous_poll_voters.pluck(:voter_id), @admin.id
    assert_not poll.notify_on_open
    assert_not poll.specified_voters_only
  end

  test "poll create member can notify voters when members_can_announce=false" do
    poll = create_test_poll(specified_voters_only: false)

    @group.update(members_can_announce: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { poll_id: poll.id, recipient_audience: 'voters' }
    assert_response :success
  end

  test "poll create member can announce when members_can_announce=true" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)
    poll = create_test_poll

    @group.update(members_can_announce: true)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { poll_id: poll.id, recipient_audience: 'group', recipient_user_ids: [@admin.id] }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal @group.members.count, json['stances'].length
  end

  test "poll create as admin can add group member" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)
    poll = create_test_poll

    @group.update(members_can_announce: false, members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: true)

    post :create, params: { poll_id: poll.id, recipient_user_ids: [member.id], notify_recipients: true }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 1, json['stances'].length
    assert_equal member.id, json['stances'][0]['participant_id']
    assert_equal 1, NotificationDelivery.joins(:notification).where(
      recipient: member,
      channel: "in_app",
      notifications: { kind: "poll_announced" }
    ).count
    assert_includes poll.voters, member
  end

  test "poll create as admin can add group member with notification" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)
    poll = create_test_poll

    @group.update(members_can_announce: false, members_can_add_guests: false)

    post :create, params: { poll_id: poll.id, recipient_user_ids: [member.id], notify_recipients: true }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 1, json['stances'].length
    assert_equal 1, NotificationDelivery.joins(:notification).where(
      recipient: member,
      channel: "in_app",
      notifications: { kind: "poll_announced" }
    ).count
  end

  # -- Topic announcement tests --

  test "topic create members can add guests when permission enabled" do
    @group.update(members_can_add_guests: true)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { topic_id: @discussion.topic_id, recipient_emails: ['jim@example.com'] }
    assert_response :success
  end

  test "topic create members cannot add guests when permission disabled" do
    @group.update(members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { topic_id: @discussion.topic_id, recipient_emails: ['jim@example.com'] }
    assert_response :forbidden
  end

  test "topic create explains when subscription does not allow guests" do
    Subscription.for!(@group).update!(allow_guests: false)

    post :create, params: { topic_id: @discussion.topic_id, recipient_emails: ['jim@example.com'] }

    assert_response :forbidden
    assert_equal I18n.t("unauthorized.add_guests.all"), JSON.parse(response.body)["error"]
  end

  test "topic create members can announce when permission enabled" do
    @group.update(members_can_announce: true)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { topic_id: @discussion.topic_id, recipient_audience: 'group' }
    assert_response :success
  end

  test "topic create members cannot announce when permission disabled" do
    @group.update(members_can_announce: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { topic_id: @discussion.topic_id, recipient_audience: 'group' }
    assert_response :forbidden
  end

  test "topic create as admin can add member" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    @group.update(members_can_announce: false, members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: true)

    post :create, params: { topic_id: @discussion.topic_id, recipient_user_ids: [member.id] }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal member.id, json['topic_readers'][0]['user_id']
    notification = Notification.where(kind: "discussion_announced").order(:id).last
    assert_equal "TopicItem", notification.subject_type
    assert_equal @discussion.created_topic_item.id, notification.subject_id
    assert_equal 1, NotificationDelivery.where(
      recipient: member,
      channel: "in_app",
      notification: notification
    ).count
    assert_includes @discussion.readers, member
  end

  test "topic create as admin cannot add non_member" do
    hex = SecureRandom.hex(4)
    non_member = User.create!(name: "non#{hex}", email: "non#{hex}@example.com", username: "non#{hex}")

    @group.update(members_can_announce: false, members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: true)

    post :create, params: { topic_id: @discussion.topic_id, recipient_user_ids: [non_member.id] }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 0, json['topic_readers'].length
  end

  test "topic create as admin can add multiple members" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    @group.update(members_can_announce: false, members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: true)

    post :create, params: { topic_id: @discussion.topic_id, recipient_user_ids: [member.id] }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal member.id, json['topic_readers'][0]['user_id']
    assert_equal 1, NotificationDelivery.where(
      recipient: member,
      channel: "in_app",
      notification: Notification.where(kind: "discussion_announced")
    ).count
    assert_includes @discussion.readers, member
  end

  # -- Outcome announcement tests --

  def create_closed_poll_with_outcome
    poll = PollService.create(params: {
      title: "Test Poll",
      poll_type: "proposal",
      group_id: @group.id,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    PollService.close(poll: poll, actor: @admin)
    outcome = Outcome.new(poll: poll, author: @admin, statement: "Test outcome")
    OutcomeService.create(outcome: outcome, actor: @admin)
    [poll, outcome]
  end

  def create_closed_anonymous_poll_with_outcome
    hex = SecureRandom.hex(4)
    voter = User.create!(name: "Anonymous voter #{hex}", email: "anonymous-voter-#{hex}@example.com", username: "anonymousvoter#{hex}")
    non_voter = User.create!(name: "Anonymous non-voter #{hex}", email: "anonymous-non-voter-#{hex}@example.com", username: "anonymousnonvoter#{hex}")
    @group.add_member!(voter)
    @group.add_member!(non_voter)

    poll = PollService.create(params: {
      title: "Anonymous test poll",
      poll_type: "proposal",
      group_id: @group.id,
      anonymous: true,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    poll.anonymous_poll_voters.find_by!(voter: voter).update!(ballot_submitted: true)
    poll.update_counts!
    PollService.close(poll: poll, actor: @admin)

    outcome = Outcome.new(poll: poll, author: @admin, statement: "Anonymous test outcome")
    OutcomeService.create(outcome: outcome, actor: @admin)
    [poll, outcome, voter, non_voter]
  end

  test "available audiences for detached anonymous outcomes exclude voter status audiences" do
    _poll, outcome, _voter, _non_voter = create_closed_anonymous_poll_with_outcome

    get :available_audiences, params: { outcome_id: outcome.id }

    assert_response :success
    audience_ids = JSON.parse(response.body).fetch("audiences").pluck("id")
    assert_includes audience_ids, "voters"
    refute_includes audience_ids, "voters_cast"
    refute_includes audience_ids, "voters_uncast"
    refute_includes audience_ids, "non_voters"
  end

  test "available audiences for identified outcomes include voter status audiences" do
    hex = SecureRandom.hex(4)
    voter = User.create!(name: "Identified voter #{hex}", email: "identified-voter-#{hex}@example.com", username: "identifiedvoter#{hex}")
    non_voter = User.create!(name: "Identified non-voter #{hex}", email: "identified-non-voter-#{hex}@example.com", username: "identifiednonvoter#{hex}")
    @group.add_member!(voter)
    @group.add_member!(non_voter)

    poll = PollService.create(params: {
      title: "Identified test poll",
      poll_type: "proposal",
      group_id: @group.id,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    poll.stances.latest.find_by!(participant: voter).update!(choice: poll.poll_option_names.first, cast_at: Time.current)
    poll.update_counts!
    PollService.close(poll: poll, actor: @admin)
    outcome = Outcome.new(poll: poll, author: @admin, statement: "Identified test outcome")
    OutcomeService.create(outcome: outcome, actor: @admin)

    get :available_audiences, params: { outcome_id: outcome.id }

    assert_response :success
    audience_ids = JSON.parse(response.body).fetch("audiences").pluck("id")
    assert_includes audience_ids, "voters"
    assert_includes audience_ids, "voters_cast"
    assert_includes audience_ids, "voters_uncast"
  end

  test "detached anonymous outcome audience cannot expand voters by participation status" do
    _poll, outcome, _voter, _non_voter = create_closed_anonymous_poll_with_outcome

    get :audience, params: { outcome_id: outcome.id, recipient_audience: "voters_cast" }

    assert_response :forbidden
  end

  test "detached anonymous outcome audience cannot expand non-voters" do
    _poll, outcome, _voter, _non_voter = create_closed_anonymous_poll_with_outcome

    get :audience, params: { outcome_id: outcome.id, recipient_audience: "non_voters" }

    assert_response :forbidden
  end

  test "detached anonymous outcome audience count rejects participation status" do
    _poll, outcome, _voter, _non_voter = create_closed_anonymous_poll_with_outcome

    get :count, params: { outcome_id: outcome.id, recipient_audience: "voters_uncast" }

    assert_response :forbidden
  end

  test "detached anonymous outcome notification rejects participation status" do
    _poll, outcome, voter, _non_voter = create_closed_anonymous_poll_with_outcome
    voter.notifications.destroy_all

    post :create, params: { outcome_id: outcome.id, recipient_audience: "voters_cast" }

    assert_response :forbidden
    assert_empty voter.notifications
  end

  test "outcome create does not permit stranger to announce" do
    _poll, outcome = create_closed_poll_with_outcome

    hex = SecureRandom.hex(4)
    stranger = User.create!(name: "stranger#{hex}", email: "stranger#{hex}@example.com", username: "stranger#{hex}")
    sign_in stranger

    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")

    post :create, params: { outcome_id: outcome.id, recipient_user_ids: [member.id] }
    assert_response :forbidden
  end

  test "outcome create member can add members when permission enabled" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    _poll, outcome = create_closed_poll_with_outcome

    @group.update(members_can_add_guests: true)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    member.notifications.destroy_all

    post :create, params: { outcome_id: outcome.id, recipient_user_ids: [member.id] }
    assert_response :success

    assert_equal 1, NotificationDelivery.joins(:notification).where(
      recipient: member,
      channel: "in_app",
      notifications: { kind: "outcome_announced" }
    ).count
  end

  test "outcome create member cannot add guests when permission disabled" do
    _poll, outcome = create_closed_poll_with_outcome

    @group.update(members_can_add_guests: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { outcome_id: outcome.id, recipient_emails: ['jim@example.com'] }
    assert_response :forbidden
  end

  test "outcome create member can notify group when permission enabled" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    _poll, outcome = create_closed_poll_with_outcome

    @group.update(members_can_announce: true)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { outcome_id: outcome.id, recipient_audience: 'group' }
    assert_response :success
  end

  test "outcome create poll author can notify group when members_can_announce is disabled" do
    _poll, outcome = create_closed_poll_with_outcome

    @group.update(members_can_announce: false)
    Membership.find_by(user_id: @admin.id, group_id: @group.id).update(admin: false)

    post :create, params: { outcome_id: outcome.id, recipient_audience: 'group' }
    assert_response :success
  end

  test "outcome create with member notification" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    _poll, outcome = create_closed_poll_with_outcome

    post :create, params: { outcome_id: outcome.id, recipient_user_ids: [member.id] }
    assert_response :success
  end

  # -- Group announcement tests --

  test "group create allows adding members when permission enabled" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member, inviter: @admin)
    @group.update(members_can_add_members: true)

    sign_in member

    post :create, params: { group_id: @group.id, recipient_emails: ["jim#{hex}@example.com"] }
    assert_response :success
  end

  test "group create disallows adding members when permission disabled" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member, inviter: @admin)
    @group.update(members_can_add_members: false)

    sign_in member

    post :create, params: { group_id: @group.id, recipient_emails: ["jim#{hex}@example.com"] }
    assert_response :forbidden
  end

  test "group create cannot add existing user by id if no groups in common" do
    hex = SecureRandom.hex(4)
    alien = User.create!(name: "another#{hex}", email: "another#{hex}@example.com", username: "another#{hex}")

    post :create, params: { group_id: @group.id, recipient_user_ids: [alien.id] }
    assert_response :success

    assert_equal 0, alien.notifications.count
    assert_equal 0, alien.memberships.count
  end

  test "group create with existing member notification" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    @group.add_member!(member)

    post :create, params: { group_id: @group.id, recipient_user_ids: [member.id] }
    assert_response :success

    assert_equal 1, NotificationDelivery.joins(:notification).where(
      recipient: member,
      channel: "in_app",
      notifications: { kind: "membership_created" }
    ).count
    assert_includes @group.members, member
  end

  test "group create invite with multiple groups" do
    member = users(:member)
    subgroup = groups(:subgroup)
    subgroup_other = groups(:subgroup_other)

    post :create, params: {
      group_id: @group.id,
      recipient_user_ids: [member.id],
      invited_group_ids: [subgroup.id, subgroup_other.id]
    }

    assert_response :success
    assert_includes @group.members, member
  end

  test "group create does not invite users with no group in common" do
    hex = SecureRandom.hex(4)
    alien = User.create!(name: "another#{hex}", email: "another#{hex}@example.com", username: "another#{hex}")

    post :create, params: {
      group_id: @group.id,
      recipient_user_ids: [alien.id],
      invited_group_ids: [@group.id]
    }

    assert_response :success
    assert_equal 0, alien.notifications.count
    assert_equal 0, alien.memberships.pending.count
  end

  test "group create invites to subgroup" do
    member = users(:member)
    subgroup = groups(:subgroup)

    subgroup.add_member!(member)

    post :create, params: { group_id: subgroup.id, recipient_user_ids: [member.id] }

    assert_response :success
    member.reload

    assert_equal 1, NotificationDelivery.joins(:notification).where(
      recipient: member,
      channel: "in_app",
      notifications: { kind: "membership_created" }
    ).count
  end

  test "group create invites a parent group audience to a subgroup" do
    hex = SecureRandom.hex(4)
    member = User.create!(name: "member#{hex}", email: "member#{hex}@example.com", username: "member#{hex}")
    parent = Group.create!(
      name: "Test Parent #{hex}",
      handle: "test-parent-#{hex}-group-handle",
      subscription: Subscription.create!(max_members: nil)
    )
    subgroup = Group.create!(name: "Test Sub #{hex}", parent: parent, handle: "#{parent.handle}-subgroup")

    parent.add_admin!(@admin)
    parent.add_member!(member, inviter: @admin)
    subgroup.add_admin!(@admin)

    post :create, params: {
      group_id: subgroup.id,
      recipient_audience: "group-#{parent.id}"
    }

    assert_response :success
    assert_includes subgroup.reload.members, member
    assert_equal [member.id], JSON.parse(response.body).fetch("memberships").pluck("user_id")
  end

  test "group create cannot invite an audience from another organization" do
    subgroup = groups(:subgroup)

    assert_no_difference -> { subgroup.memberships.count } do
      post :create, params: {
        group_id: subgroup.id,
        recipient_audience: "group-#{groups(:alien_group).id}"
      }
    end

    assert_response :not_found
  end

  test "topic count and create support inviting multiple groups at once without duplicates" do
    hex = SecureRandom.hex(4)
    alice = User.create!(name: "alice#{hex}", email: "alice#{hex}@example.com", username: "alice#{hex}")
    bob = User.create!(name: "bob#{hex}", email: "bob#{hex}@example.com", username: "bob#{hex}")
    carol = User.create!(name: "carol#{hex}", email: "carol#{hex}@example.com", username: "carol#{hex}")
    sub_a = Group.create!(name: "Sub A #{hex}", parent: @group, group_privacy: @group.group_privacy, handle: "#{@group.handle}-suba-#{hex}")
    sub_b = Group.create!(name: "Sub B #{hex}", parent: @group, group_privacy: @group.group_privacy, handle: "#{@group.handle}-subb-#{hex}")

    sub_a.add_admin!(@admin)
    sub_b.add_admin!(@admin)
    sub_a.add_member!(alice, inviter: @admin)
    sub_a.add_member!(bob, inviter: @admin)
    sub_b.add_member!(bob, inviter: @admin)
    sub_b.add_member!(carol, inviter: @admin)

    audience = "group-#{sub_a.id},group-#{sub_b.id}"

    get :count, params: { topic_id: @discussion.topic.id, recipient_audience: audience }
    assert_response :success
    assert_equal 3, JSON.parse(response.body).fetch("count")

    assert_difference -> { Notification.where(kind: "discussion_announced").count }, 1 do
      post :create, params: { topic_id: @discussion.topic.id, recipient_audience: audience }
    end

    assert_response :success
    reader_user_ids = JSON.parse(response.body).fetch("topic_readers").pluck("user_id").sort
    assert_equal [alice.id, bob.id, carol.id].sort, reader_user_ids

    notification = Notification.where(kind: "discussion_announced").order(:id).last
    assert_equal audience, notification.recipient_audience
    assert_equal [alice.id, bob.id, carol.id].sort, notification.recipient_user_ids.sort
  end

  test "topic create rejects multiple audiences when any audience is unauthorized or from another org" do
    hex = SecureRandom.hex(4)
    alice = User.create!(name: "alice#{hex}", email: "alice#{hex}@example.com", username: "alice#{hex}")
    member = users(:user)
    sub_allowed = Group.create!(name: "Allowed #{hex}", parent: @group, group_privacy: @group.group_privacy, handle: "#{@group.handle}-allow-#{hex}", members_can_announce: true)
    sub_denied = Group.create!(name: "Denied #{hex}", parent: @group, group_privacy: @group.group_privacy, handle: "#{@group.handle}-deny-#{hex}", members_can_announce: false)

    sub_allowed.add_admin!(@admin)
    sub_allowed.add_member!(member, inviter: @admin)
    sub_allowed.add_member!(alice, inviter: @admin)
    sub_denied.add_member!(member, inviter: @admin)
    sub_denied.add_member!(alice, inviter: @admin)

    sign_in member
    assert_no_difference ["TopicReader.count", "Notification.count"] do
      post :create, params: {
        topic_id: @discussion.topic.id,
        recipient_audience: "group-#{sub_allowed.id},group-#{sub_denied.id}"
      }
    end
    assert_response :forbidden

    sign_in @admin
    assert_no_difference ["TopicReader.count", "Notification.count"] do
      post :create, params: {
        topic_id: @discussion.topic.id,
        recipient_audience: "group-#{sub_allowed.id},group-#{groups(:alien_group).id}"
      }
    end
    assert_response :not_found
  end

  test "topic create with multiple groups enforces add_guests permission" do
    hex = SecureRandom.hex(4)
    outsider = User.create!(name: "out#{hex}", email: "out#{hex}@example.com", username: "out#{hex}")
    member = users(:user)
    @group.update!(members_can_add_guests: false, members_can_announce: true)
    sub_a = Group.create!(name: "Sub A #{hex}", parent: @group, group_privacy: @group.group_privacy, handle: "#{@group.handle}-ga-#{hex}", members_can_announce: true)
    sub_b = Group.create!(name: "Sub B #{hex}", parent: @group, group_privacy: @group.group_privacy, handle: "#{@group.handle}-gb-#{hex}", members_can_announce: true)

    sub_a.add_member!(member, inviter: @admin)
    sub_b.add_member!(member, inviter: @admin)
    sub_b.add_member!(outsider, inviter: @admin)

    sign_in member
    assert_no_difference ["TopicReader.count", "Notification.count"] do
      post :create, params: {
        topic_id: @discussion.topic.id,
        recipient_audience: "group-#{sub_a.id},group-#{sub_b.id}"
      }
    end
    assert_response :forbidden
  end

  test "search matches name and username only and never matches email prefixes, wildcards, or exact emails" do
    victim = User.create!(
      name: "Vera Announce",
      username: "veraannounce",
      email: "announce.secret@confidential.example.org",
      email_verified: true
    )
    @group.add_member!(victim, inviter: @admin)

    # Non-admin member without invite permission, non-admin inviter, and group admin all match name only.
    [
      [ users(:user), false ],
      [ users(:user), true ],
      [ @admin, true ]
    ].each do |actor, allow_add_members|
      @group.update!(members_can_add_members: allow_add_members, members_can_add_guests: false, members_can_announce: true)
      sign_in actor
      [ "%@confidential.example.org", "announce.secret", victim.email ].each do |probe|
        get :search, params: { group_id: @group.id, q: probe, existing_only: 1 }
        assert_response :success
        assert_empty response.parsed_body.fetch("users"), "expected no email match for probe #{probe.inspect}"
      end

      get :search, params: { group_id: @group.id, q: "Vera", existing_only: 1 }
      assert_response :success
      assert_includes response.parsed_body.fetch("users").pluck("id"), victim.id
    end
  end

  test "search without existing_only does not leak or match emails of members from other groups" do
    hex = SecureRandom.hex(4)
    other_group = groups(:alien_group)
    other_group.add_member!(@admin)
    victim = User.create!(
      name: "CrossGroup Victim #{hex}",
      username: "crossgroupvictim#{hex}",
      email: "crossgroup.secret.#{hex}@confidential.example.org",
      email_verified: true
    )
    other_group.add_member!(victim)

    own_member = User.create!(
      name: "OwnGroup Member #{hex}",
      username: "owngroupmember#{hex}",
      email: "owngroup.visible.#{hex}@confidential.example.org",
      email_verified: true
    )
    @group.add_member!(own_member, inviter: @admin)

    sign_in @admin
    # Victim is still discoverable by name for inviting, but without their email.
    get :search, params: { group_id: @group.id, q: "CrossGroup Victim #{hex}" }
    assert_response :success
    serialized_victim = response.parsed_body.fetch("users").find { |u| u["id"] == victim.id }
    assert_not_nil serialized_victim
    refute serialized_victim.key?("email")
    refute_includes response.body, victim.email

    # Email probe cannot discover victim from the non-administered group.
    get :search, params: { group_id: @group.id, q: "crossgroup.secret.#{hex}" }
    assert_response :success
    assert_empty response.parsed_body.fetch("users")

    # Bulk search (empty q) never leaks Group B member emails while preserving Group A admin visibility.
    get :search, params: { group_id: @group.id }
    assert_response :success
    refute_includes response.body, victim.email

    # Accepted member of the administered group includes email when found by name.
    get :search, params: { group_id: @group.id, q: "OwnGroup Member #{hex}" }
    assert_response :success
    serialized_own = response.parsed_body.fetch("users").find { |u| u["id"] == own_member.id }
    assert_equal own_member.email, serialized_own.fetch("email")
  end

  test "direct topic and poll invite by user_id do not expose verified peers or unverified pending invitees' emails" do
    hex = SecureRandom.hex(4)
    actor = users(:user)
    victim = User.create!(
      name: "DirectVictim #{hex}",
      username: "directvictim#{hex}",
      email: "direct.secret.#{hex}@confidential.example.org",
      email_verified: true
    )
    unverified_pending = User.create!(
      name: nil,
      username: "pendingplaceholder#{hex}",
      email: "pending.placeholder.#{hex}@confidential.example.org",
      email_verified: false
    )
    @group.add_member!(victim, inviter: @admin)
    Membership.create!(group: @group, user: unverified_pending, inviter: @admin, accepted_at: nil)

    direct_discussion = DiscussionService.create(
      params: { title: "Actor direct thread #{hex}" },
      actor: actor
    )
    direct_poll = PollService.create(
      params: {
        title: "Actor direct poll #{hex}",
        poll_type: "proposal",
        specified_voters_only: true,
        poll_option_names: [ "Agree", "Disagree" ],
        opening_at: Time.current,
        closing_at: 2.days.from_now
      },
      actor: actor
    )

    sign_in actor
    get :search, params: { topic_id: direct_discussion.topic_id, q: "DirectVictim #{hex}" }
    assert_response :success
    serialized_victim = response.parsed_body.fetch("users").find { |u| u["id"] == victim.id }
    assert_not_nil serialized_victim
    refute serialized_victim.key?("email")
    refute_includes response.body, victim.email

    get :search, params: { topic_id: direct_discussion.topic_id, q: "direct.secret.#{hex}" }
    assert_response :success
    assert_empty response.parsed_body.fetch("users")

    post :create, params: { topic_id: direct_discussion.topic_id, recipient_user_ids: [ victim.id, unverified_pending.id ] }
    assert_response :success
    refute_includes response.body, victim.email
    refute_includes response.body, unverified_pending.email
    refute direct_discussion.topic.topic_readers.exists?(user_id: unverified_pending.id)

    post :create, params: { poll_id: direct_poll.id, recipient_user_ids: [ unverified_pending.id ], notify_recipients: false }
    assert_response :success
    refute_includes response.body, unverified_pending.email
    refute direct_poll.topic.topic_readers.exists?(user_id: unverified_pending.id)

    # Inviting a brand-new guest by email still returns their email to the inviter.
    new_guest_email = "new.direct.guest.#{hex}@example.org"
    post :create, params: { poll_id: direct_poll.id, recipient_emails: [ new_guest_email ] }
    assert_response :success
    assert_includes response.body, new_guest_email
  end

  test "subgroup admin search and audience do not expose parent group member emails" do
    hex = SecureRandom.hex(4)
    subgroup = groups(:subgroup)
    subgroup_admin = users(:user)
    subgroup.membership_for(subgroup_admin).update!(admin: true)

    parent_only_member = User.create!(
      name: "ParentOnly #{hex}",
      username: "parentonly#{hex}",
      email: "parentonly.secret.#{hex}@confidential.example.org",
      email_verified: true
    )
    @group.add_member!(parent_only_member, inviter: @admin)

    sign_in subgroup_admin
    get :search, params: { group_id: subgroup.id, q: "ParentOnly #{hex}" }
    assert_response :success
    serialized = response.parsed_body.fetch("users").find { |u| u["id"] == parent_only_member.id }
    assert_not_nil serialized
    refute serialized.key?("email")

    get :search, params: { group_id: subgroup.id, q: "parentonly.secret.#{hex}" }
    assert_response :success
    assert_empty response.parsed_body.fetch("users")

    get :audience, params: { group_id: subgroup.id, recipient_audience: "group-#{@group.id}", exclude_members: 1 }
    assert_response :success
    serialized_audience_user = response.parsed_body.fetch("users").find { |u| u["id"] == parent_only_member.id }
    assert_not_nil serialized_audience_user
    refute serialized_audience_user.key?("email")
    refute_includes response.body, parent_only_member.email
  end

  test "group create omits email for pending verified cross-org invitees but shows email for new unverified invitees" do
    hex = SecureRandom.hex(4)
    other_group = groups(:alien_group)
    other_group.add_member!(@admin)
    victim = User.create!(
      name: "PendingCrossOrg #{hex}",
      username: "pendingcrossorg#{hex}",
      email: "pending.crossorg.#{hex}@confidential.example.org",
      email_verified: true
    )
    other_group.add_member!(victim)

    sign_in @admin
    post :create, params: { group_id: @group.id, recipient_user_ids: [ victim.id ] }
    assert_response :success
    membership = response.parsed_body.fetch("memberships").find { |m| m["user_id"] == victim.id }
    assert_not_nil membership
    refute membership.key?("user_email")
    refute_includes response.body, victim.email

    new_email = "brand.new.#{hex}@example.org"
    post :create, params: { group_id: @group.id, recipient_emails: [ new_email ] }
    assert_response :success
    new_membership = response.parsed_body.fetch("memberships").first
    assert_equal new_email, new_membership.fetch("user_email")

    invited_user = User.find_by!(email: new_email)
    assert_nil invited_user.username
    serialized_for_member = AuthorSerializer.new(invited_user, scope: { current_user_id: users(:user).id }).as_json(root: false)
    assert_nil serialized_for_member[:username]
    assert_equal "Invited user", serialized_for_member[:placeholder_name]
    refute_includes serialized_for_member.to_json, "example.org"
    refute_includes serialized_for_member.to_json, "brand.new"
  end
end
