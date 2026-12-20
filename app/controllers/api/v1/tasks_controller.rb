class Api::V1::TasksController < Api::V1::RestfulController
  AUTHORED_TASK_IDS_SQL = <<~SQL.squish.freeze
    SELECT tasks.id FROM tasks
    INNER JOIN discussions ON tasks.record_type = 'Discussion' AND tasks.record_id = discussions.id
    WHERE tasks.discarded_at IS NULL AND discussions.discarded_at IS NULL AND discussions.author_id = :uid
    UNION
    SELECT tasks.id FROM tasks
    INNER JOIN polls ON tasks.record_type = 'Poll' AND tasks.record_id = polls.id
    WHERE tasks.discarded_at IS NULL AND polls.discarded_at IS NULL AND polls.author_id = :uid
    UNION
    SELECT tasks.id FROM tasks
    INNER JOIN comments ON tasks.record_type = 'Comment' AND tasks.record_id = comments.id
    WHERE tasks.discarded_at IS NULL AND comments.discarded_at IS NULL AND comments.user_id = :uid
    UNION
    SELECT tasks.id FROM tasks
    INNER JOIN outcomes ON tasks.record_type = 'Outcome' AND tasks.record_id = outcomes.id
    INNER JOIN polls ON polls.id = outcomes.poll_id
    WHERE tasks.discarded_at IS NULL AND polls.discarded_at IS NULL AND outcomes.author_id = :uid
    UNION
    SELECT tasks.id FROM tasks
    INNER JOIN groups ON tasks.record_type = 'Group' AND tasks.record_id = groups.id
    WHERE tasks.discarded_at IS NULL AND groups.discarded_at IS NULL AND groups.creator_id = :uid
  SQL
  AUTHORED_TASKS_WHERE_SQL = "tasks.id IN (#{AUTHORED_TASK_IDS_SQL})".freeze
  ALL_PERSONAL_TASKS_WHERE_SQL = "tasks.id IN (SELECT task_id FROM tasks_users WHERE user_id = :uid UNION #{AUTHORED_TASK_IDS_SQL})".freeze

  def index
    if params[:group_id].present?
      group = Group.kept.find(params[:group_id])
      current_user.ability.authorize!(:show, group)

      group_ids = case params[:subgroups]
      when 'mine'
        [ group.id ] | (current_user.group_ids & group.id_and_subgroup_ids)
      when 'all'
        [ group.id ] | group.all_subgroups.kept.select { |sg| current_user.can?(:show, sg) }.map(&:id)
      else
        [ group.id ]
      end

      scope = group_tasks_scope(group_ids)
      scope = tasks_for_user(scope, params[:user_id].to_i) if params[:user_id].present?

      self.collection = filter_visible_tasks(scope.includes(:record, :tasks_users).order(:record_type, :record_id, :position).to_a)
    elsif ActiveModel::Type::Boolean.new.cast(params[:direct])
      scope = direct_tasks_scope
      scope = tasks_for_user(scope, params[:user_id].to_i) if params[:user_id].present?

      self.collection = filter_visible_tasks(scope.includes(:record, :tasks_users).order(:record_type, :record_id, :position).to_a)
    else
      tasks = personal_tasks_scope(current_user.id, params[:scope])
          .includes(:record, :tasks_users)
          .order(:record_type, :record_id, :position)
          .to_a
      self.collection = filter_visible_tasks(tasks)
    end

    respond_with_collection
  end

  def update_done
    @task = Task.kept.find_by!(record: record, position: params.require(:position).to_i)
    current_user.ability.authorize!(:update, @task)

    TaskService.update_done(@task, current_user, params[:done] == 'true')

    respond_with_resource
  end

  def mark_as_done
    @task = Task.find(params[:id])
    current_user.ability.authorize!(:update, @task)

    TaskService.update_done(@task, current_user, true)

    respond_with_resource
    # we should also serialize the assocated record
  end

  def mark_as_not_done
    @task = Task.find(params[:id])
    current_user.ability.authorize!(:update, @task)

    TaskService.update_done(@task, current_user, false)

    respond_with_resource
  end

  def dismiss
    @task = Task.find(params[:id])
    current_user.ability.authorize!(:update, @task)

    TaskService.dismiss(@task, current_user)

    respond_with_resource
  end

  private

  # Scopes personal checklists by @mention assignment and/or post authorship.
  # Record visibility, locked-thread exclusion, and membership checks run in
  # filter_visible_tasks afterwards.
  def personal_tasks_scope(user_id, scope_param)
    return Task.none if user_id.blank?

    case scope_param
    when 'authored'
      Task.kept.where(AUTHORED_TASKS_WHERE_SQL, uid: user_id)
    when 'all'
      Task.kept.where(ALL_PERSONAL_TASKS_WHERE_SQL, uid: user_id)
    else
      tasks_for_user(Task.kept, user_id)
    end
  end

  def tasks_for_user(scope, user_id)
    scope.where(
      "tasks.id IN (SELECT task_id FROM tasks_users WHERE user_id = :uid)",
      uid: user_id
    )
  end

  def filter_visible_tasks(tasks)
    tasks = tasks.select { |task| task.record.present? }
    return [] if tasks.empty?

    discussion_ids = []
    discussion_topic_ids = []
    poll_ids = []
    kept_comments = []

    tasks.each do |task|
      case task.record
      when Discussion
        if task.record.topic_id.present?
          discussion_ids << task.record.id
          discussion_topic_ids << task.record.topic_id
        end
      when Poll
        poll_ids << task.record.id
      when Outcome
        poll_ids << task.record.poll_id if task.record.poll_id.present?
      when Comment
        kept_comments << task.record if task.record.kept?
      end
    end

    comment_topic_map = {}
    comment_topics = {}
    if kept_comments.any?
      comment_topic_map = TopicItem
        .where(itemable_type: 'Comment', itemable_id: kept_comments.map(&:id))
        .pluck(:itemable_id, :topic_id)
        .to_h

      kept_comments.each do |comment|
        next if comment_topic_map.key?(comment.id)
        topic_id = comment.parent&.topic_id
        comment_topic_map[comment.id] = topic_id if topic_id.present?
      end

      comment_topic_ids = comment_topic_map.values.compact.uniq
      if comment_topic_ids.any?
        Topic.where(id: comment_topic_ids, discarded_at: nil, locked_at: nil)
             .pluck(:id, :topicable_type, :topicable_id)
             .each do |topic_id, topicable_type, topicable_id|
          comment_topics[topic_id] = [ topicable_type, topicable_id ]
          if topicable_type == 'Discussion'
            discussion_topic_ids << topic_id
            discussion_ids << topicable_id
          elsif topicable_type == 'Poll'
            poll_ids << topicable_id
          end
        end
      end
    end

    visible_discussion_ids = if discussion_topic_ids.any?
      TopicQuery.visible_to(user: current_user, topic_ids: discussion_topic_ids.uniq)
                .except(:includes)
                .where(locked_at: nil, topicable_type: 'Discussion', topicable_id: discussion_ids.uniq)
                .pluck(:topicable_id)
                .to_set
    else
      Set.new
    end

    visible_poll_ids = if poll_ids.any?
      PollQuery.visible_to(user: current_user, chain: Poll.kept.joins(:topic).where(topics: { locked_at: nil }), poll_ids: poll_ids.uniq)
               .pluck(:id)
               .to_set
    else
      Set.new
    end

    group_visibility = {}

    tasks.select do |task|
      record = task.record
      case record
      when Discussion
        visible_discussion_ids.include?(record.id)
      when Poll
        visible_poll_ids.include?(record.id)
      when Outcome
        visible_poll_ids.include?(record.poll_id)
      when Comment
        next false unless record.kept?
        topicable_type, topicable_id = comment_topics[comment_topic_map[record.id]]
        case topicable_type
        when 'Discussion' then visible_discussion_ids.include?(topicable_id)
        when 'Poll' then visible_poll_ids.include?(topicable_id)
        else false
        end
      when Group
        group_visibility.fetch(record.id) { group_visibility[record.id] = current_user.can?(:show, record) }
      else
        current_user.can?(:show, record)
      end
    end
  end

  def group_tasks_scope(group_ids)
    discussion_ids = Discussion.kept.joins(:topic).where(topics: { group_id: group_ids, discarded_at: nil, locked_at: nil }).select(:id)
    poll_ids = Poll.kept.joins(:topic).where(topics: { group_id: group_ids, discarded_at: nil, locked_at: nil }).select(:id)
    comment_ids = Comment.kept
      .joins("INNER JOIN topic_items ON topic_items.itemable_type = 'Comment' AND topic_items.itemable_id = comments.id")
      .joins("INNER JOIN topics ON topics.id = topic_items.topic_id")
      .where(topics: { group_id: group_ids, discarded_at: nil, locked_at: nil })
      .select(:id)
    outcome_ids = Outcome.joins(poll: :topic).where(topics: { group_id: group_ids, discarded_at: nil, locked_at: nil }, polls: { discarded_at: nil }).select(:id)

    Task.kept.where(
      "(tasks.record_type = 'Discussion' AND tasks.record_id IN (:discussion_ids)) OR " \
      "(tasks.record_type = 'Poll' AND tasks.record_id IN (:poll_ids)) OR " \
      "(tasks.record_type = 'Comment' AND tasks.record_id IN (:comment_ids)) OR " \
      "(tasks.record_type = 'Outcome' AND tasks.record_id IN (:outcome_ids)) OR " \
      "(tasks.record_type = 'Group' AND tasks.record_id IN (:group_ids))",
      discussion_ids: discussion_ids,
      poll_ids: poll_ids,
      comment_ids: comment_ids,
      outcome_ids: outcome_ids,
      group_ids: group_ids
    )
  end

  def direct_tasks_scope
    direct_topic_ids = TopicReader.where(user_id: current_user.id)
                                  .joins(:topic)
                                  .where(topics: { group_id: nil, discarded_at: nil, locked_at: nil })
                                  .select(:topic_id)
    discussion_ids = Discussion.kept.where(topic_id: direct_topic_ids).select(:id)
    poll_ids = Poll.kept.where(topic_id: direct_topic_ids).select(:id)
    comment_ids = Comment.kept
      .joins("INNER JOIN topic_items ON topic_items.itemable_type = 'Comment' AND topic_items.itemable_id = comments.id")
      .where(topic_items: { topic_id: direct_topic_ids })
      .select(:id)
    outcome_ids = Outcome.joins(:poll).where(polls: { topic_id: direct_topic_ids, discarded_at: nil }).select(:id)

    Task.kept.where(
      "(tasks.record_type = 'Discussion' AND tasks.record_id IN (:discussion_ids)) OR " \
      "(tasks.record_type = 'Poll' AND tasks.record_id IN (:poll_ids)) OR " \
      "(tasks.record_type = 'Comment' AND tasks.record_id IN (:comment_ids)) OR " \
      "(tasks.record_type = 'Outcome' AND tasks.record_id IN (:outcome_ids))",
      discussion_ids: discussion_ids,
      poll_ids: poll_ids,
      comment_ids: comment_ids,
      outcome_ids: outcome_ids
    )
  end

  def record
    load_and_authorize(:group, optional: true)      ||
    load_and_authorize(:discussion, optional: true) ||
    load_and_authorize(:comment, optional: true)    ||
    load_and_authorize(:poll, optional: true)       ||
    load_and_authorize(:outcome, optional: true)
  end
end
