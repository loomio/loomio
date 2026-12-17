class MessageChannelService
  # Publish a changed topic model to group members and direct-topic guests.
  # This replaces operational TopicItem rows whose only purpose was to carry the
  # model through the realtime channel.
  def self.publish_topic_model(model, exclude_types: [])
    if exclude_types.present?
      PublishTopicModelWorker.perform_later(model.class.name, model.id, exclude_types: exclude_types)
    else
      PublishTopicModelWorker.perform_later(model.class.name, model.id)
    end
  end

  # Guests are not subscribed to the group channel, so each receives the update
  # on their user channel. Materialize the shared serialization once so guest
  # broadcasts do not re-run ActiveModel::Serializer for every guest.
  def self.publish_topic_models(models, topic:, group_id:, exclude_types: [])
    return if models.blank?

    data = serialize_shared_models(models, exclude_types: exclude_types)
    publish_serialized_records(data, group_id: group_id) if group_id
    topic.guests.pluck(:id).each do |user_id|
      publish_serialized_records(data, user_id: user_id)
    end
  end

  def self.serialize_shared_models(models, exclude_types: [])
    cache = RecordCache.for_collection(models, nil, exclude_types)
    scope = { cache: cache, current_user_id: nil }
    scope[:exclude_types] = exclude_types if exclude_types.present?
    serialize_models(models, scope: scope)&.as_json
  end

  def self.publish_models(models, serializer: nil, scope: {}, root: nil, group_id: nil, user_id: nil, topic_id: nil)
    return if models.blank?

    if user_id && (group_id || topic_id)
      publish_models(models, serializer: serializer, scope: scope, root: root, user_id: user_id)
      publish_models(models, serializer: serializer, scope: scope, root: root, group_id: group_id, topic_id: topic_id)
      return
    end

    if !user_id && (group_id || topic_id)
      scope = scope.except(:current_user, :current_user_id)
    end

    cache = RecordCache.for_collection(models, user_id, scope[:exclude_types] || [])
    data = serialize_models(models, serializer: serializer, scope: scope.merge(cache: cache, current_user_id: user_id), root: root)
    publish_serialized_records(data, group_id: group_id, user_id: user_id, topic_id: topic_id)
  end

  def self.serialize_models(models, serializer: nil, scope: {}, root: nil)
    models = Array(models)
    return unless model = models.first
    serializer ||= model.is_a?(TopicItem) ? TopicItemSerializer : "#{model.class}Serializer".constantize
    root       ||= model.is_a?(TopicItem) ? 'topic_items' : model.class.to_s.pluralize.downcase
    ActiveModel::ArraySerializer.new(models, scope: scope, each_serializer: serializer, root: root)
  end

  def self.publish_serialized_records(data, group_id: nil, user_id: nil, topic_id: nil)
    payload = {records: data}

    ActionCable.server.broadcast("user_#{user_id}", payload) if user_id
    ActionCable.server.broadcast("group_#{group_id}", payload) if group_id
    ActionCable.server.broadcast("topic_#{topic_id}", payload) if topic_id
  end

  def self.publish_system_notice(notice, reload = false)
    ActionCable.server.broadcast("notice", {
      version: Version.current,
      notice: notice,
      reload: reload
    })
  end
end
