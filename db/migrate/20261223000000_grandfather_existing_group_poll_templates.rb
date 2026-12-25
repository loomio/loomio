class GrandfatherExistingGroupPollTemplates < ActiveRecord::Migration[8.2]
  def up
    # Preserve the previous 11 built-in defaults and ordering for existing groups
    # so newly created groups start with the simplified 3 defaults (Proposal,
    # Multiple choice, Time poll) without disrupting established groups.
    execute <<~SQL.squish
      UPDATE groups
      SET info = jsonb_set(COALESCE(info, '{}'::jsonb), '{legacy_default_poll_templates}', 'true'::jsonb)
      WHERE NOT (COALESCE(info, '{}'::jsonb) ? 'legacy_default_poll_templates')
    SQL
  end

  def down
    execute <<~SQL.squish
      UPDATE groups
      SET info = info - 'legacy_default_poll_templates'
      WHERE info ? 'legacy_default_poll_templates'
    SQL
  end
end
