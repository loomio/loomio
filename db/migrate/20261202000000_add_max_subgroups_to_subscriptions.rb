class AddMaxSubgroupsToSubscriptions < ActiveRecord::Migration[8.1]
  def up
    add_column :subscriptions, :max_subgroups, :integer
    execute "UPDATE subscriptions SET max_subgroups = 0 WHERE allow_subgroups = FALSE"
    remove_column :subscriptions, :allow_subgroups, :boolean, default: true, null: false
  end

  def down
    add_column :subscriptions, :allow_subgroups, :boolean, default: true, null: false
    execute "UPDATE subscriptions SET allow_subgroups = FALSE WHERE max_subgroups = 0"
    remove_column :subscriptions, :max_subgroups
  end
end
