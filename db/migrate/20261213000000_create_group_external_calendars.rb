class CreateGroupExternalCalendars < ActiveRecord::Migration[8.0]
  def change
    create_table :group_external_calendars do |t|
      t.references :group, null: false, foreign_key: { on_delete: :cascade }
      t.references :creator, foreign_key: { to_table: :users, on_delete: :nullify }
      t.string :name, null: false
      t.text :url, null: false
      t.string :color, null: false, default: 'teal'
      t.string :etag
      t.string :last_modified
      t.datetime :last_synced_at
      t.string :last_error
      t.jsonb :cached_events, null: false, default: []

      t.timestamps
    end
  end
end
