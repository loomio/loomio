# frozen_string_literal: true

class Views::Topics::TopicItems::PollCreated < Views::Application::Component
  # The topic page already headlines a poll that is its own topic.
  def initialize(item:, current_user:, show_title: true, links: nil, export: false, for_export: false)
    @item = item
    @current_user = current_user
    @show_title = show_title
    @links = links
    @export = export
    @for_export = for_export
  end

  def view_template
    poll = @item.itemable
    archive = @links&.archive? == true
    outcome = poll.visible_outcome_for(@current_user, for_export: @for_export)
    poll_href = if @links
                  @links.poll_href(poll, export: @export)
                elsif @export
                  poll_url(poll, print: 1)
                end

    article(class: "poll-created") do
      div(class: "topic-item px-3 pb-1") do
        div(id: "sequence-#{@item.sequence_id}", class: "v-layout lmo-action-dock-wrapper", style: "margin-left: 0px;") do
          div(class: "topic-item__avatar mr-3 mt-0") do
            render Views::Shared::Avatar.new(user: poll.user, archive: archive)
          end
          div(class: "topic-item__body") do
            if @show_title
              h2(class: "poll-common-card__title text-h5 pb-1") do
                if poll_href
                  a(href: poll_href, class: "text-anchor", style: "text-decoration: none;") { plain poll.title }
                else
                  span { plain poll.title }
                end
              end
            end
            p(class: "text-medium-emphasis text-body-2 pb-1") do
              plain t("poll_card.poll_type_by_name", name: poll.author_name, poll_type: t("poll_types.#{poll.poll_type}"))
              span("aria-hidden": "true") { plain " ·" }
              plain " "
              if poll.active?
                plain t("common.closing_in", time: format_date_for_humans(poll.closing_at, @current_user.time_zone, @current_user.date_time_pref))
              end
              if poll.closed?
                plain t("poll_common_form.closed")
                plain " "
                plain format_date_for_humans(poll.closed_at, @current_user.time_zone, @current_user.date_time_pref)
              end
              if poll.draft?
                plain t("poll_common_wip_field.draft_mode")
              end
            end
            if outcome
              outcome_author = author_or_deactivated(outcome.author)
              div(class: "poll-common-outcome-panel v-alert v-alert--density-default v-alert--variant-tonal text-info pa-4 my-4") do
                span(class: "v-alert__underlay")
                div(class: "v-alert__content") do
                  div(class: "title") { plain t("poll_common.outcome") }
                  div(class: "poll-common-outcome-panel__authored-by caption my-2") do
                    span { plain t("email.by_who", person: outcome_author.name) }
                    span do
                      plain " "
                      time_ago(outcome.created_at, @current_user)
                    end
                  end
                  div(class: "lmo-markdown-wrapper text-body-1 pb-1") do
                    raw MarkdownService.render_rich_text(outcome.statement, outcome.statement_format)
                  end
                end
              end
            end
            div(class: "lmo-markdown-wrapper text-body-1 poll-common-details-panel__details pb-1") do
              raw MarkdownService.render_rich_text(poll.details, poll.details_format)
            end
            render Views::Shared::Poll::ResultsPanel.new(
              poll: poll,
              current_user: @current_user,
              for_export: @for_export,
              archive: archive
            )
            if poll_href
              p(class: "text-body-2 mt-2 lmo-no-print") do
                a(href: poll_href, class: "text-anchor") { plain "View poll details & votes →" }
              end
            end
          end
        end
      end
    end
  end
end
