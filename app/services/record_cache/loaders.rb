module RecordCache::Loaders
  class Noop < RecordCache::Loader
    def load; end
  end

  class Translation < RecordCache::Loader
    def load
      cache.merge_index(:translations_by_id, records)
    end
  end

  class Topic < RecordCache::Loader
    def load
      topic_ids = records.map(&:id)
      discussion_ids = records.filter_map { |topic| topic.topicable_id if topic.topicable_type == 'Discussion' }
      poll_ids = records.filter_map { |topic| topic.topicable_id if topic.topicable_type == 'Poll' }

      cache.add_topics(records)
      cache.add_recent_participants(topic_ids)
      add_topic_readers(topic_ids)
      cache.add_discussions(::Discussion.where(id: discussion_ids)) if discussion_ids.any?
      if poll_ids.any?
        polls = ::Poll.where(id: poll_ids)
        cache.add_polls_options_stances_outcomes(polls)
        cache.add_reactions_for_itemables(polls)
      end
      add_groups(records.map(&:group_id).compact)
    end
  end

  class Discussion < RecordCache::Loader
    def load
      topic_ids = records.map(&:topic_id)
      cache.add_discussions(records)
      cache.add_topics(::Topic.where(id: topic_ids))
      add_topic_readers(topic_ids)
      add_groups(records.map(&:group_id).compact)
      cache.add_polls_options_stances_outcomes(::Poll.active.where(topic_id: topic_ids))
    end
  end

  class Reaction < RecordCache::Loader
    def load
      cache.add_reactions(records)
    end
  end

  class Notification < RecordCache::Loader
    def load
      cache.user_ids.concat(records.filter_map(&:actor_id))
      ActiveRecord::Associations::Preloader.new(
        records: records, associations: [:subject, :notification_deliveries]
      ).call
      topic_items = records.map(&:subject).grep(::TopicItem)
      ActiveRecord::Associations::Preloader.new(records: topic_items, associations: :itemable).call
      reactions = records.map(&:subject_model).grep(::Reaction)
      ActiveRecord::Associations::Preloader.new(records: reactions, associations: :reactable).call

      # Resolve creation items in one batch rather than querying each direct
      # notification or reaction while serializing the dropdown and live updates.
      subjects = records.map(&:read_subject)
      poll_dependents = subjects.grep(::Outcome) + subjects.grep(::Stance)
      ActiveRecord::Associations::Preloader.new(records: poll_dependents, associations: :poll).call
      itemables = (subjects + poll_dependents.map(&:poll)).select { |model| model.respond_to?(:created_topic_item) }
      items_by_model = ::TopicItem.where(itemable: itemables.uniq)
                                 .where(kind: itemables.map(&:created_topic_item_kind).uniq).order(:id)
                                 .group_by { |item| [item.itemable_type, item.itemable_id, item.kind] }
      # URL helpers also resolve a poll's creation item for polls, outcomes and
      # stances inside discussions. Populate every instance, including separate
      # instances of the same poll loaded through different subjects.
      itemables.each do |model|
        item = items_by_model[[model.class.base_class.name, model.id, model.created_topic_item_kind.to_s]]&.first
        model.association(:created_topic_item).target = item
      end
      cache.scope[:notification_topic_items_by_id] = records.to_h do |notification|
        item = if notification.subject.is_a?(::TopicItem)
          notification.subject
        else
          model = notification.read_subject
          if model.respond_to?(:created_topic_item)
            items_by_model[[model.class.base_class.name, model.id, model.created_topic_item_kind.to_s]]&.first
          end
        end
        [notification.id, item]
      end
    end
  end

  class Group < RecordCache::Loader
    def load
      add_groups(records.map(&:id), records: records)
    end
  end

  class Membership < RecordCache::Loader
    def load
      add_groups(records.map(&:group_id), memberships: false)
      cache.user_ids.concat(records.map(&:user_id))
      cache.user_ids.concat(records.filter_map(&:inviter_id))
    end
  end

  class Poll < RecordCache::Loader
    def load
      topic_ids = records.map(&:topic_id)
      topics = ::Topic.where(id: topic_ids).to_a

      add_groups(topics.map(&:group_id))
      cache.add_topics(topics)
      add_topic_readers(topic_ids)
      cache.add_discussions(::Discussion.where(topic_id: topic_ids))
      cache.add_polls_options_stances_outcomes(records)
      cache.add_reactions_for_itemables(records)
    end
  end

  class Outcome < RecordCache::Loader
    def load
      cache.add_polls(::Poll.where(id: records.map(&:poll_id)))
      cache.user_ids.concat(records.map(&:author_id))
      cache.add_reactions_for_itemables(records)
    end
  end

  class Stance < RecordCache::Loader
    def load
      cache.add_stances(records)
      cache.add_polls_options_stances_outcomes(::Poll.kept.where(id: records.map(&:poll_id)))
      cache.add_reactions_for_itemables(records)
    end
  end

  class User < RecordCache::Loader
    def load; end
  end

  class Reader < RecordCache::Loader
    def load
      cache.user_ids.concat(records.map(&:user_id))
      cache.add_anonymous_poll_flags(records.map(&:topic_id))
    end
  end

  class Comment < RecordCache::Loader
    def load
      cache.add_comments(records)
      cache.add_reactions_for_itemables(records)
    end
  end

  class MembershipRequest < RecordCache::Loader
    def load
      cache.user_ids.concat(records.map(&:requestor_id))
      cache.user_ids.concat(records.filter_map(&:responder_id))
    end
  end

  class SearchResult < RecordCache::Loader
    def load
      cache.user_ids.concat(records.map(&:author_id).compact)
      cache.add_polls_options_stances_outcomes(::Poll.kept.where(id: records.map(&:poll_id)))
    end
  end

  class TopicItem < RecordCache::Loader
    def load
      cache.add_topic_items_complete(records)
    end
  end

  class Task < RecordCache::Loader
    def load
      cache.user_ids.concat(records.filter_map(&:author_id))
      ActiveRecord::Associations::Preloader.new(
        records: records, associations: [:record, :tasks_users]
      ).call

      task_records = records.filter_map(&:record)
      discussions = task_records.grep(::Discussion)
      polls = task_records.grep(::Poll)
      outcomes = task_records.grep(::Outcome)
      comments = task_records.grep(::Comment)
      groups = task_records.grep(::Group)

      topic_ids = []

      if comments.any?
        cache.add_comments(comments)
        cache.add_reactions_for_itemables(comments)
        comment_items = ::TopicItem.where(kind: 'new_comment', itemable_type: 'Comment', itemable_id: comments.map(&:id)).to_a
        cache.add_topic_items(comment_items)
        topic_ids.concat(comment_items.map(&:topic_id))
      end

      all_polls_by_id = polls.index_by(&:id)
      if outcomes.any?
        cache.add_outcomes(outcomes)
        missing_outcome_poll_ids = outcomes.filter_map(&:poll_id).uniq - all_polls_by_id.keys
        if missing_outcome_poll_ids.any?
          ::Poll.where(id: missing_outcome_poll_ids).each { |poll| all_polls_by_id[poll.id] = poll }
        end
      end

      if discussions.any?
        cache.add_discussions(discussions)
        topic_ids.concat(discussions.map(&:topic_id))
      end

      topic_ids.concat(all_polls_by_id.values.map(&:topic_id))
      topic_ids = topic_ids.compact.uniq

      topics = topic_ids.any? ? ::Topic.where(id: topic_ids).to_a : []
      if topics.any?
        cache.add_topics(topics)
        add_topic_readers(topic_ids)

        cached_discussion_ids = discussions.map(&:id).to_set
        missing_discussion_ids = topics.filter_map do |topic|
          topic.topicable_id if topic.topicable_type == 'Discussion' && !cached_discussion_ids.include?(topic.topicable_id)
        end.uniq
        cache.add_discussions(::Discussion.where(id: missing_discussion_ids)) if missing_discussion_ids.any?

        missing_poll_ids = topics.filter_map do |topic|
          topic.topicable_id if topic.topicable_type == 'Poll' && !all_polls_by_id.key?(topic.topicable_id)
        end.uniq
        if missing_poll_ids.any?
          ::Poll.where(id: missing_poll_ids).each { |poll| all_polls_by_id[poll.id] = poll }
        end
      end

      if all_polls_by_id.any?
        all_polls = all_polls_by_id.values
        cache.add_polls_options_stances_outcomes(all_polls)
        cache.add_reactions_for_itemables(all_polls)
      end

      group_ids = (topics.map(&:group_id) + groups.map(&:id)).compact.uniq
      add_groups(group_ids) if group_ids.any?
    end
  end
end
