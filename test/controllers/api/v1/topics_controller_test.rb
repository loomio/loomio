require "test_helper"

class Api::V1::TopicsControllerTest < ActionController::TestCase
  setup do
    @user = users(:user)
    @admin = users(:admin)
    @alien = users(:alien)
    @group = groups(:group)
    @discussion = discussions(:discussion)
    @topic = @discussion.topic
  end

  # Test index action
  test "compact topics retain membership notification defaults without serializing groups" do
    viewer = users(:member_normal)
    @group.membership_for(viewer).update!(volume_email: :quiet, volume_push: :loud)
    TopicReader.where(user: viewer, topic: @topic).delete_all
    sign_in viewer

    get :index, params: {group_id: @group.id, exclude_types: 'group'}

    assert_response :success
    json = response.parsed_body
    row = json.fetch('topics').find { |topic| topic['id'] == @topic.id }
    assert_equal 'quiet', row.fetch('reader_volume_email')
    assert_equal 'loud', row.fetch('reader_volume_push')
    refute json.key?('groups')
  end

  test 'only thread and group admins can change attachment and sequential-poll restrictions' do
    %i[member_normal guest_normal alien server_admin admin guest_admin_normal].each do |role|
      @topic.update!(attachments_admin_only: false, polls_one_at_a_time: false)
      sign_in users(role)
      put :update, params: {id: @topic.id, topic: {attachments_admin_only: true, polls_one_at_a_time: true}}
      allowed = %i[admin guest_admin_normal].include?(role)
      assert_response allowed ? :success : :forbidden, role.to_s
      assert_equal allowed, @topic.reload.attachments_admin_only?, role.to_s
      assert_equal allowed, @topic.polls_one_at_a_time?, role.to_s
      if allowed
        serialized = response.parsed_body.fetch('topics').find { |topic| topic['id'] == @topic.id }
        assert_equal true, serialized.fetch('attachments_admin_only')
        assert_equal true, serialized.fetch('polls_one_at_a_time')
      end
    end
  end

  test "index responds with success for logged out users" do
    get :index

    assert_response :success
  end

  test "index returns topics for current user groups" do
    sign_in @user

    get :index

    assert_response :success
    json = JSON.parse(response.body)
    topic_ids = json['topics'].map { |t| t['id'] }
    assert_includes topic_ids, @topic.id
  end

  test "index skips a topic whose thread no longer exists" do
    sign_in @user
    Discussion.where(id: @discussion.id).delete_all

    get :index, params: { group_id: @group.id }

    assert_response :success
    assert_not_includes JSON.parse(response.body)['topics'].map { |t| t['id'] }, @topic.id
  end

  test "index serializes without record cache fallbacks" do
    sign_in @user
    reaction = Reaction.create!(reactable: @discussion, user: @admin, reaction: '👍')

    assert_no_record_cache_fallbacks do
      get :index
    end

    assert_response :success
    assert_includes response.parsed_body.fetch('reactions').pluck('id'), reaction.id
  end

  test "index does not return topics from groups user is not a member of" do
    sign_in @alien

    get :index

    assert_response :success
    json = JSON.parse(response.body)
    topic_ids = json['topics'].map { |t| t['id'] }
    refute_includes topic_ids, @topic.id
  end

  test "markdown does not return a topic the user cannot view" do
    secret_discussion = discussions(:alien_discussion)
    secret_discussion.update!(title: "Private markdown security marker")
    sign_in @user

    get :markdown, params: {id: secret_discussion.topic.id}

    assert_response :forbidden
    refute_includes response.body, "Private markdown security marker"
  end

  test "markdown is available before the reader votes" do
    poll = PollService.create(
      params: {topic_id: @topic.id, title: "Hidden until vote", poll_type: "proposal",
               poll_option_names: ["Agree", "Disagree"], opening_at: Time.current, closing_at: 3.days.from_now, hide_results: "until_vote"},
      actor: @admin
    )
    sign_in @user

    get :markdown, params: {id: @topic.id}
    assert_response :success

    stance = poll.stances.latest.find_by!(participant_id: @user.id)
    stance.choice = "Agree"
    StanceService.create(stance: stance, actor: @user)

    get :markdown, params: {id: @topic.id}
    assert_response :success
  end

  test "markdown is available while results are hidden until the poll closes" do
    PollService.create(
      params: {topic_id: @topic.id, title: "Hidden until closed", poll_type: "proposal",
               poll_option_names: ["Agree", "Disagree"], opening_at: Time.current, closing_at: 3.days.from_now, hide_results: "until_closed"},
      actor: @admin
    )
    sign_in @user

    get :markdown, params: {id: @topic.id}

    assert_response :success
  end

  test "mark as read does not return a topic after guest access is revoked" do
    secret_discussion = discussions(:alien_discussion)
    secret_discussion.update!(title: "Private mark read security marker")
    TopicReader.create!(
      user: @user,
      topic: secret_discussion.topic,
      volume_email: "normal",
      volume_push: "quiet",
      guest: true,
      revoked_at: 1.minute.ago
    )
    sign_in @user

    patch :mark_as_read, params: {id: secret_discussion.topic.id, ranges: [[0, 1]]}

    assert_response :forbidden
    refute_includes response.body, "Private mark read security marker"
  end

  test "index only includes public topics when a group is requested" do
    public_group = groups(:public_group)
    hex = SecureRandom.hex(4)
    public_author = User.create!(name: "publictopic#{hex}", email: "publictopic#{hex}@example.com", username: "publictopic#{hex}")
    public_group.add_admin!(public_author)
    discussion = DiscussionService.build(params: {
      title: "Public topic #{hex}",
      group_id: public_group.id,
      private: false,
      description_format: "html"
    }, actor: public_author)
    discussion.save(validate: false)
    discussion.create_missing_created_topic_item!

    sign_in @alien
    get :index
    assert_response :success
    topic_ids = JSON.parse(response.body)['topics'].map { |t| t['id'] }
    refute_includes topic_ids, discussion.topic.id

    get :index, params: { group_id: public_group.id }
    assert_response :success
    topic_ids = JSON.parse(response.body)['topics'].map { |t| t['id'] }
    assert_includes topic_ids, discussion.topic.id
  end

  test "index returns guest topics" do
    sign_in @alien
    @topic.add_guest!(@alien, @admin)

    get :index

    assert_response :success
    json = JSON.parse(response.body)
    topic_ids = json['topics'].map { |t| t['id'] }
    assert_includes topic_ids, @topic.id
  end

  test "index orders by last_activity_at desc" do
    sign_in @user
    older = DiscussionService.create(params: { title: "Older", group_id: @group.id }, actor: @admin)
    newer = DiscussionService.create(params: { title: "Newer", group_id: @group.id }, actor: @admin)
    older.topic.update_column(:last_activity_at, 2.days.ago)
    newer.topic.update_column(:last_activity_at, 1.minute.ago)

    get :index

    json = JSON.parse(response.body)
    topic_ids = json['topics'].map { |t| t['id'] }
    older_idx = topic_ids.index(older.topic.id)
    newer_idx = topic_ids.index(newer.topic.id)
    assert newer_idx < older_idx, "newer topic should appear before older topic"
  end

  test "index respects per param" do
    sign_in @user

    get :index, params: { per: 1 }

    json = JSON.parse(response.body)
    assert_equal 1, json['topics'].count
  end

  test "index returns total topic count in meta" do
    sign_in @user
    DiscussionService.create(params: { title: "Another discussion", group_id: @group.id }, actor: @admin)

    get :index, params: { group_id: @group.id, topicable_type: 'Discussion', per: 1 }

    json = JSON.parse(response.body)
    assert_equal 1, json['topics'].count
    assert_operator json['meta']['total'], :>, json['topics'].count
  end

  test "index respects from param" do
    sign_in @user

    get :index
    all_json = JSON.parse(response.body)
    all_ids = all_json['topics'].map { |t| t['id'] }

    get :index, params: { from: 1 }
    offset_json = JSON.parse(response.body)
    offset_ids = offset_json['topics'].map { |t| t['id'] }

    assert_equal all_ids[1], offset_ids[0] if all_ids.length > 1
  end

  test "index excludes topics with discarded discussions" do
    sign_in @user
    discussion = DiscussionService.create(params: { title: "Soon discarded", group_id: @group.id }, actor: @admin)
    topic_id = discussion.topic.id
    TopicService.discard(topic: discussion.topic, actor: @admin)

    get :index

    json = JSON.parse(response.body)
    topic_ids = json['topics'].map { |t| t['id'] }
    refute_includes topic_ids, topic_id
  end

  test "index excludes topics with discarded polls" do
    sign_in @user
    poll = PollService.create(params: {
      title: "Soon discarded",
      poll_type: "proposal",
      opening_at: Time.current, closing_at: 3.days.from_now,
      group_id: @group.id,
      poll_option_names: %w[agree disagree abstain]
    }, actor: @admin)
    topic_id = poll.topic.id
    TopicService.discard(topic: poll.topic, actor: @admin)

    get :index

    json = JSON.parse(response.body)
    topic_ids = json['topics'].map { |t| t['id'] }
    refute_includes topic_ids, topic_id
  end

  test "tags updates opening assignments and returns their colors immediately" do
    sign_in @admin
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: ['urgent', 'new'] }

    assert_response :success
    assert_equal ['new', 'urgent'], @topic.reload.tags
    json = JSON.parse(response.body)
    assert_equal ['new', 'urgent'], json.fetch('topics').find { |row| row['id'] == @topic.id }.fetch('tags')
    assert_equal ['new', 'urgent'], @topic.topicable.created_topic_item.tags
    assert_not json.fetch('topics').find { |row| row['id'] == @topic.id }.key?('root_tags')
    %w[new urgent].each do |name|
      tag = @group.tags.find_by!(name: name)
      assert_includes Tag::COLORS, tag.color
      assert_equal tag.color, json.fetch('tags').find { |row| row['id'] == tag.id }.fetch('color')
    end
  end

  test "tags can clear all topic tags" do
    sign_in @admin
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: [] }

    assert_response :success
    assert_equal [], @topic.reload.tags
    assert_empty @topic.topicable.created_topic_item.tags
  end

  test "tags can be updated by users who can edit the topicable" do
    poll = PollService.create(params: {
      title: "Topicable tags #{SecureRandom.hex(4)}",
      poll_type: "proposal",
      group_id: @group.id,
      specified_voters_only: true,
      opening_at: Time.current, closing_at: 5.days.from_now,
      poll_option_names: ["Agree", "Disagree"]
    }, actor: @admin)
    sign_in @admin

    patch :tags, params: { id: poll.topic.id, tags: ['poll-tag'] }

    assert_response :success
    assert_equal ['poll-tag'], poll.topic.reload.tags
  end

  test "tags can be updated by members who can edit discussions" do
    @group.update!(members_can_edit_discussions: true)
    sign_in @user
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: ['new', 'urgent'] }

    assert_response :success
    assert_equal ['new', 'urgent'], @topic.reload.tags
  end

  test "members can apply existing tags when members cannot create tags" do
    @group.update!(members_can_edit_discussions: true, members_can_create_tags: false)
    Tag.find_or_create_by!(group: @group, name: 'apple')
    Tag.find_or_create_by!(group: @group, name: 'banana')
    sign_in @user
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: ['apple', 'banana'] }

    assert_response :success
    assert_equal ['apple', 'banana'], @topic.reload.tags
  end

  test "disallowed tag names are dropped when members cannot create tags" do
    @group.update!(members_can_edit_discussions: true, members_can_create_tags: false)
    sign_in @user
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: ['new'] }

    assert_response :success
    assert_empty @topic.reload.tags
    assert_not Tag.exists?(group: @group, name: 'new')
  end

  test "admins can create new tags when members cannot create tags" do
    @group.update!(members_can_create_tags: false)
    sign_in @admin
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: ['new'] }

    assert_response :success
    assert_equal ['new'], @topic.reload.tags
  end

  test "tags cannot be updated by members who cannot edit discussions" do
    @group.update!(members_can_edit_discussions: false)
    sign_in @user
    @topic.topicable.created_topic_item.update!(tags: ['old'])

    patch :tags, params: { id: @topic.id, tags: ['new'] }

    assert_response :forbidden
    assert_equal ['old'], @topic.reload.tags
  end

  # Test dismiss action
  test "dismiss updates dismissed_at" do
    sign_in @user
    reader = TopicReader.for(user: @user, topic: @topic)
    reader.update(volume_email: TopicReader.volume_emails[:normal])

    patch :dismiss, params: { id: @topic.id }

    assert_response :success
    assert_not_nil reader.reload.dismissed_at
  end

  # Test recall action
  test "recall updates dismissed_at to be nil" do
    sign_in @user
    reader = TopicReader.for(user: @user, topic: @topic)
    reader.update(volume_email: TopicReader.volume_emails[:normal], dismissed_at: 1.day.ago)

    patch :recall, params: { id: @topic.id }

    assert_response :success
    assert_nil reader.reload.dismissed_at
  end

  # Test lock action
  test "allows admins to lock a thread" do
    sign_in @admin

    patch :lock, params: { id: @topic.id }

    assert_response :success
    assert_not_nil @topic.reload.locked_at
  end

  test "does not allow non-members to lock a thread" do
    sign_in @alien

    patch :lock, params: { id: @topic.id }

    assert_response :forbidden
  end

  test "does not allow logged out users to lock a thread" do
    patch :lock, params: { id: @topic.id }

    assert_response :unauthorized
  end

  # Test unlock action
  test "allows admins to unlock a thread" do
    @topic.update!(locked_at: 1.day.ago)
    sign_in @admin

    patch :unlock, params: { id: @topic.id }

    assert_response :success
    assert_nil @topic.reload.locked_at
  end

  test "does not allow non-members to unlock a thread" do
    @topic.update!(locked_at: 1.day.ago)
    sign_in @alien

    patch :unlock, params: { id: @topic.id }

    assert_response :forbidden
  end

  # Test pin action
  test "allows admins to pin a thread" do
    sign_in @admin

    patch :pin, params: { id: @topic.id }

    assert_response :success
    assert_not_nil @topic.reload.pinned_at
  end

  test "allows admins to unpin a thread" do
    @topic.update!(pinned_at: Time.now)
    sign_in @admin

    patch :unpin, params: { id: @topic.id }

    assert_response :success
    assert_nil @topic.reload.pinned_at
  end

  test "does not allow non-members to pin a thread" do
    sign_in @alien

    patch :pin, params: { id: @topic.id }

    assert_response :forbidden
  end

  # Test mark_as_read action
  test "marks a topic as read with range string" do
    discussion = DiscussionService.create(params: { title: "Unread", group_id: @group.id }, actor: @admin)
    comment = CommentService.create(comment: Comment.new(body: "hello", parent: discussion, author: @admin), actor: @admin)
    sign_in @user

    patch :mark_as_read, params: { id: discussion.topic.id, ranges: "1-1" }

    assert_response :success
    reader = TopicReader.for(user: @user, topic: discussion.topic)
    assert_equal [[1, 1]], reader.read_ranges
  end

  test "marks a topic as read with multi-range string" do
    discussion = DiscussionService.create(params: { title: "Unread", group_id: @group.id }, actor: @admin)
    3.times { CommentService.create(comment: Comment.new(body: "hello", parent: discussion, author: @admin), actor: @admin) }
    sign_in @user

    patch :mark_as_read, params: { id: discussion.topic.id, ranges: "1-2,3-3" }

    assert_response :success
    reader = TopicReader.for(user: @user, topic: discussion.topic)
    assert_equal [[1, 3]], reader.read_ranges
  end

  test "does not allow non-members to mark as read" do
    sign_in @alien

    patch :mark_as_read, params: { id: @topic.id, ranges: "1-1" }

    assert_response :forbidden
  end

  # Test mark_as_seen action
  test "marks a topic as seen" do
    discussion = DiscussionService.create(params: { title: "Unseen", group_id: @group.id }, actor: @admin)
    sign_in @user

    assert_difference '@user.topic_readers.count', 1 do
      patch :mark_as_seen, params: { id: discussion.topic.id }
    end

    dr = TopicReader.last
    assert_equal discussion, dr.topic.topicable
    assert_not_nil dr.last_read_at
    assert_equal 1, dr.read_items_count  # root topic_item (sequence_id 0) is marked as read
  end

  test "does not allow non-users to mark topics as seen" do
    patch :mark_as_seen, params: { id: @topic.id }

    assert_response :unauthorized
  end

  # Test set_volume action
  test "sets the volume of a topic" do
    sign_in @user
    reader = TopicReader.for(user: @user, topic: @topic)
    reader.update(volume_email: :loud, volume_push: :quiet)

    patch :set_volume, params: { id: @topic.id, volume_email: :quiet, volume_push: :normal }

    assert_response :success
    assert_equal :quiet, reader.reload.volume_email.to_sym
    assert_equal :normal, reader.volume_push.to_sym
  end

  test "sets email volume without changing push volume when push is omitted" do
    sign_in @user
    reader = TopicReader.for(user: @user, topic: @topic)
    reader.update!(volume_email: :loud, volume_push: :normal)

    patch :set_volume, params: { id: @topic.id, volume_email: :quiet }

    assert_response :success
    assert_equal :quiet, reader.reload.volume_email.to_sym
    assert_equal :normal, reader.volume_push.to_sym
  end

  test "does not update volume for unauthorized topic" do
    sign_in @user

    patch :set_volume, params: { id: discussions(:alien_discussion).topic.id, volume_email: :quiet, volume_push: :quiet }

    refute_equal 200, response.status
  end

  # Test history action
  test "history returns readers and sideloaded users" do
    sign_in @admin
    TopicReader.find_or_initialize_by(user: @user, topic: @topic).update!(last_read_at: 1.hour.ago, volume_email: :normal)

    get :history, params: { id: @topic.id }

    assert_response :success
    json = JSON.parse(response.body)
    assert_includes json['data'].map { |r| r['user_id'] }, @user.id
    assert_includes json['users'].map { |u| u['id'] }, @user.id
  end

  test "history returns uploaded reader avatars" do
    blob = ActiveStorage::Blob.create_and_upload!(
      io: StringIO.new("avatar"),
      filename: "avatar.png",
      content_type: "image/png"
    )
    @user.uploaded_avatar.attach(blob)
    @user.update!(avatar_kind: "uploaded")
    TopicReader.find_or_initialize_by(user: @user, topic: @topic)
               .update!(last_read_at: 1.hour.ago, volume_email: :normal)
    sign_in @admin

    get :history, params: { id: @topic.id }

    assert_response :success
    user = JSON.parse(response.body)["users"].find { |candidate| candidate["id"] == @user.id }
    assert_includes user.fetch("thumb_url"), "/rails/active_storage/representations/"
  end

  test "history excludes readers who have not read the topic" do
    sign_in @admin
    TopicReader.where(user: @user, topic: @topic).delete_all

    get :history, params: { id: @topic.id }

    assert_response :success
    json = JSON.parse(response.body)
    refute_includes json['data'].map { |r| r['user_id'] }, @user.id
  end

  test "history returns 403 when topic has an anonymous poll" do
    sign_in @user
    PollService.create(params: {
      title: "Secret vote",
      poll_type: "proposal",
      topic_id: @topic.id,
      anonymous: true,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: @admin)

    get :history, params: { id: @topic.id }

    assert_response :forbidden
  end

  test "discarded anonymous polls keep history private across the access matrix" do
    [:discussion_topic, :public_discussion_topic].each do |fixture|
      topic = topics(fixture)
      actor = topic.topicable.author
      topic.group.add_admin!(actor) if fixture == :public_discussion_topic
      poll = PollService.create(params: {
        title: "Discarded secret vote", poll_type: "proposal", topic_id: topic.id,
        anonymous: true, poll_option_names: %w[agree disagree], opening_at: Time.current, closing_at: 1.day.from_now
      }, actor: actor)
      PollService.discard(poll: poll, actor: actor)
      assert poll.reload.discarded?

      users(:user, :admin, :server_admin, :alien, :guest_normal, :guest_admin_normal, :non_guest_loud,
            :former_guest_loud, :former_member_loud, :inactive_member_loud).each do |viewer|
        sign_in viewer
        get :history, params: { id: topic.id }
        assert_response(viewer.active? ? :forbidden : :unauthorized)
        assert_not JSON.parse(response.body).key?('data'), "#{fixture}: #{viewer.id}"
        sign_out viewer
      end
      get :history, params: { id: topic.id }
      assert_response :unauthorized
    end
  end

  test "history denied to non-members" do
    sign_in @alien

    get :history, params: { id: @topic.id }

    assert_response :forbidden
  end

  test "history requires sign in" do
    get :history, params: { id: @topic.id }

    assert_response :unauthorized
  end

  test "index filters direct and authored threads by participant_id without leaking private threads" do
    shared_direct = DiscussionService.create(
      params: { title: "Shared direct", recipient_user_ids: [@user.id] },
      actor: @admin
    ).topic
    other_direct = DiscussionService.create(
      params: { title: "Other direct", recipient_user_ids: [@alien.id] },
      actor: @admin
    ).topic
    unshared_direct = DiscussionService.create(
      params: { title: "Unshared direct", recipient_user_ids: [@alien.id] },
      actor: @user
    ).topic
    authored_group_topic = DiscussionService.create(
      params: { title: "Admin group thread", group_id: @group.id },
      actor: @admin
    ).topic

    sign_in @user

    # Direct-only with @admin: only shared_direct
    get :index, params: { direct: 1, participant_id: @admin.id }
    assert_response :success
    direct_ids = JSON.parse(response.body)['topics'].map { |t| t['id'] }
    assert_includes direct_ids, shared_direct.id
    refute_includes direct_ids, other_direct.id
    refute_includes direct_ids, unshared_direct.id
    refute_includes direct_ids, authored_group_topic.id

    # All threads with @admin: includes shared_direct and authored_group_topic, never other_direct
    get :index, params: { participant_id: @admin.id }
    assert_response :success
    all_ids = JSON.parse(response.body)['topics'].map { |t| t['id'] }
    assert_includes all_ids, shared_direct.id
    assert_includes all_ids, authored_group_topic.id
    refute_includes all_ids, other_direct.id
    refute_includes all_ids, unshared_direct.id
  end
end
