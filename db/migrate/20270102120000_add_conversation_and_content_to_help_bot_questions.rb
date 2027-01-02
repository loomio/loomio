# frozen_string_literal: true

class AddConversationAndContentToHelpBotQuestions < ActiveRecord::Migration[8.2]
  def change
    add_column :help_bot_questions, :conversation_id, :string
    add_column :help_bot_questions, :turn_number, :integer, null: false, default: 1
    add_column :help_bot_questions, :question, :text
    add_column :help_bot_questions, :answer, :text

    add_index :help_bot_questions, :conversation_id
  end
end
