class AddQuorumOperator < ActiveRecord::Migration[8.0]
  disable_ddl_transaction!

  def up
    add_column :polls, :quorum_operator, :string, default: "gte", null: false, if_not_exists: true
    add_column :poll_templates, :quorum_operator, :string, default: "gte", null: false, if_not_exists: true

    add_check_constraint :polls,
                         "quorum_operator IN ('gte', 'gt')",
                         name: "polls_quorum_operator",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :polls, name: "polls_quorum_operator"

    add_check_constraint :polls,
                         "quorum_pct IS NULL OR quorum_operator != 'gt' OR quorum_pct < 100",
                         name: "polls_quorum_gt_below_100",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :polls, name: "polls_quorum_gt_below_100"

    add_check_constraint :poll_templates,
                         "quorum_operator IN ('gte', 'gt')",
                         name: "poll_templates_quorum_operator",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :poll_templates, name: "poll_templates_quorum_operator"

    add_check_constraint :poll_templates,
                         "quorum_pct IS NULL OR quorum_operator != 'gt' OR quorum_pct < 100",
                         name: "poll_templates_quorum_gt_below_100",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :poll_templates, name: "poll_templates_quorum_gt_below_100"
  end

  def down
    remove_check_constraint :poll_templates, name: "poll_templates_quorum_gt_below_100", if_exists: true
    remove_check_constraint :poll_templates, name: "poll_templates_quorum_operator", if_exists: true
    remove_check_constraint :polls, name: "polls_quorum_gt_below_100", if_exists: true
    remove_check_constraint :polls, name: "polls_quorum_operator", if_exists: true
    remove_column :poll_templates, :quorum_operator, if_exists: true
    remove_column :polls, :quorum_operator, if_exists: true
  end
end
