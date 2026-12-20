require "test_helper"
require_relative "../support/access_volume_matrix"

class TopicSelectionTest < ActiveSupport::TestCase
  test "SQL authorization matches Ability::Topic across the access matrix for group and direct topics" do
    group_topic = topics(:discussion_topic)
    direct_topic = topics(:direct_topic)

    AccessVolumeMatrix::ROLES.each do |role|
      actor = users(role)
      [group_topic, direct_topic].each do |topic|
        %i[update pin unpin move discard undiscard update_tags].each do |action|
          expected = actor.can?(action, topic)
          selection = TopicSelection.from_params({ topic_ids: [topic.id] }, actor: actor, include_discarded: action == :undiscard)
          actual = begin
            selection.authorize!(action)
            true
          rescue CanCan::AccessDenied
            false
          end
          assert_equal expected, actual, "role=#{role} topic=#{topic.id} action=#{action}"
        end
      end
    end
  end

  test "all-or-nothing fails when any explicit topic_id is unauthorized or invisible" do
    admin = users(:admin)
    visible = topics(:discussion_topic)
    alien = discussions(:alien_discussion).topic

    selection = TopicSelection.from_params({ topic_ids: [visible.id, alien.id] }, actor: admin)
    assert_raises(CanCan::AccessDenied) { selection.authorize!(:dismiss) }
    assert_raises(CanCan::AccessDenied) { selection.authorize!(:lock) }

    nonexistent = TopicSelection.from_params({ topic_ids: [visible.id, 999_999_999] }, actor: admin)
    assert_raises(CanCan::AccessDenied) { nonexistent.authorize!(:dismiss) }
  end

  test "disabled group permits dismiss but rejects admin mutations" do
    admin = users(:admin)
    topic = topics(:discussion_topic)
    Subscription.for!(topic.group).update!(state: :canceled, expires_at: 1.day.ago)

    assert_equal [topic.id], TopicSelection.from_params({ topic_ids: [topic.id] }, actor: admin).authorize!(:dismiss)
    %i[pin unpin lock unlock update move discard update_tags].each do |action|
      assert_raises(CanCan::AccessDenied, "expected #{action} forbidden on disabled group") do
        TopicSelection.from_params({ topic_ids: [topic.id] }, actor: admin).authorize!(action)
      end
    end
  end

  test "select_all resolves TopicListQuery with filters and exclusions" do
    admin = users(:admin)
    group = groups(:group)
    d1 = DiscussionService.create(params: { title: "Alpha", group_id: group.id }, actor: admin).topic
    d2 = DiscussionService.create(params: { title: "Beta", group_id: group.id }, actor: admin).topic
    d3 = DiscussionService.create(params: { title: "Locked", group_id: group.id }, actor: admin).topic
    TopicService.lock(topic: d3, actor: admin)

    selection = TopicSelection.from_params(
      {
        select_all: true,
        filter_params: { group_id: group.id, filter: "unlocked", unread: false },
        excluded_topic_ids: [d2.id]
      },
      actor: admin
    )

    ids = selection.resolve_ids!
    assert_includes ids, d1.id
    refute_includes ids, d2.id
    refute_includes ids, d3.id
  end
end
