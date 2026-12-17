class SimplifyTasksForChecklists < ActiveRecord::Migration[8.1]
  def up
    add_column :tasks, :position, :integer, default: 0, null: false
    add_column :tasks, :dismissed_at, :datetime

    execute <<~SQL
      UPDATE tasks
      SET position = ranked.pos
      FROM (
        SELECT id, ROW_NUMBER() OVER (PARTITION BY record_type, record_id ORDER BY id) - 1 AS pos
        FROM tasks
      ) AS ranked
      WHERE tasks.id = ranked.id
    SQL

    add_check_constraint :tasks, "NOT (done_at IS NOT NULL AND dismissed_at IS NOT NULL)", name: "tasks_not_done_and_dismissed"

    remove_index :tasks, :author_id, if_exists: true
    remove_index :tasks, :doer_id, if_exists: true
    remove_index :tasks, :due_on, if_exists: true

    remove_column :tasks, :author_id, :bigint
    remove_column :tasks, :doer_id, :integer
    remove_column :tasks, :due_on, :date
    remove_column :tasks, :remind, :integer
    remove_column :tasks, :remind_at, :datetime
    remove_column :tasks, :uid, :integer
  end

  def down
    remove_check_constraint :tasks, name: "tasks_not_done_and_dismissed"

    add_column :tasks, :uid, :integer, default: 0, null: false
    add_column :tasks, :remind_at, :datetime
    add_column :tasks, :remind, :integer
    add_column :tasks, :due_on, :date
    add_column :tasks, :doer_id, :integer
    add_column :tasks, :author_id, :bigint, default: 0, null: false

    add_index :tasks, :author_id
    add_index :tasks, :doer_id
    add_index :tasks, :due_on

    remove_column :tasks, :dismissed_at, :datetime
    remove_column :tasks, :position, :integer
  end
end
