class MoveCommentsWorker < ApplicationJob
  def perform(topic_item_ids, source_topic_id, target_topic_id, actor_id = nil)
    source_topic = Topic.find(source_topic_id)
    target_topic = Topic.find(target_topic_id)

    target_topicable = target_topic.topicable

    # Moving a branch changes both its domain records and its projected topic
    # tree. Keep those changes atomic; the deferred same-topic parent constraint
    # verifies the rebuilt tree when this transaction commits.
    Topic.where(id: [source_topic_id, target_topic_id]).order(:id).with_write_lock(:id) do
      ActiveRecord::Base.connection.execute("SET CONSTRAINTS topic_items_parent_same_topic DEFERRED")

      # sanitize topic_item_ids (so they cannot be from another topic), and ensure we have any children
      topic_item_ids = TopicItem.where(id: topic_item_ids, topic_id: source_topic_id).pluck(:id)
      topic_item_ids = all_topic_item_ids(topic_item_ids, source_topic_id)

      all_topic_items = TopicItem.where(id: topic_item_ids)
      all_comments = Comment.where(id: TopicItem.where(id: topic_item_ids, itemable_type: 'Comment').pluck(:itemable_id))
      all_polls = Poll.where(id: TopicItem.where(id: topic_item_ids, itemable_type: 'Poll').pluck(:itemable_id))

      # update polls to point to target topic
      all_polls.update_all(topic_id: target_topic_id)
      if source_topic.group_id != target_topic.group_id
        Group.where(id: [source_topic.group_id, target_topic.group_id]).order(:id).each(&:update_content_counts)
      end

      # reparent comments whose parent is not also being moved
      moved_itemable_ids = all_topic_items.pluck(:itemable_type, :itemable_id).map { |t, id| [ t, id ] }
      all_comments.each do |comment|
        unless moved_itemable_ids.include?([ comment.parent_type, comment.parent_id ])
          comment.update_columns(parent_id: target_topicable.id, parent_type: target_topicable.class.name)
        end
      end

      all_topic_items.update_all(topic_id: target_topic_id, sequence_id: nil)

      moved_comment_ids = all_comments.pluck(:id)
      moved_poll_ids = all_polls.pluck(:id)
      moved_outcome_ids = moved_poll_ids.any? ? Outcome.where(poll_id: moved_poll_ids).pluck(:id) : []
      Task.where(record_type: 'Comment', record_id: moved_comment_ids).update_all(topic_id: target_topic_id) if moved_comment_ids.any?
      Task.where(record_type: 'Poll', record_id: moved_poll_ids).update_all(topic_id: target_topic_id) if moved_poll_ids.any?
      Task.where(record_type: 'Outcome', record_id: moved_outcome_ids).update_all(topic_id: target_topic_id) if moved_outcome_ids.any?

      TopicService.repair(target_topic_id)
      TagService.refresh_topic_tags!([source_topic_id, target_topic_id])
      source_was_discarded = source_topic.topicable_type == 'Poll' &&
                             all_polls.exists?(source_topic.topicable_id) &&
                             !TopicItem.exists?(topic_id: source_topic_id)
      source_topic.update!(discarded_at: Time.current, discarded_by: actor_id) if source_was_discarded
      TopicService.repair(source_topic_id) unless source_was_discarded

      # Attachments resolve their group through their record; no denormalized group_id to update.
    end

    ActiveRecord.after_all_transactions_commit do
      ReindexDiscussionWorker.perform_later(target_topicable.id) if target_topicable.is_a?(Discussion)
      ReindexDiscussionWorker.perform_later(source_topic.topicable_id) if source_topic.topicable_type == 'Discussion'
      # Bulk topic-item updates bypass Poll's indexing callback.
      Poll.where(id: TopicItem.where(id: topic_item_ids, itemable_type: 'Poll').select(:itemable_id))
        .pluck(:id).each { |poll_id| ReindexPollWorker.perform_later(poll_id) }
    end

    MessageChannelService.publish_models([ source_topic ], group_id: source_topic.group_id)
    MessageChannelService.publish_models([ target_topic ], group_id: target_topic.group_id)
    MessageChannelService.publish_models(target_topic.items, group_id: target_topic.group_id)
  end

  def all_topic_item_ids(root_ids, topic_id)
    all_ids = find_child_ids(root_ids, topic_id)
    if all_ids.length == root_ids.length
      all_ids
    else
      all_topic_item_ids(all_ids, topic_id)
    end
  end

  def find_child_ids(ids, topic_id)
    ids += TopicItem.where(topic_id: topic_id, parent_id: ids).pluck(:id)
    ids.uniq.sort
  end
end
