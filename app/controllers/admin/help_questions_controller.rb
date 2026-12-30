# frozen_string_literal: true

require "csv"

class Admin::HelpQuestionsController < Admin::BaseController
  CSV_EXPORT_LIMIT = 5_000

  def index
    filters = params.slice(:status, :locale, :q).permit(:status, :locale, :q).to_h
    questions = filtered_questions(filters)

    if request.format.csv?
      send_data generate_csv(questions.limit(CSV_EXPORT_LIMIT)),
        filename: "help-bot-questions-#{Date.current}.csv",
        type: "text/csv; charset=utf-8"
      return
    end

    questions, pagination = paginate(questions)
    summary = {
      total: HelpBotQuestion.count,
      unanswered: HelpBotQuestion.unanswered.count,
      reported: HelpBotQuestion.reported.count,
      locales: HelpBotQuestion.distinct.count(:locale)
    }

    render Views::Admin::HelpQuestions::Index.new(
      questions: questions,
      pagination: pagination,
      filters: filters,
      summary: summary,
      locales: HelpBotQuestion.distinct.order(:locale).pluck(:locale),
      top_cited: HelpBotQuestion.top_cited_paths(limit: 10)
    )
  end

  private

  def filtered_questions(filters)
    scope = HelpBotQuestion.recent
    scope = case filters["status"]
    when "unanswered" then scope.unanswered
    when "reported" then scope.reported
    else scope
    end
    scope = scope.for_locale(filters["locale"]) if filters["locale"].present?
    if filters["q"].present?
      value = "%#{HelpBotQuestion.sanitize_sql_like(filters['q'])}%"
      scope = scope.where("summary ILIKE ?", value)
    end
    scope
  end

  def generate_csv(scope)
    CSV.generate(headers: true) do |csv|
      csv << %w[asked_at summary answered_from_docs reported_at cited_paths locale source]
      scope.each do |record|
        csv << [
          record.created_at.iso8601,
          record.summary,
          record.answered_from_docs,
          record.reported_at&.iso8601,
          record.cited_paths.join("; "),
          record.locale,
          record.source
        ]
      end
    end
  end
end
