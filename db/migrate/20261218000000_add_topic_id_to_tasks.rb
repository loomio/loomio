class AddTopicIdToTasks < ActiveRecord::Migration[8.0]
  def up
    add_column :tasks, :topic_id, :bigint
    add_index :tasks, :topic_id,
              where: "discarded_at IS NULL AND dismissed_at IS NULL",
              name: "index_tasks_on_topic_id_active"

    execute <<~SQL
      UPDATE tasks
      SET topic_id = discussions.topic_id,
          discarded_at = COALESCE(tasks.discarded_at, discussions.discarded_at)
      FROM discussions
      WHERE tasks.record_type = 'Discussion'
        AND tasks.record_id = discussions.id
    SQL

    execute <<~SQL
      UPDATE tasks
      SET topic_id = polls.topic_id,
          discarded_at = COALESCE(tasks.discarded_at, polls.discarded_at)
      FROM polls
      WHERE tasks.record_type = 'Poll'
        AND tasks.record_id = polls.id
    SQL

    execute <<~SQL
      UPDATE tasks
      SET topic_id = polls.topic_id,
          discarded_at = COALESCE(tasks.discarded_at, polls.discarded_at)
      FROM outcomes
      INNER JOIN polls ON polls.id = outcomes.poll_id
      WHERE tasks.record_type = 'Outcome'
        AND tasks.record_id = outcomes.id
    SQL

    execute <<~SQL
      UPDATE tasks
      SET topic_id = topic_items.topic_id,
          discarded_at = COALESCE(tasks.discarded_at, comments.discarded_at)
      FROM comments
      INNER JOIN topic_items
        ON topic_items.itemable_type = 'Comment'
       AND topic_items.itemable_id = comments.id
      WHERE tasks.record_type = 'Comment'
        AND tasks.record_id = comments.id
    SQL
  end

  def down
    remove_index :tasks, name: "index_tasks_on_topic_id_active"
    remove_column :tasks, :topic_id
  end
end
