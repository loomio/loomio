# frozen_string_literal: true

# Stores Help Bot questions, answers, and English topic summaries grouped by
# client-generated conversation_id so the Loomio team can review how people ask
# for help and improve documentation, without linking rows to user or group IDs.
class HelpBotQuestion < ApplicationRecord
  SUMMARY_LENGTH_MAX = 200
  CONVERSATION_ID_LENGTH_MAX = 64
  CONVERSATION_ID_PATTERN = /\A[A-Za-z0-9_-]{1,#{CONVERSATION_ID_LENGTH_MAX}}\z/
  EMAIL_PATTERN = /\b[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}\b/i
  URL_PATTERN = %r{https?://\S+}i

  validates :summary, presence: true, length: { maximum: SUMMARY_LENGTH_MAX }
  validates :locale, presence: true
  validates :source, inclusion: { in: HelpAssistantService::SOURCES }
  validates :conversation_id, format: { with: CONVERSATION_ID_PATTERN }, allow_nil: true
  validates :turn_number, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

  scope :recent, -> { order(created_at: :desc, id: :desc) }
  scope :unanswered, -> { where(answered_from_docs: false) }
  scope :reported, -> { where.not(reported_at: nil) }
  scope :for_locale, ->(locale) { where(locale: locale) }
  scope :for_conversation, ->(conversation_id) { where(conversation_id: conversation_id).order(turn_number: :asc, id: :asc) }

  def self.normalize_conversation_id(raw)
    cleaned = raw.to_s.strip
    return nil if cleaned.blank?
    return nil unless cleaned.match?(CONVERSATION_ID_PATTERN)

    cleaned
  end

  def self.sanitize_summary(raw)
    raw.to_s
      .gsub(EMAIL_PATTERN, "[email]")
      .gsub(URL_PATTERN, "[link]")
      .squish
      .truncate(SUMMARY_LENGTH_MAX)
  end

  def self.top_cited_paths(limit: 10)
    connection.select_rows(<<~SQL.squish)
      SELECT path, COUNT(*) AS total
      FROM help_bot_questions,
           LATERAL jsonb_array_elements_text(cited_paths) AS path
      GROUP BY path
      ORDER BY total DESC, path ASC
      LIMIT #{limit.to_i}
    SQL
  end
end
