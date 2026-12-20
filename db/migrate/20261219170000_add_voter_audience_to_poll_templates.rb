class AddVoterAudienceToPollTemplates < ActiveRecord::Migration[8.1]
  def up
    add_column :poll_templates, :voter_audience, :string, default: "group", null: false
    execute <<~SQL
      UPDATE poll_templates
      SET voter_audience = 'none'
      WHERE specified_voters_only = TRUE
    SQL
    add_check_constraint :poll_templates,
                         "voter_audience IN ('group', 'delegates', 'none')",
                         name: "poll_templates_voter_audience",
                         validate: false
    validate_check_constraint :poll_templates, name: "poll_templates_voter_audience"
  end

  def down
    remove_check_constraint :poll_templates, name: "poll_templates_voter_audience"
    remove_column :poll_templates, :voter_audience
  end
end
