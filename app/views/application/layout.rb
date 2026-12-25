# frozen_string_literal: true

class Views::Application::Layout < Views::Application::Component
  def initialize(metadata: nil, export: false, bot: false, canonical_url: nil, robots: nil, links: nil, exported_at: nil, script_body: nil)
    @metadata = metadata
    @export = export
    @bot = bot
    @canonical_url = canonical_url
    @robots = robots
    @links = links
    @exported_at = exported_at
    @script_body = script_body
  end

  def around_template(&)
    doctype
    html(lang: I18n.locale) do
      head { render_head }
      body do
        div(id: "app", data_v_app: true) do
          div(class: "v-theme--auto v-application v-layout v-layout--full-height v-locale--is-ltr") do
            div(class: "v-application__wrap") do
              render_navbar
              super(&)
              render_footer
            end
          end
        end
        if archive? || @export
          script { raw safe(PRINT_BUTTON_JS) }
        end
        if @script_body
          script { raw safe(@script_body) }
        end
      end
    end
  end

  private

  def archive?
    @links&.archive? == true
  end

  def meta_hash
    @metadata || {
      title: AppConfig.theme[:site_name],
      description: AppConfig.theme[:description],
      image_urls: []
    }
  end

  # Views override this to describe the page to crawlers and link previews.
  def page_meta
    { type: "website" }
  end

  def page_title
    [meta_hash[:title], AppConfig.theme[:site_name]].compact_blank.uniq.join(" | ")
  end

  def render_head
    title { plain page_title }
    meta charset: "utf-8"
    meta name: "viewport", content: "width=device-width, initial-scale=1.0, viewport-fit=cover"

    if archive?
      @links.stylesheet_hrefs.each do |href|
        link rel: "stylesheet", href: href
      end
      return
    end

    meta name: "theme-color", content: AppConfig.theme[:primary_color]
    meta name: "apple-mobile-web-app-capable", content: "yes"
    meta name: "apple-mobile-web-app-status-bar-style", content: "default"
    meta name: "apple-mobile-web-app-title", content: AppConfig.theme[:site_short_name]
    meta content: meta_hash[:title], property: "og:title"
    meta content: meta_hash[:description], name: "description", property: "og:description"
    meta name: "robots", content: @robots if @robots
    link rel: "canonical", href: @canonical_url if @canonical_url
    meta content: @canonical_url, property: "og:url" if @canonical_url
    Array(meta_hash[:image_urls]).each do |image_url|
      meta content: image_url, property: "og:image"
    end
    meta content: AppConfig.theme[:site_name], property: "og:site_name"
    meta content: page_meta[:type], property: "og:type"
    meta content: I18n.locale.to_s.tr("-", "_"), property: "og:locale"
    if page_meta[:published_time]
      meta content: page_meta[:published_time].iso8601, property: "article:published_time"
    end
    if page_meta[:modified_time]
      meta content: page_meta[:modified_time].iso8601, property: "article:modified_time"
    end
    link rel: "icon", type: "image/png", sizes: "16x16", href: AppConfig.theme[:favicon16_src]
    link rel: "icon", type: "image/png", sizes: "32x32", href: AppConfig.theme[:favicon32_src]
    link rel: "icon", href: AppConfig.theme[:icon_src]
    link rel: "apple-touch-icon", href: AppConfig.theme[:touch_icon_src]
    link rel: "manifest", href: "/manifest"
    stylesheet_link_tag "vtfy/themeauto", media: "all"
    stylesheet_link_tag "email", media: "all"
    raw vue_css_includes.html_safe
    style { raw safe(ARCHIVE_CSS) }
    unless @export || @bot
      raw vue_js_includes.html_safe
    end
  end

  def render_navbar
    header(class: "px-4 v-toolbar v-toolbar--density-default bg-background v-theme--dark v-locale--is-ltr v-app-bar lmo-no-print") do
      div(class: "v-toolbar__content d-flex justify-space-between align-center", style: "height: 56px;") do
        div(class: "v-toolbar__title") do
          if archive? && @links.index_href
            a(href: @links.index_href, class: "text-anchor", style: "text-decoration: none; font-weight: 600;") do
              plain AppConfig.theme[:site_name]
            end
          else
            plain AppConfig.theme[:site_name]
          end
        end
        div(class: "spacer")
        div(class: "v-toolbar__items d-flex align-center ga-2") do
          if archive? || @export
            button(type: "button", class: "lmo-print-btn v-btn v-btn--flat v-btn--text theme--auto v-size--default", data: { print_button: true }, hidden: true) do
              plain t("common.action.print", default: "Print")
            end
          end
          unless archive?
            a(class: "navbar__sign-in v-btn v-btn--flat v-btn--text theme--auto v-size--default", href: "/groups") do
              plain t(:"navbar.sign_in")
            end
          end
        end
      end
    end
  end

  def render_footer
    if archive?
      footer(class: "v-footer flex-grow-0 theme--auto text-body-2 py-4 justify-center text-center text-medium-emphasis", style: "width: 100%;") do
        div(class: "mx-auto text-center") do
          plain AppConfig.theme[:site_name]
          if @exported_at
            plain " · Exported #{@exported_at.utc.iso8601}"
          end
        end
      end
    else
      render Views::Application::Footer.new(class_names: "v-footer flex-grow-0 theme--auto text-body-2")
    end
  end

  PRINT_BUTTON_JS = <<~JS
    (() => {
      const btn = document.querySelector("[data-print-button]");
      if (!btn) return;
      btn.hidden = false;
      btn.addEventListener("click", () => window.print());
    })();
  JS

  # Additive Vuetify-aligned rules for static SSR, Print, and offline HTML archives.
  ARCHIVE_CSS = <<~CSS
    .lmo-archive-avatar {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border-radius: 50%;
      color: #000000;
      font-weight: 700;
      line-height: 1;
      flex-shrink: 0;
      user-select: none;
    }

    .lmo-print-btn {
      padding: 6px 14px;
      border: 1px solid rgba(var(--v-border-color), 0.24);
      border-radius: 6px;
      background: transparent;
      color: inherit;
      font: inherit;
      font-size: 13px;
      font-weight: 500;
      cursor: pointer;
    }

    .lmo-print-btn:hover {
      background: rgba(var(--v-theme-on-surface), 0.08);
    }

    .lmo-static-tabs {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 8px;
      margin: 16px 0 12px;
      border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
      padding-bottom: 8px;
    }

    .lmo-static-tab {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 14px;
      border: 1px solid transparent;
      border-radius: 20px;
      background: transparent;
      color: rgb(var(--v-theme-on-surface));
      font: inherit;
      font-size: 14px;
      font-weight: 500;
      text-decoration: none;
      cursor: pointer;
    }

    .lmo-static-tab:hover {
      background: rgba(var(--v-theme-on-surface), 0.06);
    }

    .lmo-static-tab.is-active {
      background: rgba(var(--v-theme-primary), 0.16);
      border-color: rgb(var(--v-theme-primary));
      color: rgb(var(--v-theme-primary));
    }

    .lmo-static-tab__count {
      font-size: 12px;
      opacity: 0.78;
      font-variant-numeric: tabular-nums;
    }

    .lmo-static-section[hidden] {
      display: none;
    }

    .lmo-static-section__bar {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      padding: 12px 16px 8px;
    }

    .lmo-static-search {
      width: 240px;
      max-width: 100%;
      padding: 6px 12px;
      border: 1px solid rgba(var(--v-border-color), 0.25);
      border-radius: 6px;
      background: rgb(var(--v-theme-surface));
      color: rgb(var(--v-theme-on-surface));
      font: inherit;
      font-size: 13px;
    }

    .lmo-static-list-item[hidden] {
      display: none;
    }

    .lmo-static-chip {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      padding: 2px 9px;
      border-radius: 14px;
      border: 1px solid rgba(var(--v-border-color), 0.2);
      background: rgba(var(--v-theme-on-surface), 0.05);
      color: rgb(var(--v-theme-on-surface));
      font-size: 12px;
      font-weight: 500;
      line-height: 1.4;
      white-space: nowrap;
    }

    .lmo-static-chip--primary {
      background: rgba(var(--v-theme-primary), 0.16);
      border-color: transparent;
      color: rgb(var(--v-theme-primary));
    }

    .lmo-static-chip--success {
      background: rgba(var(--v-theme-success), 0.16);
      border-color: transparent;
      color: rgb(var(--v-theme-success));
    }

    .lmo-static-chip--info {
      background: rgba(var(--v-theme-info), 0.16);
      border-color: transparent;
      color: rgb(var(--v-theme-info));
    }

    .lmo-static-chip--warning {
      background: rgba(var(--v-theme-warning), 0.18);
      border-color: transparent;
      color: rgb(var(--v-theme-warning));
    }

    .lmo-poll-bar-track {
      width: 128px;
      height: 12px;
      border-radius: 999px;
      background: rgba(var(--v-theme-on-surface), 0.1);
      overflow: hidden;
    }

    .lmo-poll-bar-fill {
      height: 100%;
      border-radius: 999px;
      min-width: 2px;
    }

    .lmo-members-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
      gap: 10px;
      padding: 8px 16px 16px;
    }

    .lmo-member-card {
      display: flex;
      align-items: flex-start;
      gap: 12px;
      padding: 12px;
      border: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
      border-radius: 8px;
      background: rgb(var(--v-theme-surface));
    }

    .lmo-member-card[hidden] {
      display: none;
    }

    .lmo-poll-votes__item {
      padding: 12px 16px;
      border-top: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
      break-inside: avoid;
    }

    .lmo-poll-votes__choices {
      display: flex;
      flex-wrap: wrap;
      gap: 6px;
      margin: 6px 0;
    }

    .lmo-poll-choice-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 3px 10px;
      border-radius: 6px;
      background: rgba(var(--v-theme-on-surface), 0.06);
      font-size: 13px;
      font-weight: 500;
    }

    .lmo-poll-choice-pill img {
      width: 18px;
      height: 18px;
      display: inline-block;
    }

    .topic-preview.v-list-item {
      display: flex;
      align-items: flex-start;
      gap: 12px;
      padding: 12px 16px;
      border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
    }

    .topic-preview.v-list-item:last-child {
      border-bottom: 0;
    }

    .topic-preview__link {
      color: rgb(var(--v-theme-on-surface));
      font-weight: 600;
      text-decoration: none;
    }

    .topic-preview__link:hover {
      color: rgb(var(--v-theme-anchor));
      text-decoration: underline;
    }

    .email-results-table {
      width: 100%;
      max-width: 100%;
    }

    .email-results-table th,
    .email-results-table td {
      padding: 6px 8px;
      border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
    }

    @media print {
      .lmo-no-print,
      .v-app-bar,
      .lmo-static-tabs,
      .lmo-static-search {
        display: none !important;
      }

      .lmo-static-section[hidden] {
        display: block !important;
      }

      .group-page.mt-12,
      .topic-page.mt-12 {
        margin-top: 0 !important;
      }

      .topic-card,
      .v-card {
        box-shadow: none !important;
      }

      .poll-created,
      .poll-common-outcome-panel,
      .lmo-poll-votes__item {
        break-inside: avoid;
      }
    }
  CSS
end
