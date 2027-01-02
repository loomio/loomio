# frozen_string_literal: true

require "test_helper"

class Api::V1::HelpAssistantControllerTest < ActionController::TestCase
  include ActionMailer::TestHelper

  setup do
    @user = users(:user)
    @previous_flag = ENV["LOOMIO_AI_HELP"]
    @previous_public_flag = ENV["LOOMIO_PUBLIC_AI_HELP"]
    @previous_key = ENV["LOOMIO_GEMINI_API_KEY"]
    @previous_contact = ENV["FEATURES_SHOW_CONTACT"]
    @previous_turnstile_secret = ENV["TURNSTILE_SECRET_KEY"]
    ENV["LOOMIO_AI_HELP"] = "1"
    ENV.delete("LOOMIO_PUBLIC_AI_HELP")
    ENV["LOOMIO_GEMINI_API_KEY"] = "test-key"
    ENV["FEATURES_SHOW_CONTACT"] = "1"
    ENV.delete("TURNSTILE_SECRET_KEY")
    ThrottleService.reset!("hour")
    ThrottleService.reset!("day")
  end

  teardown do
    ENV["LOOMIO_AI_HELP"] = @previous_flag
    ENV["LOOMIO_PUBLIC_AI_HELP"] = @previous_public_flag
    ENV["LOOMIO_GEMINI_API_KEY"] = @previous_key
    ENV["FEATURES_SHOW_CONTACT"] = @previous_contact
    ENV["TURNSTILE_SECRET_KEY"] = @previous_turnstile_secret
  end

  test "show reports availability, public flag, and auth state" do
    get :show
    assert_response :success
    assert_equal true, response.parsed_body["available"]
    assert_equal false, response.parsed_body["public_available"]
    assert_equal false, response.parsed_body["signed_in"]

    ENV["LOOMIO_PUBLIC_AI_HELP"] = "1"
    get :show
    assert_response :success
    assert_equal true, response.parsed_body["public_available"]

    sign_in @user
    get :show
    assert_response :success
    assert_equal true, response.parsed_body["signed_in"]
  end

  test "messages requires a signed-in user unless public AI help is enabled" do
    post :messages, params: { question: "How do polls work?" }
    assert_response :unauthorized
  end

  test "public messages enforces Turnstile once, caches verification in signed cookie, and supports signed-out support enquiries" do
    ENV["LOOMIO_PUBLIC_AI_HELP"] = "1"
    ENV["TURNSTILE_SECRET_KEY"] = "test-secret"

    result = HelpAssistantService::Result.new(
      answer: "Use proposals for consensus.",
      answer_html: "<p>Use proposals for consensus.</p>",
      citations: [],
      answered_from_docs: true,
      report_token: HelpAssistantService.sign_report_payload(
        user_id: nil,
        public_access: true,
        question: "How do proposals work?",
        answer: "Use proposals for consensus.",
        locale: "en",
        source: "docs",
        cited_paths: [],
        answered_from_docs: true
      )
    )

    TurnstileService.stub(:verify, false) do
      post :messages, params: { question: "How do proposals work?" }
      assert_response :forbidden
      assert_equal true, response.parsed_body["turnstile_required"]
    end

    TurnstileService.stub(:verify, true) do
      HelpAssistantService.stub(:ask, result) do
        post :messages, params: { question: "How do proposals work?", turnstile_token: "good-token", source: "docs" }
        assert_response :success
        assert_equal "<p>Use proposals for consensus.</p>", response.parsed_body["answer_html"]
      end
    end

    # Follow-up message and support enquiry reuse the signed verification cookie without re-verifying Turnstile.
    TurnstileService.stub(:verify, ->(*_args) { raise "Turnstile should not be called again" }) do
      HelpAssistantService.stub(:ask, result) do
        post :messages, params: { question: "Can I add deadlines?" }
        assert_response :success
      end

      assert_enqueued_emails 1 do
        post :report, params: {
          report_token: result.report_token,
          name: "Alex Visitor",
          email: "alex@example.org",
          note: "Need help with pricing"
        }
        assert_response :success
        assert_equal true, response.parsed_body["reported"]
      end
    end
  end

  test "messages returns service unavailable when disabled" do
    sign_in @user
    ENV.delete("LOOMIO_AI_HELP")

    post :messages, params: { question: "How do polls work?" }
    assert_response :service_unavailable
  end

  test "messages returns answer, citations, and report token for signed-in user" do
    sign_in @user
    result = HelpAssistantService::Result.new(
      answer: "Use anonymous voting.",
      answer_html: "<p>Use anonymous voting.</p>",
      citations: [
        HelpAssistantService::Citation.new(
          path: "user_manual/polls/anonymous_voting",
          anchor: "how-it-works",
          title: "Anonymous voting",
          section_title: "How it works",
          url: "/docs/en/user_manual/polls/anonymous_voting#how-it-works"
        )
      ],
      answered_from_docs: true,
      report_token: "signed-token"
    )

    captured_kwargs = nil
    stub_ask = lambda do |**kwargs|
      captured_kwargs = kwargs
      result
    end

    HelpAssistantService.stub(:ask, stub_ask) do
      post :messages, params: {
        question: "How do anonymous polls work?",
        source: "sidebar",
        conversation_id: "550e8400-e29b-41d4-a716-446655440000"
      }
    end

    assert_response :success
    assert_equal "550e8400-e29b-41d4-a716-446655440000", captured_kwargs[:conversation_id]
    assert_equal "<p>Use anonymous voting.</p>", response.parsed_body["answer_html"]
    assert_equal true, response.parsed_body["answered_from_docs"]
    assert_equal "signed-token", response.parsed_body["report_token"]
    assert_equal 1, response.parsed_body["citations"].size
    assert_equal "Anonymous voting", response.parsed_body["citations"].first["title"]
  end

  test "messages returns too many requests when throttled" do
    sign_in @user

    HelpAssistantService.stub(:ask, ->(**) { raise HelpAssistantService::RateLimited }) do
      post :messages, params: { question: "How do polls work?" }
    end

    assert_response :too_many_requests
  end

  test "report requires sign-in, emails support on valid token, and rejects invalid tokens" do
    token = HelpAssistantService.sign_report_payload(
      user_id: @user.id,
      question: "How do I vote?",
      answer: "Open the poll and choose an option.",
      locale: "en",
      source: "help",
      cited_paths: [],
      answered_from_docs: true
    )

    assert_enqueued_emails 0 do
      post :report, params: { report_token: token }
      assert_response :unauthorized
    end

    sign_in @user
    assert_enqueued_emails 1 do
      post :report, params: { report_token: token, note: "Wanted mobile steps" }
      assert_response :success
      assert_equal true, response.parsed_body["reported"]
    end

    assert_enqueued_emails 0 do
      post :report, params: { report_token: "bad-token" }
      assert_response :unprocessable_entity
    end
  end
end
