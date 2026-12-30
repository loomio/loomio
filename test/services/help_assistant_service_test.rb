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
    assert_includes mail.subject, "Help Bot report:"
    assert_includes mail_body, "Comment inviter des membres dans mon groupe ?"
    assert_includes mail_body, "I could not find this setting on mobile."
    assert_includes mail_body, "/docs/fr/user_manual/groups/member_management"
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
