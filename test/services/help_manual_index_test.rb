# frozen_string_literal: true

require "test_helper"

class HelpManualIndexTest < ActiveSupport::TestCase
  setup do
    @index = HelpManualIndex.instance
  end

  test "loads published user manual pages and excludes changelog" do
    assert_operator @index.pages.size, :>=, 50
    refute @index.pages.any? { |page| page.path.start_with?("user_manual/changelog") }
    assert_not_nil @index.find_page("user_manual/polls/anonymous_voting")
  end

  test "normalizes paths and resolves redirects" do
    page = @index.find_page("/docs/en/user_manual/polls/anonymous_voting.html#how-it-works")
    assert_equal "user_manual/polls/anonymous_voting", page.path
    assert_equal "Anonymous voting", page.title

    redirected = @index.find_page("user_manual/groups/membership")
    assert_equal "user_manual/groups/member_management", redirected.path
  end

  test "validates real anchors and drops unknown anchors in urls" do
    page = @index.find_page("user_manual/polls/anonymous_voting")
    valid_anchor = page.headings.drop(1).first.id

    assert @index.valid_anchor?(page, valid_anchor)
    refute @index.valid_anchor?(page, "made-up-anchor")

    assert_equal "/docs/en/user_manual/polls/anonymous_voting##{valid_anchor}",
      @index.url_for(page, locale: "en", anchor: valid_anchor)
    assert_equal "/docs/en/user_manual/polls/anonymous_voting",
      @index.url_for(page, locale: "en", anchor: "made-up-anchor")
  end

  test "resolves published locales and falls back to English for unsupported locales" do
    page = @index.find_page("user_manual/polls/anonymous_voting")

    assert_equal "/docs/fr/user_manual/polls/anonymous_voting", @index.url_for(page, locale: "fr")
    assert_equal "/docs/en/user_manual/polls/anonymous_voting", @index.url_for(page, locale: "zz")
  end

  test "returns full H1 page title even when file starts with HTML comments" do
    page = @index.find_page("user_manual/polls/settings")
    assert_equal "Proposal and poll settings", page.title
    assert_equal "Title and details", @index.find_heading(page, "title-and-details").title
  end

  test "returns localized page and section heading titles for published locales" do
    page = @index.find_page("user_manual/groups/member_management")

    assert_equal "Membres", @index.localized_title(page, locale: "fr")
    assert_equal "Envoyer des invitations par e-mail",
      @index.localized_heading_title(page, "send-invitations-via-email", locale: "fr")
    assert_equal "Members", @index.localized_title(page, locale: "zz")
  end

  test "strips image markdown and HTML comments from corpus prompt" do
    refute_includes @index.corpus_prompt, "<!--"
    refute_match(/!\[[^\]]*\]\([^)]+\)/, @index.corpus_prompt)
    assert_includes @index.corpus_prompt, "=== PAGE: user_manual/polls/anonymous_voting"
  end
end
