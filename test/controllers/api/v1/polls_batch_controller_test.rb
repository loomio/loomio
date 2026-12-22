require "test_helper"

class Api::V1::PollsBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:user)
    @group = groups(:group)
    @discussion = DiscussionService.create(params: { title: "Host thread", group_id: @group.id }, actor: @admin)

    @p1 = PollService.create(params: {
      title: "Standalone Poll 1",
      poll_type: "proposal",
      poll_option_names: %w[Agree Disagree],
      opening_at: Time.current, closing_at: 3.days.from_now,
      group_id: @group.id
    }, actor: @admin)

    @p2 = PollService.create(params: {
      title: "Embedded Poll 2",
      poll_type: "proposal",
      poll_option_names: %w[Agree Disagree],
      opening_at: Time.current, closing_at: 4.days.from_now,
      group_id: @group.id,
      topic_id: @discussion.topic.id
    }, actor: @admin)
  end

  def sign_in_as(user)
    user.update!(password: "TestPassword123!")
    post "/api/v1/sessions", params: { user: { email: user.email, password: "TestPassword123!" } }, as: :json
    assert_response :success
  end

  def cast_vote(poll, user, choice: "Agree")
    stance = poll.stances.latest.find_by!(participant: user)
    stance.choice = choice
    StanceService.create(stance: stance, actor: user)
  end

  test "remind_preview counts distinct voters and uncast voters across polls" do
    cast_vote(@p1, @member)
    sign_in_as @admin

    post "/api/v1/polls/remind_preview", params: { poll_ids: [@p1.id, @p2.id] }, as: :json
    assert_response :success
    body = response.parsed_body
    assert_equal 2, body.fetch("polls_count")
    assert_equal 2, body.fetch("active_polls_count")
    assert_equal 0, body.fetch("anonymous_polls_count")
    assert_operator body.fetch("voters_count"), :>=, 1
    assert_operator body.fetch("uncast_voters_count"), :>=, 1
  end

  test "remind_preview hides uncast count when any selected poll is anonymous" do
    anon = PollService.create(params: {
      title: "Secret Vote",
      poll_type: "proposal",
      poll_option_names: %w[Yes No],
      opening_at: Time.current, closing_at: 3.days.from_now,
      group_id: @group.id,
      anonymous: true
    }, actor: @admin)
    sign_in_as @admin

    post "/api/v1/polls/remind_preview", params: { poll_ids: [@p1.id, anon.id] }, as: :json
    assert_response :success
    body = response.parsed_body
    assert_equal 1, body.fetch("anonymous_polls_count")
    assert_nil body.fetch("uncast_voters_count")
    assert_operator body.fetch("voters_count"), :>=, 1
  end

  test "batch remind notifies only uncast voters per poll with custom message" do
    cast_vote(@p1, @member)
    sign_in_as @admin

    assert_difference -> { Notification.where(kind: "poll_reminder").count }, 2 do
      post "/api/v1/polls/remind", params: {
        poll_ids: [@p1.id, @p2.id],
        recipient_audience: "voters_uncast",
        recipient_message: "Please vote before Friday"
      }, as: :json
    end
    assert_response :success

    meta = response.parsed_body.fetch("meta")
    assert_equal 2, meta.fetch("updated_count")
    assert_operator meta.fetch("notified_users_count"), :>=, 1

    n1 = Notification.where(kind: "poll_reminder", subject: @p1).last!
    n2 = Notification.where(kind: "poll_reminder", subject: @p2).last!
    refute_includes n1.recipient_user_ids, @member.id
    assert_includes n2.recipient_user_ids, @member.id
    assert_equal "Please vote before Friday", n1.recipient_message
  end

  test "batch remind rejects voters_uncast when any selected poll is anonymous without sending notifications" do
    anon = PollService.create(params: {
      title: "Secret Vote",
      poll_type: "proposal",
      poll_option_names: %w[Yes No],
      opening_at: Time.current, closing_at: 3.days.from_now,
      group_id: @group.id,
      anonymous: true
    }, actor: @admin)
    sign_in_as @admin

    assert_no_difference -> { Notification.where(kind: "poll_reminder").count } do
      post "/api/v1/polls/remind", params: {
        poll_ids: [@p1.id, anon.id],
        recipient_audience: "voters_uncast"
      }, as: :json
    end
    assert_response :unprocessable_entity

    # Reminding all eligible voters is permitted even when anonymous polls are included
    assert_difference -> { Notification.where(kind: "poll_reminder").count }, 2 do
      post "/api/v1/polls/remind", params: {
        poll_ids: [@p1.id, anon.id],
        recipient_audience: "voters"
      }, as: :json
    end
    assert_response :success
  end

  test "batch remind supports select_all with filters and exclusions and rejects closed or unauthorized polls" do
    p3 = PollService.create(params: {
      title: "Excluded Poll",
      poll_type: "proposal",
      poll_option_names: %w[Yes No],
      opening_at: Time.current, closing_at: 5.days.from_now,
      group_id: @group.id
    }, actor: @admin)
    sign_in_as @admin

    post "/api/v1/polls/remind", params: {
      select_all: true,
      filter_params: { group_key: @group.key, subgroups: "none", status: "active" },
      excluded_poll_ids: [p3.id],
      recipient_audience: "voters"
    }, as: :json
    assert_response :success
    assert Notification.where(kind: "poll_reminder", subject: @p1).exists?
    assert Notification.where(kind: "poll_reminder", subject: @p2).exists?
    refute Notification.where(kind: "poll_reminder", subject: p3).exists?

    # Non-admin member cannot remind polls they didn't author when members_can_announce is false
    @group.update!(members_can_announce: false)
    sign_in_as @member
    assert_no_difference -> { Notification.where(kind: "poll_reminder").count } do
      post "/api/v1/polls/remind", params: { poll_ids: [@p1.id], recipient_audience: "voters" }, as: :json
    end
    assert_response :forbidden
  end

  test "batch close closes selected polls and fails whole batch if unauthorized" do
    sign_in_as @member
    post "/api/v1/polls/close", params: { poll_ids: [@p1.id, @p2.id] }, as: :json
    assert_response :forbidden
    assert_nil @p1.reload.closed_at

    sign_in_as @admin
    post "/api/v1/polls/close", params: { poll_ids: [@p1.id, @p2.id] }, as: :json
    assert_response :success
    assert_not_nil @p1.reload.closed_at
    assert_not_nil @p2.reload.closed_at
    assert_equal 2, response.parsed_body.dig("meta", "updated_count")
  end

  test "batch discard and undiscard undo work for both standalone and embedded polls" do
    sign_in_as @admin

    delete "/api/v1/polls/discard", params: { poll_ids: [@p1.id, @p2.id] }, as: :json
    assert_response :success
    assert_not_nil @p1.reload.discarded_at
    assert_not_nil @p1.topic.reload.discarded_at
    assert_not_nil @p2.reload.discarded_at
    assert_nil @discussion.topic.reload.discarded_at

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "undiscard", undo.fetch("path")

    patch "/api/v1/polls/undiscard", params: undo.fetch("params"), as: :json
    assert_response :success
    assert_nil @p1.reload.discarded_at
    assert_nil @p1.topic.reload.discarded_at
    assert_nil @p2.reload.discarded_at
    assert_nil @discussion.topic.reload.discarded_at
  end
end
