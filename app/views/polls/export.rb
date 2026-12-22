# frozen_string_literal: true

class Views::Polls::Export < Views::Application::Layout
  def initialize(poll:, recipient:, exporter: nil, for_export: true, **layout_args)
    layout_args[:metadata] ||= { title: poll.title, description: poll.details.to_s.truncate(200) }
    layout_args[:export] = true unless layout_args.key?(:export)
    super(**layout_args)
    @poll = poll
    @exporter = exporter
    @recipient = recipient
    @for_export = for_export
  end

  def view_template
    results_visible = @poll.results_visible_for?(@recipient, for_export: @for_export)

    div(class: "topic-page mt-12") do
      main(class: "v-main") do
        div(class: "v-container topic-page max-width-800 px-0 px-sm-3 v-locale--is-ltr") do
          article(class: "topic-card v-sheet theme--auto v-sheet--outlined elevation-1 rounded poll-export") do
            render_context_panel(results_visible)
            render_results_panel
            render_votes_section(results_visible)
            render_standalone_comments if standalone_poll?
          end
        end
      end
    end
  end

  private

  def render_context_panel(results_visible)
    author = author_or_deactivated(@poll.author)
    group = @poll.topic.group
    topicable = @poll.topic.topicable

    div(id: "context", class: "context-panel") do
      if group.present? || topicable.is_a?(Discussion)
        nav(class: "d-flex align-center mr-3 ml-2 pt-2 text-body-2", "aria-label": "breadcrumb") do
          ul(class: "v-breadcrumbs v-breadcrumbs--density-default context-panel__breadcrumbs") do
            if group.present?
              group_href = @links ? @links.group_href(group) : group_url(group)
              li(class: "v-breadcrumbs-item text-anchor py-1 ml-n2") do
                if group_href
                  a(class: "v-breadcrumbs-item--link", href: group_href) { plain group.full_name }
                else
                  plain group.full_name
                end
              end
            end
            if topicable.is_a?(Discussion)
              li(class: "v-breadcrumbs-divider", "aria-hidden": "true") { plain "/" } if group.present?
              discussion_href = @links ? @links.discussion_href(topicable, export: @export) : discussion_url(topicable, print: 1)
              li(class: "v-breadcrumbs-item text-anchor py-1") do
                if discussion_href
                  a(class: "v-breadcrumbs-item--link", href: discussion_href) { plain topicable.title }
                else
                  plain topicable.title
                end
              end
            end
          end
        end
      end

      div(class: "d-flex flex-wrap ga-1 px-3 pt-2") do
        span(class: "lmo-static-chip lmo-static-chip--primary") do
          plain t("poll_types.#{@poll.poll_type}", default: @poll.poll_type.humanize)
        end
        if @poll.closed?
          span(class: "lmo-static-chip") { plain t(:"poll_common_form.closed") }
        elsif @poll.draft?
          span(class: "lmo-static-chip lmo-static-chip--warning") { plain t(:"poll_common_wip_field.draft_mode") }
        else
          span(class: "lmo-static-chip lmo-static-chip--success") { plain "Open" }
        end
        span(class: "lmo-static-chip") { plain t(:"poll_common_action_panel.anonymous") } if @poll.anonymous?
        span(class: "lmo-static-chip") { plain "Weighted voting" } if @poll.weighted_voting?
        Array(@poll.tags).each do |tag|
          span(class: "lmo-static-chip") { plain "##{tag}" }
        end
      end

      h1(class: "text-h4 context-panel__heading px-3 pt-1") { plain @poll.title }

      div(class: "mx-3 mb-2") do
        div(class: "context-panel__details my-2 text-body-2 align-center d-flex text-medium-emphasis") do
          span(class: "mr-2") do
            render Views::Shared::Avatar.new(user: author, archive: archive?)
          end
          span(class: "text-medium-emphasis") do
            if !archive? && author.persisted?
              a(href: user_url(author)) { plain author.name }
            else
              plain author.name
            end
            span("aria-hidden": "true") { plain " · " }
            time_ago(@poll.created_at, @recipient)
          end
        end

        render Views::Shared::Poll::VotingPeriod.new(poll: @poll, recipient: @recipient, personal: false)

        if (outcome = results_visible ? @poll.current_outcome : nil)
          outcome_author = author_or_deactivated(outcome.author)
          div(class: "poll-common-outcome-panel v-alert v-alert--density-default v-alert--variant-tonal text-info pa-4 my-4") do
            span(class: "v-alert__underlay")
            div(class: "v-alert__content") do
              div(class: "title") { plain t("poll_common.outcome") }
              div(class: "poll-common-outcome-panel__authored-by caption my-2") do
                span { plain t("email.by_who", person: outcome_author.name) }
                span do
                  plain " "
                  time_ago(outcome.created_at, @recipient)
                end
              end
              div(class: "lmo-markdown-wrapper text-body-1 pb-1") do
                raw MarkdownService.render_rich_text(outcome.statement, outcome.statement_format)
              end
            end
          end
        end

        if @poll.details.present?
          div(class: "lmo-markdown-wrapper text-body-1 text--primary context-panel__description") do
            raw MarkdownService.render_rich_text(@poll.details, @poll.details_format)
          end
        end
      end
    end
  end

  def render_results_panel
    section(class: "px-3 pb-3") do
      render Views::Shared::Poll::Rules.new(poll: @poll)
      render Views::Shared::Poll::ResultsPanel.new(
        poll: @poll,
        current_user: @recipient,
        for_export: @for_export,
        archive: archive?
      )
    end
  end

  def render_votes_section(results_visible)
    section(class: "poll-export__votes pt-2") do
      h2(class: "text-h6 px-3 pb-2") { plain t(:"poll_common.votes") }

      if !results_visible
        p(class: "px-3 pb-3 text-body-2 text-medium-emphasis") { plain t(@poll.results_hidden_key) }
      elsif @poll.anonymous?
        p(class: "px-3 pb-3 text-body-2 text-medium-emphasis") { plain t(:"poll_common_action_panel.anonymous") }
      else
        stances = cast_stances
        if stances.empty?
          p(class: "px-3 pb-3 text-body-2 text-medium-emphasis") { plain "No votes cast." }
        else
          stances.each { |stance| render_stance(stance) }
        end
      end
    end
  end

  def render_stance(stance)
    voter = author_or_deactivated(stance.participant)
    choices = ordered_stance_choices(@poll, stance)

    article(class: "lmo-poll-votes__item") do
      div(class: "d-flex align-start ga-3") do
        render Views::Shared::Avatar.new(user: voter, size: 32, archive: archive?)
        div(style: "flex: 1; min-width: 0;") do
          div(class: "d-flex flex-wrap align-center ga-2 text-body-2") do
            strong do
              if !archive? && voter.persisted?
                a(href: user_url(voter)) { plain voter.name }
              else
                plain voter.name
              end
            end
            if @poll.weighted_voting? && stance.weight
              span(class: "lmo-static-chip") { plain "Weight #{VoteWeight.format(stance.weight)}" }
            end
            if stance.cast_at
              span(class: "text-medium-emphasis") do
                plain "· "
                time_ago(stance.cast_at, @recipient)
              end
            end
          end

          div(class: "lmo-poll-votes__choices") do
            if choices.any?
              choices.each { |choice| render_choice_pill(choice) }
            elsif stance.cast_at
              span(class: "lmo-poll-choice-pill") do
                plain t(:"poll_common_vote_form.none_of_the_above", default: "None of the above")
              end
            end
          end

          if stance.visible_reason.present?
            div(class: "lmo-markdown-wrapper text-body-2 text--primary") do
              raw MarkdownService.render_rich_text(stance.visible_reason, stance.reason_format)
            end
          end
        end
      end
    end
  end

  def render_choice_pill(choice)
    option = choice.poll_option
    label = format_stance_choice_label(@poll, choice, @recipient)
    icon_name = option.icon.to_s.downcase

    span(class: "lmo-poll-choice-pill") do
      if %w[agree abstain disagree block yes no].include?(icon_name)
        src = @links ? @links.img_href("#{icon_name}.svg") : "/img/#{icon_name}.svg"
        img(src: src, alt: label)
      elsif @poll.poll_type == "meeting"
        dot_color = choice.score == 2 ? "#22b866" : (choice.score == 1 ? "#f5c401" : "#9e9e9e")
        span(style: "display: inline-block; width: 10px; height: 10px; border-radius: 50%; background-color: #{dot_color};")
      end
      span { plain label }
    end
  end

  def render_standalone_comments
    items = @poll.topic.items
      .includes(:itemable, :user)
      .where(kind: "new_comment")
      .order("position_key #{@poll.topic.newest_first ? 'desc' : 'asc'}")
      .to_a
      .select { |item| item.itemable.present? && item.itemable.kept? }

    return if items.empty?

    ActiveRecord::Associations::Preloader.new(
      records: items.map(&:itemable),
      associations: { user: { uploaded_avatar_attachment: :blob } }
    ).call

    section(class: "activity-panel pt-2") do
      hr(class: "v-divider theme--auto my-2")
      h2(class: "text-h6 px-3 py-2") { plain "Comments (#{items.length})" }
      items.each do |item|
        render Views::Topics::TopicItems::NewComment.new(item: item, current_user: @recipient, links: @links)
      end
    end
  end

  def cast_stances
    @poll.stances
      .latest
      .where(revoked_at: nil)
      .where.not(cast_at: nil)
      .includes({ participant: { uploaded_avatar_attachment: :blob } }, { stance_choices: :poll_option })
      .order(cast_at: :desc, id: :asc)
      .to_a
  end

  def standalone_poll?
    @poll.topic.topicable_type == "Poll" && @poll.topic.topicable_id == @poll.id
  end
end
