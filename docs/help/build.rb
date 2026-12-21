#!/usr/bin/env ruby
# frozen_string_literal: true

require "cgi"
require "csv"
require "date"
require "fileutils"
require "nokogiri"
require "pathname"
require "redcarpet"
require "set"
require "uri"
require "yaml"

require_relative "template"
require_relative "screenshots"
require_relative "../../lib/version"

module Docs
  SOURCE_ROOT = Pathname(__dir__).expand_path.freeze
  ENGLISH_ROOT = SOURCE_ROOT.join("en").freeze
  OUTPUT_ROOT = Pathname(ENV.fetch("DOCS_OUTPUT", SOURCE_ROOT.join("../../public/docs"))).expand_path.freeze
  BASE_PATH = ENV.fetch("DOCS_BASE_PATH", "/docs").sub(%r{/+\z}, "").freeze
  SITE_ORIGIN = ENV.fetch("DOCS_SITE_ORIGIN", BASE_PATH.empty? ? "https://help.loomio.com" : "https://www.loomio.com").freeze
  REDIRECT_TARGET = ENV["DOCS_REDIRECT_TARGET"]&.sub(%r{/+\z}, "")&.freeze
  SITE_PREFIX = "#{BASE_PATH}/en".freeze
  CHANGELOG_INDEX = "user_manual/changelog/index.md"
  CHANGELOG_PATTERN = /\A\d{4}-\d{2}-\d{2}_.+\.md\z/
  CHANGELOG_YEAR_PATTERN = %r{\Auser_manual/changelog/(\d{4})\.md\z}
  # These paths come from @mdi/js, matching the mdi-svg icon set used by Vuetify.
  MARKDOWN_ALERTS = {
    "note" => {
      title: "Note",
      icon: "M11,9H13V7H11M12,20C7.59,20 4,16.41 4,12C4,7.59 7.59,4 12,4C16.41,4 20,7.59 20,12C20,16.41 16.41,20 12,20M12,2A10,10 0 0,0 2,12A10,10 0 0,0 12,22A10,10 0 0,0 22,12A10,10 0 0,0 12,2M11,17H13V11H11V17Z"
    },
    "tip" => {
      title: "Tip",
      icon: "M12,2A7,7 0 0,1 19,9C19,11.38 17.81,13.47 16,14.74V17A1,1 0 0,1 15,18H9A1,1 0 0,1 8,17V14.74C6.19,13.47 5,11.38 5,9A7,7 0 0,1 12,2M9,21V20H15V21A1,1 0 0,1 14,22H10A1,1 0 0,1 9,21M12,4A5,5 0 0,0 7,9C7,11.05 8.23,12.81 10,13.58V16H14V13.58C15.77,12.81 17,11.05 17,9A5,5 0 0,0 12,4Z"
    },
    "important" => {
      title: "Important",
      icon: "M11,15H13V17H11V15M11,7H13V13H11V7M12,2C6.47,2 2,6.5 2,12A10,10 0 0,0 12,22A10,10 0 0,0 22,12A10,10 0 0,0 12,2M12,20A8,8 0 0,1 4,12A8,8 0 0,1 12,4A8,8 0 0,1 20,12A8,8 0 0,1 12,20Z"
    },
    "warning" => {
      title: "Warning",
      icon: "M12,2L1,21H23M12,6L19.53,19H4.47M11,10V14H13V10M11,16V18H13V16"
    },
    "caution" => {
      title: "Caution",
      icon: "M8.27,3L3,8.27V15.73L8.27,21H15.73C17.5,19.24 21,15.73 21,15.73V8.27L15.73,3M9.1,5H14.9L19,9.1V14.9L14.9,19H9.1L5,14.9V9.1M11,15H13V17H11V15M11,7H13V13H11V7"
    }
  }.freeze
  MARKDOWN_ALERT_PATTERN = /\A\s*\[!(NOTE|TIP|IMPORTANT|WARNING|CAUTION)\]\s*/i

  Heading = Data.define(:level, :id, :title)

  class Page
    attr_accessor :description, :heading_ids, :headings, :html, :title
    attr_reader :english, :locale, :navigation_title, :source_path

    # A translated page keeps a reference to its English page, which supplies
    # the navigation position and heading anchors.
    def initialize(navigation_title:, source_path:, locale: "en", english: nil)
      @navigation_title = navigation_title
      @source_path = source_path
      @locale = locale
      @english = english || self
      @headings = []
    end

    def output_path
      published_path = source_path.sub(%r{/index\.md\z}, ".html").sub(/\.md\z/, ".html")
      Docs::OUTPUT_ROOT.join(locale, published_path)
    end

    def url
      path = source_path.sub(%r{/index\.md\z}, "").sub(/\.md\z/, "")
      "#{Docs::BASE_PATH}/#{locale}/#{path}"
    end

    def canonical_url
      "#{Docs::SITE_ORIGIN}#{url}"
    end

    def index?
      source_path.end_with?("/index.md")
    end

    def changelog?
      source_path == Docs::CHANGELOG_INDEX ||
        !changelog_year.nil? || (
          source_path.start_with?("user_manual/changelog/") &&
          File.basename(source_path).match?(Docs::CHANGELOG_PATTERN)
        )
    end

    def changelog_year
      source_path[Docs::CHANGELOG_YEAR_PATTERN, 1]
    end

    def search_indexed?
      !source_path.start_with?("policy/") && !changelog?
    end

    def legacy_index_path
      return unless index?

      Docs::OUTPUT_ROOT.join("en", source_path.sub(/\.md\z/, ".html"))
    end

  end

  class NavigationNode
    attr_reader :children, :page

    def initialize(page)
      @page = page
      @children = []
    end

    def contains?(candidate)
      page.equal?(candidate) || children.any? { |child| child.contains?(candidate) }
    end
  end

  Section = Data.define(:title, :nodes)

  def self.site_path(path)
    "#{BASE_PATH}#{path}"
  end

  class MarkdownRenderer < Redcarpet::Render::HTML
    # Translated pages pass the English heading IDs, so anchors and links to
    # sections are the same in every language.
    def initialize(heading_ids: nil)
      super(with_toc_data: false)
      @heading_counts = Hash.new(0)
      @heading_ids = heading_ids&.dup
      @produced_ids = []
    end

    attr_reader :produced_ids

    def unused_heading_ids
      @heading_ids || []
    end

    def header(text, level)
      if @heading_ids
        slug = @heading_ids.shift or raise "translation has more headings than the English page"
        @produced_ids << slug
        return %(<h#{level} id="#{CGI.escape_html(slug)}"><a class="heading-anchor" href="##{CGI.escape_html(slug)}">#{text}</a></h#{level}>)
      end

      title = Nokogiri::HTML5.fragment(text).text.strip
      slug = title.downcase
        .unicode_normalize(:nfkd)
        .gsub(/\p{Mn}/, "")
        .gsub(/[^\p{Alnum}_ -]/, "")
        .strip
        .gsub(/[ _]+/, "-")
      slug = "section" if slug.empty?

      count = @heading_counts[slug]
      @heading_counts[slug] += 1
      slug = "#{slug}-#{count}" if count.positive?
      @produced_ids << slug

      %(<h#{level} id="#{CGI.escape_html(slug)}"><a class="heading-anchor" href="##{CGI.escape_html(slug)}">#{text}</a></h#{level}>)
    end
  end

  class Builder
    def run
      sections, pages = parse_summary
      raise "SUMMARY.md does not contain any pages" if pages.empty?
      expand_changelog_pages(sections, pages)

      FileUtils.rm_rf(OUTPUT_ROOT)
      FileUtils.mkdir_p(OUTPUT_ROOT)

      pages_by_source = pages.to_h { |page| [page.source_path, page] }
      pages_by_url = page_url_lookup(pages)

      if REDIRECT_TARGET
        build_cloudflare_redirects(pages, pages_by_url)
        return
      end

      pages.each { |page| render_markdown(page, pages_by_source, pages_by_url) }
      translations = translate_pages(pages, pages_by_source, pages_by_url)
      all_pages = pages + translations.values.flat_map(&:values)

      ["en", *translations.keys].each do |locale|
        localize = ->(page) { locale == "en" ? page : translations.fetch(locale)[page.source_path] || page }
        pages.each_with_index do |page, index|
          localized = localize.call(page)
          next unless localized.locale == locale

          write_page(
            localized,
            sections,
            previous_page: index.positive? ? localize.call(pages[index - 1]) : nil,
            next_page: pages[index + 1] && localize.call(pages[index + 1]),
            localize: localize,
            alternates: alternates_for(page, translations)
          )
        end
      end

      copy_page_assets(all_pages)
      copy_static_assets
      write_site_assets
      write_redirects(pages_by_url)
      if legacy_redirects?
        write_page_aliases(pages)
      end
      write_landing_redirect(translations)
      write_sitemap(all_pages)
      build_search_index
      validate_site(all_pages)

      puts "built #{pages.length} pages in #{OUTPUT_ROOT.relative_path_from(SOURCE_ROOT.parent.parent)}"
      translatable = pages.count { |page| Localization.translated?(page.source_path) }
      translations.each { |locale, localized| puts "  #{locale}: #{localized.length} of #{translatable} translatable pages" }
    end

    private

    def legacy_redirects?
      BASE_PATH.empty?
    end

    # DOCS_LOCALES lists the languages to build, for previewing unpublished
    # translations. Without it, only published languages are built.
    def build_locale?(locale)
      requested = ENV["DOCS_LOCALES"].to_s.split(",").map(&:strip)
      requested.empty? ? locale.published : requested.include?(locale.code)
    end

    # Builds each selected language's translated pages. A published language
    # must translate every page in the translated sections, or the build fails.
    # An unpublished language builds only its complete pages so reviewers can
    # preview them; navigation links to the English page for the rest.
    def translate_pages(pages, pages_by_source, pages_by_url)
      Localization.locales.each_with_object({}) do |locale, result|
        next unless build_locale?(locale)

        localized = {}
        markdown_by_source = {}
        incomplete = []

        pages.select { |page| Localization.translated?(page.source_path) }.each do |page|
          markdown, missing = Localization.assemble(locale.code, page.source_path, ENGLISH_ROOT.join(page.source_path).read)
          if markdown.nil?
            incomplete << "#{page.source_path} (#{missing.join("; ")})"
            next
          end

          title = Localization.load(locale.code, page.source_path).metadata["title"]
          raise "#{locale.code}: #{page.source_path} has no navigation title" if title.to_s.empty?

          localized[page.source_path] = Page.new(navigation_title: title, source_path: page.source_path, locale: locale.code, english: page)
          markdown_by_source[page.source_path] = markdown
        end

        if locale.published && incomplete.any?
          raise "#{locale.code} is published but these pages are not fully translated:\n- #{incomplete.join("\n- ")}"
        end
        next if localized.empty?

        localized.each_value do |page|
          render_markdown(page, pages_by_source, pages_by_url, markdown: markdown_by_source.fetch(page.source_path), localized: localized)
        end
        result[locale.code] = localized
      end
    end

    def alternates_for(page, translations)
      alternates = [["en", page]] + translations.filter_map { |code, localized| [code, localized[page.source_path]] if localized[page.source_path] }
      alternates.length > 1 ? alternates : []
    end

    def build_cloudflare_redirects(pages, pages_by_url)
      raise "DOCS_BASE_PATH must be empty when generating Cloudflare redirects" unless BASE_PATH.empty?

      exact_redirects = {}
      pages.each do |page|
        clean_path = page.url
        target_url = redirect_target_url(clean_path)
        page_source_variants(clean_path, page.index?).each { |path| exact_redirects[path] = target_url }
      end

      YAML.safe_load_file(SOURCE_ROOT.join("redirects.yml")).each do |from, target|
        target_page = pages_by_url[target]
        raise "redirect target does not name a published page: #{target}" if target.start_with?("/en/") && target_page.nil?

        target_url = target_page ? redirect_target_url(target_page.url) : target
        legacy_source_variants("/en#{from}").each { |path| exact_redirects[path] = target_url }
      end

      exact_path = OUTPUT_ROOT.join("cloudflare-help-exact.csv")
      prefix_path = OUTPUT_ROOT.join("cloudflare-help-prefixes.csv")
      write_cloudflare_csv(exact_path, exact_redirects.sort.map { |path, target| cloudflare_row(path, target) })
      write_cloudflare_csv(prefix_path, [
        cloudflare_row(
          "/en/user_manual/groups/integrations",
          "#{REDIRECT_TARGET}/en/user_manual/integrations",
          subpath_matching: true,
          preserve_path_suffix: true
        ),
        cloudflare_row("/", "#{REDIRECT_TARGET}/", subpath_matching: true, preserve_path_suffix: true)
      ])

      validate_cloudflare_csv(exact_path, prefix_path)
      puts "built #{exact_redirects.length} exact redirects and 2 prefix redirects in #{OUTPUT_ROOT.relative_path_from(SOURCE_ROOT.parent.parent)}"
    end

    def redirect_target_url(path)
      "#{REDIRECT_TARGET}#{clean_internal_url(path)}"
    end

    def page_source_variants(clean_path, index_page)
      return [clean_path, "#{clean_path}.html"] unless index_page

      [clean_path, "#{clean_path}/", "#{clean_path}.html", "#{clean_path}/index.html"]
    end

    def legacy_source_variants(path)
      if path.end_with?("/index.html")
        clean_path = path.delete_suffix("/index.html")
        [path, clean_path, "#{clean_path}/"]
      elsif path.end_with?(".html")
        [path, path.delete_suffix(".html")]
      else
        [path]
      end
    end

    def cloudflare_row(source_path, target_url, subpath_matching: false, preserve_path_suffix: false)
      [
        "help.loomio.com#{source_path}",
        target_url,
        301,
        true,
        false,
        subpath_matching,
        preserve_path_suffix
      ]
    end

    def write_cloudflare_csv(path, rows)
      CSV.open(path, "w") { |csv| rows.each { |row| csv << row } }
    end

    def validate_cloudflare_csv(exact_path, prefix_path)
      exact_rows = CSV.read(exact_path)
      prefix_rows = CSV.read(prefix_path)
      failures = []

      failures << "exact redirect sources are not unique" unless exact_rows.map(&:first).uniq.length == exact_rows.length
      failures << "exact redirect list is empty" if exact_rows.empty?
      failures << "prefix redirect list must contain two entries" unless prefix_rows.length == 2

      (exact_rows + prefix_rows).each do |row|
        failures << "invalid Cloudflare redirect row: #{row.inspect}" unless row.length == 7
        failures << "redirect does not target the canonical docs host: #{row.inspect}" unless row[1]&.start_with?(REDIRECT_TARGET)
        failures << "redirect is not permanent: #{row.inspect}" unless row[2] == "301"
      end

      raise "Cloudflare redirect validation failed:\n- #{failures.join("\n- ")}" if failures.any?

      puts "validated #{exact_rows.length + prefix_rows.length} Cloudflare redirects"
    end

    def parse_summary
      sections = []
      pages = []
      current_section = nil
      node_stack = []

      SOURCE_ROOT.join("SUMMARY.md").each_line.with_index(1) do |line, line_number|
        if (heading = line.match(/^#\s+(.+?)\s*$/))
          current_section = Section.new(title: heading[1], nodes: [])
          sections << current_section
          node_stack.clear
          next
        end

        link = line.match(/^(\s*)-\s+\[([^\]]+)\]\(([^)]+\.md)\)\s*$/)
        next unless link
        raise "SUMMARY.md:#{line_number}: page appears before a section heading" unless current_section

        indentation = link[1].length
        raise "SUMMARY.md:#{line_number}: indentation must use pairs of spaces" unless (indentation % 2).zero?

        depth = indentation / 2
        page = Page.new(navigation_title: link[2], source_path: link[3])
        source_file = ENGLISH_ROOT.join(page.source_path)
        raise "SUMMARY.md:#{line_number}: missing #{page.source_path}" unless source_file.file?
        raise "SUMMARY.md:#{line_number}: duplicate #{page.source_path}" if pages.any? { |item| item.source_path == page.source_path }

        node = NavigationNode.new(page)
        if depth.zero?
          current_section.nodes << node
        else
          parent = node_stack[depth - 1]
          raise "SUMMARY.md:#{line_number}: missing parent for #{page.source_path}" unless parent
          parent.children << node
        end

        node_stack[depth] = node
        node_stack.slice!((depth + 1)..)
        pages << page
      end

      [sections, pages]
    end

    def render_markdown(page, pages_by_source, pages_by_url, markdown: nil, localized: nil)
      markdown ||= if page.source_path == CHANGELOG_INDEX
        changelog_markdown
      elsif page.changelog_year
        changelog_markdown(year: page.changelog_year)
      else
        ENGLISH_ROOT.join(page.source_path).read
      end

      description_override = markdown[/<!--\s*seo-description:\s*(.*?)\s*-->/m, 1]
      translated = !page.english.equal?(page)
      renderer = MarkdownRenderer.new(heading_ids: translated ? page.english.heading_ids : nil)
      rendered = Redcarpet::Markdown.new(renderer, MARKDOWN_OPTIONS).render(markdown)
      if renderer.unused_heading_ids.any?
        raise "#{page.locale}: #{page.source_path} has fewer headings than the English page"
      end
      page.heading_ids = renderer.produced_ids
      fragment = Nokogiri::HTML5.fragment(rendered)

      fragment.xpath(".//comment()").remove
      render_alerts(fragment, page.locale)
      rewrite_links(fragment, page, pages_by_source, pages_by_url, localized)
      mark_high_density_screenshots(fragment)
      mark_localized_screenshots(fragment, page)
      wrap_tables(fragment)

      page.title = fragment.at_css("h1")&.text&.strip || page.navigation_title
      page.description = description_for(fragment, description_override, page.title)
      toc_selector = page.changelog? ? "h2" : "h2, h3"
      page.headings = fragment.css(toc_selector).map do |heading|
        Heading.new(level: heading.name.delete_prefix("h").to_i, id: heading["id"], title: heading.text.strip)
      end
      page.html = fragment.to_html
    end

    def render_alerts(fragment, locale)
      fragment.css("blockquote").each do |blockquote|
        children = blockquote.element_children.to_a
        next if children.empty? || !children.first.inner_html.match?(MARKDOWN_ALERT_PATTERN)

        alerts = []
        current_alert = nil

        children.each do |child|
          marker = child.inner_html.match(MARKDOWN_ALERT_PATTERN)
          if marker
            type = marker[1].downcase
            current_alert = {type: type, nodes: []}
            alerts << current_alert
            child.inner_html = child.inner_html.sub(MARKDOWN_ALERT_PATTERN, "")
          end

          current_alert[:nodes] << child if current_alert && (!child.text.strip.empty? || child.element_children.any?)
        end

        alerts.each do |alert|
          config = MARKDOWN_ALERTS.fetch(alert[:type])
          alert_node = Nokogiri::XML::Node.new("blockquote", fragment.document)
          alert_node["class"] = "markdown-alert markdown-alert-#{alert[:type]}"
          title = Nokogiri::HTML5.fragment(<<~HTML).children.first
            <p class="markdown-alert-title">
              <svg class="markdown-alert-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="#{config[:icon]}"></path></svg>
              <span>#{CGI.escape_html(site_strings(locale).dig("alerts", alert[:type]) || config[:title])}</span>
            </p>
          HTML
          alert_node.add_child(title)
          alert[:nodes].each { |node| alert_node.add_child(node.unlink) }
          blockquote.add_previous_sibling(alert_node)
        end

        blockquote.remove
      end
    end

    def expand_changelog_pages(sections, pages)
      changelog_index = pages.index { |page| page.source_path == CHANGELOG_INDEX }
      return unless changelog_index

      changelog_node = find_navigation_node(sections, pages[changelog_index])
      archive_years = changelog_entries_by_year.keys[1..] || []
      return if archive_years.empty?

      archive_pages = archive_years.map do |year|
        Page.new(navigation_title: year, source_path: "user_manual/changelog/#{year}.md")
      end

      archive_pages.each { |archive_page| changelog_node.children << NavigationNode.new(archive_page) } if changelog_node
      pages.insert(changelog_index + 1, *archive_pages)
    end

    def find_navigation_node(sections, target_page)
      queue = sections.flat_map(&:nodes)
      until queue.empty?
        node = queue.shift
        return node if node.page.equal?(target_page)

        queue.concat(node.children)
      end
      nil
    end

    def changelog_entries_by_year
      @changelog_entries_by_year ||= begin
        directory = ENGLISH_ROOT.join(File.dirname(CHANGELOG_INDEX))
        entries = directory.children
          .select { |path| path.file? && path.basename.to_s.match?(CHANGELOG_PATTERN) }
          .sort_by { |path| path.basename.to_s }
          .reverse

        raise "No changelog entries found in #{directory}" if entries.empty?

        entries.group_by { |path| path.basename.to_s[0, 4] }
      end
    end

    def changelog_markdown(year: nil)
      entries_by_year = changelog_entries_by_year
      years = entries_by_year.keys
      latest_year = years.first
      target_year = year || latest_year
      entries = entries_by_year.fetch(target_year)

      header = if year.nil?
        ENGLISH_ROOT.join(CHANGELOG_INDEX).read.rstrip.gsub("{{LOOMIO_VERSION}}", Version.current)
      else
        <<~MARKDOWN.rstrip
          # What's new in Loomio (#{target_year})

          <!-- seo-description: User-visible changes and release updates to Loomio in #{target_year}, from newest to oldest. -->

          This page lists user-visible changes to Loomio in #{target_year}, from newest to oldest.
        MARKDOWN
      end

      months = entries.group_by { |path| path.basename.to_s[0, 7] }.map do |year_month, month_entries|
        month_heading = Date.iso8601("#{year_month}-01").strftime("%B %Y")
        rendered_entries = month_entries.map do |path|
          date_iso = path.basename.to_s[0, 10]
          date = Date.iso8601(date_iso).strftime("%-d %B %Y")
          markdown = path.read.strip.gsub(/^(#+)(?=\s)/) { |hashes| "#" * [hashes.length + 2, 6].min }
          %(<p class="changelog-date"><time datetime="#{date_iso}">#{date}</time></p>\n\n#{markdown})
        end
        "## #{month_heading}\n\n#{rendered_entries.join("\n\n")}"
      end

      parts = [header]
      parts << changelog_year_nav(years, current_year: target_year, latest_year: latest_year) if years.length > 1
      parts << months.join("\n\n")
      "#{parts.join("\n\n")}\n"
    end

    def changelog_year_nav(years, current_year:, latest_year:)
      items = years.map do |year|
        if year == current_year
          %(  <span class="changelog-year current" aria-current="page">#{year}</span>)
        else
          href = year == latest_year ? "/en/user_manual/changelog" : "/en/user_manual/changelog/#{year}"
          %(  <a class="changelog-year" href="#{href}">#{year}</a>)
        end
      end

      %(<nav class="changelog-years" aria-label="Changelog by year">\n#{items.join("\n")}\n</nav>)
    end

    def rewrite_links(fragment, page, pages_by_source, pages_by_url, localized)
      fragment.css("a[href], img[src], iframe[src], video[src], source[src]").each do |element|
        attribute = element.name == "a" ? "href" : "src"
        value = element[attribute]
        next if value.nil? || value.empty?

        value = value.sub(%r{\Ahttps?://help\.loomio\.com(?=/|\z)}, "#{SITE_ORIGIN}#{BASE_PATH}")
        value = Docs.site_path(value) if value.start_with?("/en/", "/en#") || value == "/en"

        if element.name == "a"
          if (target = page_link(value, page, pages_by_source, pages_by_url, localized))
            element[attribute] = target
            next
          end
        end

        # Use a localized asset when supplied; otherwise share the English
        # image or download without copying it into every language directory.
        if (page.index? || page.locale != "en") && relative_url?(value)
          value = absolute_source_url(value, page)
        elsif page.locale != "en" && value.start_with?("#{SITE_PREFIX}/")
          path, suffix = split_url(value.delete_prefix("#{SITE_PREFIX}/"))
          value = asset_url(path, suffix, page)
        end
        value = clean_internal_url(value) if internal_url?(value)
        element[attribute] = value
      end
    end

    # Documentation screenshots are captured at 2× device scale. A density
    # descriptor preserves that sharp source while giving it half-size intrinsic
    # CSS dimensions; max-width still shrinks it for narrow viewports.
    def mark_high_density_screenshots(fragment)
      fragment.css("img[src]").each do |image|
        source = image["src"]
        path, = split_url(source)
        next unless internal_url?(source) && path.downcase.end_with?(".png")

        image["class"] = [image["class"], "screenshot-2x"].compact.join(" ")
        image["srcset"] = "#{source} 2x"
      end
    end

    # Keep English src/srcset usable without JavaScript and verifiable during
    # Docker builds. At runtime try the persistent local cache, then loomio.com.
    # Dark mode falls back within the active language before falling back to
    # English. Only images with an approved capture recipe participate.
    def mark_localized_screenshots(fragment, page)
      fragment.css("img[src]").each do |image|
        source, = split_url(image["src"])
        logical_path = screenshot_logical_path(source, page)
        next unless logical_path && Screenshots.images.key?(logical_path)

        english = page.locale == "en" ? image["src"] : "#{BASE_PATH}/en/#{logical_path}"
        local_en_dark = "#{Screenshots::URL_ROOT}/en/dark/#{logical_path}"
        hosted_en_dark = "#{Screenshots::HOSTED_ROOT}/en/dark/#{logical_path}"

        if page.locale == "en"
          light_candidates = [english]
          dark_candidates = [local_en_dark, hosted_en_dark, english]
        else
          supplied = source.start_with?("#{BASE_PATH}/#{page.locale}/") ? image["src"] : nil
          local_light = "#{Screenshots::URL_ROOT}/#{page.locale}/#{logical_path}"
          hosted_light = "#{Screenshots::HOSTED_ROOT}/#{page.locale}/#{logical_path}"
          local_dark = "#{Screenshots::URL_ROOT}/#{page.locale}/dark/#{logical_path}"
          hosted_dark = "#{Screenshots::HOSTED_ROOT}/#{page.locale}/dark/#{logical_path}"

          light_candidates = [supplied, local_light, hosted_light, english].compact.uniq
          dark_candidates = [
            local_dark,
            hosted_dark,
            supplied,
            local_light,
            hosted_light,
            local_en_dark,
            hosted_en_dark,
            english
          ].compact.uniq
        end

        image["data-screenshot-sources"] = JSON.generate(light_candidates)
        image["data-screenshot-dark-sources"] = JSON.generate(dark_candidates)
        image["referrerpolicy"] = "no-referrer"
      end
    end

    def screenshot_logical_path(source, page)
      prefixes = ["#{BASE_PATH}/en/", "#{BASE_PATH}/#{page.locale}/"].uniq
      if (prefix = prefixes.find { |candidate| source.start_with?(candidate) })
        return source.delete_prefix(prefix)
      end
      return unless relative_url?(source)

      Pathname(page.source_path).dirname.join(source).cleanpath.to_s
    end

    def page_url_lookup(pages)
      pages.each_with_object({}) do |page, lookup|
        source_markdown = "/en/#{page.source_path}"
        source_html = "/en/#{page.source_path.sub(/\.md\z/, ".html")}"
        clean_path = "/en/#{page.source_path.sub(%r{/index\.md\z}, "").sub(/\.md\z/, "")}"
        lookup[source_markdown] = page
        lookup[source_html] = page
        lookup[clean_path] = page
        lookup["#{clean_path}/"] = page if page.source_path.end_with?("/index.md")
      end
    end

    def page_link(value, page, pages_by_source, pages_by_url, localized)
      path, suffix = split_url(value)

      if relative_url?(value) && path.end_with?(".md")
        source_path = Pathname(page.source_path).dirname.join(path).cleanpath.to_s
        target = pages_by_source[source_path]
        raise "#{page.source_path}: link points to unpublished Markdown page #{path}" unless target
        target = localized&.[](target.source_path) || target
        return "#{target.url}#{suffix}"
      end

      site_path = if path.start_with?("#{SITE_ORIGIN}#{BASE_PATH}/")
        path.delete_prefix("#{SITE_ORIGIN}#{BASE_PATH}")
      elsif !BASE_PATH.empty? && path.start_with?("#{BASE_PATH}/en/")
        path.delete_prefix(BASE_PATH)
      elsif path.start_with?("/en/")
        path
      end
      target = pages_by_url[site_path]
      target = localized&.[](target.source_path) || target if target
      "#{target.url}#{suffix}" if target
    end

    def absolute_source_url(value, page)
      path, suffix = split_url(value)
      source_path = Pathname(page.source_path).dirname.join(path).cleanpath
      asset_url(source_path.to_s, suffix, page)
    end

    def asset_url(source_path, suffix, page)
      locale = if page.locale != "en" && Localization.path(page.locale, source_path).file?
        page.locale
      else
        "en"
      end
      "#{BASE_PATH}/#{locale}/#{source_path}#{suffix}"
    end

    def relative_url?(value)
      !value.start_with?("/", "#", "?") && !value.match?(%r{\A(?:[a-z][a-z0-9+.-]*:|//)}i)
    end

    def internal_url?(value)
      !value.match?(%r{\A(?:[a-z][a-z0-9+.-]*:|//)}i) || value.start_with?("#{SITE_ORIGIN}#{BASE_PATH}/")
    end

    def clean_internal_url(value)
      path, suffix = split_url(value)
      path = path.sub(%r{/index\.html\z}, "").sub(/\.html\z/, "")
      "#{path}#{suffix}"
    end

    def split_url(value)
      match = value.match(/\A([^?#]*)(.*)\z/m)
      [match[1], match[2]]
    end

    def wrap_tables(fragment)
      fragment.css("table").each do |table|
        wrapper = Nokogiri::XML::Node.new("div", fragment.document)
        wrapper["class"] = "table-wrapper"
        table.replace(wrapper)
        wrapper.add_child(table)
      end
    end

    def description_for(fragment, override, title)
      description = plain_text(override.to_s)
      if description.empty?
        description = fragment.css("p").map { |paragraph| plain_text(paragraph.text) }.find { |text| text.length >= 40 }.to_s
      end
      description = "#{title}. Help and guidance for using Loomio." if description.empty?
      truncate(description, 160)
    end

    def plain_text(value)
      Nokogiri::HTML5.fragment(value).text.gsub(/\s+/, " ").strip
    end

    def truncate(value, length)
      return value if value.length <= length

      shortened = value[0, length - 1]
      last_space = shortened.rindex(" ")
      shortened = shortened[0, last_space] if last_space && last_space > 110
      "#{shortened}…"
    end

    def write_page(page, sections, previous_page:, next_page:, localize:, alternates:)
      FileUtils.mkdir_p(page.output_path.dirname)
      html = DocsTemplate.new(
        page: page,
        sections: sections,
        previous_page: previous_page,
        next_page: next_page,
        localize: localize,
        alternates: alternates,
        strings: site_strings(page.locale)
      ).call
      page.output_path.write("#{html}\n")
    end

    # Copy shared English assets once and any locale-specific overrides to
    # their matching public paths. Markdown and translation state stay private.
    def copy_page_assets(pages)
      pages.group_by(&:locale).each do |locale, localized|
        source_root = SOURCE_ROOT.join(locale)
        localized.map { |page| page.source_path.split("/").first }.uniq.each do |root|
          source = source_root.join(root)
          next unless source.directory?

          source.find do |path|
            next if path.directory? || path.extname == ".md"

            destination = OUTPUT_ROOT.join(locale, path.relative_path_from(source_root))
            FileUtils.mkdir_p(destination.dirname)
            FileUtils.cp(path, destination)
          end
        end
      end
    end

    def copy_static_assets
      SOURCE_ROOT.join("static").children.each do |source|
        next if [".nojekyll", "CNAME", "index.html", "robots.txt"].include?(source.basename.to_s)

        destination = OUTPUT_ROOT.join(source.basename)
        if source.directory?
          FileUtils.mkdir_p(destination)
          source.children.each do |child|
            next if source.basename.to_s == "en" && child.basename.to_s == "legal" && !legacy_redirects?

            FileUtils.cp_r(child, destination.join(child.basename))
          end
        else
          FileUtils.cp(source, destination)
        end
      end

      OUTPUT_ROOT.glob("**/*.html").each do |path|
        html = path.read
          .gsub("https://help.loomio.com", "#{SITE_ORIGIN}#{BASE_PATH}")
          .gsub('href="/normalize.css"', %(href="#{Docs.site_path("/normalize.css")}"))
          .gsub('href="/styles.css"', %(href="#{Docs.site_path("/styles.css")}"))
          .gsub('src="/brand/', %(src="#{Docs.site_path("/brand/")}))
          .gsub('href="/en/', %(href="#{Docs.site_path("/en/")}))
          .gsub("url=/en/", "url=#{Docs.site_path("/en/")}")
          .gsub("/index.html", "")
        path.write(html)
      end
    end

    def write_site_assets
      FileUtils.cp(SOURCE_ROOT.join("docs.css"), OUTPUT_ROOT.join("docs.css"))
      FileUtils.cp(SOURCE_ROOT.join("docs.js"), OUTPUT_ROOT.join("docs.js"))
      OUTPUT_ROOT.join("robots.txt").write("Sitemap: #{SITE_ORIGIN}#{Docs.site_path("/sitemap.xml")}\n")
    end

    def build_search_index
      binary = ENV.fetch("PAGEFIND_BINARY", SOURCE_ROOT.join("../../vue/node_modules/.bin/pagefind").to_s)
      license = ENV.fetch("PAGEFIND_LICENSE", SOURCE_ROOT.join("../../vue/node_modules/pagefind/LICENSE/LICENSE").to_s)
      raise "Pagefind binary not found at #{binary}; run npm install in vue/" unless File.executable?(binary)
      raise "Pagefind license not found at #{license}; run npm install in vue/" unless File.file?(license)

      success = system(binary, "--site", OUTPUT_ROOT.to_s, "--output-subdir", "pagefind")
      raise "Pagefind indexing failed" unless success

      FileUtils.cp(license, OUTPUT_ROOT.join("pagefind/LICENSE"))
    end

    def write_redirects(pages_by_url)
      redirects = YAML.safe_load_file(SOURCE_ROOT.join("redirects.yml"))
      redirects.each do |from, target|
        target_url = pages_by_url[target]&.url || (target.start_with?("/en/") ? Docs.site_path(target) : target)
        redirect_output_paths(from).each { |source_path| write_redirect(source_path, target_url) }
      end
    end

    # The web server resolves extensionless URLs to sibling .html files, while
    # trailing-slash and explicit index URLs need a directory index. Emit both
    # layouts for legacy index pages so every historical URL form redirects.
    def redirect_output_paths(from)
      source_path = OUTPUT_ROOT.join("en", from.delete_prefix("/"))
      return [source_path, Pathname("#{source_path.dirname}.html")] if from.end_with?("/index.html")
      return [source_path] if from.end_with?(".html")

      [Pathname("#{source_path}.html"), source_path.join("index.html")]
    end

    def write_page_aliases(pages)
      pages.select(&:index?).each do |page|
        write_redirect(page.legacy_index_path, page.url)
      end
    end

    # /docs/ and /docs/<locale>/ land on that language's overview, so links
    # can point at a language root. Falls back to English if it isn't translated.
    def write_landing_redirect(translations)
      target = Docs.site_path("/en/user_manual/overview")
      write_redirect(OUTPUT_ROOT.join("index.html"), target)
      write_redirect(OUTPUT_ROOT.join("en/index.html"), target)
      translations.each do |code, localized|
        overview = localized.key?("user_manual/overview/index.md") ? "/#{code}/user_manual/overview" : "/en/user_manual/overview"
        write_redirect(OUTPUT_ROOT.join("#{code}/index.html"), Docs.site_path(overview))
      end
    end

    def write_redirect(path, target)
      canonical_url = target.start_with?("/") ? "#{SITE_ORIGIN}#{target}" : target
      html = <<~HTML
        <!doctype html>
        <html lang="en">
          <head>
            <meta charset="utf-8">
            <meta http-equiv="refresh" content="0; url=#{CGI.escape_html(target)}">
            <link rel="canonical" href="#{CGI.escape_html(canonical_url)}">
            <title>Redirecting - Loomio Help</title>
          </head>
          <body><p><a href="#{CGI.escape_html(target)}">Continue to Loomio Help</a></p></body>
        </html>
      HTML
      FileUtils.mkdir_p(path.dirname)
      path.write(html)
    end

    def write_sitemap(pages)
      urls = pages.map(&:canonical_url).sort
      xml = [
        %(<?xml version="1.0" encoding="UTF-8"?>),
        %(<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">),
        *urls.map { |url| "  <url><loc>#{CGI.escape_html(url)}</loc></url>" },
        %(</urlset>),
        ""
      ].join("\n")
      OUTPUT_ROOT.join("sitemap.xml").write(xml)
    end

    def validate_site(pages)
      failures = []
      checked_links = 0

      OUTPUT_ROOT.glob("**/*.html").each do |source|
        document = Nokogiri::HTML5(source.read)
        document.css("a[href], img[src], iframe[src], video[src], source[src], link[href], script[src]").each do |element|
          attribute = element.key?("href") ? "href" : "src"
          value = element[attribute]
          target = internal_target(source, value)
          next unless target

          checked_links += 1
          resolved = resolve_file(target)
          failures << %(#{source.relative_path_from(OUTPUT_ROOT)}: #{attribute}="#{value}" does not resolve) unless resolved
        end

        document.css("meta[http-equiv]").select { |element| element["http-equiv"].casecmp?("refresh") }.each do |element|
          value = element["content"].to_s[/\burl=(.+)\z/i, 1]&.strip
          target = internal_target(source, value)
          next unless target

          checked_links += 1
          failures << %(#{source.relative_path_from(OUTPUT_ROOT)}: refresh target "#{value}" does not resolve) unless resolve_file(target)
        end
      end

      sitemap_urls = OUTPUT_ROOT.join("sitemap.xml").read.scan(%r{<loc>([^<]+)</loc>}).flatten.to_set
      expected_urls = pages.map(&:canonical_url).to_set
      failures << "sitemap contains duplicate URLs" unless sitemap_urls.length == pages.length
      failures << "sitemap does not match the rendered page set" unless sitemap_urls == expected_urls

      pages.each do |page|
        document = Nokogiri::HTML5(page.output_path.read)
        failures << "#{page.locale}/#{page.source_path}: missing title" unless document.at_css("title")&.text == "#{page.title} - #{site_strings(page.locale).fetch("site_title")}"
        failures << "#{page.source_path}: missing description" if document.at_css('meta[name="description"]')&.[]("content").to_s.empty?
        failures << "#{page.source_path}: incorrect canonical URL" unless document.at_css('link[rel="canonical"]')&.[]("href") == page.canonical_url
      end

      raise "Documentation validation failed:\n- #{failures.join("\n- ")}" if failures.any?

      puts "validated #{checked_links} internal links and assets"
    end

    def site_strings(locale)
      @site_strings ||= {}
      @site_strings[locale] ||= locale == "en" ? DocsTemplate::STRINGS : DocsTemplate::STRINGS.merge(Localization.site_strings(locale))
    end

    def internal_target(source, value)
      return nil if value.nil? || value.empty? || value.start_with?("#", "mailto:", "tel:", "data:", "javascript:", "//")

      path = value.split(/[?#]/, 2).first
      origin_prefix = "#{SITE_ORIGIN}#{BASE_PATH}"
      path = path.delete_prefix(SITE_ORIGIN) if path.start_with?(origin_prefix)
      return nil if path.match?(%r{\Ahttps?://})

      if path.start_with?("/")
        return nil unless BASE_PATH.empty? || path == BASE_PATH || path.start_with?("#{BASE_PATH}/")

        relative = BASE_PATH.empty? ? path.delete_prefix("/") : path.delete_prefix(BASE_PATH).delete_prefix("/")
        OUTPUT_ROOT.join(CGI.unescape(relative))
      else
        source.dirname.join(CGI.unescape(path)).cleanpath
      end
    end

    def resolve_file(path)
      return path if path.file?
      html_path = Pathname("#{path}.html")
      return html_path if html_path.file?

      path.join("index.html") if path.join("index.html").file?
    end
  end
end

Docs::Builder.new.run if $PROGRAM_NAME == __FILE__
