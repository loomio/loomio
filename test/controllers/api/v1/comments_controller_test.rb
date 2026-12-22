require 'test_helper'

class Api::V1::CommentsControllerTest < ActionController::TestCase
  inline_jobs "create mentions appropriate users"
  setup do
    @admin = users(:admin)
    @user = users(:user)
    @alien = users(:alien)
    @group = groups(:group)
    @discussion = discussions(:discussion)

    @admin_comment = Comment.new(parent: @discussion, author: @admin, body: "Admin comment")
    CommentService.create(comment: @admin_comment, actor: @admin)

    @user_comment = Comment.new(parent: @discussion, author: @user, body: "User comment")
    CommentService.create(comment: @user_comment, actor: @user)
  end

  test "update success" do
    sign_in @admin
    comment_params = { body: "updated content" }
    post :update, params: { id: @admin_comment.id, comment: comment_params }
    assert_response :success
    assert_equal comment_params[:body], @admin_comment.reload.body
  end

  test 'attachment restrictions reject API uploads and inline images while allowing text replies' do
    @discussion.topic.update!(attachments_admin_only: true)
    blob = ActiveStorage::Blob.create_and_upload!(io: StringIO.new('document'), filename: 'document.txt', content_type: 'text/plain')
    sign_in @user

    [{files: [blob.signed_id]}, {image_files: [blob.signed_id]},
     {body: '![image](https://example.com/reply.png)', body_format: 'md'}].each do |attributes|
      assert_no_difference ['Comment.count', 'ActiveStorage::Attachment.count'] do
        post :create, params: {comment: {parent_id: @discussion.id, parent_type: 'Discussion', body: 'Reply'}.merge(attributes)}
      end
      assert_response :forbidden
    end

    post :create, params: {comment: {parent_id: @discussion.id, parent_type: 'Discussion', body: 'Text reply'}}
    assert_response :success
    assert_equal 'Text reply', Comment.last.body

    sign_in users(:guest_admin_normal)
    post :create, params: {comment: {parent_id: @discussion.id, parent_type: 'Discussion', body: 'Supporting material', files: [blob.signed_id]}}
    assert_response :success
    assert_equal [blob.id], Comment.last.files.blobs.ids
  end

  test 'attachment restrictions apply to API edits before files are saved' do
    @discussion.topic.update!(attachments_admin_only: true)
    blob = ActiveStorage::Blob.create_and_upload!(io: StringIO.new('document'), filename: 'document.txt', content_type: 'text/plain')
    sign_in @user

    assert_no_difference 'ActiveStorage::Attachment.count' do
      put :update, params: {id: @user_comment.id, comment: {body: 'Changed', image_files: [blob.signed_id]}}
    end
    assert_response :forbidden
    assert_equal 'User comment', @user_comment.reload.body
  end

  test "update admins can edit user content true" do
    sign_in @admin
    @group.update(admins_can_edit_user_content: true)
    comment_params = { body: "updated content" }
    post :update, params: { id: @user_comment.id, comment: comment_params }
    assert_response :success
    assert_equal comment_params[:body], @user_comment.reload.body
  end

  test "update admins can edit user content false" do
    sign_in @admin
    @group.update(admins_can_edit_user_content: false)
    comment_params = { body: "updated content" }
    post :update, params: { id: @user_comment.id, comment: comment_params }
    assert_response :forbidden
  end

  test "update unpermitted params" do
    sign_in @user
    comment_params = { body: "updated content", dontmindme: "wild wooly byte virus" }
    put :update, params: { id: @user_comment.id, comment: comment_params }
    assert_response :bad_request
  end

  test "update unauthorized user" do
    sign_in @alien
    other_user = User.create!(name: "Other User", username: "otheruser", email: "other@example.com")
    sign_in other_user
    comment_params = { body: "updated content" }
    put :update, params: { id: @user_comment.id, comment: comment_params }
    assert_response :forbidden
  end

  test "update validation errors" do
    sign_in @user
    comment_params = { body: "" }
    put :update, params: { id: @user_comment.id, comment: comment_params }
    assert_response :unprocessable_entity
    json = JSON.parse(response.body)
    assert_includes json['errors']['body'].join, "can't be blank"
  end

  test "update discarded comment is forbidden" do
    CommentService.discard(comment: @user_comment, actor: @admin)

    sign_in @user
    put :update, params: { id: @user_comment.id, comment: { body: "updated content" } }

    assert_response :forbidden
    @user_comment.reload
    assert @user_comment.discarded?
    assert_equal "User comment", @user_comment.body
  end

  test "destroy removes a discarded comment and returns its remaining sibling items" do
    sign_in @user
    CommentService.discard(comment: @user_comment, actor: @user)
    deleted_item_id = @user_comment.created_topic_item.id

    delete :destroy, params: { id: @user_comment.id }

    assert_response :success
    refute Comment.exists?(@user_comment.id)
    item_ids = response.parsed_body.fetch('topic_items').pluck('id')
    assert_includes item_ids, @admin_comment.created_topic_item.id
    refute_includes item_ids, deleted_item_id
  end

  test "stance replies are forbidden until hidden results are revealed by closing" do
    poll = PollService.create(params: {topic_id: topics(:discussion_topic).id, title: 'Reply permissions',
      poll_type: 'proposal', poll_option_names: ['Agree'], opening_at: Time.current, closing_at: 2.days.from_now,
      hide_results: 'until_closed'}, actor: @admin)
    stance = poll.stances.latest.find_by!(participant: @user)
    stance.choice = 'Agree'
    StanceService.create(stance: stance, actor: @user)
    sign_in @admin
    params = {comment: {parent_type: 'Stance', parent_id: stance.id, body: 'Reply'}}
    assert_no_difference(['Comment.count', 'TopicItem.count']) { post :create, params: params }
    assert_response :forbidden
    PollService.close(poll: poll, actor: @admin)
    assert_difference('Comment.count') { post :create, params: params }
    assert_response :success
  end

  test "create success" do
    sign_in @user
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "original content" }
    assert_difference 'Comment.count', 1 do
      post :create, params: { comment: comment_params }
    end
    assert_response :success
  end

  test "posting and editing return successfully without running search indexing" do
    sign_in @user
    Comment.stub(:pg_search_insert_statement, ->(**) { raise 'search indexing unavailable' }) do
      post :create, params: {comment: {parent_type: 'Discussion', parent_id: @discussion.id, body: 'Deferred search'}}
      assert_response :success
      comment = Comment.find_by!(body: 'Deferred search')
      assert_not PgSearch::Document.exists?(searchable: comment)
      assert_enqueued_with(job: ReindexSearchDocumentWorker, args: ['Comment', comment.id])

      put :update, params: {id: comment.id, comment: {body: 'Deferred search edited'}}
      assert_response :success
      assert_equal 'Deferred search edited', comment.reload.body
      assert_not PgSearch::Document.exists?(searchable: comment)
    end
  end

  test "create warns the reply author when the original comment is deleted" do
    parent_id = @user_comment.id
    CommentService.destroy(comment: @user_comment, actor: @user)
    sign_in @user

    assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
      post :create, params: { comment: { parent_type: "Comment", parent_id: parent_id, body: "Stale reply" } }
    end

    assert_response :unprocessable_entity
    assert_equal I18n.t("errors.item_you_are_replying_to_deleted"), JSON.parse(response.body).fetch("flash").fetch("error")
  end

  test "create warns the reply author when the original comment is discarded" do
    CommentService.discard(comment: @user_comment, actor: @admin)
    sign_in @user

    assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
      post :create, params: {
        locale: "es",
        comment: { parent_type: "Comment", parent_id: @user_comment.id, body: "Stale reply" }
      }
    end

    assert_response :unprocessable_entity
    assert_equal I18n.t("errors.item_you_are_replying_to_deleted", locale: :es), JSON.parse(response.body).fetch("flash").fetch("error")
  end

  test "create warns the comment author when a legacy topicless discussion is discarded" do
    @discussion.update_columns(topic_id: nil, discarded_at: Time.current)
    sign_in @user

    assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
      post :create, params: { comment: { parent_type: "Discussion", parent_id: @discussion.id, body: "Stale comment" } }
    end

    assert_response :unprocessable_entity
    assert_equal I18n.t("errors.item_you_are_replying_to_deleted"), JSON.parse(response.body).fetch("flash").fetch("error")
  end

  test "create warns the comment author when the poll is discarded" do
    poll = PollService.create(params: {
      title: "Comment target",
      poll_type: "poll",
      topic_id: @discussion.topic_id,
      poll_option_names: %w[Agree Disagree],
      opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @admin)
    PollService.discard(poll: poll, actor: @admin)
    sign_in @user

    assert_no_difference ["Comment.count", "TopicItem.count", "Notification.count"] do
      post :create, params: { comment: { parent_type: "Poll", parent_id: poll.id, body: "Stale comment" } }
    end

    assert_response :unprocessable_entity
    assert_equal I18n.t("errors.item_you_are_replying_to_deleted"), JSON.parse(response.body).fetch("flash").fetch("error")
  end

  test "create prevents xss src" do
    sign_in @user
    post :create, params: { comment: { parent_type: 'Discussion', parent_id: @discussion.id, body: "<img src=\"javascript:alert('hi')\" >hello", body_format: "html" } }
    assert_response :success
    assert_equal "<img>hello", Comment.last.body
  end

  test "create prevents xss href" do
    sign_in @user
    post :create, params: { comment: { parent_type: 'Discussion', parent_id: @discussion.id, body: "<a href=\"javascript:alert('hi')\" >hello</a>", body_format: "html" } }
    assert_response :success
  end

  test "create allows guests to comment" do
    sign_in @user
    @discussion.group.memberships.find_by(user: @user).destroy
    @discussion.add_guest!(@user, @discussion.author)

    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "original content" }
    assert_difference 'Comment.count', 1 do
      post :create, params: { comment: comment_params }
    end
    assert_response :success
  end

  test "create disallows aliens to comment" do
    sign_in @user
    @discussion.group.memberships.find_by(user: @user).destroy
    @discussion.topic_readers.find_by(user: @user).destroy
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "original content" }
    post :create, params: { comment: comment_params }
    assert_response :forbidden
  end

  test "create responds with discussion and topic with reader" do
    sign_in @user
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "original content" }
    post :create, params: { comment: comment_params }
    json = JSON.parse(response.body)
    assert json['discussions'][0].present?
    assert json['topics'][0]['topic_reader_id'].present?
  end

  test "create responds with json" do
    sign_in @user
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "original content" }
    post :create, params: { comment: comment_params }
    json = JSON.parse(response.body)
    assert_includes json.keys, "users"
    assert_includes json.keys, "comments"
  end

  test "create mentions appropriate users" do
    sign_in @user
    @group.add_member!(@alien) unless @group.members.include?(@alien)
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "Hello, @#{@alien.username}!" }
    assert_difference 'Notification.where(kind: "user_mentioned").count', 1 do
      post :create, params: { comment: comment_params }, format: :json
    end
  end

  test "create does not invite non members to discussion" do
    sign_in @user
    non_member_user = User.create!(name: "Non Member", username: "nonmembercomment", email: "nonmembercomment@example.com")
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "Hello, @#{non_member_user.username}!" }
    post :create, params: { comment: comment_params }, format: :json
    assert_response :success
  end

  test "create unpermitted params" do
    sign_in @user
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "original content", dontmindme: "wild wooly byte virus" }
    post :create, params: { comment: comment_params }
    assert_response :bad_request
  end

  test "create validation errors" do
    sign_in @user
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "" }
    post :create, params: { comment: comment_params }
    json = JSON.parse(response.body)
    assert_response :unprocessable_entity
    assert_includes json['errors']['body'].join, "can't be blank"
  end

  test "discard allowed" do
    sign_in @admin
    delete :discard, params: { id: @admin_comment.id }
    assert_response :success
    @admin_comment.reload
    assert @admin_comment.discarded?
    assert_equal @admin.id, @admin_comment.discarded_by
    serialized = response.parsed_body.fetch('comments').find { |comment| comment['id'] == @admin_comment.id }
    assert_not_nil serialized.fetch('discarded_at')
    assert_equal @admin.id, serialized.fetch('discarded_by')
  end

  test "discard not allowed" do
    sign_in @alien
    delete :discard, params: { id: @admin_comment.id }
    assert_response :forbidden
    @admin_comment.reload
    assert_not @admin_comment.discarded?
  end

  test "author cannot undiscard comment discarded by admin" do
    CommentService.discard(comment: @user_comment, actor: @admin)

    sign_in @user
    post :undiscard, params: { id: @user_comment.id }

    assert_response :forbidden
    assert @user_comment.reload.discarded?
    assert_equal @admin.id, @user_comment.discarded_by
  end

  test "author can undiscard comment they discarded" do
    CommentService.discard(comment: @user_comment, actor: @user)

    sign_in @user
    post :undiscard, params: { id: @user_comment.id }

    assert_response :success
    assert_not @user_comment.reload.discarded?
    serialized = response.parsed_body.fetch('comments').find { |comment| comment['id'] == @user_comment.id }
    assert_nil serialized.fetch('discarded_at')
    assert_equal @user_comment.body, serialized.fetch('body')
  end

  test "create denied when allow_comments is false" do
    sign_in @user
    @discussion.topic.update!(allow_comments: false)
    comment_params = { parent_type: 'Discussion', parent_id: @discussion.id, body: "should be denied" }
    post :create, params: { comment: comment_params }
    assert_response :forbidden
  end
end
