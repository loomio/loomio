class AddUnpinnedAtToTopicItems < ActiveRecord::Migration[8.2]
  disable_ddl_transaction!

  def up
    add_column :topic_items, :unpinned_at, :datetime unless column_exists?(:topic_items, :unpinned_at)
    unless check_constraint_exists?(:topic_items, name: 'topic_items_pinned_not_unpinned')
      add_check_constraint :topic_items,
        'pinned = FALSE OR unpinned_at IS NULL',
        name: 'topic_items_pinned_not_unpinned',
        validate: false
    end

    # Validate under SHARE UPDATE EXCLUSIVE so reads and writes continue
    # uninterrupted on large topic_items tables.
    constraint = connection.check_constraints(:topic_items).find { |check| check.name == 'topic_items_pinned_not_unpinned' }
    validate_check_constraint :topic_items, name: constraint.name unless constraint.validate?
  end

  def down
    remove_check_constraint :topic_items, name: 'topic_items_pinned_not_unpinned' if check_constraint_exists?(:topic_items, name: 'topic_items_pinned_not_unpinned')
    remove_column :topic_items, :unpinned_at if column_exists?(:topic_items, :unpinned_at)
  end
end
