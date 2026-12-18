class AddDueOnAndRemindedAtToTasks < ActiveRecord::Migration[8.0]
  def change
    add_column :tasks, :due_on, :date
    add_index :tasks, :due_on,
              where: "discarded_at IS NULL AND done_at IS NULL AND dismissed_at IS NULL AND due_on IS NOT NULL",
              name: "index_tasks_on_due_on_active"

    add_column :tasks_users, :reminded_at, :datetime
    add_index :tasks_users, [ :task_id, :user_id ],
              where: "reminded_at IS NULL",
              name: "index_tasks_users_on_pending_reminders"
  end
end
