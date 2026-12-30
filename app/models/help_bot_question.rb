# frozen_string_literal: true

# Stores PII-free English topic summaries of Help Bot questions so the Loomio
# team can see what users are asking about across all languages and identify
# documentation gaps without storing raw messages or user IDs.
class HelpBotQuestion < ApplicationRecord
  SUMMARY_LENGTH_MAX = 200
  EMAIL_PATTERN = /\b[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}\b/i
  URL_PATTERN = %r{https?://\S+}i

  validates :summary, presence: true, length: { maximum: SUMMARY_LENGTH_MAX }
  validates :locale, presence: true
  validates :source, inclusion: { in: HelpAssistantService::SOURCES }

  scope :recent, -> { order(created_at: :desc, id: :desc) }
  scope :unanswered, -> { where(answered_from_docs: false) }
  scope :reported, -> { where.not(reported_at: nil) }
  scope :for_locale, ->(locale) { where(locale: locale) }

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
