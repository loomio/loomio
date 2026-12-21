# frozen_string_literal: true

require "minitest/autorun"
require "minitest/mock"
require "tmpdir"
require_relative "../../docs/help/build"

class DocsBuildTest < Minitest::Test
  def test_renders_github_style_markdown_alerts_with_material_design_icons
    fragment = render_markdown(<<~MARKDOWN)
      > [!WARNING]
      > Once a poll starts, this setting cannot be changed.

      > [!TIP] Choose the setting before inviting voters.
    MARKDOWN

    alerts = fragment.css("blockquote.markdown-alert")
    assert_equal 2, alerts.length
    assert_equal "Warning", alerts.first.at_css(".markdown-alert-title").text.strip
    assert_equal "Once a poll starts, this setting cannot be changed.", alerts.first.css("p").last.text.strip
    assert_equal Docs::MARKDOWN_ALERTS.dig("warning", :icon), alerts.first.at_css("svg path")["d"]
    assert_equal "Tip", alerts.last.at_css(".markdown-alert-title").text.strip
    assert_equal "Choose the setting before inviting voters.", alerts.last.css("p").last.text.strip
    refute_includes fragment.text, "[!WARNING]"
  end

  def test_renders_local_png_screenshots_at_their_2x_intrinsic_density
    fragment = render_markdown("![Sidebar](sidebar.png)\n\n![External](https://example.com/diagram.png)\n\n![Animation](animation.gif)\n")

    screenshot = fragment.at_css('img[src="sidebar.png"]')
    assert_includes screenshot["class"].split, "screenshot-2x"
    assert_equal "sidebar.png 2x", screenshot["srcset"]
    assert_nil fragment.at_css('img[src="https://example.com/diagram.png"]')["srcset"]
    assert_nil fragment.at_css('img[src="animation.gif"]')["srcset"]
  end

  def test_every_published_language_explains_machine_translation_with_the_feedback_email
    Docs::Localization.locales.select(&:published).each do |locale|
      strings = Docs::Localization.site_strings(locale.code)
      notice = strings.fetch("machine_translation_notice")
      assert_includes notice, "%{email}", locale.code
      %w[theme theme_light theme_dark theme_system].each do |key|
        refute_empty strings.fetch(key).to_s.strip, "#{locale.code} missing #{key}"
      end
    end
  end

  def test_leaves_ordinary_blockquotes_unchanged
    fragment = render_markdown("> This is a quotation.\n")

    assert_equal 1, fragment.css("blockquote").length
    assert_empty fragment.css("blockquote.markdown-alert")
    assert_equal "This is a quotation.", fragment.at_css("blockquote").text.strip
  end

  def test_legacy_index_redirects_cover_clean_and_index_urls
    paths = Docs::Builder.new.send(
      :redirect_output_paths,
      "/user_manual/polls/starting_proposals/index.html"
    )

    assert_equal [
      Docs::OUTPUT_ROOT.join("en/user_manual/polls/starting_proposals/index.html"),
      Docs::OUTPUT_ROOT.join("en/user_manual/polls/starting_proposals.html")
    ], paths
  end

  def test_localized_assets_override_shared_english_assets
    Dir.mktmpdir("docs-assets") do |directory|
      page = Docs::Page.new(navigation_title: "Exemple", source_path: "user_manual/example/index.md", locale: "fr")
      builder = Docs::Builder.new
      Docs::Localization.stub(:path, ->(locale, source) { Pathname(directory).join(locale, source) }) do
        assert_equal "#{Docs::BASE_PATH}/en/user_manual/example/image.png#detail", builder.send(:absolute_source_url, "image.png#detail", page)
        asset = Pathname(directory).join("fr/user_manual/example/image.png")
        FileUtils.mkdir_p(asset.dirname)
        asset.write("localized image")
        assert_equal "#{Docs::BASE_PATH}/fr/user_manual/example/image.png#detail", builder.send(:absolute_source_url, "image.png#detail", page)
      end
    end
  end

  def test_section_and_correction_comments_are_removed_from_rendered_pages
    page = Docs::Page.new(navigation_title: "Example", source_path: "user_manual/example.md")
    markdown = "<!-- translation-section: introduction -->\n\n# Example\n\n<!-- translation-correction: {\"before\":\"old\",\"after\":\"new\"} -->\n\nA paragraph.\n"
    Docs::Builder.new.send(:render_markdown, page, {}, {}, markdown: markdown)
    refute_includes page.html, "translation-section"
    refute_includes page.html, "translation-correction"
    assert_includes page.html, "A paragraph."
  end

  def test_translated_screenshots_keep_english_html_and_supply_runtime_fallbacks
    fragment = render_markdown("![Save](#{Docs::BASE_PATH}/en/user_manual/users/bookmarks/save_bookmark.png)\n\n![Diagram](#{Docs::BASE_PATH}/en/guides/facilitators_guide/collaboration-process.png)\n")
    page = Docs::Page.new(navigation_title: "Signets", source_path: "user_manual/users/bookmarks/index.md", locale: "fr")
    Docs::Builder.new.send(:mark_localized_screenshots, fragment, page)
    image = fragment.css("img").first
    assert_equal "#{Docs::BASE_PATH}/en/user_manual/users/bookmarks/save_bookmark.png", image["src"]
    assert_equal "#{image['src']} 2x", image["srcset"]
    assert_equal [
      "/docs-screenshots/fr/user_manual/users/bookmarks/save_bookmark.png",
      "https://user-manual-screenshots.loomio.com/fr/user_manual/users/bookmarks/save_bookmark.png",
      image["src"]
    ], JSON.parse(image["data-screenshot-sources"])
    assert_equal [
      "/docs-screenshots/fr/dark/user_manual/users/bookmarks/save_bookmark.png",
      "https://user-manual-screenshots.loomio.com/fr/dark/user_manual/users/bookmarks/save_bookmark.png",
      "/docs-screenshots/fr/user_manual/users/bookmarks/save_bookmark.png",
      "https://user-manual-screenshots.loomio.com/fr/user_manual/users/bookmarks/save_bookmark.png",
      "/docs-screenshots/en/dark/user_manual/users/bookmarks/save_bookmark.png",
      "https://user-manual-screenshots.loomio.com/en/dark/user_manual/users/bookmarks/save_bookmark.png",
      image["src"]
    ], JSON.parse(image["data-screenshot-dark-sources"])
    assert_nil fragment.css("img").last["data-screenshot-sources"]
    assert_nil fragment.css("img").last["data-screenshot-dark-sources"]
  end

  def test_english_screenshots_supply_dark_mode_fallbacks_for_relative_and_absolute_paths
    fragment = render_markdown("![Save](save_bookmark.png)\n\n![Diagram](#{Docs::BASE_PATH}/en/guides/facilitators_guide/collaboration-process.png)\n")
    page = Docs::Page.new(navigation_title: "Bookmarks", source_path: "user_manual/users/bookmarks/index.md", locale: "en")
    Docs::Builder.new.send(:mark_localized_screenshots, fragment, page)
    image = fragment.css("img").first
    assert_equal ["save_bookmark.png"], JSON.parse(image["data-screenshot-sources"])
    assert_equal [
      "/docs-screenshots/en/dark/user_manual/users/bookmarks/save_bookmark.png",
      "https://user-manual-screenshots.loomio.com/en/dark/user_manual/users/bookmarks/save_bookmark.png",
      "save_bookmark.png"
    ], JSON.parse(image["data-screenshot-dark-sources"])
    assert_nil fragment.css("img").last["data-screenshot-dark-sources"]
  end

  def test_supplied_locale_asset_precedes_generated_cache_and_hosted_copy
    fragment = render_markdown("![Save](#{Docs::BASE_PATH}/fr/user_manual/users/bookmarks/save_bookmark.png)")
    page = Docs::Page.new(navigation_title: "Signets", source_path: "user_manual/users/bookmarks/index.md", locale: "fr")
    Docs::Builder.new.send(:mark_localized_screenshots, fragment, page)
    image = fragment.at_css("img")
    assert_equal image["src"], JSON.parse(image["data-screenshot-sources"]).first
    assert_equal [
      "/docs-screenshots/fr/dark/user_manual/users/bookmarks/save_bookmark.png",
      "https://user-manual-screenshots.loomio.com/fr/dark/user_manual/users/bookmarks/save_bookmark.png",
      image["src"]
    ], JSON.parse(image["data-screenshot-dark-sources"]).first(3)
  end

  def test_changelog_expands_older_years_under_recent_changes
    changelog_page = Docs::Page.new(navigation_title: "Recent changes", source_path: Docs::CHANGELOG_INDEX)
    node = Docs::NavigationNode.new(changelog_page)
    sections = [Docs::Section.new(title: "User manual", nodes: [node])]
    pages = [changelog_page]

    builder = Docs::Builder.new
    builder.send(:expand_changelog_pages, sections, pages)

    years = builder.send(:changelog_entries_by_year).keys
    expected_archive_years = years[1..]
    assert_equal expected_archive_years, node.children.map { |child| child.page.navigation_title }
    assert_equal [Docs::CHANGELOG_INDEX, *expected_archive_years.map { |y| "user_manual/changelog/#{y}.md" }], pages.map(&:source_path)

    archive_page = node.children.first.page
    assert archive_page.changelog?
    refute archive_page.search_indexed?
    refute Docs::Localization.translated?(archive_page.source_path)
    assert_equal expected_archive_years.first, archive_page.changelog_year
  end

  def test_changelog_renders_by_year_and_month_with_month_only_toc
    builder = Docs::Builder.new
    years = builder.send(:changelog_entries_by_year).keys
    latest_year = years.first
    archive_year = years[1]

    index_page = Docs::Page.new(navigation_title: "Recent changes", source_path: Docs::CHANGELOG_INDEX)
    archive_page = Docs::Page.new(navigation_title: archive_year, source_path: "user_manual/changelog/#{archive_year}.md")
    pages = [index_page, archive_page]
    pages_by_source = pages.to_h { |p| [p.source_path, p] }
    pages_by_url = builder.send(:page_url_lookup, pages)

    builder.send(:render_markdown, index_page, pages_by_source, pages_by_url)
    builder.send(:render_markdown, archive_page, pages_by_source, pages_by_url)

    index_doc = Nokogiri::HTML5.fragment(index_page.html)
    assert_equal latest_year, index_doc.at_css(".changelog-year.current").text.strip
    assert_equal "#{Docs::BASE_PATH}/en/user_manual/changelog/#{archive_year}", index_doc.at_css("a.changelog-year")["href"]
    assert index_page.headings.all? { |h| h.level == 2 && h.title.end_with?(latest_year) }

    archive_doc = Nokogiri::HTML5.fragment(archive_page.html)
    assert_equal "What's new in Loomio (#{archive_year})", archive_page.title
    assert_equal archive_year, archive_doc.at_css(".changelog-year.current").text.strip
    assert_equal "#{Docs::BASE_PATH}/en/user_manual/changelog", archive_doc.at_css("a.changelog-year")["href"]
    assert archive_page.headings.all? { |h| h.level == 2 && h.title.end_with?(archive_year) }
  end

  private

  def render_markdown(markdown)
    renderer = Docs::MarkdownRenderer.new
    rendered = Redcarpet::Markdown.new(renderer, Docs::MARKDOWN_OPTIONS).render(markdown)
    fragment = Nokogiri::HTML5.fragment(rendered)
    builder = Docs::Builder.new
    builder.send(:render_alerts, fragment, "en")
    builder.send(:mark_high_density_screenshots, fragment)
    fragment
  end
end
