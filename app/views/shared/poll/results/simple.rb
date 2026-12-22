# frozen_string_literal: true

class Views::Shared::Poll::Results::Simple < Views::Shared::Component
  def initialize(poll:, recipient:, archive: false, email: false)
    @poll = poll
    @recipient = recipient
    @archive = archive
    @email = email
  end

  def view_template
    results = @poll.results
    @options_by_id = @poll.poll_options.index_by(&:id)
    columns = @poll.result_columns
    columns = columns - ["voters"] if @poll.anonymous?

    div do
      table(class: "email-results-table", style: @email ? "min-width: 600px" : nil, cellspacing: 0) do
        tbody do
          tr do
            columns.each { |col| render_header_cell(col) }
          end

          results.each_with_index do |option, index|
            tr do
              columns.each { |col| render_data_cell(col, option, index, results) }
            end
          end
        end
      end
    end
  end

  private

  def render_header_cell(col)
    case col
    when "chart"
      th(class: "email-table-left") do
        plain(@poll.closed_at ? t(:"poll_common.results") : t(:"poll_common.current_results"))
      end
    when "name"
      th(class: "email-table-left") { plain t(@poll.result_heading_key(col)) }
    when "voters"
      th(class: "email-table-left")
    else
      th(class: "email-table-right") { plain t(@poll.result_heading_key(col)) }
    end
  end

  def render_data_cell(col, option, index, results)
    case col
    when "chart"
      render_chart_cell(option, index, results)
    when "name"
      td(style: (@poll.chart_type == "pie") ? "border-left: solid 4px #{option[:color]}" : "") do
        case option[:name_format]
        when "i18n"
          plain t(option[:name], default: option[:name].to_s.humanize)
        when "iso8601"
          plain format_iso8601_for_humans(option[:name], @recipient.time_zone, @recipient.date_time_pref)
        else
          poll_option = @options_by_id[option[:id]] || ::PollOption.find(option[:id])
          plain TranslationService.plain_text(poll_option, :name, @recipient)
        end
      end
    when "stv_status"
      status = option[:stv_status]
      status_class = case status
                     when "elected" then "email-status--elected"
                     when "tied" then "email-status--tied"
                     when "not_elected" then "email-status--eliminated"
                     end
      label = status ? t("poll_stv_results.#{status}") : ""
      td(class: ["email-table-right", status_class].compact.join(" ")) { plain label }
    when "rank"
      td(class: "email-table-right") { plain option[:rank].to_s }
    when "score"
      td(class: "email-table-right") { plain option[:score].to_s }
    when "unweighted_score"
      td(class: "email-table-right") { plain option[:unweighted_score].to_s }
    when "vote_count", "votes"
      td(class: "email-table-right") { plain option[:vote_count].to_s }
    when "average"
      td(class: "email-table-right") { plain option[:average].round.to_s }
    when "target_percent"
      td(class: "email-table-right") do
        plain "#{option[:target_percent].round}%" if option[:icon] == "agree"
      end
    when "voter_percent"
      td(class: "email-table-right") { plain option[:voter_percent].round.to_s }
    when "score_percent", "votes_cast_percent"
      td(class: "email-table-right") { plain(option[:score_percent].nil? ? "" : option[:score_percent].round.to_s) }
    when "voters"
      td(class: "email-table-left") do
        User.where(id: option[:voter_ids]).limit(20).preload(uploaded_avatar_attachment: :blob).each do |user|
          render Views::Shared::Avatar.new(user: user, size: 24, archive: @archive)
        end
        if option[:voter_ids].length == 0
          span(style: "display: inline-block; height: 24px") { raw "&nbsp;".html_safe }
        end
      end
    end
  end

  def render_chart_cell(option, index, results)
    if !@email
      pct = option[@poll.chart_column].to_f.clamp(0, 100)
      color = option[:color].presence || "rgb(var(--v-theme-primary))"
      td(class: "email-result-chart-cell", style: "width: 136px") do
        div(class: "lmo-poll-bar-track") do
          if pct > 0
            div(class: "lmo-poll-bar-fill", style: "width: #{pct.round(1)}%; background-color: #{color};")
          end
        end
      end
      return
    end

    if @poll.chart_type == "pie" && index == 0
      td(class: "email-result-chart-cell", rowspan: results.size) do
        div(class: "email-result-chart") do
          img(
            style: "height: auto; width: 128px",
            src: google_pie_chart_url(@poll),
            width: 128
          )
        end
      end
    elsif @poll.chart_type == "bar"
      td(class: "email-result-chart-cell", style: "width: 128px") do
        if option[@poll.chart_column] > 0
          table(cellspacing: 0, cellpadding: 0, width: "100%", height: "100%") do
            tr do
              td(
                class: "email-result-bar",
                style: "height: 24px",
                height: 24,
                width: "#{option[@poll.chart_column].clamp(0, 100)}%"
              )
              td(class: "email-result-bar-rest")
            end
          end
        end
      end
    end
  end
end
