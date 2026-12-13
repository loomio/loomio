class TaskSerializer < ApplicationSerializer
  attributes :id,
             :name,
             :author_id,
             :uid,
             :done_at,
             :due_on,
             :record_type,
             :record_id,
             :assignee_ids

  has_one :record, polymorphic: true, key: 'record_obj'
  has_one :author, serializer: AuthorSerializer, root: :users
  has_one :topic, serializer: TopicSerializer, root: :topics

  def assignee_ids
    object.tasks_users.map(&:user_id)
  end

  def topic
    item = scope[:cache]&.scope&.dig(:topic_items_by_kind_and_itemable_id, 'new_comment', object.record_id)
    if item
      cache_fetch(:topics_by_id, item.topic_id) { item.topic }
    else
      object.record.topic
    end
  end

  def include_topic?
    object.record.is_a?(Comment)
  end
end
