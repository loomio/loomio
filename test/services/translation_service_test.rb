require 'test_helper'

class TranslationServiceTest < ActiveSupport::TestCase
  setup do
    @old_backend = I18n.backend
    @old_locale = I18n.locale
    @old_enforce = I18n.enforce_available_locales

    I18n.locale = :en
    I18n.backend = I18n::Backend::Simple.new
    I18n.enforce_available_locales = false

    @user = users(:user)
    @group = groups(:group)
  end

  teardown do
    I18n.backend = @old_backend
    I18n.locale = @old_locale
    I18n.enforce_available_locales = @old_enforce
  end

  test "uses Rails I18n translation for known labels and does not call Google Translate" do
    poll = PollService.create(params: {
      title: 'Test Poll',
      poll_type: 'proposal',
      closing_at: 3.days.from_now,
      group_id: @group.id,
      poll_option_names: ['agree', 'disagree']
    }, actor: @user)

    poll_option = poll.poll_options.find_by!(name: 'Agree')

    # Provide translations under a wildcard-able namespace
    I18n.backend.store_translations(:en, poll_proposal_options: { agree: 'Agree' })
    I18n.backend.store_translations(:fr, poll_proposal_options: { agree: "D'accord" })

    # Create a stub that will raise if Google Translate is called
    translate_called = false
    GoogleTranslationClient.stub(:translate_fields, ->(*, **) {
      translate_called = true
      raise "Google Translate should not be called for I18n-known labels"
    }) do
      translation = TranslationService.create(model: poll_option, to: 'fr')

      assert translation.persisted?
      assert_equal 'fr', translation.language
      assert translation.fields['name'].include?('accord'), "Expected translation to include 'accord'"
    end

    assert_equal false, translate_called
  end

  test "falls back to Google Translate for custom field values" do
    poll = PollService.create(params: {
      title: 'Test Poll',
      poll_type: 'proposal',
      closing_at: 3.days.from_now,
      group_id: @group.id,
      poll_option_names: ['agree', 'disagree']
    }, actor: @user)

    poll_option = PollOption.create!(poll: poll, name: 'Plan X')

    # Create a stub that returns translated text and validates arguments
    captured = nil

    GoogleTranslationClient.stub(:translate_fields, ->(fields, to:, html_fields:) {
      captured = { fields: fields, to: to, html_fields: html_fields }
      { 'name' => 'Plan X FR' }
    }) do
      translation = TranslationService.create(model: poll_option, to: 'fr')

      assert translation.persisted?
      assert_equal 'fr', translation.language
      assert_equal 'Plan X FR', translation.fields['name']
      assert_nil translation.fields['meaning']
      assert_nil translation.fields['prompt']
    end

    # Verify Google Translate was called with correct arguments
    assert_equal({ 'name' => 'Plan X' }, captured[:fields])
    assert_equal 'fr', captured[:to]
    assert_equal [], captured[:html_fields]
  end

  test "charges source characters to minute and daily application limits" do
    calls = []

    ThrottleService.stub(:can?, ->(**args) { calls << args; true }) do
      TranslationService.translation_limit!('four')
    end

    assert_equal [
      { key: 'TranslationCharactersMinute', id: 'application', max: 100_000, inc: 4, per: 'minute' },
      { key: 'TranslationCharactersDay', id: 'application', max: 1_000_000, inc: 4, per: 'day' }
    ], calls
  end

  test "charges demo pretranslation to separate demo limits without exhausting user quota" do
    Rails.cache.clear
    old_demo_day = ENV["LOOMIO_DEMO_TRANSLATION_CHARACTERS_DAY_MAX"]
    ENV["LOOMIO_DEMO_TRANSLATION_CHARACTERS_DAY_MAX"] = "5"

    TranslationService.translation_limit!("12345", throttle_scope: :demo)

    error = assert_raises(TranslationService::LimitReached) do
      TranslationService.translation_limit!("1", throttle_scope: :demo)
    end
    assert_equal "Demo translation character limit reached", error.message

    # User translation quota remains completely unaffected
    assert_nothing_raised do
      TranslationService.translation_limit!("user text", throttle_scope: :user)
    end
  ensure
    old_demo_day ? ENV["LOOMIO_DEMO_TRANSLATION_CHARACTERS_DAY_MAX"] = old_demo_day : ENV.delete("LOOMIO_DEMO_TRANSLATION_CHARACTERS_DAY_MAX")
    Rails.cache.clear
  end

  test "stops before calling Google when the application limit is reached" do
    GoogleTranslationClient.stub(:translate_fields, ->(*, **) {
      raise "Google Translate should not be called after reaching the limit"
    }) do
      ThrottleService.stub(:can?, false) do
        error = assert_raises(TranslationService::LimitReached) do
          TranslationService.translated_fields_for(discussions(:discussion), to: 'fr')
        end
        assert_equal "Google Translation application character limit reached", error.message
      end
    end
  end

  test "plain text falls back to source content when the application limit is reached" do
    discussion = discussions(:discussion)

    TranslationService.stub(:show_translation, true) do
      TranslationService.stub(:create, ->(**) { raise TranslationService::LimitReached }) do
        assert_equal discussion.title, TranslationService.plain_text(discussion, :title, @user)
      end
    end
  end

  test "plain text falls back to source content when the translated field is missing" do
    discussion = discussions(:discussion)
    translation = Translation.new(fields: { "description" => "Description traduite" })

    TranslationService.stub(:show_translation, true) do
      TranslationService.stub(:create, translation) do
        assert_equal discussion.title, TranslationService.plain_text(discussion, :title, @user)
      end
    end
  end

  test "available? is true when LOOMIO_GEMINI_API_KEY is set without Google credentials" do
    old_gemini = ENV["LOOMIO_GEMINI_API_KEY"]
    old_google = ENV["TRANSLATE_CREDENTIALS"]
    ENV["LOOMIO_GEMINI_API_KEY"] = "test-gemini-key"
    ENV.delete("TRANSLATE_CREDENTIALS")

    assert TranslationService.available?
  ensure
    old_gemini ? ENV["LOOMIO_GEMINI_API_KEY"] = old_gemini : ENV.delete("LOOMIO_GEMINI_API_KEY")
    old_google ? ENV["TRANSLATE_CREDENTIALS"] = old_google : ENV.delete("TRANSLATE_CREDENTIALS")
  end

  test "uses Gemini when LOOMIO_GEMINI_API_KEY is set and translates all fields in one call" do
    old_gemini = ENV["LOOMIO_GEMINI_API_KEY"]
    ENV["LOOMIO_GEMINI_API_KEY"] = "test-gemini-key"
    discussion = discussions(:discussion)
    captured = nil

    GeminiTranslationClient.stub(:translate_fields, ->(fields, to:, from:, html_fields:) {
      captured = { fields: fields, to: to, from: from, html_fields: html_fields }
      fields.transform_values { |v| "DE: #{v}" }
    }) do
      GoogleTranslationClient.stub(:translate_fields, ->(*, **) { flunk("Google Translate should not be called when Gemini succeeds") }) do
        result = TranslationService.translated_fields_for(discussion, to: "de")
        assert_equal "DE: #{discussion.title}", result["title"]
        assert_includes captured[:html_fields], "description"
        assert_equal "de", captured[:to]
      end
    end
  ensure
    old_gemini ? ENV["LOOMIO_GEMINI_API_KEY"] = old_gemini : ENV.delete("LOOMIO_GEMINI_API_KEY")
  end

  test "falls back to Google Translate when Gemini fails and Google credentials exist" do
    old_gemini = ENV["LOOMIO_GEMINI_API_KEY"]
    old_google = ENV["TRANSLATE_CREDENTIALS"]
    ENV["LOOMIO_GEMINI_API_KEY"] = "test-gemini-key"
    ENV["TRANSLATE_CREDENTIALS"] = '{"type":"service_account"}'
    discussion = discussions(:discussion)

    GeminiTranslationClient.stub(:translate_fields, ->(*, **) { raise GeminiTranslationClient::Error, "timeout" }) do
      GoogleTranslationClient.stub(:translate_fields, ->(fields, **) { fields.transform_values { |text| "FALLBACK: #{text}" } }) do
        result = TranslationService.translated_fields_for(discussion, to: "fr")
        assert_equal "FALLBACK: #{discussion.title}", result["title"]
      end
    end
  ensure
    old_gemini ? ENV["LOOMIO_GEMINI_API_KEY"] = old_gemini : ENV.delete("LOOMIO_GEMINI_API_KEY")
    old_google ? ENV["TRANSLATE_CREDENTIALS"] = old_google : ENV.delete("TRANSLATE_CREDENTIALS")
  end

  test "GeminiTranslationClient builds prompt with glossary style and matching terms" do
    client = GeminiTranslationClient.new(api_key: "test-key")
    prompt = client.send(
      :system_prompt,
      to: "de",
      from: "en",
      fields: { "title" => "Vote on this proposal and record the outcome" },
      html_fields: [ "description" ]
    )

    assert_includes prompt, "German (de)"
    assert_includes prompt, "informally with du"
    assert_includes prompt, "Loomio terminology glossary"
    assert_includes prompt, "Fields containing HTML (description)"
  end

  test "GeminiTranslationClient fails explicitly when Vertex AI credentials lack a location" do
    client = GeminiTranslationClient.new(
      vertex_credentials: '{"type":"service_account","project_id":"demo"}',
      location: nil
    )

    error = assert_raises(GeminiTranslationClient::Error) do
      client.translate_fields({ "title" => "Hello" }, to: "de", from: "en")
    end

    assert_equal "LOOMIO_VERTEXAI_LOCATION must be set when using Vertex AI credentials", error.message
  end

  test "maps Norwegian Bokmal (nb) and Nynorsk (nn) to Google Translate code no" do
    assert_equal "no", TranslationService.locale_for_google("nb")
    assert_equal "no", TranslationService.locale_for_google("nb-NO")
    assert_equal "no", TranslationService.locale_for_google("nn")
    assert TranslationService.supported_locale?("nb")
  end

  test "sanitizes HTML fields returned by external translation providers while keeping plain text intact" do
    old_gemini = ENV["LOOMIO_GEMINI_API_KEY"]
    ENV["LOOMIO_GEMINI_API_KEY"] = "test-gemini-key"
    discussion = discussions(:discussion)

    GeminiTranslationClient.stub(:translate_fields, ->(_fields, **) {
      {
        "title" => "Research & Development",
        "description" => '<p>Hallo <span data-mention-id="alice">@Alice</span></p>' \
                         '<img src="x" onerror="alert(1)">' \
                         '<script>alert(1)</script>' \
                         '<a href="javascript:alert(1)">bad</a>' \
                         '<a href="https://example.com">good</a>'
      }
    }) do
      result = TranslationService.translated_fields_for(discussion, to: "de")
      assert_equal "Research & Development", result["title"]
      assert_includes result["description"], 'data-mention-id="alice"'
      assert_includes result["description"], 'rel="nofollow ugc noreferrer noopener"'
      assert_not_includes result["description"], 'target="_blank"'
      assert_not_includes result["description"], "onerror"
      assert_not_includes result["description"], "<script"
      assert_not_includes result["description"], "javascript:"
    end
  ensure
    old_gemini ? ENV["LOOMIO_GEMINI_API_KEY"] = old_gemini : ENV.delete("LOOMIO_GEMINI_API_KEY")
  end

  test "GoogleTranslationClient translates text and html fields via v2 REST API" do
    requests = []
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.post("/language/translate/v2") do |env|
        body = JSON.parse(env.body)
        requests << { headers: env.request_headers, body: body }
        translated = "#{body["format"]}:#{body["target"]}:#{body["q"].first}"
        [ 200, { "Content-Type" => "application/json" }, JSON.generate(data: { translations: [ { translatedText: translated } ] }) ]
      end
    end
    connection = Faraday.new { |builder| builder.adapter(:test, stubs) }
    authorizer = Object.new
    token_fetches = 0
    authorizer.define_singleton_method(:fetch_access_token!) do
      token_fetches += 1
      { "access_token" => "test-token" }
    end

    client = GoogleTranslationClient.new(credentials: '{"type":"service_account"}', connection: connection)
    client.stub(:authorizer, authorizer) do
      result = client.translate_fields(
        { "title" => "Hello", "description" => "<p>World</p>" },
        to: "fr",
        html_fields: [ "description" ]
      )

      assert_equal({ "title" => "text:fr:Hello", "description" => "html:fr:<p>World</p>" }, result)
    end

    assert_equal 1, token_fetches
    assert_equal "Bearer test-token", requests.first[:headers]["Authorization"]
    assert_equal({ "q" => [ "Hello" ], "target" => "fr", "format" => "text" }, requests.first[:body])
    assert_equal({ "q" => [ "<p>World</p>" ], "target" => "fr", "format" => "html" }, requests.last[:body])
  end

  test "GoogleTranslationClient raises Error on non-success HTTP status" do
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.post("/language/translate/v2") { [ 503, {}, "unavailable" ] }
    end
    connection = Faraday.new { |builder| builder.adapter(:test, stubs) }
    authorizer = Object.new
    authorizer.define_singleton_method(:fetch_access_token!) { { "access_token" => "test-token" } }

    client = GoogleTranslationClient.new(credentials: '{"type":"service_account"}', connection: connection)
    client.stub(:authorizer, authorizer) do
      error = assert_raises(GoogleTranslationClient::Error) do
        client.translate("Hello", to: "fr")
      end
      assert_equal "Google Translate HTTP 503", error.message
    end
  end

  test "GoogleTranslationClient fails explicitly when credentials are missing or invalid" do
    missing = assert_raises(GoogleTranslationClient::Error) do
      GoogleTranslationClient.new(credentials: nil).translate("Hello", to: "fr")
    end
    assert_equal "TRANSLATE_CREDENTIALS must be set", missing.message

    invalid = assert_raises(GoogleTranslationClient::Error) do
      GoogleTranslationClient.new(credentials: "{not-json").translate("Hello", to: "fr")
    end
    assert_includes invalid.message, "Invalid TRANSLATE_CREDENTIALS"
  end

  test "formatted_text sanitizes cached translations containing unsafe HTML" do
    discussion = discussions(:discussion)
    translation = Translation.new(
      fields: {
        "description" => '<p>Bonjour</p><img src="x" onerror="alert(1)"><script>alert(1)</script>'
      }
    )

    TranslationService.stub(:show_translation, true) do
      TranslationService.stub(:create, translation) do
        rendered = TranslationService.formatted_text(discussion, :description, @user)
        assert_includes rendered, "Bonjour"
        assert_not_includes rendered, "onerror"
        assert_not_includes rendered, "<script"
      end
    end
  end
end
