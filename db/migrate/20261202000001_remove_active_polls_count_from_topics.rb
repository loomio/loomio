class RemoveActivePollsCountFromTopics < ActiveRecord::Migration[8.1]
  def change
    remove_column :topics, :active_polls_count, :integer, default: 0, null: false
  end
end
