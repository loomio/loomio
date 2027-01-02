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

  test "indexes built site pages from public_root, skips missing ones, and resolves localized urls" do
    Dir.mktmpdir do |public_dir|
      privacy_dir = Pathname(public_dir).join("policy/privacy")
      privacy_dir.mkpath
      privacy_dir.join("index.html").write(<<~HTML)
        <!doctype html>
        <html>
          <head><title>Privacy policy - Loomio</title></head>
          <body>
            <nav>Ignored nav</nav>
            <main>
              <article class="prose">
                <h1>Privacy policy</h1>
                <h2 id="location-of-data">Location of data</h2>
                <p>Hosted in Germany (EU) on Hetzner.</p>
                <table><tr><th>Service</th><th>Region</th></tr><tr><td>loomio.com</td><td>Germany</td></tr></table>
              </article>
            </main>
          </body>
        </html>
      HTML

      pricing_dir = Pathname(public_dir).join("pricing")
      pricing_dir.mkpath
      pricing_dir.join("index.html").write(<<~HTML)
        <!doctype html>
        <html>
          <head><title>Loomio pricing</title></head>
          <body>
            <main>
              <h1>One price. Everyone included.</h1>
              <h3 id="team">Team</h3>
              <p>$199 / year</p>
              <details>
                <summary>Is there a free version?</summary>
                <p>Every group starts with a free trial.</p>
              </details>
            </main>
          </body>
        </html>
      HTML

      fr_pricing_dir = Pathname(public_dir).join("fr/pricing")
      fr_pricing_dir.mkpath
      fr_pricing_dir.join("index.html").write(<<~HTML)
        <!doctype html>
        <html>
          <head><title>Tarifs Loomio</title></head>
          <body>
            <main>
              <h1>Un seul prix.</h1>
              <h3 id="team">Équipe</h3>
            </main>
          </body>
        </html>
      HTML

      index = HelpManualIndex.new(public_root: public_dir)

      privacy = index.find_page("policy/privacy")
      assert_not_nil privacy
      assert privacy.site?
      assert_equal "Privacy policy", privacy.title
      assert_includes privacy.content, "Hosted in Germany (EU) on Hetzner."
      assert_includes privacy.content, "| loomio.com | Germany |"
      refute_includes privacy.content, "Ignored nav"
      assert_equal privacy, index.find_page("/legal/privacy")
      assert_equal "/policy/privacy/#location-of-data",
        index.url_for(privacy, locale: "fr", anchor: "location-of-data")

      pricing = index.find_page("/pricing/")
      assert_not_nil pricing
      assert_equal "Pricing", pricing.title
      assert_includes pricing.content, "### Is there a free version?"
      assert_includes pricing.content, "Every group starts with a free trial."
      assert_equal pricing, index.find_page("/fr/pricing/")
      assert_equal "/pricing/#team", index.url_for(pricing, locale: "en", anchor: "team")
      assert_equal "/fr/pricing/#team", index.url_for(pricing, locale: "fr", anchor: "team")
      assert_equal "Tarifs Loomio", index.localized_title(pricing, locale: "fr")
      assert_equal "Équipe", index.localized_heading_title(pricing, "team", locale: "fr")

      assert_nil index.find_page("policy/terms")
      assert_includes index.corpus_prompt, "=== PAGE: policy/privacy | TITLE: Privacy policy ==="
      assert_includes index.corpus_prompt, "ANCHORS: location-of-data"
    end
  end

  test "indexes website guide pages from public_root" do
    Dir.mktmpdir do |public_dir|
      guide_dir = Pathname(public_dir).join("guides/making-decisions/advice-process")
      guide_dir.mkpath
      guide_dir.join("index.html").write(<<~HTML)
        <!doctype html>
        <html>
          <head><title>Advice process - Loomio</title></head>
          <body>
            <main>
              <article class="prose">
                <h1>Advice process</h1>
                <h2 id="how-it-works">How it works</h2>
                <p>Anyone can make a decision after seeking advice from people affected and people with expertise.</p>
              </article>
            </main>
          </body>
        </html>
      HTML

      index = HelpManualIndex.new(public_root: public_dir)
      guide = index.find_page("guides/making-decisions/advice-process")
      assert_not_nil guide
      assert guide.site?
      assert_equal "Advice process", guide.title
      assert_includes guide.content, "seeking advice from people affected"
      assert_equal "/guides/making-decisions/advice-process/#how-it-works",
        index.url_for(guide, locale: "en", anchor: "how-it-works")
    end
  end

  test "indexes real manual and site screenshots and resolves localized and dark urls" do
    manual_shot = @index.find_screenshot("user_manual/groups/settings/group_profile.png")
    assert_not_nil manual_shot
    assert_includes @index.corpus_prompt, "[SCREENSHOT: user_manual/groups/settings/group_profile.png |"

    en_sources = @index.screenshot_sources(manual_shot, locale: "en")
    assert_equal [ "/docs/en/user_manual/groups/settings/group_profile.png" ], en_sources[:light_urls]
    assert_equal "/docs-screenshots/en/dark/user_manual/groups/settings/group_profile.png", en_sources[:dark_urls].first

    fr_sources = @index.screenshot_sources(manual_shot, locale: "fr")
    assert_equal "/docs-screenshots/fr/user_manual/groups/settings/group_profile.png", fr_sources[:light_urls].first
    assert_equal "/docs/en/user_manual/groups/settings/group_profile.png", fr_sources[:light_urls].last

    Dir.mktmpdir do |public_dir|
      subs_dir = Pathname(public_dir).join("policy/subscriptions")
      subs_dir.mkpath
      subs_dir.join("switch-annual.png").write("fake-png")
      subs_dir.join("index.html").write(<<~HTML)
        <!doctype html>
        <html>
          <body>
            <main>
              <article class="prose">
                <h1>Subscription management</h1>
                <h2 id="switching-from-monthly-to-annual-billing">Switching from monthly to annual billing</h2>
                <p><img src="/policy/subscriptions/switch-annual.png" alt="Switch to annual billing callout"></p>
                <p><img src="/images/brand/logo.png" alt="Loomio logo"></p>
                <p><img src="/policy/subscriptions/missing.png" alt="Missing image"></p>
              </article>
            </main>
          </body>
        </html>
      HTML

      index = HelpManualIndex.new(public_root: public_dir)
      site_shot = index.find_screenshot("policy/subscriptions/switch-annual.png")
      assert_not_nil site_shot
      assert_equal "Switch to annual billing callout", site_shot.alt
      assert_equal "/policy/subscriptions/switch-annual.png", index.screenshot_sources(site_shot)[:url]
      assert_includes index.corpus_prompt, "[SCREENSHOT: policy/subscriptions/switch-annual.png | Switch to annual billing callout]"
      assert_nil index.find_screenshot("images/brand/logo.png")
      assert_nil index.find_screenshot("policy/subscriptions/missing.png")
    end
  end
end
