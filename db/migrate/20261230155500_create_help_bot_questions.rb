# frozen_string_literal: true

class CreateHelpBotQuestions < ActiveRecord::Migration[8.2]
  def change
    create_table :help_bot_questions do |t|
      t.string :summary, null: false
      t.string :locale, null: false, default: "en"
      t.string :source, null: false, default: "help"
      t.jsonb :cited_paths, null: false, default: []
      t.boolean :answered_from_docs, null: false, default: false
      t.datetime :reported_at

      t.timestamps
    end

    add_index :help_bot_questions, :created_at
    add_index :help_bot_questions, :answered_from_docs
    add_index :help_bot_questions, :reported_at
    add_index :help_bot_questions, :locale
  end
end
