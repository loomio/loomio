class AddAnonymousWeightedVoting < ActiveRecord::Migration[8.2]
  def change
    add_column :anonymous_poll_voters, :weight, :decimal, precision: 12, scale: 3, default: "1.0", null: false
    add_check_constraint :anonymous_poll_voters, "weight >= 0", name: "anonymous_poll_voters_weight_nonnegative"

    add_column :polls, :vote_weight_none_of_the_above, :decimal, precision: 30, scale: 3, default: "0.0", null: false
    add_check_constraint :polls, "vote_weight_none_of_the_above >= 0", name: "polls_vote_weight_none_of_the_above_nonnegative"

    create_table :anonymous_option_tallies do |t|
      t.references :poll, null: false, foreign_key: true
      t.references :poll_option, null: false, foreign_key: true, index: { unique: true }
      t.decimal :total_score, precision: 30, scale: 3, default: "0.0", null: false
      t.decimal :vote_weight, precision: 30, scale: 3, default: "0.0", null: false
    end

    add_check_constraint :anonymous_option_tallies, "total_score >= 0", name: "anonymous_option_tallies_total_score_nonnegative"
    add_check_constraint :anonymous_option_tallies, "vote_weight >= 0", name: "anonymous_option_tallies_vote_weight_nonnegative"
  end
end
