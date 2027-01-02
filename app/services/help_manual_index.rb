# frozen_string_literal: true

require "cgi"
require "nokogiri"
require "pathname"
require "redcarpet"
require "yaml"

# Loads and indexes the published English Loomio user manual from docs/help/
# alongside built loomio-website policy and pricing pages copied into public/
# by deploy.rb. Keeps the corpus grounded in real pages, validates citation
# paths and heading anchors, and resolves legacy redirect paths.
class HelpManualIndex
  DOCS_ROOT = Rails.root.join("docs/help").freeze
  PUBLIC_ROOT = Rails.root.join("public").freeze
  CHANGELOG_PREFIX = "user_manual/changelog"

  # Built loomio-website pages copied into public/ by deploy.rb. Missing files
  # (such as in development, tests, or self-hosted installs without the
  # marketing site) are skipped automatically.
  SITE_PAGES = [
    # Policies & legal
    { path: "policy" },
    { path: "policy/privacy" },
    { path: "policy/terms" },
    { path: "policy/dpa" },
    { path: "policy/security" },
    { path: "policy/subprocessors" },
    { path: "policy/subscriptions" },

    # Pricing, plans, examples, and Private Loomio
    { path: "how-it-works", title: "How Loomio works" },
    { path: "pricing", title: "Pricing" },
    { path: "private-host", title: "Loomio Private Host" },

    # Guides
    { path: "guides", title: "Loomio Guides" },
    { path: "guides/making-decisions" },
    { path: "guides/making-decisions/simple-decision-process" },
    { path: "guides/making-decisions/consent-process" },
    { path: "guides/making-decisions/advice-process" },
    { path: "guides/making-decisions/consensus-process" },
    { path: "guides/making-decisions/nine-ways-to-use-a-proposal" },
    { path: "guides/better-meetings" },
    { path: "guides/agms-and-resolutions" },
    { path: "guides/facilitators-guide" },
    { path: "guides/facilitators-guide/preparation" },
    { path: "guides/facilitators-guide/commencing" },
    { path: "guides/facilitators-guide/underway" },
    { path: "guides/facilitators-guide/concluding" },
    { path: "guides/facilitators-guide/ongoing-practice" }
  ].freeze

  SITE_NOISE_SELECTOR = "script, style, svg, noscript, nav, footer, [aria-hidden='true']"
  SITE_ANCHOR_MAX = 25
  SCREENSHOT_EXTENSIONS = /\.(?:png|jpe?g|webp)\z/i
  HOSTED_SCREENSHOTS_ROOT = "https://user-manual-screenshots.loomio.com"
  LOCAL_SCREENSHOTS_ROOT = "/docs-screenshots"

  Heading = Data.define(:id, :title)
  Screenshot = Data.define(:key, :alt, :page_path, :kind, :logical_path, :url)
  Page = Data.define(:path, :source_path, :title, :headings, :content, :kind, :screenshots) do
    def manual?
      kind == :manual
    end

    def site?
      kind == :site
    end
  end

  def self.instance
    @instance ||= new
  end

  def self.reset!
    @instance = nil
  end

  def initialize(docs_root: DOCS_ROOT, public_root: PUBLIC_ROOT)
    @docs_root = Pathname(docs_root)
    @english_root = @docs_root.join("en")
    @public_root = Pathname(public_root)
    @site_specs_by_path = SITE_PAGES.index_by { |spec| normalize_path(spec.fetch(:path)) }
    @pages = load_pages + load_site_pages
    @pages_by_path = @pages.index_by(&:path)
    @screenshots_by_key = @pages.flat_map(&:screenshots).index_by(&:key)
    @redirects = load_redirects
    @published_locales = load_published_locales
    @localized_metadata = {}
    @corpus_prompt = build_corpus_prompt
  end

  attr_reader :pages, :corpus_prompt

  def find_screenshot(raw_key)
    normalized = raw_key.to_s.strip.sub(%r{\A/+}, "").split("#", 2).first.to_s
    return nil if normalized.blank?

    @screenshots_by_key[normalized]
  end

  def screenshot_sources(screenshot, locale: "en")
    return nil unless screenshot

    page = @pages_by_path[screenshot.page_path]
    page_url = page ? url_for(page, locale: locale) : nil

    if screenshot.kind == :site
      {
        key: screenshot.key,
        alt: screenshot.alt,
        url: screenshot.url,
        light_urls: [ screenshot.url ],
        dark_urls: [ screenshot.url ],
        page_path: screenshot.page_path,
        page_url: page_url
      }
    else
      resolved = resolve_locale(locale)
      logical = screenshot.logical_path
      english_url = "/docs/en/#{logical}"
      local_en_dark = "#{LOCAL_SCREENSHOTS_ROOT}/en/dark/#{logical}"
      hosted_en_dark = "#{HOSTED_SCREENSHOTS_ROOT}/en/dark/#{logical}"

      if resolved == "en"
        light_urls = [ english_url ]
        dark_urls = [ local_en_dark, hosted_en_dark, english_url ]
      else
        local_light = "#{LOCAL_SCREENSHOTS_ROOT}/#{resolved}/#{logical}"
        hosted_light = "#{HOSTED_SCREENSHOTS_ROOT}/#{resolved}/#{logical}"
        local_dark = "#{LOCAL_SCREENSHOTS_ROOT}/#{resolved}/dark/#{logical}"
        hosted_dark = "#{HOSTED_SCREENSHOTS_ROOT}/#{resolved}/dark/#{logical}"

        light_urls = [ local_light, hosted_light, english_url ]
        dark_urls = [ local_dark, hosted_dark, local_light, hosted_light, local_en_dark, hosted_en_dark, english_url ]
      end

      {
        key: screenshot.key,
        alt: screenshot.alt,
        url: light_urls.first,
        light_urls: light_urls.uniq,
        dark_urls: dark_urls.uniq,
        page_path: screenshot.page_path,
        page_url: page_url
      }
    end
  end

  # Resolves a manual or site path from <help-btn>, /docs URLs, site URLs, or
  # model citations into a published Page, stripping locale prefixes, anchors,
  # and .html suffixes and following redirects.yml for legacy URLs.
  def find_page(raw_path)
    normalized = normalize_path(raw_path)
    return nil if normalized.blank?

    @pages_by_path[normalized] ||
      @pages_by_path[@redirects[normalized]] ||
      find_localized_site_page(normalized)
  end

  def find_heading(page, anchor)
    return nil if page.nil? || anchor.blank?

    cleaned = anchor.to_s.delete_prefix("#").strip
    page.headings.find { |heading| heading.id == cleaned }
  end

  def valid_anchor?(page, anchor)
    find_heading(page, anchor).present?
  end

  def localized_title(page, locale: "en")
    return nil unless page

    if page.site?
      site_locale = resolve_site_locale(page, locale)
      return page.title unless site_locale

      localized_site_metadata_for(page, site_locale)[:title] || page.title
    else
      resolved = resolve_locale(locale)
      return page.title if resolved == "en"

      localized_metadata_for(page, resolved)[:title] || page.title
    end
  end

  def localized_heading_title(page, anchor, locale: "en")
    heading = find_heading(page, anchor)
    return nil unless heading

    if page.site?
      site_locale = resolve_site_locale(page, locale)
      return heading.title unless site_locale

      localized_site_metadata_for(page, site_locale)[:headings][heading.id] || heading.title
    else
      resolved = resolve_locale(locale)
      return heading.title if resolved == "en"

      localized_metadata_for(page, resolved)[:headings][heading.id] || heading.title
    end
  end

  def resolve_locale(app_locale)
    raw = app_locale.to_s.strip
    return "en" if raw.blank?

    @published_locales[raw] ||
      @published_locales[raw.tr("_", "-")] ||
      @published_locales[raw.split(/[-_]/).first] ||
      "en"
  end

  def url_for(path, locale: "en", anchor: nil)
    page = path.is_a?(Page) ? path : find_page(path)
    return nil unless page

    cleaned_anchor = anchor.to_s.delete_prefix("#").strip

    if page.site?
      site_locale = resolve_site_locale(page, locale)
      base = site_locale ? "/#{site_locale}/#{page.path}/" : "/#{page.path}/"
      anchor_valid = cleaned_anchor.present? && valid_anchor?(page, cleaned_anchor) &&
        (site_locale.nil? || localized_site_metadata_for(page, site_locale)[:headings].key?(cleaned_anchor))
      anchor_valid ? "#{base}##{cleaned_anchor}" : base
    else
      resolved_locale = resolve_locale(locale)
      base = "/docs/#{resolved_locale}/#{page.path}"
      if cleaned_anchor.present? && valid_anchor?(page, cleaned_anchor)
        "#{base}##{cleaned_anchor}"
      else
        base
      end
    end
  end

  def normalize_path(raw_path)
    value = raw_path.to_s.strip
    return "" if value.blank?

    value = value.sub(/\Ahttps?:\/\/[^\/]+/i, "")
    value = value.split("?", 2).first.to_s
    value = value.split("#", 2).first.to_s
    value = value.sub(%r{\A/+}, "")
    value = value.sub(%r{\Adocs/}, "")
    value = value.sub(%r{\A(?:en|[a-z]{2}(?:-[a-z]{2})?)/(?=user_manual/)}, "")
    value = value.sub(%r{/index\.html\z}, "")
    value = value.sub(%r{/index\.md\z}, "")
    value = value.sub(/\.html\z/, "")
    value = value.sub(/\.md\z/, "")
    value.sub(%r{/+\z}, "")
  end

  private

  def find_localized_site_page(normalized)
    match = normalized.match(%r{\A[a-z]{2}(?:-[a-z]{2})?/(.+)\z})
    return nil unless match

    candidate = @pages_by_path[match[1]]
    candidate&.site? ? candidate : nil
  end

  def load_pages
    summary_path = @docs_root.join("SUMMARY.md")
    return [] unless summary_path.exist?

    summary_path.each_line.filter_map do |line|
      match = line.match(/^\s*-\s+\[([^\]]+)\]\(([^)]+\.md)\)\s*$/)
      next unless match

      nav_title = match[1].strip
      source_path = match[2].strip
      next if source_path.start_with?(CHANGELOG_PREFIX)

      file_path = @english_root.join(source_path)
      next unless file_path.exist?

      raw_markdown = file_path.read
      title = extract_title(raw_markdown) || nav_title
      headings = extract_headings(raw_markdown)
      canonical_path = normalize_path(source_path)
      screenshots = []
      cleaned_content = clean_markdown(raw_markdown, source_path: source_path, page_path: canonical_path, screenshots: screenshots)

      Page.new(
        path: canonical_path,
        source_path: source_path,
        title: title,
        headings: headings,
        content: cleaned_content,
        kind: :manual,
        screenshots: screenshots
      )
    end
  end

  def load_site_pages
    SITE_PAGES.filter_map do |spec|
      canonical_path = normalize_path(spec.fetch(:path))
      file_path = @public_root.join(canonical_path, "index.html")
      next unless file_path.exist?

      doc = Nokogiri::HTML5.parse(file_path.read)
      container = extract_site_container(doc)
      next unless container

      title = spec[:title].presence || extract_site_title(doc, container) || canonical_path
      headings = extract_site_headings(container, title)
      screenshots = []
      content = extract_site_content(container, page_path: canonical_path, screenshots: screenshots)
      next if content.blank?

      Page.new(
        path: canonical_path,
        source_path: "#{canonical_path}/index.html",
        title: title,
        headings: headings,
        content: content,
        kind: :site,
        screenshots: screenshots
      )
    end
  end

  def extract_site_container(doc)
    if (prose = doc.at_css("article.prose"))
      return prose
    end

    main = doc.at_css("main")
    if main
      articles = main.css("article")
      return articles.first if articles.length == 1

      return main
    end

    doc.at_css("article") || doc.at_css("body")
  end

  def extract_site_title(doc, container)
    heading_text = clean_inline_text(container.at_css("h1")&.text) ||
      clean_inline_text(doc.at_css("h1")&.text)
    return heading_text if heading_text.present?

    raw_title = clean_inline_text(doc.at_css("title")&.text)
    raw_title&.sub(/\s*[-–—|]\s*Loomio\z/i, "")&.strip.presence
  end

  def extract_localized_site_title(doc, container, page)
    if @site_specs_by_path.dig(page.path, :title).present?
      raw_title = clean_inline_text(doc.at_css("title")&.text)
      return raw_title&.sub(/\s*[-–—|]\s*Loomio\z/i, "")&.strip.presence || extract_site_title(doc, container)
    end

    extract_site_title(doc, container)
  end

  def extract_site_headings(container, page_title)
    headings = [ Heading.new(id: nil, title: page_title) ]
    seen_ids = {}

    container.css("h2, h3, h4").each do |node|
      id = node["id"].to_s.strip
      next if id.blank? || seen_ids[id]

      title = clean_inline_text(node.text)
      next if title.blank?

      seen_ids[id] = true
      headings << Heading.new(id: id, title: title)
    end

    headings
  end

  def extract_site_content(container, page_path:, screenshots:)
    fragment = container.dup
    fragment.css(SITE_NOISE_SELECTOR).remove
    blocks = []
    collect_site_blocks(fragment, blocks, page_path: page_path, screenshots: screenshots)
    blocks.join("\n\n").gsub(/\n{3,}/, "\n\n").strip
  end

  def collect_site_blocks(node, blocks, page_path:, screenshots:)
    node.children.each do |child|
      next unless child.element?

      case child.name
      when "h1", "h2", "h3", "h4", "h5", "h6"
        text = clean_inline_text(child.text)
        level = child.name[1].to_i
        blocks << "#{'#' * level} #{text}" if text.present?
      when "img"
        if (marker = register_site_screenshot(child, page_path: page_path, screenshots: screenshots))
          blocks << marker
        end
      when "p", "blockquote"
        text = clean_inline_text(child.text)
        blocks << text if text.present?
        child.css("img").each do |img|
          if (marker = register_site_screenshot(img, page_path: page_path, screenshots: screenshots))
            blocks << marker
          end
        end
      when "ul", "ol"
        items = child.xpath("./li").filter_map do |li|
          text = clean_inline_text(li.text)
          shot_markers = li.css("img").filter_map do |img|
            register_site_screenshot(img, page_path: page_path, screenshots: screenshots)
          end
          parts = []
          parts << "- #{text}" if text.present?
          parts.concat(shot_markers)
          parts.join("\n") if parts.any?
        end
        blocks << items.join("\n") if items.any?
      when "table"
        rows = child.css("tr").filter_map do |tr|
          cells = tr.xpath("./th | ./td").map { |cell| clean_inline_text(cell.text).to_s }
          "| #{cells.join(' | ')} |" if cells.any?(&:present?)
        end
        blocks << rows.join("\n") if rows.any?
      when "details"
        summary = clean_inline_text(child.at_css("summary")&.text)
        blocks << "### #{summary}" if summary.present?
        child.children.each do |detail_child|
          next if detail_child.element? && detail_child.name == "summary"

          if detail_child.element?
            collect_site_blocks_for_element(detail_child, blocks, page_path: page_path, screenshots: screenshots)
          else
            text = clean_inline_text(detail_child.text)
            blocks << text if text.present?
          end
        end
      when "pre"
        text = child.text.to_s.strip
        blocks << "```\n#{text}\n```" if text.present?
      when "button"
        next
      else
        collect_site_blocks(child, blocks, page_path: page_path, screenshots: screenshots)
      end
    end
  end

  def collect_site_blocks_for_element(element, blocks, page_path:, screenshots:)
    case element.name
    when "p", "blockquote", "h1", "h2", "h3", "h4", "h5", "h6", "ul", "ol", "table", "details", "pre", "img"
      wrapper = Nokogiri::XML::Node.new("div", element.document)
      wrapper.add_child(element.dup)
      collect_site_blocks(wrapper, blocks, page_path: page_path, screenshots: screenshots)
    else
      collect_site_blocks(element, blocks, page_path: page_path, screenshots: screenshots)
    end
  end

  def register_site_screenshot(img, page_path:, screenshots:)
    raw_src = img["src"].to_s.strip
    alt = clean_inline_text(img["alt"])
    return nil if raw_src.blank? || alt.blank?
    return nil if raw_src.match?(%r{\A(?:https?:|data:|//)}i)

    clean_src = raw_src.split("?", 2).first.to_s.split("#", 2).first.to_s
    return nil unless clean_src.match?(SCREENSHOT_EXTENSIONS)

    resolved_path = if clean_src.start_with?("/")
      clean_src.sub(%r{\A/+}, "")
    else
      Pathname(page_path).join(clean_src).cleanpath.to_s.sub(%r{\A/+}, "")
    end
    return nil if resolved_path.blank? || resolved_path.start_with?("..", "images/brand/")
    return nil unless @public_root.join(resolved_path).file?

    url = "/#{resolved_path}"
    unless screenshots.any? { |s| s.key == resolved_path }
      screenshots << Screenshot.new(
        key: resolved_path,
        alt: alt,
        page_path: page_path,
        kind: :site,
        logical_path: resolved_path,
        url: url
      )
    end
    "[SCREENSHOT: #{resolved_path} | #{alt}]"
  end

  def clean_inline_text(raw)
    return nil if raw.nil?

    raw.gsub(/\s+/, " ").strip.presence
  end

  def resolve_site_locale(page, app_locale)
    raw = app_locale.to_s.strip.downcase
    return nil if raw.blank? || raw == "en" || raw.start_with?("en-", "en_")

    hyphenated = raw.tr("_", "-")
    candidates = [ hyphenated, hyphenated.split("-").first ].compact.uniq
    candidates.find do |code|
      next false if code == "en"

      @public_root.join(code, page.path, "index.html").exist?
    end
  end

  def localized_site_metadata_for(page, site_locale)
    cache_key = [ :site, site_locale, page.path ]
    return @localized_metadata[cache_key] if @localized_metadata.key?(cache_key)

    file_path = @public_root.join(site_locale, page.path, "index.html")
    unless file_path.exist?
      return @localized_metadata[cache_key] = { title: nil, headings: {} }
    end

    doc = Nokogiri::HTML5.parse(file_path.read)
    container = extract_site_container(doc)
    title = extract_localized_site_title(doc, container, page) if container
    headings = {}

    if container
      container.css("h2, h3, h4").each do |node|
        id = node["id"].to_s.strip
        next if id.blank? || headings.key?(id)

        text = clean_inline_text(node.text)
        headings[id] = text if text.present?
      end
    end

    @localized_metadata[cache_key] = { title: title, headings: headings }
  end

  def load_redirects
    redirects_path = @docs_root.join("redirects.yml")
    return {} unless redirects_path.exist?

    raw = YAML.safe_load_file(redirects_path) || {}
    raw.each_with_object({}) do |(source, target), map|
      source_key = normalize_path(source)
      target_key = normalize_path(target)
      next if source_key.blank? || target_key.blank?

      map[source_key] = target_key
    end
  end

  def load_published_locales
    locales_path = @docs_root.join("locales.yml")
    return { "en" => "en" } unless locales_path.exist?

    raw = YAML.safe_load_file(locales_path) || {}
    raw.each_with_object({ "en" => "en" }) do |(code, settings), map|
      next unless settings.is_a?(Hash) && settings["published"]

      app_locale = settings["app_locale"].presence || code
      map[app_locale] = code
      map[code] = code
    end
  end

  def extract_title(markdown)
    in_code_fence = false
    markdown.each_line do |line|
      if line.match?(/\A {0,3}(?:```|~~~)/)
        in_code_fence = !in_code_fence
        next
      end
      next if in_code_fence

      match = line.match(/\A {0,3}#\s+(.+?)\s*#*\s*\z/)
      return Nokogiri::HTML5.fragment(match[1]).text.strip if match
    end
    nil
  end

  def localized_metadata_for(page, resolved_locale)
    cache_key = [ resolved_locale, page.path ]
    return @localized_metadata[cache_key] if @localized_metadata.key?(cache_key)

    file_path = @docs_root.join(resolved_locale, page.source_path)
    unless file_path.exist?
      return @localized_metadata[cache_key] = { title: nil, headings: {} }
    end

    raw = file_path.read
    frontmatter_title, body = split_frontmatter(raw)
    translated_headings = extract_localized_headings(body, page.headings)
    title = extract_title(body).presence || frontmatter_title.presence || translated_headings.values.first

    @localized_metadata[cache_key] = { title: title, headings: translated_headings }
  end

  def split_frontmatter(raw)
    match = raw.match(/\A---\r?\n(.*?)\r?\n---\r?\n?(.*)\z/m)
    return [ nil, raw ] unless match

    metadata = YAML.safe_load(match[1])
    title = metadata.is_a?(Hash) ? metadata["title"].to_s.strip.presence : nil
    [ title, match[2] ]
  rescue Psych::SyntaxError
    [ nil, raw ]
  end

  def extract_localized_headings(markdown, english_headings)
    by_section = {}
    ordered_titles = []
    current_section = nil
    in_code_fence = false

    markdown.each_line do |line|
      if line.match?(/\A {0,3}(?:```|~~~)/)
        in_code_fence = !in_code_fence
        next
      end
      next if in_code_fence

      if (section_match = line.match(/\A\s*<!--\s*translation-section:\s*([^\s]+)\s*-->\s*\z/))
        current_section = section_match[1]
        next
      end

      heading_match = line.match(/\A {0,3}\#{1,6}\s+(.+?)\s*#*\s*\z/)
      next unless heading_match

      title = Nokogiri::HTML5.fragment(heading_match[1]).text.strip
      ordered_titles << title
      if current_section && current_section != "introduction" && !by_section.key?(current_section)
        by_section[current_section] = title
        current_section = nil
      end
    end

    headings = {}
    english_headings.each_with_index do |english_heading, index|
      headings[english_heading.id] = by_section[english_heading.id] || ordered_titles[index] || english_heading.title
    end
    headings
  end

  # Matches docs/help/build.rb's heading slug algorithm so citation anchors link
  # accurately to headings on the built /docs pages.
  def extract_headings(markdown)
    counts = Hash.new(0)
    headings = []
    in_code_fence = false

    markdown.each_line do |line|
      if line.match?(/\A {0,3}(?:```|~~~)/)
        in_code_fence = !in_code_fence
        next
      end
      next if in_code_fence

      match = line.match(/\A {0,3}(\#{1,6})\s+(.+?)\s*#*\s*\z/)
      next unless match

      raw_text = match[2]
      title = Nokogiri::HTML5.fragment(raw_text).text.strip
      slug = title.downcase
        .unicode_normalize(:nfkd)
        .gsub(/\p{Mn}/, "")
        .gsub(/[^\p{Alnum}_ -]/, "")
        .strip
        .gsub(/[ _]+/, "-")
      slug = "section" if slug.empty?

      count = counts[slug]
      counts[slug] += 1
      slug = "#{slug}-#{count}" if count.positive?

      headings << Heading.new(id: slug, title: title)
    end

    headings
  end

  def clean_markdown(markdown, source_path:, page_path:, screenshots:)
    source_dir = Pathname(source_path).dirname
    markdown
      .gsub(/<!--.*?-->/m, "")
      .gsub(/!\[([^\]]*)\]\(([^)]+)\)/) do
        alt = clean_inline_text(Regexp.last_match(1))
        raw_src = Regexp.last_match(2).to_s.strip.split(/\s+/, 2).first.to_s
        clean_src = raw_src.split("?", 2).first.to_s.split("#", 2).first.to_s
        next "" if alt.blank? || clean_src.blank? || clean_src.match?(%r{\A(?:https?:|data:|//)}i)
        next "" unless clean_src.match?(SCREENSHOT_EXTENSIONS)

        logical_path = if clean_src.start_with?("/en/")
          clean_src.delete_prefix("/en/")
        elsif clean_src.start_with?("/")
          clean_src.sub(%r{\A/+}, "")
        else
          source_dir.join(clean_src).cleanpath.to_s
        end
        next "" if logical_path.start_with?("..") || !@english_root.join(logical_path).file?

        unless screenshots.any? { |s| s.key == logical_path }
          screenshots << Screenshot.new(
            key: logical_path,
            alt: alt,
            page_path: page_path,
            kind: :manual,
            logical_path: logical_path,
            url: "/docs/en/#{logical_path}"
          )
        end
        "[SCREENSHOT: #{logical_path} | #{alt}]"
      end
      .gsub(/\n{3,}/, "\n\n")
      .strip
  end

  def build_corpus_prompt
    @pages.map do |page|
      anchor_limit = page.site? ? SITE_ANCHOR_MAX : 20
      anchor_list = page.headings.drop(1).filter_map(&:id).first(anchor_limit)
      header = "=== PAGE: #{page.path} | TITLE: #{page.title} ==="
      header += "\nANCHORS: #{anchor_list.join(', ')}" if anchor_list.any?
      "#{header}\n#{page.content}"
    end.join("\n\n")
  end
end
