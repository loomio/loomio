require 'test_helper'

class Api::V1::VersionsControllerTest < ActionController::TestCase
  test "show returns version for comment" do
    user = users(:user)
    discussion = discussions(:discussion)
    comment = Comment.new(
      body: "Test comment",
      parent: discussion,
      author: user
    )
    CommentService.create(comment: comment, actor: user)

    sign_in user
    get :show, params: { comment_id: comment.id }
    assert_response :success
    version = response.parsed_body.fetch("versions").first
    assert_equal comment.id, version.fetch("item_id")
    assert_equal "Comment", version.fetch("item_type")
    assert_equal comment.versions.first.id, version.fetch("id")
  end

  test "show rejects an absent version without returning an empty success response" do
    comment = CommentService.create(comment: Comment.new(parent: topics(:discussion_topic).topicable, body: 'Versioned'), actor: users(:member_normal))
    sign_in users(:member_normal)

    get :show, params: { comment_id: comment.id, index: comment.versions.count }

    assert_response :not_found
  end

  test "show returns forbidden for discarded comment" do
    user = users(:user)
    discussion = discussions(:discussion)
    comment = Comment.new(
      body: "Test comment",
      parent: discussion,
      author: user
    )
    CommentService.create(comment: comment, actor: user)
    CommentService.discard(comment: comment, actor: user)

    sign_in user
    get :show, params: { comment_id: comment.id }
    assert_response :forbidden
  end

  test "show hides object_changes for another voter's stance while poll results are unavailable" do
    admin = users(:admin)
    voter = users(:user)
    other = users(:member_normal)
    topic = topics(:discussion_topic)
    poll = PollService.create(
      params: {
        topic_id: topic.id,
        title: "Hidden results poll",
        poll_type: "proposal",
        poll_option_names: %w[Agree Disagree],
        opening_at: Time.current, closing_at: 2.days.from_now,
        hide_results: "off"
      },
      actor: admin
    )
    stance = poll.stances.latest.find_by!(participant: voter)
    stance.choice = "Agree"
    stance.reason = "Secret vote reason"
    StanceService.create(stance: stance, actor: voter)
    assert stance.reload.versions.any?

    # Switch to until_closed while open so pre-existing versions remain in the DB.
    PollService.update(poll: poll, params: { hide_results: "until_closed" }, actor: admin)
    version_index = stance.versions.count - 1

    sign_in other
    get :show, params: { stance_id: stance.id, index: version_index }
    assert_response :success
    version = response.parsed_body.fetch("versions").first
    refute version.key?("object_changes")

    # Voter can still inspect their own stance version.
    sign_in voter
    get :show, params: { stance_id: stance.id, index: version_index }
    assert_response :success
    own_version = response.parsed_body.fetch("versions").first
    assert_equal "Secret vote reason", own_version.dig("object_changes", "reason", 1)

    # Once the poll closes, other members can see object_changes.
    PollService.close(poll: poll.reload, actor: admin)
    sign_in other
    get :show, params: { stance_id: stance.id, index: version_index }
    assert_response :success
    closed_version = response.parsed_body.fetch("versions").first
    assert_equal "Secret vote reason", closed_version.dig("object_changes", "reason", 1)
  end

  test "show hides object_changes for a revoked stance" do
    admin = users(:admin)
    voter = users(:user)
    other = users(:member_normal)
    topic = topics(:discussion_topic)
    poll = PollService.create(
      params: {
        topic_id: topic.id,
        title: "Revoked stance poll",
        poll_type: "proposal",
        poll_option_names: %w[Agree Disagree],
        opening_at: Time.current, closing_at: 2.days.from_now,
        hide_results: "off"
      },
      actor: admin
    )
    stance = poll.stances.latest.find_by!(participant: voter)
    stance.choice = "Agree"
    stance.reason = "Soon revoked reason"
    StanceService.create(stance: stance, actor: voter)
    stance.update_columns(revoked_at: Time.current, revoker_id: admin.id)

    sign_in other
    get :show, params: { stance_id: stance.id, index: stance.versions.count - 1 }
    assert_response :success
    version = response.parsed_body.fetch("versions").first
    refute version.key?("object_changes")
  end
end
