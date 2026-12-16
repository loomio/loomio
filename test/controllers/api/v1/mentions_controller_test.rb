require 'test_helper'

class Api::V1::MentionsControllerTest < ActionController::TestCase
  test "returns redirect when signed out" do
    topic = topics(:discussion_topic)

    get :index, params: { topic_id: topic.id }
    assert_response :redirect

    get :count, params: { topic_id: topic.id, handles_cmr: users(:admin).username }
    assert_response :redirect
  end

  test "public topic members cannot be enumerated by non-members" do
    sign_in users(:alien)

    get :index, params: { topic_id: topics(:public_discussion_topic).id, q: '' }, format: :json

    assert_response :redirect

    get :count, params: {
      topic_id: topics(:public_discussion_topic).id,
      handles_cmr: users(:admin).username
    }
    assert_response :redirect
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

    assert_response :redirect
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
        closing_at: 2.days.from_now,
        group_id: group.id
      },
      actor: admin
    )
    embedded_poll = PollService.create(
      params: {
        title: "Embedded Poll #{SecureRandom.hex(4)}",
        poll_type: "proposal",
        closing_at: 2.days.from_now,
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

    # Direct topic returns only itself even when the user belongs to groups
    group.add_member!(guest)
    get :index, params: { topic_id: topics(:direct_topic).id }
    assert_response :success
    direct_threads = JSON.parse(response.body).select { |row| row["type"] == "thread" }
    assert_equal [topics(:direct_topic).id], direct_threads.map { |row| row["id"] }
    assert_equal true, direct_threads.first["is_current"]
  end

  test "thread_targets requires sign-in and topic show permission" do
    get :thread_targets, params: { target_topic_id: topics(:discussion_topic).id }
    assert_response :redirect

    sign_in users(:alien)
    get :thread_targets, params: { target_topic_id: topics(:discussion_topic).id }
    assert_response :redirect

    sign_in users(:former_guest_loud)
    get :thread_targets, params: { target_topic_id: topics(:discussion_topic).id }
    assert_response :redirect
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
        closing_at: 2.days.from_now,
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
        closing_at: 2.days.from_now,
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
end
