# frozen_string_literal: true

require "phlex"
require_relative "localization"

class DocsTemplate < Phlex::HTML
  SEARCH_ICON = "M9.5,3A6.5,6.5 0 0,1 16,9.5C16,11.11 15.41,12.59 14.44,13.73L14.71,14H15.5L20.5,19L19,20.5L14,15.5V14.71L13.73,14.44C12.59,15.41 11.11,16 9.5,16A6.5,6.5 0 0,1 3,9.5A6.5,6.5 0 0,1 9.5,3M9.5,5C7,5 5,7 5,9.5C5,12 7,14 9.5,14C12,14 14,12 14,9.5C14,7 12,5 9.5,5Z"
  ASK_AI_ICON = "M7.5,5.6L5,7L6.4,4.5L5,2L7.5,3.4L10,2L8.6,4.5L10,7L7.5,5.6M19.5,15.4L22,14L20.6,16.5L22,19L19.5,17.6L17,19L18.4,16.5L17,14L19.5,15.4M22,2L20.6,4.5L22,7L19.5,5.6L17,7L18.4,4.5L17,2L19.5,3.4L22,2M13.34,12.78L15.78,10.34L13.66,8.22L11.22,10.66L13.34,12.78M14.37,7.29L16.71,9.63C17.1,10 17.1,10.65 16.71,11.04L5.04,22.71C4.65,23.1 4,23.1 3.63,22.71L1.29,20.37C0.9,20 0.9,19.35 1.29,18.96L12.96,7.29C13.35,6.9 14,6.9 14.37,7.29Z"

  # English interface text. Each translated language overrides these in
  # docs/help/<locale>/_site.yml, which must define every key.
  STRINGS = {
    "site_title" => "Loomio Help",
    "menu" => "Menu",
    "open_navigation" => "Open navigation",
    "close_navigation" => "Close navigation",
    "search" => "Search",
    "search_label" => "Search Loomio Help",
    "help_contents" => "Help contents",
    "on_this_page" => "On this page",
    "page_navigation" => "Page navigation",
    "previous" => "Previous",
    "next" => "Next",
    "image_alt" => "Loomio help and documentation",
    "languages" => "Languages",
    "theme" => "Theme",
    "theme_light" => "Light",
    "theme_dark" => "Dark",
    "theme_system" => "OS",
    "copy" => "Copy",
    "copy_label" => "Copy code to clipboard",
    "copied" => "Copied",
    "copy_failed" => "Copy failed",
    "ask_ai" => "Ask AI",
    # Shown on translated pages only; %{email} becomes a link.
    "machine_translation_notice" => "This page was translated by machine. If a word is wrong or unclear, email %{email} and we'll fix it.",
    "alerts" => {"note" => "Note", "tip" => "Tip", "important" => "Important", "warning" => "Warning", "caution" => "Caution"},
    "sections" => {}
  }.freeze


  def initialize(page:, sections:, previous_page:, next_page:, localize:, alternates:, strings:)
    @page = page
    @sections = sections
    @previous_page = previous_page
    @next_page = next_page
    @localize = localize
    @alternates = alternates
    @strings = strings
  end

  def view_template
    doctype
    locale = Docs::Localization.locale(@page.locale)
    html(
      lang: locale.hreflang,
      dir: locale.dir == "rtl" ? "rtl" : nil,
      **script_strings
    ) do
      head { render_head }
      body do
        button(
          class: "sidebar-toggle",
          type: "button",
          aria_controls: "site-navigation",
          aria_expanded: "false",
          aria_label: @strings["open_navigation"]
        ) { plain @strings["menu"] }

        div(class: "sidebar-scrim", aria_hidden: "true")
        aside(id: "site-navigation", class: "sidebar") { render_sidebar }
        tag(:"pagefind-modal", class: "pagefind-search-modal", reset_on_close: true)

        div(class: "page") do
          div(class: "content-grid") do
            main(**pagefind_attributes) { raw safe(@page.html) }
            render_translation_notice
            render_page_toc
            render_page_navigation
          end
        end

        script(src: Docs.site_path("/docs.js"), defer: true)
        render_plausible
      end
    end
  end

  private

  def t(key)
    @strings.fetch(key)
  end

  # docs.js reads its interface text from the root element on translated pages
  # and uses its English defaults otherwise.
  def script_strings
    return {} if @page.locale == "en"

    %w[open_navigation close_navigation copy copy_label copied copy_failed].to_h { |key| [:"data_#{key}", t(key)] }
  end

  def pagefind_attributes
    @page.search_indexed? ? {data_pagefind_body: true} : {}
  end

  def render_plausible
    return unless ENV["PLAUSIBLE_SRC"] && ENV["PLAUSIBLE_SITE"]

    script(
      src: ENV["PLAUSIBLE_SRC"],
      defer: true,
      data_domain: ENV["PLAUSIBLE_SITE"]
    )
  end

  def render_head
    social_image_url = "#{Docs::SITE_ORIGIN}#{Docs.site_path("/brand/social-preview.png")}"

    title { plain "#{@page.title} - #{t("site_title")}" }
    meta(charset: "utf-8")
    meta(name: "viewport", content: "width=device-width, initial-scale=1")
    meta(name: "description", content: @page.description)
    meta(data_pagefind_meta: "title", content: @page.title)
    meta(name: "theme-color", content: "#ffffff", media: "(prefers-color-scheme: light)")
    meta(name: "theme-color", content: "#111111", media: "(prefers-color-scheme: dark)")
    meta(property: "og:title", content: "#{@page.title} - #{t("site_title")}")
    meta(property: "og:description", content: @page.description)
    meta(property: "og:type", content: "website")
    meta(property: "og:url", content: @page.canonical_url)
    meta(property: "og:site_name", content: t("site_title"))
    meta(property: "og:image", content: social_image_url)
    meta(property: "og:image:type", content: "image/png")
    meta(property: "og:image:width", content: "1200")
    meta(property: "og:image:height", content: "630")
    meta(property: "og:image:alt", content: t("image_alt"))
    meta(name: "twitter:card", content: "summary_large_image")
    meta(name: "twitter:title", content: "#{@page.title} - #{t("site_title")}")
    meta(name: "twitter:description", content: @page.description)
    meta(name: "twitter:image", content: social_image_url)
    meta(name: "twitter:image:alt", content: t("image_alt"))
    link(rel: "canonical", href: @page.canonical_url)
    @alternates.each do |code, page|
      link(rel: "alternate", hreflang: Docs::Localization.locale(code).hreflang, href: page.canonical_url)
    end
    link(rel: "alternate", hreflang: "x-default", href: @alternates.first.last.canonical_url) if @alternates.any?
    link(rel: "icon", type: "image/svg+xml", href: Docs.site_path("/brand/favicon-yellow-on-transparent.svg"))
    render_theme_init_script
    link(rel: "stylesheet", href: "/roboto.css")
    link(rel: "stylesheet", href: Docs.site_path("/pagefind/pagefind-component-ui.css"))
    link(rel: "stylesheet", href: Docs.site_path("/docs.css"))
    script(src: Docs.site_path("/pagefind/pagefind-component-ui.js"), type: "module")
  end

  def render_sidebar
    home_href = @page.locale == "en" ? Docs.site_path("/en/user_manual/overview/index.html") : home_page_url
    a(class: "sidebar-logo", href: home_href) do
      img(src: Docs.site_path("/brand/logo-yellow.svg"), alt: "Loomio")
    end

    tag(
      :"pagefind-config",
      bundle_path: Docs.site_path("/pagefind/"),
      base_url: Docs.site_path("/")
    )

    div(class: "sidebar-search", role: "search", aria_label: t("search_label")) do
      button(type: "button", class: "sidebar-action-button", data_search_trigger: true) do
        svg(
          class: "sidebar-action-button__icon",
          viewBox: "0 0 24 24",
          width: "16",
          height: "16",
          aria_hidden: "true"
        ) do |s|
          s.path(fill: "currentColor", d: SEARCH_ICON)
        end
        span { plain t("search") }
      end
      a(class: "sidebar-action-button sidebar-ask-ai", data_ask_ai: true, hidden: true) do
        svg(
          class: "sidebar-action-button__icon",
          viewBox: "0 0 24 24",
          width: "16",
          height: "16",
          aria_hidden: "true"
        ) do |s|
          s.path(fill: "currentColor", d: ASK_AI_ICON)
        end
        span { plain t("ask_ai") }
      end
    end

    nav(aria_label: t("help_contents")) do
      @sections.each do |section|
        h2 { plain t("sections").fetch(section.title, section.title) } unless section.title == "Help"
        ul(class: "chapter-list") do
          section.nodes.each { |node| render_navigation_node(node) }
        end
      end
    end

    render_theme_switch
    render_language_select
  end

  def render_navigation_node(node)
    li do
      if node.children.empty?
        render_navigation_link(node.page)
      else
        details(open: node.contains?(@page.english)) do
          summary { render_navigation_link(node.page) }
          ul { node.children.each { |child| render_navigation_node(child) } }
        end
      end
    end
  end

  def render_navigation_link(page)
    page = @localize.call(page)
    a(
      href: page.url,
      class: page.equal?(@page) ? "current" : nil,
      aria_current: page.equal?(@page) ? "page" : nil,
      lang: page.locale == @page.locale ? nil : Docs::Localization.locale(page.locale).hreflang
    ) { plain page.navigation_title }
  end

  def render_page_toc
    headings = @page.headings.reject { |heading| heading.title.match?(/\A(?:Examples?|Params)\z/i) }
    return if headings.empty?

    aside(class: "page-toc", aria_label: t("on_this_page")) do
      h2 { plain t("on_this_page") }
      ul do
        headings.each do |heading|
          li(class: "toc-level-#{heading.level}") do
            a(href: "##{heading.id}") { plain heading.title }
          end
        end
      end
    end
  end

  FEEDBACK_EMAIL = "contact@loomio.org"

  # Translations are machine-made and unreviewed, so translated pages say so
  # and ask readers to report wording that is wrong or unclear.
  def render_translation_notice
    return if @page.locale == "en"

    before, after = t("machine_translation_notice").split("%{email}", 2)
    p(class: "translation-notice") do
      plain before
      a(href: "mailto:#{FEEDBACK_EMAIL}") { plain FEEDBACK_EMAIL }
      plain after.to_s
    end
  end

  def render_page_navigation
    return unless @previous_page || @next_page

    nav(class: "page-navigation", aria_label: t("page_navigation")) do
      if @previous_page
        a(href: @previous_page.url, rel: "prev") do
          small { plain t("previous") }
          span { plain @previous_page.navigation_title }
        end
      else
        span
      end

      if @next_page
        a(href: @next_page.url, rel: "next") do
          small { plain t("next") }
          span { plain @next_page.navigation_title }
        end
      end
    end
  end
  def home_page_url
    @localize.call(@sections.flat_map(&:nodes).first.page).url
  end

  # Resolve the initial theme synchronously before CSS paints to avoid a
  # light-mode flash. Accepts ?theme= from cross-origin Loomio instances,
  # falling back to shared localStorage and the browser's color-scheme.
  def render_theme_init_script
    script do
      raw safe(<<~JS.strip)
        (() => {
          const key = "loomio-theme";
          const valid = ["light", "dark", "system"];
          const params = new URLSearchParams(location.search);
          const param = params.get("theme");
          let pref = valid.includes(param) ? param : null;
          if (pref) {
            try { localStorage.setItem(key, pref); } catch (_) {}
            params.delete("theme");
            const query = params.toString();
            history.replaceState(null, "", location.pathname + (query ? "?" + query : "") + location.hash);
          } else {
            try {
              const saved = localStorage.getItem(key);
              if (valid.includes(saved)) pref = saved;
            } catch (_) {}
          }
          pref = pref || "system";
          const resolved = pref === "system"
            ? (window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light")
            : pref;
          document.documentElement.dataset.themePreference = pref;
          document.documentElement.dataset.theme = resolved;
        })();
      JS
    end
  end

  def render_theme_switch
    div(class: "theme-select") do
      span(id: "theme-select-label", class: "sidebar-control-label") { plain t("theme") }
      div(class: "theme-toggle", role: "group", aria_labelledby: "theme-select-label", data_theme_toggle: true) do
        [
          ["light", t("theme_light")],
          ["dark", t("theme_dark")],
          ["system", t("theme_system")]
        ].each do |value, label|
          button(type: "button", data_theme_option: value, aria_pressed: "false") { plain label }
        end
      end
    end
  end

  # Readers normally arrive from the app in their own language, so switching
  # is kept to a compact select below the navigation. docs.js navigates on
  # change.
  def render_language_select
    return if @alternates.empty?

    div(class: "language-select") do
      label(for: "language-select") { plain t("languages") }
      # autocomplete off stops the browser restoring a previous choice when
      # the reader returns with the back button.
      select(id: "language-select", autocomplete: "off", data_language_select: true) do
        @alternates.each do |code, page|
          locale = Docs::Localization.locale(code)
          option(value: page.url, lang: locale.hreflang, selected: page.equal?(@page)) { plain locale.name }
        end
      end
    end
  end
end
