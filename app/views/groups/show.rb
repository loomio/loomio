# frozen_string_literal: true

class Views::Groups::Show < Views::Application::Layout
  PAGE_SIZE = 50

  def initialize(group:, recipient:, page: 1, topics: nil, polls: nil, memberships: nil, subgroups: nil, include_members: false, show_sections: false, unpaginated: false, **layout_args)
    layout_args[:metadata] ||= { title: group.full_name, description: group.description.to_s.truncate(200) }
    layout_args[:script_body] = GROUP_SECTIONS_JS if show_sections
    super(**layout_args)
    @group = group
    @recipient = recipient
    @page = [page.to_i, 1].max
    @topics_override = topics
    @polls_override = polls
    @memberships_override = memberships
    @subgroups_override = subgroups
    @include_members = include_members
    @show_sections = show_sections
    @unpaginated = unpaginated
  end

  def view_template
    div(class: "group-page mt-12") do
      main(class: "v-main") do
        div(class: "v-main__wrap") do
          div(class: "v-container container group-page max-width-1024 px-0 px-sm-3") do
            render_parent_breadcrumb if @group.parent.present? && (@show_sections || archive?)
            if @group.cover_url && !archive?
              div(class: "v-responsive v-image", style: "border-radius: 8px;") do
                div(class: "v-responsive__sizer", style: "padding-bottom: 20.4082%;")
                div(class: "v-image__image v-image__image--cover", style: "background-image: url(#{@group.cover_url}); background-position: center center;")
              end
            end
            h1(class: "text-h4 my-4") do
              span(class: "group-page__name mr-4") { plain @group.full_name }
            end
            if @show_sections
              div(class: "d-flex flex-wrap ga-2 mb-3") do
                span(class: "lmo-static-chip") { plain @group.group_privacy.to_s.humanize }
                span(class: "lmo-static-chip") { plain "#{resolved_topics.length} threads" }
                span(class: "lmo-static-chip") { plain "#{resolved_polls.length} polls" }
                span(class: "lmo-static-chip") { plain "#{resolved_memberships.length} members" } if @include_members
                span(class: "lmo-static-chip") { plain "#{resolved_subgroups.length} subgroups" } if resolved_subgroups.any?
              end
            end
            div(class: "lmo-markdown-wrapper text-body-2 text--primary group-page__description") do
              raw MarkdownService.render_rich_text(@group.description, @group.description_format)
            end

            if @show_sections
              render_section_tabs
              render_topics_panel
              render_polls_panel
              render_members_panel if @include_members
              render_subgroups_panel if resolved_subgroups.any?
            else
              render_subgroups
              hr(class: "mt-4 v-divider theme--auto")
              render_topics_panel
            end
          end
        end
      end
    end
  end

  private

  def render_parent_breadcrumb
    parent = @group.parent
    href = @links ? @links.group_href(parent, print: !archive?) : group_url(parent)
    nav(class: "d-flex align-center pt-2 text-body-2", "aria-label": "breadcrumb") do
      ul(class: "v-breadcrumbs v-breadcrumbs--density-default") do
        li(class: "v-breadcrumbs-item text-anchor py-1") do
          if href
            a(class: "v-breadcrumbs-item--link", href: href) { plain parent.full_name }
          else
            plain parent.full_name
          end
        end
        li(class: "v-breadcrumbs-divider", "aria-hidden": "true") { plain "/" }
        li(class: "v-breadcrumbs-item py-1") { plain @group.name }
      end
    end
  end

  def render_section_tabs
    nav(class: "lmo-static-tabs lmo-no-print", aria_label: "Group sections") do
      section_tab("threads", "Threads", resolved_topics.length)
      section_tab("polls", "Polls", resolved_polls.length)
      section_tab("members", "Members", resolved_memberships.length) if @include_members
      section_tab("subgroups", t("group_page.subgroups"), resolved_subgroups.length) if resolved_subgroups.any?
      button(type: "button", class: "lmo-static-tab", data: { group_tab: "all" }, hidden: true) { plain "All" }
    end
  end

  def section_tab(id, label, count)
    a(href: "##{id}", class: "lmo-static-tab", data: { group_tab: id }) do
      span { plain label }
      span(class: "lmo-static-tab__count") { plain "(#{count})" }
    end
  end

  # Public threads and standalone polls, newest activity first, as the app lists them.
  def public_topics
    @public_topics ||= Topic.where(group_id: @group.id, private: false, discarded_at: nil)
      .with_topicable
      .order(Arel.sql("topics.last_activity_at DESC NULLS LAST"), id: :desc)
  end

  def resolved_topics
    return @resolved_topics if defined?(@resolved_topics)

    @resolved_topics = if !@topics_override.nil?
                         @topics_override.to_a
                       elsif @unpaginated
                         topics = public_topics.to_a
                         preload_topics(topics)
                         topics
                       else
                         topics = public_topics.limit(PAGE_SIZE).offset((@page - 1) * PAGE_SIZE).to_a
                         preload_topics(topics)
                         topics
                       end
  end

  def preload_topics(topics)
    ActiveRecord::Associations::Preloader.new(records: topics, associations: :topicable).call
    ActiveRecord::Associations::Preloader.new(
      records: topics.map(&:topicable).compact,
      associations: { author: { uploaded_avatar_attachment: :blob } }
    ).call
  end

  def resolved_polls
    return @resolved_polls if defined?(@resolved_polls)

    @resolved_polls = if !@polls_override.nil?
                        @polls_override.to_a
                      else
                        []
                      end
  end

  def resolved_memberships
    return @resolved_memberships if defined?(@resolved_memberships)

    @resolved_memberships = if !@include_members
                              []
                            elsif !@memberships_override.nil?
                              @memberships_override.to_a
                            else
                              @group.memberships.active.includes(user: { uploaded_avatar_attachment: :blob }).order(admin: :desc, created_at: :asc, id: :asc).to_a
                            end
  end

  def resolved_subgroups
    return @resolved_subgroups if defined?(@resolved_subgroups)

    @resolved_subgroups = if !@subgroups_override.nil?
                            @subgroups_override.to_a
                          else
                            @group.subgroups.visible_to_public.order(:name).to_a
                          end
  end

  def render_subgroups
    subgroups = resolved_subgroups
    return if subgroups.empty?

    nav(class: "group-page__subgroups mt-4", "aria-label": t("group_page.subgroups")) do
      h2(class: "text-h6") { plain t("group_page.subgroups") }
      ul do
        subgroups.each do |subgroup|
          href = @links ? @links.group_href(subgroup) : group_url(subgroup)
          li do
            if href
              a(href: href) { plain subgroup.name }
            else
              plain subgroup.name
            end
          end
        end
      end
    end
  end

  def render_topics_panel
    topics = resolved_topics
    section(
      id: @show_sections ? "threads" : nil,
      class: ["discussions-panel v-card v-card--outlined v-sheet theme--auto mt-2", ("lmo-static-section" if @show_sections)].compact.join(" "),
      data: @show_sections ? { group_section: "threads" } : {}
    ) do
      if @show_sections
        div(class: "lmo-static-section__bar") do
          h2(class: "text-h6") { plain "Threads (#{topics.length})" }
          if topics.any?
            input(type: "search", class: "lmo-static-search lmo-no-print", placeholder: "Filter threads...", aria_label: "Filter threads", hidden: true)
          end
        end
      end
      if topics.empty? && @show_sections
        p(class: "px-4 pb-4 text-body-2 text-medium-emphasis") { plain "No threads in this group." }
      else
        ul(class: "discussions-panel__list topic-previews v-list v-sheet v-sheet--tile theme--auto v-list--two-line") do
          topics.each { |topic| render_topic_preview(topic) }
        end
      end
      render_page_links unless @unpaginated || !@topics_override.nil?
    end
  end

  def render_topic_preview(topic)
    topicable = topic.topicable
    return unless topicable

    author = author_or_deactivated(topicable.author)
    url = if @links
            @links.topic_href(topic, export: @export)
          elsif topicable.is_a?(Poll)
            @export ? poll_url(topicable, print: 1) : poll_url(topicable)
          else
            @export ? discussion_url(topicable, print: 1) : discussion_url(topicable)
          end

    li(class: "topic-preview v-list-item theme--auto lmo-static-list-item", data: { filter_item: true }) do
      div(class: "v-list-item__avatar") do
        render Views::Shared::Avatar.new(user: author, archive: archive?)
      end
      div(class: "v-list-item__content", style: "flex: 1; min-width: 0;") do
        if url
          a(class: "topic-preview__link topic-preview__title v-list-item__title", href: url) { plain topicable.title }
        else
          span(class: "topic-preview__title v-list-item__title") { plain topicable.title }
        end
        div(class: "v-list-item__subtitle d-flex flex-wrap align-center ga-1 mt-1 text-body-2 text-medium-emphasis") do
          if topicable.is_a?(Poll)
            span(class: "lmo-static-chip lmo-static-chip--primary") do
              plain t("poll_types.#{topicable.poll_type}", default: "Poll")
            end
          end
          if @show_sections
            span(class: "lmo-static-chip") do
              plain t(topic.private ? "common.privacy.private" : "common.privacy.public")
            end
            Array(topic.tags).each do |tag|
              span(class: "lmo-static-chip") { plain "##{tag}" }
            end
            span { plain author.name }
            span("aria-hidden": "true") { plain " · " }
          end
          span(class: "topic-preview__items-count") { plain format_items_count(topic.items_count) }
          if topic.last_activity_at
            span("aria-hidden": "true") { plain " · " }
            time_ago(topic.last_activity_at, @recipient)
          end
        end
      end
    end
  end

  def render_polls_panel
    polls = resolved_polls
    section(id: "polls", class: "polls-panel v-card v-card--outlined v-sheet theme--auto mt-2 lmo-static-section", data: { group_section: "polls" }) do
      div(class: "lmo-static-section__bar") do
        h2(class: "text-h6") { plain "Polls (#{polls.length})" }
        if polls.any?
          input(type: "search", class: "lmo-static-search lmo-no-print", placeholder: "Filter polls...", aria_label: "Filter polls", hidden: true)
        end
      end
      if polls.empty?
        p(class: "px-4 pb-4 text-body-2 text-medium-emphasis") { plain "No polls in this group." }
      else
        ul(class: "v-list v-sheet v-sheet--tile theme--auto") do
          polls.each do |poll|
            author = author_or_deactivated(poll.author)
            href = @links ? @links.poll_href(poll, export: @export) : poll_url(poll, print: 1)
            li(class: "topic-preview v-list-item theme--auto lmo-static-list-item", data: { filter_item: true }) do
              div(class: "v-list-item__avatar") do
                render Views::Shared::Avatar.new(user: author, archive: archive?)
              end
              div(class: "v-list-item__content", style: "flex: 1; min-width: 0;") do
                if href
                  a(class: "topic-preview__link topic-preview__title v-list-item__title", href: href) { plain poll.title }
                else
                  span(class: "topic-preview__title v-list-item__title") { plain poll.title }
                end
                div(class: "v-list-item__subtitle d-flex flex-wrap align-center ga-1 mt-1 text-body-2 text-medium-emphasis") do
                  span(class: "lmo-static-chip lmo-static-chip--primary") do
                    plain t("poll_types.#{poll.poll_type}", default: poll.poll_type.humanize)
                  end
                  if poll.closed?
                    span(class: "lmo-static-chip") { plain t(:"poll_common_form.closed") }
                  elsif poll.draft?
                    span(class: "lmo-static-chip lmo-static-chip--warning") { plain t(:"poll_common_wip_field.draft_mode") }
                  else
                    span(class: "lmo-static-chip lmo-static-chip--success") { plain "Open" }
                  end
                  span(class: "lmo-static-chip") { plain t(:"poll_common_action_panel.anonymous") } if poll.anonymous?
                  span { plain author.name }
                  if poll.participation_visible?
                    span { plain "· #{poll.vote_count_cast}/#{poll.vote_count_eligible} voted" }
                  end
                  if poll.closed? && poll.closed_at
                    span { plain "· Closed " }
                    time_ago(poll.closed_at, @recipient)
                  elsif poll.active? && poll.closing_at
                    span { plain "· Closes " }
                    time_ago(poll.closing_at, @recipient)
                  end
                end
                if poll.results_available? && poll.current_outcome&.statement.present?
                  excerpt = MarkdownService.render_excerpt(poll.current_outcome.statement, poll.current_outcome.statement_format, length: 200)
                  p(class: "text-body-2 text-medium-emphasis mt-1 mb-0") { plain "Outcome: #{excerpt}" }
                end
              end
            end
          end
        end
      end
    end
  end

  def render_members_panel
    memberships = resolved_memberships
    section(id: "members", class: "members-panel v-card v-card--outlined v-sheet theme--auto mt-2 lmo-static-section", data: { group_section: "members" }) do
      div(class: "lmo-static-section__bar") do
        h2(class: "text-h6") { plain "Members (#{memberships.length})" }
        if memberships.any?
          input(type: "search", class: "lmo-static-search lmo-no-print", placeholder: "Filter members...", aria_label: "Filter members", hidden: true)
        end
      end
      if memberships.empty?
        p(class: "px-4 pb-4 text-body-2 text-medium-emphasis") { plain "No active members." }
      else
        div(class: "lmo-members-grid") do
          memberships.each do |membership|
            user = author_or_deactivated(membership.user)
            div(class: "lmo-member-card", data: { filter_item: true }) do
              render Views::Shared::Avatar.new(user: user, size: 36, archive: archive?)
              div(style: "min-width: 0;") do
                div(class: "text-body-1", style: "font-weight: 600;") { plain user.name }
                if membership.title.present?
                  div(class: "text-body-2 text-medium-emphasis") { plain membership.title }
                end
                div(class: "d-flex flex-wrap ga-1 mt-1") do
                  span(class: "lmo-static-chip lmo-static-chip--primary") { plain "Admin" } if membership.admin?
                  span(class: "lmo-static-chip") { plain "Moderator" } if membership.moderator?
                  span(class: "lmo-static-chip") { plain "Delegate" } if membership.delegate?
                  if membership.weight && membership.weight != 1
                    span(class: "lmo-static-chip") { plain "Weight #{VoteWeight.format(membership.weight)}" }
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  def render_subgroups_panel
    subgroups = resolved_subgroups
    section(id: "subgroups", class: "group-page__subgroups v-card v-card--outlined v-sheet theme--auto mt-2 lmo-static-section", data: { group_section: "subgroups" }) do
      div(class: "lmo-static-section__bar") do
        h2(class: "text-h6") { plain "#{t('group_page.subgroups')} (#{subgroups.length})" }
        input(type: "search", class: "lmo-static-search lmo-no-print", placeholder: "Filter subgroups...", aria_label: "Filter subgroups", hidden: true)
      end
      ul(class: "v-list v-sheet v-sheet--tile theme--auto") do
        subgroups.each do |subgroup|
          href = @links ? @links.group_href(subgroup, print: !archive?) : group_url(subgroup, print: 1)
          li(class: "topic-preview v-list-item theme--auto lmo-static-list-item", data: { filter_item: true }) do
            div(class: "v-list-item__content", style: "flex: 1; min-width: 0;") do
              if href
                a(class: "topic-preview__link topic-preview__title v-list-item__title", href: href) { plain subgroup.name }
              else
                span(class: "topic-preview__title v-list-item__title") { plain subgroup.name }
              end
              div(class: "v-list-item__subtitle d-flex flex-wrap align-center ga-1 mt-1 text-body-2 text-medium-emphasis") do
                span(class: "lmo-static-chip") { plain subgroup.group_privacy.to_s.humanize }
                span { plain "#{subgroup.memberships_count} members" }
              end
              if subgroup.description.present?
                excerpt = MarkdownService.render_excerpt(subgroup.description, subgroup.description_format, length: 200)
                p(class: "text-body-2 text-medium-emphasis mt-1 mb-0") { plain excerpt }
              end
            end
          end
        end
      end
    end
  end

  def render_page_links
    pages = (public_topics.count.to_f / PAGE_SIZE).ceil
    return if pages <= 1

    nav(class: "group-page__pages pa-3 d-flex justify-space-between lmo-no-print") do
      a(href: page_href(@page - 1), rel: "prev") { plain t("common.action.back") } if @page > 1
      a(href: page_href(@page + 1), rel: "next") { plain t("common.action.next") } if @page < pages
    end
  end

  def format_items_count(count)
    raw = t("thread_preview.items_count", count: count).to_s
    parts = raw.split("|").map(&:strip)
    if parts.length == 3
      index = count == 0 ? 0 : (count == 1 ? 1 : 2)
      parts[index]
    else
      raw
    end
  end

  def page_href(page)
    query = { page: (page if page > 1), export: (1 if @export) }.compact
    query.empty? ? "?" : "?#{query.to_query}"
  end

  GROUP_SECTIONS_JS = <<~JS
    (() => {
      const tabs = Array.from(document.querySelectorAll("[data-group-tab]"));
      const sections = Array.from(document.querySelectorAll("[data-group-section]"));
      const sectionsById = new Map(sections.map((section) => [section.id, section]));
      const allTab = document.querySelector('[data-group-tab="all"]');
      if (allTab) allTab.hidden = false;

      sections.forEach((section) => {
        const input = section.querySelector(".lmo-static-search");
        if (!input) return;
        input.hidden = false;
        const items = Array.from(section.querySelectorAll("[data-filter-item]"));
        input.addEventListener("input", () => {
          const q = input.value.trim().toLowerCase();
          items.forEach((item) => {
            if (item._text === undefined) item._text = item.textContent.toLowerCase();
            item.hidden = q !== "" && item._text.indexOf(q) === -1;
          });
        });
      });

      function activate(tabId, updateHash) {
        const showAll = tabId === "all";
        const target = showAll ? "all" : sectionsById.has(tabId) ? tabId : sections[0]?.id;
        if (!target) return;

        sections.forEach((section) => {
          section.hidden = !showAll && section.id !== target;
        });
        tabs.forEach((tab) => {
          const active = tab.dataset.groupTab === target;
          tab.classList.toggle("is-active", active);
          if (active) {
            tab.setAttribute("aria-current", "page");
          } else {
            tab.removeAttribute("aria-current");
          }
        });

        if (updateHash) {
          const nextHash = "#" + target;
          if (window.location.hash !== nextHash) {
            try {
              window.history.pushState(null, "", nextHash);
            } catch (_) {
              window.location.hash = nextHash;
            }
          }
        }
      }

      tabs.forEach((tab) => {
        tab.addEventListener("click", (event) => {
          event.preventDefault();
          activate(tab.dataset.groupTab, true);
        });
      });

      window.addEventListener("hashchange", () => {
        const hash = window.location.hash.replace(/^#/, "");
        if (hash === "all" || sectionsById.has(hash)) activate(hash, false);
      });

      const initialHash = window.location.hash.replace(/^#/, "");
      activate(initialHash || sections[0]?.id, false);
    })();
  JS
end
