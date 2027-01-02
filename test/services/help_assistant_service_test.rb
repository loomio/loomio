# frozen_string_literal: true

require "test_helper"

class HelpAssistantServiceTest < ActiveSupport::TestCase
  include ActionMailer::TestHelper

  FakeClient = Struct.new(:response) do
    def ask(**)
      response
    end
  end

  setup do
    @user = users(:user)
    @other_user = users(:admin)
    @previous_flag = ENV["LOOMIO_AI_HELP"]
    @previous_key = ENV["LOOMIO_GEMINI_API_KEY"]
    @previous_contact = ENV["FEATURES_SHOW_CONTACT"]
    ENV["LOOMIO_AI_HELP"] = "1"
    ENV["LOOMIO_GEMINI_API_KEY"] = "test-key"
    ENV["FEATURES_SHOW_CONTACT"] = "1"
    ThrottleService.reset!("hour")
    ThrottleService.reset!("day")
  end

  teardown do
    ENV["LOOMIO_AI_HELP"] = @previous_flag
    ENV["LOOMIO_GEMINI_API_KEY"] = @previous_key
    ENV["FEATURES_SHOW_CONTACT"] = @previous_contact
  end

  test "validates and localizes citations, logs PII-free summary, and stamps reported_at when emailed" do
    fake_client = FakeClient.new(
      {
        answer: "Use **Envoyer des invitations par e-mail**.<script>alert(1)</script>",
        citations: [
          { path: "user_manual/groups/member_management", anchor: "made-up-anchor" },
          { path: "user_manual/does/not/exist", anchor: nil },
          { path: "user_manual/groups/member_management", anchor: "send-invitations-via-email" }
        ],
        answered_from_docs: true,
        question_summary: "How to invite members to a group (contact alice@example.org)"
      }
    )

    result = nil
    assert_difference "HelpBotQuestion.count", 1 do
      assert_enqueued_emails 0 do
        result = HelpAssistantService.ask(
          question: "Comment inviter des membres dans mon groupe ?",
          locale: "fr",
          source: "docs",
          conversation_id: "conv-1234-abcd",
          actor: @user,
          client: fake_client
        )
      end
    end

    assert_equal 2, result.citations.size
    assert_equal "user_manual/groups/member_management", result.citations.first.path
    assert_equal "Membres", result.citations.first.title
    assert_nil result.citations.first.anchor
    assert_nil result.citations.first.section_title
    assert_equal "/docs/fr/user_manual/groups/member_management", result.citations.first.url

    assert_equal "send-invitations-via-email", result.citations.second.anchor
    assert_equal "Membres", result.citations.second.title
    assert_equal "Envoyer des invitations par e-mail", result.citations.second.section_title
    assert_equal "/docs/fr/user_manual/groups/member_management#send-invitations-via-email", result.citations.second.url

    assert_includes result.answer_html, "<strong>Envoyer des invitations par e-mail</strong>"
    refute_includes result.answer_html, "<script>"

    log = HelpBotQuestion.order(:id).last
    assert_equal "How to invite members to a group (contact [email])", log.summary
    assert_equal "Comment inviter des membres dans mon groupe ?", log.question
    assert_equal "Use **Envoyer des invitations par e-mail**.<script>alert(1)</script>", log.answer
    assert_equal "conv-1234-abcd", log.conversation_id
    assert_equal 1, log.turn_number
    assert_equal "fr", log.locale
    assert_equal "docs", log.source
    assert_equal [ "user_manual/groups/member_management" ], log.cited_paths
    assert_equal true, log.answered_from_docs
    assert_nil log.reported_at

    assert_emails 1 do
      perform_enqueued_jobs do
        HelpAssistantService.report_unsatisfactory(
          token: result.report_token,
          actor: @user,
          note: "I could not find this setting on mobile."
        )
      end
    end

    assert_not_nil log.reload.reported_at

    mail = ActionMailer::Base.deliveries.last
    mail_body = mail.html_part ? mail.html_part.body.decoded : mail.body.decoded
    assert_equal [ @user.email ], mail.reply_to
    assert_includes mail.subject, "Help Bot support:"
    assert_includes mail_body, "Comment inviter des membres dans mon groupe ?"
    assert_includes mail_body, "I could not find this setting on mobile."
    assert_includes mail_body, "/docs/fr/user_manual/groups/member_management"
  end

  test "records turn_number from conversation history and ignores malformed conversation_id" do
    fake_client = FakeClient.new(
      {
        answer: "Use the Advice proposal template.",
        citations: [],
        answered_from_docs: true,
        question_summary: "Choosing a proposal template"
      }
    )

    HelpAssistantService.ask(
      question: "Which proposal template should we use for advice?",
      history: [
        { role: "user", content: "What proposal templates exist?" },
        { role: "assistant", content: "Sense check, Advice, Consent, Consensus, and Majority." }
      ],
      conversation_id: "550e8400-e29b-41d4-a716-446655440000",
      actor: @user,
      client: fake_client
    )

    second_turn = HelpBotQuestion.order(:id).last
    assert_equal "550e8400-e29b-41d4-a716-446655440000", second_turn.conversation_id
    assert_equal 2, second_turn.turn_number
    assert_equal "Which proposal template should we use for advice?", second_turn.question
    assert_equal "Use the Advice proposal template.", second_turn.answer

    HelpAssistantService.ask(
      question: "How do I export votes?",
      conversation_id: "bad id with spaces!",
      actor: @user,
      client: fake_client
    )

    sanitized = HelpBotQuestion.order(:id).last
    assert_nil sanitized.conversation_id
    assert_equal 1, sanitized.turn_number
  end

  test "supports signed-out questions and signed-out support enquiries with name and email" do
    fake_client = FakeClient.new(
      {
        answer: "Loomio offers monthly and annual plans.",
        citations: [],
        answered_from_docs: true,
        question_summary: "Pricing plans overview"
      }
    )

    result = HelpAssistantService.ask(
      question: "What does Loomio cost?",
      locale: "en",
      source: "docs",
      actor: nil,
      client_ip: "203.0.113.10",
      client: fake_client
    )

    assert_raises(HelpAssistantService::InvalidReportContact) do
      HelpAssistantService.report_unsatisfactory(
        token: result.report_token,
        actor: nil,
        client_ip: "203.0.113.10",
        name: "Visitor",
        email: "not-an-email"
      )
    end

    assert_emails 1 do
      perform_enqueued_jobs do
        HelpAssistantService.report_unsatisfactory(
          token: result.report_token,
          actor: nil,
          client_ip: "203.0.113.10",
          name: "Alex Visitor",
          email: "alex@example.org",
          note: "Do you have non-profit pricing?"
        )
      end
    end

    mail = ActionMailer::Base.deliveries.last
    mail_body = mail.html_part ? mail.html_part.body.decoded : mail.body.decoded
    assert_equal [ "alex@example.org" ], mail.reply_to
    assert_includes mail.subject, "Help Bot support:"
    assert_includes mail_body, "What does Loomio cost?"
    assert_includes mail_body, "Do you have non-profit pricing?"
  end

  test "passes visitor status reflecting sign-in and group membership to the client" do
    captured = []
    capturing_client = Object.new
    capturing_client.define_singleton_method(:ask) do |**kwargs|
      captured << kwargs[:visitor_status]
      { answer: "Ok.", citations: [], answered_from_docs: true, question_summary: "Status check" }
    end

    previous_public_demos = ENV["LOOMIO_PUBLIC_DEMO_GROUPS"]
    ENV["LOOMIO_PUBLIC_DEMO_GROUPS"] = "1"
    begin
      HelpAssistantService.ask(question: "Demo?", actor: nil, client_ip: "203.0.113.11", client: capturing_client)

      groupless_user = User.create!(name: "New Person", email: "new-person-help@example.org", username: "new_person_help")
      HelpAssistantService.ask(question: "Start?", actor: groupless_user, client: capturing_client)

      HelpAssistantService.ask(question: "Poll?", actor: @user, client: capturing_client)
    ensure
      ENV["LOOMIO_PUBLIC_DEMO_GROUPS"] = previous_public_demos
    end

    assert_includes captured[0], "signed out"
    assert_includes captured[0], "live example groups"
    assert_includes captured[1], "does not belong to any group yet"
    assert_includes captured[1], "live example groups"
    assert_equal "signed in, already belongs to a group", captured[2]
  end

  test "prevents signed-out callers from using a signed-in user's report token" do
    token = HelpAssistantService.sign_report_payload(
      user_id: @user.id,
      question: "How do polls work?",
      answer: "Create a poll.",
      locale: "en",
      source: "help",
      cited_paths: [],
      answered_from_docs: true
    )

    assert_raises(HelpAssistantService::InvalidReportToken) do
      HelpAssistantService.report_unsatisfactory(
        token: token,
        actor: nil,
        client_ip: "203.0.113.10",
        name: "Attacker",
        email: "attacker@example.org"
      )
    end
  end

  test "resolves site page citations and includes their real urls in support reports" do
    Dir.mktmpdir do |public_dir|
      privacy_dir = Pathname(public_dir).join("policy/privacy")
      privacy_dir.mkpath
      privacy_dir.join("index.html").write(<<~HTML)
        <!doctype html>
        <html>
          <body>
            <main>
              <article class="prose">
                <h1>Privacy policy</h1>
                <h2 id="location-of-data">Location of data</h2>
                <p>Hosted in Germany (EU).</p>
              </article>
            </main>
          </body>
        </html>
      HTML

      manual_index = HelpManualIndex.new(public_root: public_dir)
      fake_client = FakeClient.new(
        {
          answer: "loomio.com is hosted in Germany (EU).",
          citations: [ { path: "policy/privacy", anchor: "location-of-data" } ],
          answered_from_docs: true,
          question_summary: "Where Loomio stores data"
        }
      )

      result = HelpAssistantService.ask(
        question: "Where does Loomio keep data?",
        locale: "en",
        source: "help",
        actor: @user,
        client: fake_client,
        manual_index: manual_index
      )

      assert_equal 1, result.citations.size
      assert_equal "policy/privacy", result.citations.first.path
      assert_equal "Privacy policy", result.citations.first.title
      assert_equal "Location of data", result.citations.first.section_title
      assert_equal "/policy/privacy/#location-of-data", result.citations.first.url

      assert_emails 1 do
        perform_enqueued_jobs do
          HelpAssistantService.report_unsatisfactory(token: result.report_token, actor: @user)
        end
      end

      mail = ActionMailer::Base.deliveries.last
      mail_body = mail.html_part ? mail.html_part.body.decoded : mail.body.decoded
      assert_includes mail_body, "/policy/privacy/#location-of-data"
      refute_includes mail_body, "/docs/en/policy/privacy"
    end
  end

  test "renders validated inline screenshots inside numbered steps and strips invented keys" do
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
              </article>
            </main>
          </body>
        </html>
      HTML

      manual_index = HelpManualIndex.new(public_root: public_dir)
      fake_client = FakeClient.new(
        {
          answer: <<~MD,
            1. Open **Settings → Manage Subscription**.

            [[screenshot:policy/subscriptions/switch-annual.png]]

            2. Confirm payment.

            [[screenshot:does/not/exist.png]]
          MD
          citations: [ { path: "policy/subscriptions", anchor: "switching-from-monthly-to-annual-billing" } ],
          answered_from_docs: true,
          question_summary: "How to switch from monthly to annual billing"
        }
      )

      result = HelpAssistantService.ask(
        question: "How do we switch from monthly to annual?",
        locale: "en",
        source: "help",
        actor: @user,
        client: fake_client,
        manual_index: manual_index
      )

      assert_equal 1, result.screenshots.size
      assert_equal "policy/subscriptions/switch-annual.png", result.screenshots.first.key
      assert_equal "/policy/subscriptions/switch-annual.png", result.screenshots.first.url
      assert_includes result.answer_html, 'class="help-assistant-screenshot"'
      assert_includes result.answer_html, 'src="/policy/subscriptions/switch-annual.png"'
      assert_equal 1, result.answer_html.scan("<ol>").size
      refute_includes result.answer_html, "does/not/exist.png"
      refute_includes result.answer, "[[screenshot:"
    end
  end

  test "rejects tampered or another user's report token" do
    token = HelpAssistantService.sign_report_payload(
      user_id: @user.id,
      question: "How do polls work?",
      answer: "Create a poll.",
      locale: "en",
      source: "help",
      cited_paths: [],
      answered_from_docs: true
    )

    assert_raises(HelpAssistantService::InvalidReportToken) do
      HelpAssistantService.report_unsatisfactory(token: "not-a-valid-token", actor: @user)
    end

    assert_raises(HelpAssistantService::InvalidReportToken) do
      HelpAssistantService.report_unsatisfactory(token: token, actor: @other_user)
    end
  end

  test "denies report when contact feature is disabled" do
    ENV.delete("FEATURES_SHOW_CONTACT")
    token = HelpAssistantService.sign_report_payload(
      user_id: @user.id,
      question: "How do polls work?",
      answer: "Create a poll.",
      locale: "en",
      source: "help",
      cited_paths: [],
      answered_from_docs: true
    )

    assert_raises(CanCan::AccessDenied) do
      HelpAssistantService.report_unsatisfactory(token: token, actor: @user)
    end
  end

  test "raises Unavailable when LOOMIO_AI_HELP is not set" do
    ENV.delete("LOOMIO_AI_HELP")

    assert_raises(HelpAssistantService::Unavailable) do
      HelpAssistantService.ask(question: "How do polls work?", actor: @user)
    end
  end

  test "raises InvalidQuestion when blank or too long" do
    assert_raises(HelpAssistantService::InvalidQuestion) do
      HelpAssistantService.ask(question: "   ", actor: @user)
    end

    assert_raises(HelpAssistantService::InvalidQuestion) do
      HelpAssistantService.ask(question: "a" * 1_001, actor: @user)
    end
  end

  test "raises RateLimited when per-user or app-wide throttle is exhausted" do
    ThrottleService.stub(:can?, false) do
      assert_raises(HelpAssistantService::RateLimited) do
        HelpAssistantService.ask(question: "How do polls work?", actor: @user)
      end
    end

    app_limit_only = lambda do |key:, **|
      key != "help_assistant_app_day"
    end
    ThrottleService.stub(:can?, app_limit_only) do
      assert_raises(HelpAssistantService::RateLimited) do
        HelpAssistantService.ask(question: "How do polls work?", actor: @user)
      end
    end
  end
end
