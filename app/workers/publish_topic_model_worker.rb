class PublishTopicModelWorker < ApplicationJob
  # Live updates run outside the request, so a topic with many guests cannot
  # slow down or time out the change that triggered them. The model is loaded
  # when the job runs: a deleted record is skipped, and stance visibility is
  # checked again because results may have been hidden since it was enqueued.
  def perform(model_class_name, model_id, exclude_types: [])
    model = model_class_name.constantize.find_by(id: model_id)
    return unless model
    return if model.is_a?(Stance) && !model.shared_update_visible?

    topic = model.is_a?(Topic) ? model : model.topic
    if topic
      MessageChannelService.publish_topic_models(
        [ model ],
        topic: topic,
        group_id: model.group_id,
        exclude_types: exclude_types
      )
    elsif model.group_id
      MessageChannelService.publish_models(
        [ model ],
        group_id: model.group_id,
        scope: exclude_types.present? ? { exclude_types: exclude_types } : {}
      )
    end
  end
end
