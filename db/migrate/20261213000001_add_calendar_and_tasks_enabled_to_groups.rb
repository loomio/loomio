class AddCalendarAndTasksEnabledToGroups < ActiveRecord::Migration[8.0]
  def change
    add_column :groups, :calendar_enabled, :boolean, default: false, null: false
    add_column :groups, :tasks_enabled, :boolean, default: true, null: false
  end
end
