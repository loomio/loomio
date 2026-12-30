# frozen_string_literal: true

require "cgi"
require "nokogiri"
require "pathname"
require "redcarpet"
require "yaml"

# Loads and indexes the published English Loomio user manual from docs/help/
# so the AI help assistant can ground answers strictly in real pages, validate
# citation paths and heading anchors, and resolve legacy redirect paths.
class HelpManualIndex
  DOCS_ROOT = Rails.root.join("docs/help").freeze
  ENGLISH_ROOT = DOCS_ROOT.join("en").freeze
  CHANGELOG_PREFIX = "user_manual/changelog"

  Heading = Data.define(:id, :title)
  Page = Data.define(:path, :source_path, :title, :headings, :content)

  def self.instance
    @instance ||= new
  end

  def self.reset!
    @instance = nil
  end

  def initialize(docs_root: DOCS_ROOT)
    @docs_root = Pathname(docs_root)
    @english_root = @docs_root.join("en")
    @pages = load_pages
    @pages_by_path = @pages.index_by(&:path)
    @redirects = load_redirects
    @published_locales = load_published_locales
    @localized_metadata = {}
    @corpus_prompt = build_corpus_prompt
  end

  attr_reader :pages, :corpus_prompt

  # Resolves a manual path from <help-btn>, /docs URLs, or model citations into
  # a published Page, stripping locale prefixes, anchors, and .html suffixes
  # and following redirects.yml for legacy URLs.
  def find_page(raw_path)
    normalized = normalize_path(raw_path)
    return nil if normalized.blank?

    @pages_by_path[normalized] || @pages_by_path[@redirects[normalized]]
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

    resolved = resolve_locale(locale)
    return page.title if resolved == "en"

    localized_metadata_for(page, resolved)[:title] || page.title
  end

  def localized_heading_title(page, anchor, locale: "en")
    heading = find_heading(page, anchor)
    return nil unless heading

    resolved = resolve_locale(locale)
    return heading.title if resolved == "en"

    localized_metadata_for(page, resolved)[:headings][heading.id] || heading.title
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

    resolved_locale = resolve_locale(locale)
    base = "/docs/#{resolved_locale}/#{page.path}"
    cleaned_anchor = anchor.to_s.delete_prefix("#").strip
    if cleaned_anchor.present? && valid_anchor?(page, cleaned_anchor)
      "#{base}##{cleaned_anchor}"
    else
      base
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
      cleaned_content = clean_markdown(raw_markdown)
      canonical_path = normalize_path(source_path)

      Page.new(
        path: canonical_path,
        source_path: source_path,
        title: title,
        headings: headings,
        content: cleaned_content
      )
    end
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

  def clean_markdown(markdown)
    markdown
      .gsub(/<!--.*?-->/m, "")
      .gsub(/!\[[^\]]*\]\([^)]+\)/, "")
      .gsub(/\n{3,}/, "\n\n")
      .strip
  end

  def build_corpus_prompt
    @pages.map do |page|
      anchor_list = page.headings.drop(1).map(&:id).first(20)
      header = "=== PAGE: #{page.path} | TITLE: #{page.title} ==="
      header += "\nANCHORS: #{anchor_list.join(', ')}" if anchor_list.any?
      "#{header}\n#{page.content}"
    end.join("\n\n")
  end
end
