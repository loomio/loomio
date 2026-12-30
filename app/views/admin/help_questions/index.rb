# frozen_string_literal: true

class Views::Admin::HelpQuestions::Index < Views::Admin::Layout
  def initialize(questions:, pagination:, filters:, summary:, locales:, top_cited:)
    super(title: "Help Bot questions")
    @questions = questions
    @pagination = pagination
    @filters = filters
    @summary = summary
    @locales = locales
    @top_cited = top_cited
  end

  def view_template
    page_header(
      "Help Bot questions",
      action_label: "Export CSV",
      action_path: admin_help_questions_path(@filters.merge(format: :csv))
    )

    panel("Summary") do
      dl(class: "admin-definition-list") do
        render_stat("Total questions", @summary[:total])
        render_stat("Not answered from docs", @summary[:unanswered])
        render_stat("Reported unsatisfactory", @summary[:reported])
        render_stat("Languages", @summary[:locales])
      end
    end

    if @top_cited.any?
      panel("Most cited pages") do
        dl(class: "admin-definition-list") do
          @top_cited.each do |path, count|
            url = HelpManualIndex.instance.url_for(path, locale: "en") || "/docs/en/#{path}"
            div do
              dt { link_to path, url, target: "_blank", rel: "noopener noreferrer" }
              dd { count.to_s }
            end
          end
        end
      end
    end

    form_with(url: admin_help_questions_path, method: :get, class: "admin-filter-bar") do |form|
      div(class: "admin-filter-bar__search admin-field") do
        form.label(:q, "Search summaries")
        form.search_field(:q, value: @filters["q"])
      end
      div(class: "admin-field") do
        form.label(:status, "Status")
        form.select(
          :status,
          [
            [ "All questions", "" ],
            [ "Not answered from docs", "unanswered" ],
            [ "Reported unsatisfactory", "reported" ]
          ],
          selected: @filters["status"]
        )
      end
      div(class: "admin-field") do
        form.label(:locale, "Locale")
        form.select(
          :locale,
          [ [ "All locales", "" ] ] + @locales.map { |code| [ code, code ] },
          selected: @filters["locale"]
        )
      end
      form.submit("Filter", class: "admin-button")
    end

    div(class: "admin-table-wrap") do
      table(class: "admin-table") do
        thead do
          tr do
            [ "Asked at", "Summary", "Answered", "Reported", "Cited pages", "Locale", "Source" ].each { |heading| th { heading } }
          end
        end
        tbody do
          @questions.each do |question|
            tr do
              td { question.created_at.iso8601 }
              td { question.summary }
              td { question.answered_from_docs ? "Yes" : "No" }
              td { value(question.reported_at&.iso8601) }
              td { value(question.cited_paths.join(", ")) }
              td { question.locale }
              td { question.source }
            end
          end
        end
      end
    end

    pagination_links(@pagination, @filters)
  end

  private

  def render_stat(label, count)
    div do
      dt { label }
      dd { count.to_s }
    end
  end
end
