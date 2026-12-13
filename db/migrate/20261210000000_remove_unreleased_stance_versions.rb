class RemoveUnreleasedStanceVersions < ActiveRecord::Migration[8.1]
  def up
    # Remove vote revision history recorded while poll results are still hidden.
    # Weight audit entries (event = 'weight') are preserved.
    execute <<~SQL
      DELETE FROM versions
      WHERE item_type = 'Stance'
        AND event <> 'weight'
        AND item_id IN (
          SELECT stances.id
          FROM stances
          INNER JOIN polls ON polls.id = stances.poll_id
          WHERE polls.hide_results = 2 AND polls.closed_at IS NULL
        )
    SQL

    execute <<~SQL
      UPDATE stances
      SET versions_count = 0
      WHERE versions_count <> 0
        AND poll_id IN (
          SELECT id FROM polls WHERE hide_results = 2 AND closed_at IS NULL
        )
    SQL
  end

  def down
    # Deleted stance revision history cannot be reconstructed.
  end
end
