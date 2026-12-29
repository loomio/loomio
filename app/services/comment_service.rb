class CommentService
  class ParentDeleted < ActiveRecord::RecordNotFound; end

  def self.create(comment:, actor:, &on_topic_item)
    # Reject deleted targets before authorization follows their topic.
    parent = comment.parent
    raise ParentDeleted, "Comment parent has been deleted" if parent.nil? || parent.discarded?

    actor.ability.authorize! :create, comment
    AttachmentPermissionService.authorize!(record: comment, actor: actor)
    comment.author = actor
    return comment unless comment.valid?

    topic_item = comment.topic.with_write_lock do
      # The poll's result setting may have changed while waiting for this lock.
      parent.association(:poll).reset if parent.is_a?(Stance)
      actor.ability.authorize! :create, comment
      comment.save!
      Sentry.metrics.count("comment.create", attributes: { parent_type: comment.parent_type })
      topic_item = TopicItems::NewComment.create!(
        itemable: comment
      )
      MentionNotificationService.create!(
        subject: topic_item,
        actor: actor
      )
      topic_item
    end
    on_topic_item&.call(topic_item)
    comment
  end

  def self.discard(comment:, actor:, &on_topic_item)
    actor.ability.authorize!(:discard, comment)
    Sentry.metrics.count("comment.discard")
    comment.topic.with_write_lock do
      actor.ability.authorize! :discard, comment
      comment.update(discarded_at: Time.now, discarded_by: actor.id)
      comment.created_topic_item.update(pinned: false)
      comment.topic.update_sequence_info!
    end
    on_topic_item&.call(comment.created_topic_item)
    comment
  end

  def self.undiscard(comment:, actor:, &on_topic_item)
    actor.ability.authorize!(:undiscard, comment)
    comment.topic.with_write_lock do
      actor.ability.authorize! :undiscard, comment
      comment.update(discarded_at: nil, discarded_by: nil)
      comment.created_topic_item.update(user_id: comment.user_id)
    end
    on_topic_item&.call(comment.created_topic_item)
    comment
  end

  def self.destroy(comment:, actor:)
    actor.ability.authorize!(:destroy, comment)
    Sentry.metrics.count("comment.destroy")
    topic = comment.topic
    topic.with_write_lock do
      actor.ability.authorize! :destroy, comment
      Comment.where(parent_type: 'Comment', parent_id: comment.id)
             .update_all(parent_type: comment.parent_type, parent_id: comment.parent_id)
      comment.destroy!
    end
    RepairTopicWorker.perform_later(topic.id)
    MessageChannelService.publish_models([ topic.reload ], group_id: topic.group_id)
  end

  def self.update(comment:, params:, actor:)
    actor.ability.authorize! :update, comment
    comment.edited_at = Time.zone.now

    AttachmentPermissionService.authorize!(record: comment, actor: actor, params: params)
    comment.assign_attributes_and_files(params)
    unless comment.valid?
      Sentry.metrics.count("comment.update_failed", attributes: { columns: comment.errors.attribute_names.join(',') })
      return comment
    end
    comment.topic.with_write_lock do
      actor.ability.authorize! :update, comment
      comment.save!
      Sentry.metrics.count("comment.update")
      MentionNotificationService.create!(
        subject: comment,
        actor: actor,
      )
    end

    MessageChannelService.publish_topic_model(comment)
    comment
  end
end
