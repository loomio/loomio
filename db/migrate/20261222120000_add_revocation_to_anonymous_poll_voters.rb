class AddRevocationToAnonymousPollVoters < ActiveRecord::Migration[8.2]
  def change
    add_column :anonymous_poll_voters, :revoked_at, :datetime
    add_reference :anonymous_poll_voters, :revoker, foreign_key: { to_table: :users }
    add_check_constraint :anonymous_poll_voters, "ballot_submitted = FALSE OR revoked_at IS NULL", name: "anonymous_poll_voters_submitted_not_revoked"
  end
end
