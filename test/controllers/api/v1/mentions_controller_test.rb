require 'test_helper'

class Api::V1::MentionsControllerTest < ActionController::TestCase
  test "returns unauthorized json when signed out" do
    topic = topics(:discussion_topic)

    get :index, params: { topic_id: topic.id }
    assert_response :unauthorized
    assert_kind_of Hash, JSON.parse(response.body)

    get :count, params: { topic_id: topic.id, handles_cmr: users(:admin).username }
    assert_response :unauthorized
    assert_kind_of Hash, JSON.parse(response.body)
  end

  test "public topic members cannot be enumerated by non-members" do
    sign_in users(:alien)

    get :index, params: { topic_id: topics(:public_discussion_topic).id, q: '' }, format: :json

    assert_response :forbidden
    assert_kind_of Hash, JSON.parse(response.body)

    get :count, params: {
      topic_id: topics(:public_discussion_topic).id,
      handles_cmr: users(:admin).username
    }
    assert_response :forbidden
    assert_kind_of Hash, JSON.parse(response.body)
  end

  test "unverified direct-topic participants can use mention autocomplete" do
    participant = User.create!(
      name: 'Direct participant',
      email: "direct-participant-#{SecureRandom.hex(4)}@example.com",
      username: "directparticipant#{SecureRandom.hex(4)}",
      email_verified: false
    )
    discussion = DiscussionService.create(
      params: { title: "Direct mentions #{SecureRandom.hex(4)}" },
      actor: users(:admin)
    )
    TopicReader.for(user: participant, topic: discussion.topic).update!(guest: true)

    sign_in participant
    get :index, params: { topic_id: discussion.topic_id }

    assert_response :success
  end

  test "direct-topic outsiders cannot use mention autocomplete" do
    discussion = DiscussionService.create(
      params: { title: "Private direct mentions #{SecureRandom.hex(4)}" },
      actor: users(:admin)
    )

    sign_in users(:alien)
    get :index, params: { topic_id: discussion.topic_id }

    assert_response :forbidden
  end

  test "returns something when signed in" do
    user = users(:admin)
    topic = topics(:discussion_topic)

    sign_in user
    get :index, params: { topic_id: topic.id }
    assert_response :success
  end

  test "returns groups for topic" do
    user = users(:admin)
    group = groups(:group)
    topic = topics(:discussion_topic)

    sign_in user
    get :index, params: { topic_id: topic.id }
    assert_response :success

    rows = JSON.parse(response.body)
    handles = rows.filter_map { |row| row['handle'] }
    assert_equal group.handle, handles.first
    assert_includes handles, group.handle
  end

  test "returns groups for group" do
    user = users(:admin)
    group = groups(:group)

    sign_in user
    get :index, params: { group_id: group.id }
    assert_response :success

    rows = JSON.parse(response.body)
    handles = rows.filter_map { |row| row['handle'] }
    assert_includes handles, group.handle
  end


  test "returns no group if not allowed to announce" do
    user = users(:user)
    group = Group.create!(
      name: "Private Group",
      handle: "private-group",
      members_can_announce: false
    )
    group.add_member! user

    discussion = DiscussionService.create(params: { title: "Mentions #{SecureRandom.hex(4)}", group_id: group.id }, actor: user)

    sign_in user
    get :index, params: { topic_id: discussion.topic_id }
    assert_response :success

    rows = JSON.parse(response.body)
    handles = rows.filter_map { |row| row['handle'] }
    refute_includes handles, group.handle

    get :count, params: { topic_id: discussion.topic_id, handles_cmr: group.handle }
    assert_response :success
    assert_equal 0, JSON.parse(response.body)["count"]
  end

  test "returns users for group" do
    signed_in_user = users(:admin)
    mentioned_user = User.create!(
      name: "Quorum McGee",
      email: "quorum-mcgee@example.com",
      username: "quorummcgee",
      email_verified: true
    )

    other_user = User.create!(
      name: "Other User",
      email: "othergroupmentions@example.com",
      username: "othergroupmentions",
      email_verified: true
    )

    group = groups(:group)
    group.add_member! mentioned_user

    sign_in signed_in_user
    get :index, params: { group_id: group.id, q: 'quor' }
    assert_response :success

    rows = JSON.parse(response.body)
    handles = rows.filter_map { |row| row['handle'] }

    assert_includes handles, mentioned_user.username
    refute_includes handles, other_user.username

    user_row = rows.find { |row| row['handle'] == mentioned_user.username }
    assert_equal mentioned_user.id, user_row['id']
    assert_equal mentioned_user.avatar_kind, user_row['avatar_kind']
    assert_equal mentioned_user.avatar_initials, user_row['avatar_initials']
    assert user_row.key?('thumb_url')
  end

  test "returns users for topic" do
    admin = users(:admin)
    user = users(:user)

    other_user = User.create!(
      name: "Other User",
      email: "othermentions@example.com",
      username: "othermentions",
      password_digest: "$2a$12$K3E5h0VGlqmXL8HqWw7mIe3qP0XjQSfZ1jK4PqYX7Qq5N9YK6L4/K",
      email_verified: true
    )

    topic = topics(:discussion_topic)

    sign_in user
    get :index, params: { topic_id: topic.id }
    assert_response :success

    rows = JSON.parse(response.body)
    handles = rows.filter_map { |row| row['handle'] }

    refute_includes handles, user.username
    assert_includes handles, admin.username
    refute_includes handles, other_user.username

    get :index, params: { topic_id: topic.id, q: user.username }
    assert_response :success

    handles = JSON.parse(response.body).map { |row| row['handle'] }
    assert_includes handles, user.username
  end

  test "returns recently active topic members first" do
    older_user = User.create!(
      name: "Older participant",
      email: "older-participant-#{SecureRandom.hex(4)}@example.com",
      username: "olderparticipant#{SecureRandom.hex(4)}",
      email_verified: true
    )
    newer_user = User.create!(
      name: "Newer participant",
      email: "newer-participant-#{SecureRandom.hex(4)}@example.com",
      username: "newerparticipant#{SecureRandom.hex(4)}",
      email_verified: true
    )
    group = groups(:group)
    group.add_member! older_user
    group.add_member! newer_user
    discussion = DiscussionService.create(
      params: { title: "Recent mentions #{SecureRandom.hex(4)}", group_id: group.id },
      actor: users(:admin)
    )
    CommentService.create(
      comment: Comment.new(parent: discussion, body: "Older comment"),
      actor: older_user
    )
    CommentService.create(
      comment: Comment.new(parent: discussion, body: "Newer comment"),
      actor: newer_user
    )

    sign_in users(:admin)
    get :index, params: { topic_id: discussion.topic_id }

    assert_response :success
    handles = JSON.parse(response.body).map { |row| row['handle'] }
    assert_operator handles.index(newer_user.username), :<, handles.index(older_user.username)
  end

  test "counts unique recipients across user and group mentions" do
    hex = SecureRandom.hex(4)
    group = Group.create!(
      name: "Mention count #{hex}",
      handle: "mentioncount#{hex}",
      members_can_announce: true
    )
    actor = User.create!(
      name: "Mention actor",
      email: "mention-actor-#{hex}@example.com",
      username: "mentionactor#{hex}",
      email_verified: true
    )
    muted_user = User.create!(
      name: "Muted mention",
      email: "muted-mention-#{hex}@example.com",
      username: "mutedmention#{hex}",
      email_verified: true
    )
    group_user = User.create!(
      name: "Group mention",
      email: "group-mention-#{hex}@example.com",
      username: "groupmention#{hex}",
      email_verified: true
    )
    [actor, muted_user, group_user].each { |user| group.add_member!(user) }
    group.add_admin!(actor)
    group.membership_for(muted_user).update!(volume_email: :quiet)
    discussion = DiscussionService.create(
      params: { title: "Mention count #{hex}", group_id: group.id },
      actor:
    )

    sign_in actor
    get :count, params: {
      topic_id: discussion.topic_id,
      handles_cmr: [group.handle, muted_user.username, group_user.username, actor.username].join(",")
    }

    assert_response :success
    assert_equal 3, JSON.parse(response.body)["count"]

    get :count, params: {
      group_id: group.id,
      handles_cmr: [group.handle, muted_user.username, group_user.username, actor.username].join(",")
    }

    assert_response :success
    assert_equal 3, JSON.parse(response.body)["count"]

    get :count, params: {
      topic_id: discussion.topic_id,
      handles_cmr: group.handle
    }

    assert_response :success
    assert_equal 2, JSON.parse(response.body)["count"]
  end

  test "count excludes users and groups already notified on a saved comment" do
    hex = SecureRandom.hex(4)
    group = Group.create!(
      name: "Mention edit #{hex}",
      handle: "mentionedit#{hex}",
      members_can_announce: true
    )
    actor = User.create!(
      name: "Edit actor",
      email: "edit-actor-#{hex}@example.com",
      username: "editactor#{hex}",
      email_verified: true
    )
    already_mentioned = User.create!(
      name: "Already mentioned",
      email: "already-mentioned-#{hex}@example.com",
      username: "alreadymentioned#{hex}",
      email_verified: true
    )
    newly_mentioned = User.create!(
      name: "Newly mentioned",
      email: "newly-mentioned-#{hex}@example.com",
      username: "newlymentioned#{hex}",
      email_verified: true
    )
    [actor, already_mentioned, newly_mentioned].each { |user| group.add_member!(user) }
    group.add_admin!(actor)
    discussion = DiscussionService.create(
      params: { title: "Mention edit #{hex}", group_id: group.id },
      actor:
    )
    comment = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: "Hello @#{already_mentioned.username}",
        body_format: "md"
      ),
      actor:
    )

    sign_in actor
    get :count, params: {
      topic_id: discussion.topic_id,
      comment_id: comment.id,
      handles_cmr: already_mentioned.username
    }
    assert_response :success
    assert_equal 0, JSON.parse(response.body)["count"]

    get :count, params: {
      topic_id: discussion.topic_id,
      comment_id: comment.id,
      handles_cmr: [already_mentioned.username, newly_mentioned.username].join(",")
    }
    assert_response :success
    assert_equal 1, JSON.parse(response.body)["count"]

    group_comment = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: "Hello @#{group.handle}",
        body_format: "md"
      ),
      actor:
    )

    get :count, params: {
      topic_id: discussion.topic_id,
      comment_id: group_comment.id,
      handles_cmr: group.handle
    }
    assert_response :success
    assert_equal 0, JSON.parse(response.body)["count"]

    sign_in users(:alien)
    get :count, params: {
      topic_id: discussion.topic_id,
      comment_id: comment.id,
      handles_cmr: newly_mentioned.username
    }
    assert_response :forbidden
  end

  test "returns filtered results" do
    filtered_user = User.create!(
      name: "aaidan",
      email: "aaidan@example.com",
      username: "aaidan",
      email_verified: true
    )

    search_user = User.create!(
      name: "frank",
      email: "frank@example.com",
      username: "frank",
      email_verified: true
    )

    group = groups(:group)
    group.add_member! filtered_user
    group.add_member! search_user

    discussion = DiscussionService.create(params: { title: "Filter #{SecureRandom.hex(4)}", group_id: group.id }, actor: filtered_user)

    sign_in search_user
    get :index, params: { topic_id: discussion.topic_id, q: 'aa' }
    assert_response :success

    rows = JSON.parse(response.body)
    handles = rows.filter_map { |row| row['handle'] }

    assert_equal 1, handles.length
    assert_includes handles, filtered_user.username
    refute_includes handles, search_user.username
  end

  test "returns discussions and standalone polls in the same organization, including current topic and excluding embedded polls" do
    group = groups(:group)
    subgroup = groups(:subgroup)
    admin = users(:admin)
    current_topic = topics(:discussion_topic)

    sibling_discussion = DiscussionService.create(
      params: { title: "Sibling Discussion #{SecureRandom.hex(4)}", group_id: group.id },
      actor: admin
    )
    standalone_poll = PollService.create(
      params: {
        title: "Standalone Poll #{SecureRandom.hex(4)}",
        poll_type: "proposal",
        opening_at: Time.current, closing_at: 2.days.from_now,
        group_id: group.id
      },
      actor: admin
    )
    embedded_poll = PollService.create(
      params: {
        title: "Embedded Poll #{SecureRandom.hex(4)}",
        poll_type: "proposal",
        opening_at: Time.current, closing_at: 2.days.from_now,
        topic_id: sibling_discussion.topic_id
      },
      actor: admin
    )
    discarded_discussion = DiscussionService.create(
      params: { title: "Discarded Discussion #{SecureRandom.hex(4)}", group_id: group.id },
      actor: admin
    )
    discarded_discussion.discard!

    sign_in admin
    get :index, params: { topic_id: current_topic.id }
    assert_response :success

    threads = JSON.parse(response.body).select { |row| row["type"] == "thread" }
    thread_ids = threads.map { |row| row["id"] }

    assert_equal current_topic.id, thread_ids.first
    current_row = threads.first
    assert_equal true, current_row["is_current"]

    assert_includes thread_ids, sibling_discussion.topic_id
    assert_includes thread_ids, standalone_poll.topic_id
    assert_includes thread_ids, topics(:subgroup_discussion_topic).id
    refute_includes thread_ids, discarded_discussion.topic_id
    refute threads.any? { |row| row["name"] == embedded_poll.title }

    # Current group threads appear before subgroup threads
    assert_operator thread_ids.index(sibling_discussion.topic_id), :<, thread_ids.index(topics(:subgroup_discussion_topic).id)

    sibling_row = threads.find { |row| row["id"] == sibling_discussion.topic_id }
    assert_equal false, sibling_row["is_current"]
    assert_equal sibling_discussion.key, sibling_row["key"]
    assert_equal "Discussion", sibling_row["topicable_type"]
    assert_equal sibling_discussion.title, sibling_row["name"]
    assert_includes sibling_row["url"], "/d/#{sibling_discussion.key}/"
    assert_equal group.id, sibling_row["group_id"]
    assert_equal group.name, sibling_row["group_name"]

    poll_row = threads.find { |row| row["id"] == standalone_poll.topic_id }
    assert_equal standalone_poll.key, poll_row["key"]
    assert_equal "Poll", poll_row["topicable_type"]
    assert_equal standalone_poll.title, poll_row["name"]
    assert_includes poll_row["url"], "/p/#{standalone_poll.key}/"
    assert_equal group.id, poll_row["group_id"]
    assert_equal group.name, poll_row["group_name"]

    subgroup_row = threads.find { |row| row["id"] == topics(:subgroup_discussion_topic).id }
    assert_equal subgroup.id, subgroup_row["group_id"]
    assert_equal subgroup.name, subgroup_row["group_name"]
  end

  test "returns org threads when given group_id context" do
    sign_in users(:admin)
    get :index, params: { group_id: groups(:group).id }
    assert_response :success

    threads = JSON.parse(response.body).select { |row| row["type"] == "thread" }
    thread_ids = threads.map { |row| row["id"] }

    assert_includes thread_ids, topics(:discussion_topic).id
    assert_includes thread_ids, topics(:subgroup_discussion_topic).id
  end

  test "filters and ranks threads by title query and escapes LIKE wildcards" do
    group = groups(:group)
    admin = users(:admin)
    hex = SecureRandom.hex(4)

    prefix_discussion = DiscussionService.create(
      params: { title: "Budget planning #{hex}", group_id: group.id },
      actor: admin
    )
    word_discussion = DiscussionService.create(
      params: { title: "Annual budget review #{hex}", group_id: group.id },
      actor: admin
    )
    substring_discussion = DiscussionService.create(
      params: { title: "Rebudgeting notes #{hex}", group_id: group.id },
      actor: admin
    )

    sign_in admin
    get :index, params: { topic_id: topics(:discussion_topic).id, q: "budget" }
    assert_response :success

    threads = JSON.parse(response.body).select { |row| row["type"] == "thread" }
    matching_ids = threads.map { |row| row["id"] } & [prefix_discussion.topic_id, word_discussion.topic_id, substring_discussion.topic_id]
    assert_equal [prefix_discussion.topic_id, word_discussion.topic_id, substring_discussion.topic_id], matching_ids

    # Multi-word search
    get :index, params: { topic_id: topics(:discussion_topic).id, q: "annual budget" }
    assert_response :success
    multi_ids = JSON.parse(response.body).select { |row| row["type"] == "thread" }.map { |row| row["id"] }
    assert_equal [word_discussion.topic_id], multi_ids

    # LIKE wildcard characters are matched literally
    get :index, params: { topic_id: topics(:discussion_topic).id, q: "%" }
    assert_response :success
    wildcard_threads = JSON.parse(response.body).select { |row| row["type"] == "thread" }
    assert_empty wildcard_threads
  end

  test "enforces thread visibility boundaries across orgs, subgroups, guests, and direct threads" do
    group = groups(:group)
    subgroup = groups(:subgroup)
    subgroup_other = groups(:subgroup_other)
    alien_group = groups(:alien_group)
    admin = users(:admin)
    member = users(:member_normal)
    guest = users(:guest_normal)

    # Even if a user belongs to another org, alien_group threads are excluded
    alien_group.add_member!(member)

    # Private thread in a subgroup the member does NOT belong to
    subgroup_other.add_admin!(admin)
    secret_subgroup_discussion = DiscussionService.create(
      params: { title: "Secret subgroup thread #{SecureRandom.hex(4)}", group_id: subgroup_other.id },
      actor: admin
    )

    # Thread in a subgroup visible to parent members
    parent_visible_subgroup = groups(:parent_join_subgroup)
    parent_visible_subgroup.update!(parent_members_can_see_discussions: true)
    parent_visible_subgroup.add_admin!(admin)
    parent_visible_discussion = DiscussionService.create(
      params: { title: "Parent visible subgroup thread #{SecureRandom.hex(4)}", group_id: parent_visible_subgroup.id },
      actor: admin
    )

    # Another private thread in group that guest is NOT invited to
    private_group_discussion = DiscussionService.create(
      params: { title: "Private group thread #{SecureRandom.hex(4)}", group_id: group.id },
      actor: admin
    )

    # Another thread in group where guest HAS active guest access
    guest_accessible_discussion = DiscussionService.create(
      params: { title: "Guest accessible thread #{SecureRandom.hex(4)}", group_id: group.id },
      actor: admin
    )
    guest_accessible_discussion.topic.add_guest!(guest, admin)

    # Another thread in group where guest access was revoked
    revoked_guest_discussion = DiscussionService.create(
      params: { title: "Revoked guest thread #{SecureRandom.hex(4)}", group_id: group.id },
      actor: admin
    )
    revoked_guest_discussion.topic.add_guest!(guest, admin)
    revoked_guest_discussion.topic.topic_readers.find_by!(user: guest).update!(revoked_at: 1.hour.ago, revoker_id: admin.id)

    # Regular member of group: sees group threads + parent-visible subgroup, NOT secret subgroup or alien_group
    sign_in member
    get :index, params: { topic_id: topics(:discussion_topic).id }
    assert_response :success
    member_thread_ids = JSON.parse(response.body).select { |row| row["type"] == "thread" }.map { |row| row["id"] }

    assert_includes member_thread_ids, private_group_discussion.topic_id
    assert_includes member_thread_ids, parent_visible_discussion.topic_id
    refute_includes member_thread_ids, secret_subgroup_discussion.topic_id
    refute_includes member_thread_ids, topics(:alien_discussion_topic).id

    # Subgroup-only member cannot see private parent group threads
    subgroup_only_user = User.create!(
      name: "Subgroup Only",
      email: "subgroup-only-#{SecureRandom.hex(4)}@example.com",
      username: "subgrouponly#{SecureRandom.hex(4)}",
      email_verified: true
    )
    subgroup.add_member!(subgroup_only_user)

    sign_in subgroup_only_user
    get :index, params: { topic_id: topics(:subgroup_discussion_topic).id }
    assert_response :success
    subgroup_member_thread_ids = JSON.parse(response.body).select { |row| row["type"] == "thread" }.map { |row| row["id"] }
    refute_includes subgroup_member_thread_ids, topics(:discussion_topic).id
    refute_includes subgroup_member_thread_ids, private_group_discussion.topic_id

    # Topic guest on discussion_topic: sees ONLY threads they have active guest access to, never private group/subgroup threads
    sign_in guest
    get :index, params: { topic_id: topics(:discussion_topic).id }
    assert_response :success
    guest_thread_ids = JSON.parse(response.body).select { |row| row["type"] == "thread" }.map { |row| row["id"] }

    assert_includes guest_thread_ids, guest_accessible_discussion.topic_id
    refute_includes guest_thread_ids, private_group_discussion.topic_id
    refute_includes guest_thread_ids, revoked_guest_discussion.topic_id
    refute_includes guest_thread_ids, secret_subgroup_discussion.topic_id
    refute_includes guest_thread_ids, parent_visible_discussion.topic_id

    # Direct topic returns itself first alongside threads and group links from
    # all enabled groups the verified user belongs to, excluding unrelated groups
    group.add_member!(guest)
    get :index, params: { topic_id: topics(:direct_topic).id }
    assert_response :success
    direct_rows = JSON.parse(response.body)
    direct_threads = direct_rows.select { |row| row["type"] == "thread" }
    direct_thread_ids = direct_threads.map { |row| row["id"] }
    assert_equal topics(:direct_topic).id, direct_thread_ids.first
    assert_equal true, direct_threads.first["is_current"]
    assert_includes direct_thread_ids, private_group_discussion.topic_id
    assert_includes direct_thread_ids, parent_visible_discussion.topic_id
    refute_includes direct_thread_ids, secret_subgroup_discussion.topic_id
    refute_includes direct_thread_ids, topics(:alien_discussion_topic).id

    direct_group_link_ids = direct_rows.select { |row| row["type"] == "group_link" }.map { |row| row["id"] }
    assert_includes direct_group_link_ids, group.id
    refute_includes direct_group_link_ids, alien_group.id

    # Unverified direct-topic participant only sees the current direct topic
    guest.update_column(:email_verified, false)
    get :index, params: { topic_id: topics(:direct_topic).id }
    assert_response :success
    unverified_direct_rows = JSON.parse(response.body)
    assert_equal [topics(:direct_topic).id], unverified_direct_rows.select { |row| row["type"] == "thread" }.map { |row| row["id"] }
    assert_empty unverified_direct_rows.select { |row| row["type"] == "group_link" }
  end

  test "scope all_groups expands group context across the user's other orgs without exposing non-member groups" do
    group = groups(:group)
    alien_group = groups(:alien_group)
    public_other_group = Group.create!(
      name: "Unrelated Public Org #{SecureRandom.hex(4)}",
      is_visible_to_public: true
    )
    public_other_group.add_admin!(users(:alien))
    unrelated_public_discussion = DiscussionService.create(
      params: { title: "CrossOrg Unrelated Public #{SecureRandom.hex(4)}", group_id: public_other_group.id, private: false },
      actor: users(:alien)
    )
    member = users(:member_normal)
    alien_group.add_member!(member)
    other_org_discussion = DiscussionService.create(
      params: { title: "CrossOrg Shared Plan #{SecureRandom.hex(4)}", group_id: alien_group.id },
      actor: member
    )

    sign_in member

    # Default org-only scope returns no matches for a thread in another org
    get :index, params: { topic_id: topics(:discussion_topic).id, q: "CrossOrg" }
    assert_response :success
    assert_empty JSON.parse(response.body).select { |row| row["type"] == "thread" }

    # Expanding to all_groups finds threads and group links in the user's other orgs
    # while never exposing public groups the user does not belong to
    get :index, params: { topic_id: topics(:discussion_topic).id, q: "CrossOrg", scope: "all_groups" }
    assert_response :success
    expanded_rows = JSON.parse(response.body)
    expanded_thread_ids = expanded_rows.select { |row| row["type"] == "thread" }.map { |row| row["id"] }
    assert_includes expanded_thread_ids, other_org_discussion.topic_id
    refute_includes expanded_thread_ids, unrelated_public_discussion.topic_id

    get :index, params: { topic_id: topics(:discussion_topic).id, q: alien_group.name, scope: "all_groups" }
    assert_response :success
    expanded_group_ids = JSON.parse(response.body).select { |row| row["type"] == "group_link" }.map { |row| row["id"] }
    assert_includes expanded_group_ids, alien_group.id
    refute_includes expanded_group_ids, public_other_group.id
  end

  test "thread_targets requires sign-in and topic show permission" do
    get :thread_targets, params: { target_topic_id: topics(:discussion_topic).id }
    assert_response :unauthorized

    sign_in users(:alien)
    get :thread_targets, params: { target_topic_id: topics(:discussion_topic).id }
    assert_response :forbidden

    sign_in users(:former_guest_loud)
    get :thread_targets, params: { target_topic_id: topics(:discussion_topic).id }
    assert_response :forbidden
  end

  test "thread_targets returns headings, polls, pinned items, and comments with filtering" do
    group = groups(:group)
    admin = users(:admin)
    member = users(:member_normal)

    discussion = DiscussionService.create(
      params: {
        title: "Annual Budget 2026",
        description: "<h1>Overview</h1><p>Intro</p><h2>Timeline &amp; Milestones</h2><p>Dates</p><h3>Appendix</h3>",
        description_format: "html",
        group_id: group.id
      },
      actor: admin
    )
    embedded_poll = PollService.create(
      params: {
        title: "Approve Q3 budget",
        poll_type: "proposal",
        opening_at: Time.current, closing_at: 2.days.from_now,
        topic_id: discussion.topic_id
      },
      actor: admin
    )
    pinned_comment = CommentService.create(
      comment: Comment.new(parent: discussion, body: "<p>Key summary for everyone</p>", body_format: "html"),
      actor: member
    )
    pinned_item = discussion.topic.items.find_by!(itemable: pinned_comment)
    pinned_item.update!(pinned: true, pinned_title: "Key financial summary")

    regular_comment = CommentService.create(
      comment: Comment.new(parent: discussion, body: '<p>Check the <a href="https://example.com">venue costs</a> soon</p>', body_format: "html"),
      actor: member
    )
    discarded_comment = CommentService.create(
      comment: Comment.new(parent: discussion, body: "<p>Removed secret note</p>", body_format: "html"),
      actor: member
    )
    discarded_comment.discard!

    sign_in member
    get :thread_targets, params: { target_topic_id: discussion.topic_id }
    assert_response :success

    rows = JSON.parse(response.body)
    headings = rows.select { |r| r["type"] == "heading" }
    polls = rows.select { |r| r["type"] == "poll" }
    pinned = rows.select { |r| r["type"] == "pinned" }
    comments = rows.select { |r| r["type"] == "comment" }

    assert_equal ["Overview", "Timeline & Milestones", "Appendix"], headings.map { |h| h["name"] }
    assert_equal [1, 2, 3], headings.map { |h| h["level"] }
    assert_includes headings.first["url"], "/d/#{discussion.key}/annual-budget-2026#overview"
    assert_includes headings.second["url"], "#timeline-milestones"

    assert_equal ["Approve Q3 budget"], polls.map { |p| p["name"] }
    assert_includes polls.first["url"], "/d/#{discussion.key}/annual-budget-2026/#{embedded_poll.created_topic_item.sequence_id}"

    assert_equal ["Key financial summary"], pinned.map { |p| p["name"] }
    assert_includes pinned.first["url"], "/d/#{discussion.key}/annual-budget-2026/#{pinned_item.sequence_id}"

    # Pinned comment is not duplicated in comments, and discarded comment is excluded
    assert_equal 1, comments.length
    assert_includes comments.first["name"], "venue costs"
    assert_equal member.name, comments.first["author_name"]
    refute rows.any? { |r| r["name"].include?("Removed secret note") }

    # Searching filters across headings, polls, pinned items, and visible comment text
    get :thread_targets, params: { target_topic_id: discussion.topic_id, q: "venue" }
    assert_response :success
    searched = JSON.parse(response.body)
    assert_equal ["comment"], searched.map { |r| r["type"] }
    assert_equal discussion.topic.items.find_by!(itemable: regular_comment).sequence_id, searched.first["sequence_id"]

    # Searching HTML attribute names does not match raw markup
    get :thread_targets, params: { target_topic_id: discussion.topic_id, q: "href" }
    assert_response :success
    assert_empty JSON.parse(response.body)
  end

  test "thread_targets extracts Markdown headings and excludes hidden-results pinned stances" do
    group = groups(:group)
    admin = users(:admin)
    member = users(:member_normal)

    discussion = DiscussionService.create(
      params: {
        title: "日本語",
        description: "# Agenda\n\n## Next Steps\n\n#### Deep Note",
        description_format: "md",
        group_id: group.id
      },
      actor: admin
    )
    hidden_poll = PollService.create(
      params: {
        title: "Hidden results poll",
        poll_type: "proposal",
        hide_results: "until_closed",
        opening_at: Time.current, closing_at: 2.days.from_now,
        topic_id: discussion.topic_id
      },
      actor: admin
    )
    stance = hidden_poll.stances.find_by!(participant: admin)
    stance.update!(reason: "Secret hidden vote reason")
    stance_item = discussion.topic.items.create!(
      kind: "stance_created",
      itemable: stance,
      user: admin,
      pinned: true,
      pinned_title: "Pinned hidden stance"
    )

    sign_in member
    get :thread_targets, params: { target_topic_id: discussion.topic_id }
    assert_response :success

    rows = JSON.parse(response.body)
    headings = rows.select { |r| r["type"] == "heading" }
    assert_equal ["Agenda", "Next Steps", "Deep Note"], headings.map { |h| h["name"] }
    assert_equal [1, 2, 4], headings.map { |h| h["level"] }
    assert_includes headings.second["url"], "#next-steps"

    # Non-Latin title with empty slug falls back to query-param sequence_id URL
    poll_row = rows.find { |r| r["type"] == "poll" }
    assert_includes poll_row["url"], "sequence_id=#{hidden_poll.created_topic_item.sequence_id}"

    # Hidden-results stance is never exposed even if pinned
    refute rows.any? { |r| r["id"] == stance_item.id || r["name"].include?("hidden") }
  end

  test "thread_targets prefers comment headings, ignores author-name-only pinned_title, and searches pinned bodies" do
    group = groups(:group)
    admin = users(:admin)

    discussion = DiscussionService.create(
      params: { title: "Governance Transition", description: "<p>Context</p>", description_format: "html", group_id: group.id },
      actor: admin
    )
    pinned_with_heading = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: '<h3 id="share-surrender-docs">Share surrender docs</h3><p>I have prepared the folder for 16 September.</p>',
        body_format: "html"
      ),
      actor: admin
    )
    discussion.topic.items.find_by!(itemable: pinned_with_heading).update!(pinned: true, pinned_title: nil)

    pinned_author_default = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: "<h3>Board Resolution Draft</h3><p>Full resolution text.</p>",
        body_format: "html"
      ),
      actor: admin
    )
    discussion.topic.items.find_by!(itemable: pinned_author_default).update!(pinned: true, pinned_title: admin.name)

    unpinned_with_heading = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: "<h2>Follow-up checklist</h2><p>Remaining items to confirm.</p>",
        body_format: "html"
      ),
      actor: admin
    )
    unpinned_with_heading_item = discussion.topic.items.find_by!(itemable: unpinned_with_heading)
    unpinned_with_heading_item.update!(pinned: false)

    plain_comment = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: "<p>Quick note without any heading.</p>",
        body_format: "html"
      ),
      actor: admin
    )
    plain_comment_item = discussion.topic.items.find_by!(itemable: plain_comment)

    sign_in admin
    get :thread_targets, params: { target_topic_id: discussion.topic_id }
    assert_response :success

    rows = JSON.parse(response.body)
    heading_rows = rows.select { |r| r["type"] == "heading" }
    pinned_rows = rows.select { |r| r["type"] == "pinned" }
    comment_rows = rows.select { |r| r["type"] == "comment" }

    assert_equal ["Share surrender docs", "Board Resolution Draft"], pinned_rows.map { |r| r["name"] }

    # Headings from comments (pinned and unpinned) appear under Headings above plain comments
    assert_equal ["Share surrender docs", "Board Resolution Draft", "Follow-up checklist"], heading_rows.map { |r| r["name"] }
    checklist_heading = heading_rows.find { |r| r["name"] == "Follow-up checklist" }
    assert_equal unpinned_with_heading_item.sequence_id, checklist_heading["sequence_id"]
    assert_equal admin.name, checklist_heading["author_name"]
    assert_includes checklist_heading["url"], "/#{unpinned_with_heading_item.sequence_id}#follow-up-checklist"

    # Comments without headings appear below all heading results; heading-bearing comments aren't duplicated in Comments
    assert_equal [plain_comment_item.sequence_id], comment_rows.map { |r| r["sequence_id"] }
    assert_operator rows.index(checklist_heading), :<, rows.index(comment_rows.first)

    # Searching a heading-bearing comment by body text still returns it under Comments
    get :thread_targets, params: { target_topic_id: discussion.topic_id, q: "Remaining items" }
    assert_response :success
    body_search_rows = JSON.parse(response.body)
    assert_equal ["comment"], body_search_rows.map { |r| r["type"] }
    assert_equal unpinned_with_heading_item.sequence_id, body_search_rows.first["sequence_id"]

    # Searching a pinned comment by body text still returns it with its heading title
    get :thread_targets, params: { target_topic_id: discussion.topic_id, q: "16 September" }
    assert_response :success
    searched = JSON.parse(response.body)
    assert_equal ["Share surrender docs"], searched.map { |r| r["name"] }
  end

  test "thread_targets extracts headings from embedded polls and outcomes and skips discarded items" do
    group = groups(:group)
    admin = users(:admin)

    discussion = DiscussionService.create(
      params: {
        title: "Quarterly Review",
        description: "<h2>Opening Agenda</h2><p>Welcome.</p>",
        description_format: "html",
        group_id: group.id
      },
      actor: admin
    )
    poll = PollService.create(
      params: {
        title: "Budget vote",
        details: "<h2>Budget Criteria</h2><p>How we decide.</p>",
        details_format: "html",
        poll_type: "proposal",
        opening_at: Time.current,
        closing_at: 2.days.from_now,
        topic_id: discussion.topic_id
      },
      actor: admin
    )
    poll.update!(closed_at: 1.hour.ago)
    outcome = Outcome.new(
      poll: poll,
      author: admin,
      statement: "<h2>Approved Allocation</h2><p>Final numbers.</p>",
      statement_format: "html"
    )
    OutcomeService.create(outcome: outcome, actor: admin)

    discarded_comment = CommentService.create(
      comment: Comment.new(parent: discussion, body: "<h2>Removed Heading</h2><p>Gone.</p>", body_format: "html"),
      actor: admin
    )
    discarded_comment.discard!

    sign_in admin
    get :thread_targets, params: { target_topic_id: discussion.topic_id }
    assert_response :success

    headings = JSON.parse(response.body).select { |r| r["type"] == "heading" }
    assert_equal ["Opening Agenda", "Budget Criteria", "Approved Allocation"], headings.map { |h| h["name"] }
    assert_equal 0, headings[0]["sequence_id"]
    assert_equal poll.created_topic_item.sequence_id, headings[1]["sequence_id"]
    assert_includes headings[1]["url"], "/#{poll.created_topic_item.sequence_id}#budget-criteria"
    assert_equal outcome.created_topic_item.sequence_id, headings[2]["sequence_id"]
    assert_includes headings[2]["url"], "/#{outcome.created_topic_item.sequence_id}#approved-allocation"
  end

  test "thread_targets falls back to bold-line headings only when there are no real headings" do
    group = groups(:group)
    admin = users(:admin)

    discussion = DiscussionService.create(
      params: {
        title: "ANMC Meetings",
        description: <<~HTML,
          <p><strong>Meeting Link</strong></p>
          <p>Zoom details.</p>
          <p><strong>============================</strong></p>
          <p>Separator.</p>
          <p><strong>Please vote by Friday.</strong></p>
          <p>Body text.</p>
          <p><strong>Roles:</strong></p>
          <p>Facilitator and note-taker.</p>
          <p><strong>Mike Strode</strong></p>
          <p><strong>Strategist</strong></p>
          <p>Signature block.</p>
          <p><strong>Final line</strong></p>
        HTML
        description_format: "html",
        group_id: group.id
      },
      actor: admin
    )

    structured = DiscussionService.create(
      params: {
        title: "Structured Notes",
        description: '<h3 id="official-notes">Official Notes</h3><p><strong>Bold Callout</strong></p><p>Summary.</p>',
        description_format: "html",
        group_id: group.id
      },
      actor: admin
    )

    sign_in admin
    get :thread_targets, params: { target_topic_id: discussion.topic_id }
    assert_response :success

    headings = JSON.parse(response.body).select { |r| r["type"] == "heading" }
    assert_equal ["Meeting Link", "Roles:"], headings.map { |h| h["name"] }
    assert_includes headings.first["url"], "#meeting-link"
    assert_includes headings.last["url"], "#roles"

    get :thread_targets, params: { target_topic_id: structured.topic_id }
    assert_response :success
    structured_headings = JSON.parse(response.body).select { |r| r["type"] == "heading" }
    assert_equal ["Official Notes"], structured_headings.map { |h| h["name"] }
  end

  test "returns visible org group links without leaking private subgroups or unrelated orgs" do
    group = groups(:group)
    visible_subgroup = groups(:parent_join_subgroup)
    private_subgroup = groups(:subgroup)
    other_org = groups(:alien_group)
    member = users(:member_normal)

    sign_in member
    get :index, params: { topic_id: topics(:discussion_topic).id }
    assert_response :success

    group_links = JSON.parse(response.body).select { |row| row["type"] == "group_link" }
    group_link_ids = group_links.map { |row| row["id"] }

    assert_includes group_link_ids, group.id
    assert_includes group_link_ids, visible_subgroup.id
    refute_includes group_link_ids, private_subgroup.id
    refute_includes group_link_ids, other_org.id

    group_row = group_links.find { |row| row["id"] == group.id }
    assert_equal group.key, group_row["key"]
    assert_equal group.name, group_row["name"]
    assert_includes group_row["url"], "/g/#{group.key}/"
    assert_equal false, group_row["is_current"]

    # Editing the group itself marks it as is_current
    get :index, params: { group_id: group.id }
    assert_response :success
    group_ctx_row = JSON.parse(response.body).find { |row| row["type"] == "group_link" && row["id"] == group.id }
    assert_equal true, group_ctx_row["is_current"]
  end

  test "group_targets enforces authentication and group visibility and extracts description headings" do
    group = groups(:group)
    group.update!(
      description: '<p><strong>How we decide</strong></p><p>Consensus process.</p><p><strong>Onboarding Checklist</strong></p><p>Read the handbook.</p>',
      description_format: "html"
    )
    secret_subgroup = Group.create!(
      name: "Secret Board",
      parent: group,
      group_privacy: "secret",
      is_visible_to_public: false,
      is_visible_to_parent_members: false,
      description: "<h2>Secret Strategy</h2>",
      description_format: "html"
    )

    # Unauthenticated request is rejected
    get :group_targets, params: { target_group_id: group.id }
    assert_response :unauthorized

    # Non-member cannot inspect headings of a secret subgroup
    sign_in users(:member_normal)
    get :group_targets, params: { target_group_id: secret_subgroup.id }
    assert_response :forbidden

    # Visible group returns real and bold-line headings and supports q filtering
    get :group_targets, params: { target_group_id: group.id }
    assert_response :success
    headings = JSON.parse(response.body)
    assert_equal ["How we decide", "Onboarding Checklist"], headings.map { |h| h["name"] }
    assert_includes headings.first["url"], "/g/#{group.key}/"
    assert_includes headings.first["url"], "#how-we-decide"
    assert_includes headings.second["url"], "#onboarding-checklist"

    get :group_targets, params: { target_group_id: group.id, q: "onboarding" }
    assert_response :success
    assert_equal ["Onboarding Checklist"], JSON.parse(response.body).map { |h| h["name"] }
  end

  test "excludes unnamed invited users with nil username from user mentions" do
    group = groups(:group)
    member = users(:member_normal)
    invited = User.create!(email: "nameless-mention@example.com")
    assert_nil invited.username
    Membership.create!(user: invited, group: group, accepted_at: Time.current)

    sign_in member
    get :index, params: { group_id: group.id }
    assert_response :success

    user_mentions = JSON.parse(response.body).select { |row| row["type"] == "user" }
    refute_includes user_mentions.map { |row| row["id"] }, invited.id
    assert user_mentions.all? { |row| row["handle"].present? }
  end
end
