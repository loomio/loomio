require "test_helper"

class Api::V1::TopicsBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:user)
    @group = groups(:group)
    @t1 = DiscussionService.create(params: { title: "Batch One", group_id: @group.id }, actor: @admin).topic
    @t2 = DiscussionService.create(params: { title: "Batch Two", group_id: @group.id }, actor: @admin).topic
    @t3 = DiscussionService.create(params: { title: "Batch Three", group_id: @group.id }, actor: @admin).topic
  end

  def sign_in_as(user)
    user.update!(password: "TestPassword123!")
    post "/api/v1/sessions", params: { user: { email: user.email, password: "TestPassword123!" } }, as: :json
    assert_response :success
  end

  def perform_undo(undo)
    send(undo.fetch("method"), "/api/v1/topics/#{undo.fetch('path')}", params: undo.fetch("params"), as: :json)
  end

  test "batch dismiss only records newly dismissed topics in undo and recall reverses them exactly" do
    sign_in_as @member
    TopicService.dismiss(topic: @t1, actor: @member)
    original_dismissed_at = TopicReader.find_by!(user: @member, topic: @t1).dismissed_at

    patch "/api/v1/topics/dismiss", params: { topic_ids: [@t1.id, @t2.id, @t3.id] }, as: :json
    assert_response :success

    meta = response.parsed_body.fetch("meta")
    assert_equal 2, meta.fetch("updated_count")
    assert_equal "recall", meta.dig("undo", "path")
    assert_equal [@t2.id, @t3.id].sort, meta.dig("undo", "params", "topic_ids").sort

    assert_not_nil TopicReader.find_by!(user: @member, topic: @t2).dismissed_at
    assert_not_nil TopicReader.find_by!(user: @member, topic: @t3).dismissed_at

    # Execute reciprocal undo: t2 & t3 become recalled while already-dismissed t1 stays dismissed
    perform_undo(meta.fetch("undo"))
    assert_response :success
    assert_equal original_dismissed_at.to_i, TopicReader.find_by!(user: @member, topic: @t1).dismissed_at.to_i
    assert_nil TopicReader.find_by!(user: @member, topic: @t2).dismissed_at
    assert_nil TopicReader.find_by!(user: @member, topic: @t3).dismissed_at
  end

  test "batch set_volume restores heterogeneous prior volumes on undo" do
    sign_in_as @member
    TopicReader.find_or_create_for!(user: @member, topic: @t1).update!(volume_email: :loud, volume_push: :normal)
    TopicReader.find_or_create_for!(user: @member, topic: @t2).update!(volume_email: :normal, volume_push: :quiet)

    patch "/api/v1/topics/set_volume", params: { topic_ids: [@t1.id, @t2.id], volume_email: "quiet", volume_push: "quiet" }, as: :json
    assert_response :success
    assert_equal "quiet", TopicReader.find_by!(user: @member, topic: @t1).volume_email
    assert_equal "quiet", TopicReader.find_by!(user: @member, topic: @t2).volume_email

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "set_volume", undo.fetch("path")

    perform_undo(undo)
    assert_response :success
    assert_equal %w[loud normal], [
      TopicReader.find_by!(user: @member, topic: @t1).volume_email,
      TopicReader.find_by!(user: @member, topic: @t1).volume_push
    ]
    assert_equal %w[normal quiet], [
      TopicReader.find_by!(user: @member, topic: @t2).volume_email,
      TopicReader.find_by!(user: @member, topic: @t2).volume_push
    ]
  end

  test "batch pin and unpin support select_all with exclusions and reciprocal undo" do
    sign_in_as @admin

    patch "/api/v1/topics/pin", params: {
      select_all: true,
      filter_params: { group_id: @group.id, filter: "unlocked" },
      excluded_topic_ids: [@t3.id]
    }, as: :json
    assert_response :success

    assert_not_nil @t1.reload.pinned_at
    assert_not_nil @t2.reload.pinned_at
    assert_nil @t3.reload.pinned_at

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "unpin", undo.fetch("path")
    assert_includes undo.dig("params", "topic_ids"), @t1.id
    assert_includes undo.dig("params", "topic_ids"), @t2.id
    refute_includes undo.dig("params", "topic_ids"), @t3.id

    perform_undo(undo)
    assert_response :success
    assert_nil @t1.reload.pinned_at
    assert_nil @t2.reload.pinned_at
  end

  test "batch pin rejects whole batch when any selected topic is locked or direct" do
    sign_in_as @admin
    TopicService.lock(topic: @t2, actor: @admin)

    patch "/api/v1/topics/pin", params: { topic_ids: [@t1.id, @t2.id] }, as: :json
    assert_response :unprocessable_entity
    assert_nil @t1.reload.pinned_at

    direct = DiscussionService.create(params: { title: "Direct thread" }, actor: @admin).topic
    patch "/api/v1/topics/pin", params: { topic_ids: [@t1.id, direct.id] }, as: :json
    assert_response :unprocessable_entity
    assert_nil @t1.reload.pinned_at
  end

  test "batch lock fails whole batch if user lacks permission on any selected topic" do
    other_group = groups(:alien_group)
    other_group.add_member!(@admin) # member only, not admin
    other_topic = DiscussionService.create(params: { title: "Alien thread", group_id: other_group.id }, actor: users(:alien)).topic
    sign_in_as @admin

    patch "/api/v1/topics/lock", params: { topic_ids: [@t1.id, other_topic.id] }, as: :json
    assert_response :forbidden
    assert_nil @t1.reload.locked_at
    assert_nil other_topic.reload.locked_at
  end

  test "batch lock fails whole batch if any selected topic has an open poll" do
    PollService.create(params: {
      title: "Open poll",
      poll_type: "proposal",
      poll_option_names: %w[Agree Disagree],
      opening_at: Time.current, closing_at: 2.days.from_now,
      topic_id: @t2.id,
      group_id: @group.id
    }, actor: @admin)
    sign_in_as @admin

    patch "/api/v1/topics/lock", params: { topic_ids: [@t1.id, @t2.id] }, as: :json
    assert_response :unprocessable_entity
    assert_nil @t1.reload.locked_at
    assert_nil @t2.reload.locked_at
  end

  test "batch lock records paper trail versions and undo unlocks cleanly" do
    sign_in_as @admin

    patch "/api/v1/topics/lock", params: { topic_ids: [@t1.id, @t2.id] }, as: :json
    assert_response :success
    assert_not_nil @t1.reload.locked_at
    assert_not_nil @t2.reload.locked_at
    assert_equal @admin.id, @t1.locker_id
    assert_equal @admin.id, @t1.versions.last.whodunnit

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "unlock", undo.fetch("path")

    perform_undo(undo)
    assert_response :success
    assert_nil @t1.reload.locked_at
    assert_nil @t2.reload.locked_at
  end

  # -- Tier 3: Tags, Discard/Undiscard, Move/MoveAccess, Async Worker --

  test "batch tags applies add/remove deltas without clobbering existing tags and undo is exact" do
    sign_in_as @admin
    TopicService.update_tags(topic: @t1, tags: %w[Urgent Policy], actor: @admin)
    TopicService.update_tags(topic: @t2, tags: %w[Finance], actor: @admin)

    patch "/api/v1/topics/tags", params: {
      topic_ids: [@t1.id, @t2.id],
      add_tags: %w[Urgent],
      remove_tags: %w[Policy]
    }, as: :json
    assert_response :success

    assert_equal %w[Urgent], @t1.reload.tags
    assert_equal %w[Finance Urgent], @t2.reload.tags

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "tags", undo.fetch("path")

    perform_undo(undo)
    assert_response :success
    assert_equal %w[Policy Urgent], @t1.reload.tags
    assert_equal %w[Finance], @t2.reload.tags
  end

  test "batch tags fails whole batch when any topic is locked" do
    sign_in_as @admin
    TopicService.lock(topic: @t2, actor: @admin)

    patch "/api/v1/topics/tags", params: { topic_ids: [@t1.id, @t2.id], add_tags: %w[NewTag] }, as: :json
    assert_response :forbidden
    assert_empty @t1.reload.tags
  end

  test "batch discard and undiscard undo preserve previously discarded child polls and group counts" do
    sign_in_as @admin
    old_discard_time = 2.days.ago.change(usec: 0)
    old_poll = PollService.create(params: {
      title: "Already deleted poll", poll_type: "proposal",
      poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 2.days.from_now,
      topic_id: @t1.id, group_id: @group.id
    }, actor: @admin)
    old_poll.update_columns(discarded_at: old_discard_time, discarded_by: @admin.id)

    live_poll = PollService.create(params: {
      title: "Live poll", poll_type: "proposal",
      poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 2.days.from_now,
      topic_id: @t1.id, group_id: @group.id
    }, actor: @admin)

    count_before = @group.reload.discussions_count

    delete "/api/v1/topics/discard", params: { topic_ids: [@t1.id, @t2.id] }, as: :json
    assert_response :success

    assert_not_nil @t1.reload.discarded_at
    assert_not_nil @t2.reload.discarded_at
    assert_not_nil @t1.topicable.reload.discarded_at
    assert_not_nil live_poll.reload.discarded_at
    assert_equal old_discard_time, old_poll.reload.discarded_at
    assert_equal count_before - 2, @group.reload.discussions_count

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "undiscard", undo.fetch("path")

    perform_undo(undo)
    assert_response :success
    assert_nil @t1.reload.discarded_at
    assert_nil @t2.reload.discarded_at
    assert_nil @t1.topicable.reload.discarded_at
    assert_nil live_poll.reload.discarded_at
    assert_equal old_discard_time, old_poll.reload.discarded_at
    assert_equal count_before, @group.reload.discussions_count
  end

  test "batch move_access previews aggregate access loss and privacy conversion" do
    public_group = groups(:public_group)
    public_group.add_admin!(@admin)
    sign_in_as @admin

    post "/api/v1/topics/move_access", params: {
      topic_ids: [@t1.id, @t2.id],
      group_id: public_group.id
    }, as: :json
    assert_response :success
    body = response.parsed_body
    assert_equal 2, body.fetch("topics_count")
    assert_equal 2, body.fetch("private_to_public_count")
    assert_operator body.fetch("members_losing_access_count"), :>, 0
  end

  test "batch move supports moving all filtered topics to another group and undo restores group and privacy" do
    public_group = groups(:public_group)
    public_group.add_admin!(@admin)
    sign_in_as @admin

    patch "/api/v1/topics/move", params: {
      select_all: true,
      filter_params: { group_id: @group.id, filter: "unlocked" },
      excluded_topic_ids: [@t3.id],
      group_id: public_group.id
    }, as: :json
    assert_response :success

    assert_equal public_group.id, @t1.reload.group_id
    assert_equal public_group.id, @t2.reload.group_id
    assert_equal false, @t1.private
    assert_equal false, @t2.private
    assert_equal @group.id, @t3.reload.group_id

    undo = response.parsed_body.dig("meta", "undo")
    assert_equal "move", undo.fetch("path")

    perform_undo(undo)
    assert_response :success
    assert_equal @group.id, @t1.reload.group_id
    assert_equal @group.id, @t2.reload.group_id
    assert_equal true, @t1.private
    assert_equal true, @t2.private
  end

  test "batch move to direct rejects whole batch when any topic has an anonymous poll" do
    PollService.create(params: {
      title: "Anon poll", poll_type: "proposal",
      poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 2.days.from_now,
      topic_id: @t2.id, group_id: @group.id, anonymous: true
    }, actor: @admin)
    sign_in_as @admin

    patch "/api/v1/topics/move", params: {
      topic_ids: [@t1.id, @t2.id],
      make_direct: true
    }, as: :json
    assert_response :unprocessable_entity
    assert_equal @group.id, @t1.reload.group_id
    assert_equal @group.id, @t2.reload.group_id
  end

  test "large Tier 3 batch enqueues worker, returns 202, and broadcasts completion with undo" do
    dest = groups(:subgroup)
    sign_in_as @admin
    original_limit = TopicService::BATCH_SYNC_SERIALIZE_LIMIT
    broadcasts = []

    TopicService.send(:remove_const, :BATCH_SYNC_SERIALIZE_LIMIT)
    TopicService.const_set(:BATCH_SYNC_SERIALIZE_LIMIT, 2)
    begin
      assert_enqueued_with(job: TopicBatchActionWorker) do
        patch "/api/v1/topics/move", params: {
          topic_ids: [@t1.id, @t2.id, @t3.id],
          group_id: dest.id
        }, as: :json
      end
      assert_response :accepted
      assert_equal true, response.parsed_body.dig("meta", "queued")
      assert_equal 3, response.parsed_body.dig("meta", "total")

      ActionCable.server.stub(:broadcast, ->(channel, payload) { broadcasts << [channel, payload] }) do
        perform_enqueued_jobs(only: TopicBatchActionWorker)
      end
    ensure
      TopicService.send(:remove_const, :BATCH_SYNC_SERIALIZE_LIMIT)
      TopicService.const_set(:BATCH_SYNC_SERIALIZE_LIMIT, original_limit)
    end

    assert_equal [dest.id, dest.id, dest.id], [@t1.reload.group_id, @t2.reload.group_id, @t3.reload.group_id]
    completion = broadcasts.find { |channel, payload| channel == "user_#{@admin.id}" && payload.is_a?(Hash) && payload[:batch_action] }
    assert_not_nil completion
    assert_equal "completed", completion.last.dig(:batch_action, :status)
    assert_equal 3, completion.last.dig(:batch_action, :updated_count)
    undo = completion.last.dig(:batch_action, :undo).deep_stringify_keys
    assert_equal "move", undo.fetch("path")

    perform_undo(undo)
    assert_response :success
    assert_equal [@group.id, @group.id, @group.id], [@t1.reload.group_id, @t2.reload.group_id, @t3.reload.group_id]
  end
end
