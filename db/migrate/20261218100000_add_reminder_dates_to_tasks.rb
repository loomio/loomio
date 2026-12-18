class AddReminderDatesToTasks < ActiveRecord::Migration[8.0]
  def change
    add_column :tasks, :reminder_dates, :date, array: true, default: [], null: false
    add_index :tasks, :id,
              where: "discarded_at IS NULL AND done_at IS NULL AND dismissed_at IS NULL AND cardinality(reminder_dates) > 0",
              name: "index_tasks_with_active_reminders"

    add_column :tasks_users, :reminded_on, :date
    add_index :tasks_users, [ :task_id, :reminded_on ],
              name: "index_tasks_users_on_task_id_and_reminded_on"

    reversible do |dir|
      dir.up do
        Task.reset_column_information
        TasksUser.reset_column_information
        TaskService.rewrite_legacy_due_dates!
        TaskService.rebuild_all!
      end
    end
  end
end
