require 'test_helper'

class Api::V1::TopicItemsControllerTest < ActionController::TestCase
  setup do
    @user = users(:user)
    @admin = users(:admin)
    @alien = users(:alien)
    @group = groups(:group)
    @public_group = groups(:public_group)

    @discussion = discussions(:discussion)
    @public_discussion = discussions(:public_discussion)
  end

  test "pin topic_item pins an topic_item" do
    sign_in @admin
    comment = Comment.new(parent: @discussion, body: "Test comment")
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    patch :pin, params: { id: topic_item.id, pinned_title: "Pinned context" }

    assert_response :success
    assert topic_item.reload.pinned
    assert_equal "Pinned context", topic_item.pinned_title
  end

  test "index returns topic_items for a discussion" do
    sign_in @user
    get :index, params: { discussion_id: @discussion.id }, format: :json
    json = JSON.parse(response.body)
    assert_includes json.keys, 'topic_items'
  end

  test "thread bootstrap matches the API for unread newest and focused windows including open polls" do
    sign_in @user
    poll = PollService.create(params: {
      topic_id: @discussion.topic_id, title: 'Open poll outside the window', poll_type: 'proposal',
      poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    comments = 35.times.map do |i|
      CommentService.create(comment: Comment.new(parent: @discussion, body: "Reply #{i}"), actor: @admin)
    end
    discussion_reaction = Reaction.create!(reactable: @discussion, user: @admin, reaction: '👍')
    poll_reaction = Reaction.create!(reactable: poll, user: @admin, reaction: '❤️')
    comment_reaction = Reaction.create!(reactable: comments.last, user: @admin, reaction: '🎉')
    topic = @discussion.topic.reload
    reader = TopicReader.for(user: @user, topic: topic)
    [[], (0..15).to_a, topic.items.pluck(:sequence_id)].each do |read_ids|
      reader.update!(read_ranges: RangeSet.to_ranges(read_ids), last_read_at: read_ids.any? ? Time.current : nil)
      [{}, {sequence_id: 30}, {comment_id: comments.last.id}].each do |focus|
        payload = JSON.parse(Boot::Topic.new(topicable: @discussion, user: @user, params: focus).payload.to_json)
        get :index, params: payload['params'], format: :json
        assert_response :success
        assert_equal JSON.parse(response.body).except('meta'), payload['records']
        reaction_ids = payload['records'].fetch('reactions').pluck('id')
        assert_includes reaction_ids, discussion_reaction.id
        assert_includes reaction_ids, poll_reaction.id
        if payload['records'].fetch('comments').pluck('id').include?(comments.last.id)
          assert_includes reaction_ids, comment_reaction.id
        end
        assert_includes payload['records']['polls'].pluck('id'), poll.id
        assert_operator payload['records']['topic_items'].size, :<=, 26
      end
    end
  end

  test "index serializes without record cache fallbacks" do
    sign_in @user
    CommentService.create(comment: Comment.new(parent: @discussion, body: "Cache test comment"), actor: @user)

    assert_no_record_cache_fallbacks do
      get :index, params: { discussion_id: @discussion.id }, format: :json
    end

    assert_response :success
  end

  test "index filters by discussion" do
    sign_in @user
    comment = Comment.new(parent: @discussion, body: "Test comment")
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    get :index, params: { discussion_id: @discussion.id }, format: :json
    json = JSON.parse(response.body)

    assert_includes json.keys, 'topic_items'
    topic_item_ids = json['topic_items'].map { |v| v['id'] }
    assert_includes topic_item_ids, topic_item.id
  end

  test "comment returns topic_items from a comment" do
    sign_in @user
    comment = Comment.new(parent: @discussion, body: "Test comment")
    topic_item = nil
    CommentService.create(comment: comment, actor: @user) { |created_topic_item| topic_item = created_topic_item }

    get :comment, params: { discussion_id: @discussion.id, comment_id: topic_item.itemable.id }
    json = JSON.parse(response.body)
    topic_item_ids = json['topic_items'].map { |v| v['id'] }

    assert_includes topic_item_ids, topic_item.id
  end

  test "comment returns 404 when comment not found" do
    sign_in @user
    get :comment, params: { discussion_id: @discussion.id, comment_id: 999999 }
    assert_response :not_found
  end

  test "comment does not leak a comment from a different topic (IDOR)" do
    # A comment lives in a discussion the actor is NOT allowed to see...
    secret_comment = Comment.new(parent: discussions(:alien_discussion), body: "secret")
    secret_event = nil
    CommentService.create(comment: secret_comment, actor: users(:alien)) { |created_topic_item| secret_event = created_topic_item }

    # ...and the actor supplies a topic they CAN see plus the foreign comment id.
    sign_in @user
    get :comment, params: { discussion_id: @discussion.id, comment_id: secret_event.itemable.id }

    # The comment_id must be scoped to the authorized topic, so this is a 404,
    # not a leak of the secret comment's body.
    assert_response :not_found
  end

  test "index does not use a comment from another topic as its starting point" do
    secret_comment = Comment.new(parent: discussions(:alien_discussion), body: "secret")
    secret_event = nil
    CommentService.create(comment: secret_comment, actor: users(:alien)) { |created_topic_item| secret_event = created_topic_item }
    sign_in @user

    get :index, params: {
      discussion_id: @discussion.id,
      comment_id: secret_event.itemable.id
    }

    assert_response :not_found
  end

  test "index responds to per parameter" do
    sign_in @user
    3.times { CommentService.create(comment: Comment.new(parent: @discussion, body: "Test comment"), actor: @user) }

    get :index, params: { discussion_id: @discussion.id, per: 2 }
    json = JSON.parse(response.body)

    assert_includes json.keys, 'topic_items'
  end

  test "index responds to from parameter" do
    sign_in @user
    3.times { CommentService.create(comment: Comment.new(parent: @discussion, body: "Test comment"), actor: @user) }

    get :index, params: { discussion_id: @discussion.id, from: 1 }
    json = JSON.parse(response.body)

    assert_includes json.keys, 'topic_items'
  end

  test "index unread_or_newest returns unread topic_items by discussion key" do
    sign_in @user
    read_event = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "Read comment"), actor: @admin) { |created_topic_item| read_event = created_topic_item }
    unread_event = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "Unread comment"), actor: @admin) { |created_topic_item| unread_event = created_topic_item }
    TopicReader.for(user: @user, topic: @discussion.topic).viewed!([0, read_event.sequence_id])

    get :index, params: { discussion_key: @discussion.key, unread_or_newest: 1, per: 10 }, format: :json
    json = JSON.parse(response.body)
    sequence_ids = json['topic_items'].map { |e| e['sequence_id'] }

    assert_equal [unread_event.sequence_id], sequence_ids
    assert_includes json['topics'].map { |t| t['id'] }, @discussion.topic.id
  end

  test "index unread_or_newest includes root topic_item when unread" do
    sign_in @user
    topic_item = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "Unread comment"), actor: @admin) { |created_topic_item| topic_item = created_topic_item }

    get :index, params: { discussion_key: @discussion.key, unread_or_newest: 1, per: 10 }, format: :json
    json = JSON.parse(response.body)
    sequence_ids = json['topic_items'].map { |e| e['sequence_id'] }

    assert_equal [0, topic_item.sequence_id], sequence_ids
  end

  test "index unread_or_newest returns newest topic_items when fully read" do
    sign_in @user
    first_event = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "First comment"), actor: @admin) { |created_topic_item| first_event = created_topic_item }
    second_event = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "Second comment"), actor: @admin) { |created_topic_item| second_event = created_topic_item }
    third_event = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "Third comment"), actor: @admin) { |created_topic_item| third_event = created_topic_item }
    TopicReader.for(user: @user, topic: @discussion.topic).viewed!(@discussion.topic.reload.items.pluck(:sequence_id))

    get :index, params: { discussion_key: @discussion.key, unread_or_newest: 1, per: 2 }, format: :json
    json = JSON.parse(response.body)
    sequence_ids = json['topic_items'].map { |e| e['sequence_id'] }

    assert_equal [third_event.sequence_id, second_event.sequence_id], sequence_ids
    refute_includes sequence_ids, first_event.sequence_id
  end

  test "index unread_or_newest returns poll_created topic_item for in-thread poll key" do
    sign_in @user
    poll = PollService.create(params: {
      title: "POLL!",
      poll_type: "proposal",
      topic_id: @discussion.topic_id,
      group_id: @group.id,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    later_event = nil
    CommentService.create(comment: Comment.new(parent: @discussion, body: "After poll"), actor: @admin) { |created_topic_item| later_event = created_topic_item }

    get :index, params: { poll_key: poll.key, unread_or_newest: 1, per: 10 }, format: :json
    json = JSON.parse(response.body)
    sequence_ids = json['topic_items'].map { |e| e['sequence_id'] }

    assert_equal [poll.created_topic_item.sequence_id, later_event.sequence_id], sequence_ids
    assert_includes json['topics'].map { |t| t['id'] }, @discussion.topic.id
    assert_includes json['polls'].map { |p| p['id'] }, poll.id
  end

  test "index loads one poll creation item with tags for template reloads" do
    sign_in @user
    [true, false].each do |standalone|
      poll = PollService.create(params: {
        title: 'Template source', poll_type: 'proposal', group_id: @group.id,
        topic_id: (standalone ? nil : @discussion.topic_id),
        poll_option_names: %w[Agree Disagree], tags: ['Consent'], opening_at: Time.current, closing_at: 3.days.from_now
      }, actor: @admin)
      CommentService.create(comment: Comment.new(parent: poll, body: 'Later activity'), actor: @admin)
      TopicReader.for(user: @user, topic: poll.topic).viewed!(poll.topic.items.pluck(:sequence_id))

      params = {poll_key: poll.key, kind: 'poll_created', per: 1}
      params[:unread_or_newest] = 1 unless standalone
      get :index, params: params, format: :json

      assert_response :success
      items = JSON.parse(response.body).fetch('topic_items')
      assert_equal [poll.created_topic_item.id], items.pluck('id')
      assert_equal ['Consent'], items.sole.fetch('tags')
    end
  end

  test "index returns every poll that is not closed, including polls that are not open" do
    sign_in @user
    @discussion.topic.update!(polls_one_at_a_time: false)

    create_poll = lambda do |title|
      PollService.create(params: {
        title: title,
        poll_type: 'proposal',
        topic_id: @discussion.topic_id,
        group_id: @group.id,
        poll_option_names: %w[agree disagree],
        opening_at: Time.current, closing_at: 3.days.from_now
      }, actor: @admin)
    end

    poll_open = create_poll.call('Open poll')
    poll_not_open = create_poll.call('Poll that is not open')
    poll_not_open.update_columns(opened_at: nil, opening_at: 1.day.from_now)
    poll_closed = create_poll.call('Closed poll')
    poll_closed.update_column(:closed_at, 1.hour.ago)
    poll_discarded = create_poll.call('Discarded poll')
    poll_discarded.discard

    get :index, params: {topic_id: @discussion.topic_id, polls_not_closed: 1, per: 1}, format: :json
    topic_item_ids = JSON.parse(response.body)['topic_items'].map { |topic_item| topic_item['id'] }

    assert_includes topic_item_ids, poll_open.created_topic_item.id
    assert_includes topic_item_ids, poll_not_open.created_topic_item.id
    refute_includes topic_item_ids, poll_closed.created_topic_item.id
    refute_includes topic_item_ids, poll_discarded.created_topic_item.id
  end

  test "index includes polls that are not closed alongside unread topic_items" do
    sign_in @user
    @discussion.topic.update!(polls_one_at_a_time: false)
    poll = PollService.create(params: {
      title: 'Read but not closed poll',
      poll_type: 'proposal',
      topic_id: @discussion.topic_id,
      group_id: @group.id,
      poll_option_names: %w[agree disagree],
      opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    unread_event = nil
    CommentService.create(
      comment: Comment.new(parent: @discussion, body: 'Unread comment'),
      actor: @admin
    ) { |created_topic_item| unread_event = created_topic_item }
    TopicReader.for(user: @user, topic: @discussion.topic).viewed!([0, poll.created_topic_item.sequence_id])

    get :index, params: {
      discussion_key: @discussion.key,
      unread_or_newest: 1,
      include_polls_not_closed: 1,
      per: 10
    }, format: :json
    topic_item_ids = JSON.parse(response.body)['topic_items'].map { |topic_item| topic_item['id'] }

    assert_includes topic_item_ids, unread_event.id
    assert_includes topic_item_ids, poll.created_topic_item.id
  end

  test "polls_not_closed does not bypass topic authorization" do
    get :index, params: {topic_id: @discussion.topic_id, polls_not_closed: 1}, format: :json

    assert_response :forbidden
  end

  test "index handles parent_id parameter with correct filtering" do
    sign_in @user
    parent_comment = Comment.new(parent: @discussion, body: "Parent comment")
    parent_topic_item = nil
    CommentService.create(comment: parent_comment, actor: @user) { |created_topic_item| parent_topic_item = created_topic_item }

    child_comment = Comment.new(body: "Child comment", parent: parent_comment)
    child_topic_item = nil
    CommentService.create(comment: child_comment, actor: @user) { |created_topic_item| child_topic_item = created_topic_item }

    unrelated_comment = Comment.new(parent: @discussion, body: "Unrelated comment")
    unrelated_event = nil
    CommentService.create(comment: unrelated_comment, actor: @user) { |created_topic_item| unrelated_event = created_topic_item }

    get :index, params: { discussion_id: @discussion.id, parent_id: parent_topic_item.id }
    json = JSON.parse(response.body)

    topic_item_ids = json['topic_items'].concat(json['parent_topic_items'] || []).map { |e| e['id'] }
    assert_includes topic_item_ids, child_topic_item.id
    assert_includes topic_item_ids, parent_topic_item.id
    refute_includes topic_item_ids, unrelated_event.id
  end

  # -- Logged out access control --

  test "logged out user can see topic_items for public discussion" do
    @public_group.add_member!(@user)
    topic_item = nil
    CommentService.create(
      comment: Comment.new(body: "Public comment", parent: @public_discussion),
      actor: @user
    ) { |created_topic_item| topic_item = created_topic_item }

    get :index, params: { discussion_id: @public_discussion.id }, format: :json
    assert_response :success

    json = JSON.parse(response.body)
    topic_item_ids = json['topic_items'].map { |e| e['id'] }
    assert_includes topic_item_ids, topic_item.id
  end

  test "logged out user gets 403 for private discussion" do
    get :index, params: { discussion_id: @discussion.id }, format: :json
    assert_response :forbidden
  end

  # -- Cross-discussion isolation --

  test "index does not leak topic_items from other discussions" do
    # Create a second private discussion for cross-isolation test
    other_discussion = discussions(:discussion_in_subgroup)

    sign_in @user
    event1 = nil
    CommentService.create(
      comment: Comment.new(body: "In first discussion", parent: @discussion),
      actor: @user
    ) { |created_topic_item| event1 = created_topic_item }
    event2 = nil
    CommentService.create(
      comment: Comment.new(body: "In other discussion", parent: other_discussion),
      actor: @user
    ) { |created_topic_item| event2 = created_topic_item }

    get :index, params: { discussion_id: @discussion.id }, format: :json
    json = JSON.parse(response.body)
    topic_item_ids = json['topic_items'].map { |e| e['id'] }
    assert_includes topic_item_ids, event1.id
    refute_includes topic_item_ids, event2.id
  end

  # -- Outcome comment serialization --

  test "index serializes comment with outcome parent without raising NoMethodError on topic_id" do
    # Regression: Outcome lacked topic_id delegation, so comment.topic_id
    # (which delegates to parent.topic_id) raised NoMethodError for Outcome parents.
    sign_in @user
    @discussion.topic.update!(polls_one_at_a_time: false)

    poll = PollService.create(params: {
      title: "Test proposal",
      poll_type: "proposal",
      topic_id: @discussion.topic_id,
      specified_voters_only: true,
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: @user)
    poll.update!(closed_at: 1.day.ago)

    outcome = Outcome.new(poll: poll, author: @user, statement: "We decided")
    OutcomeService.create(outcome: outcome, actor: @user)

    comment = Comment.new(parent: outcome, body: "Comment on outcome", user: @user)
    comment.save!
    comment.create_missing_created_topic_item!

    get :index, params: { discussion_id: @discussion.id }, format: :json
    assert_response :success

    json = JSON.parse(response.body)
    comment_json = json['comments']&.find { |c| c['id'] == comment.id }
    assert comment_json, "Expected comment in response"
    assert_equal poll.topic_id, comment_json['topic_id']
  end

  # -- Discussion reader in response --

  test "responds with discussion and topic with reader" do
    sign_in @user
    # Create an topic_item so the response includes discussion data
    CommentService.create(
      comment: Comment.new(body: "Reader test", parent: @discussion),
      actor: @user
    )
    get :index, params: { discussion_id: @discussion.id }, format: :json
    json = JSON.parse(response.body)
    assert json['discussions'].present?, "Expected discussions in response"
    assert json['topics'][0]['topic_reader_id'].present?
  end

  # -- Topic reader token access & mismatch reporting --

  test "signed in user with another verified user's topic_reader_token gets 403 with invited_email" do
    reader = topic_readers(:guest_normal_reader)
    sign_in users(:alien)

    get :index, params: { discussion_id: @discussion.id, topic_reader_token: reader.token }, format: :json
    assert_response :forbidden

    json = JSON.parse(response.body)
    assert_equal reader.user.email, json['invited_email']
  end

  test "signed in user with topic_reader_token for a different topic or revoked invite omits invited_email" do
    sign_in users(:alien)

    get :index, params: {
      discussion_id: @discussion.id,
      topic_reader_token: topic_readers(:direct_guest_normal_reader).token
    }, format: :json
    assert_response :forbidden
    assert_nil JSON.parse(response.body)['invited_email']

    get :index, params: {
      discussion_id: @discussion.id,
      topic_reader_token: topic_readers(:former_guest_loud_reader).token
    }, format: :json
    assert_response :forbidden
    assert_nil JSON.parse(response.body)['invited_email']
  end

  test "logged out user with verified guest topic_reader_token gets 403 without invited_email" do
    reader = topic_readers(:guest_normal_reader)

    get :index, params: { discussion_id: @discussion.id, topic_reader_token: reader.token }, format: :json
    assert_response :forbidden
    assert_nil JSON.parse(response.body)['invited_email']
  end

  test "logged out user with unverified unaccepted guest topic_reader_token can preview topic_items" do
    reader = topic_readers(:guest_normal_reader)
    reader.user.update_column(:email_verified, false)

    get :index, params: { discussion_id: @discussion.id, topic_reader_token: reader.token }, format: :json
    assert_response :success
  end

  # -- Topic item headings for Jump-to TOC --

  test "headings requires topic show authorization and allows logged out access on public topics" do
    get :headings, params: { topic_id: @discussion.topic_id }, format: :json
    assert_response :forbidden

    sign_in users(:alien)
    get :headings, params: { topic_id: @discussion.topic_id }, format: :json
    assert_response :forbidden

    sign_out users(:alien)
    get :headings, params: { topic_id: @public_discussion.topic_id }, format: :json
    assert_response :success
    assert_kind_of Array, JSON.parse(response.body)
  end

  test "headings returns h1-h3 and bold-line headings from non-root topic_items in timeline order" do
    sign_in @user
    @discussion.topic.update!(polls_one_at_a_time: false)

    comment_with_headings = CommentService.create(
      comment: Comment.new(
        parent: @discussion,
        body: "<h2>Meeting Notes</h2><p>Summary.</p><h3>Action Items</h3><h4>Ignored H4</h4>",
        body_format: "html"
      ),
      actor: @user
    )
    comment_item = @discussion.topic.items.find_by!(itemable: comment_with_headings)

    CommentService.create(
      comment: Comment.new(parent: @discussion, body: "<p>Plain comment without headings.</p>", body_format: "html"),
      actor: @user
    )

    discarded_comment = CommentService.create(
      comment: Comment.new(parent: @discussion, body: "<h2>Deleted Section</h2><p>Gone.</p>", body_format: "html"),
      actor: @user
    )
    discarded_comment.discard!

    poll = PollService.create(
      params: {
        title: "Decision poll",
        details: "<p><strong>Voting Rules</strong></p><p>Majority wins.</p>",
        details_format: "html",
        poll_type: "proposal",
        opening_at: Time.current,
        closing_at: 2.days.from_now,
        topic_id: @discussion.topic_id
      },
      actor: @admin
    )

    get :headings, params: { topic_id: @discussion.topic_id }, format: :json
    assert_response :success

    entries = JSON.parse(response.body)
    assert_equal [comment_item.sequence_id, poll.created_topic_item.sequence_id], entries.map { |e| e["sequence_id"] }
    assert_equal ["Meeting Notes", "Action Items"], entries[0]["headings"].map { |h| h["text"] }
    assert_equal ["meeting-notes", "action-items"], entries[0]["headings"].map { |h| h["id"] }
    assert_equal @user.name, entries[0].dig("actor", "name")
    assert_equal ["Voting Rules"], entries[1]["headings"].map { |h| h["text"] }
    assert_equal ["voting-rules"], entries[1]["headings"].map { |h| h["id"] }
    assert_nil entries[1]["actor"]

    # Unpinning sets unpinned_at and hides the item from Jump-to headings; re-pinning clears unpinned_at
    sign_in @admin
    patch :unpin, params: { id: comment_item.id }, format: :json
    assert_response :success
    assert_not_nil comment_item.reload.unpinned_at
    assert_equal false, comment_item.pinned

    get :headings, params: { topic_id: @discussion.topic_id }, format: :json
    assert_response :success
    assert_equal [poll.created_topic_item.sequence_id], JSON.parse(response.body).map { |e| e["sequence_id"] }

    patch :pin, params: { id: comment_item.id, pinned_title: "Custom Notes Title" }, format: :json
    assert_response :success
    assert_nil comment_item.reload.unpinned_at
    assert_equal true, comment_item.pinned
    assert_equal "Custom Notes Title", comment_item.pinned_title

    get :headings, params: { topic_id: @discussion.topic_id }, format: :json
    assert_response :success
    assert_equal [comment_item.sequence_id, poll.created_topic_item.sequence_id], JSON.parse(response.body).map { |e| e["sequence_id"] }
  end
end
