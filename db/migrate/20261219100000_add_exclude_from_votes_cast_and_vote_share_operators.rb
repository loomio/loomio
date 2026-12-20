class AddExcludeFromVotesCastAndVoteShareOperators < ActiveRecord::Migration[8.0]
  disable_ddl_transaction!

  def up
    add_column :poll_options, :exclude_from_votes_cast, :boolean, default: false, null: false, if_not_exists: true

    add_check_constraint :poll_options,
                         "test_operator IS NULL OR test_operator IN ('gte', 'gt', 'lte', 'lt')",
                         name: "poll_options_test_operator",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :poll_options, name: "poll_options_test_operator"

    add_check_constraint :poll_options,
                         "test_operator IS DISTINCT FROM 'gt' OR test_percent IS NULL OR test_percent < 100",
                         name: "poll_options_test_gt_below_100",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :poll_options, name: "poll_options_test_gt_below_100"

    add_check_constraint :poll_options,
                         "test_operator IS DISTINCT FROM 'lt' OR test_percent IS NULL OR test_percent > 0",
                         name: "poll_options_test_lt_above_0",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :poll_options, name: "poll_options_test_lt_above_0"

    add_check_constraint :poll_options,
                         "NOT (exclude_from_votes_cast AND test_operator IS NOT NULL AND test_against = 'score_percent')",
                         name: "poll_options_excluded_not_tested_against_votes_cast",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :poll_options, name: "poll_options_excluded_not_tested_against_votes_cast"
  end

  def down
    remove_check_constraint :poll_options, name: "poll_options_excluded_not_tested_against_votes_cast", if_exists: true
    remove_check_constraint :poll_options, name: "poll_options_test_lt_above_0", if_exists: true
    remove_check_constraint :poll_options, name: "poll_options_test_gt_below_100", if_exists: true
    remove_check_constraint :poll_options, name: "poll_options_test_operator", if_exists: true
    remove_column :poll_options, :exclude_from_votes_cast, if_exists: true
  end
end
