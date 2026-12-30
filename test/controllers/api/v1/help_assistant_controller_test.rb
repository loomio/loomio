# frozen_string_literal: true

require "test_helper"

class Api::V1::HelpAssistantControllerTest < ActionController::TestCase
  include ActionMailer::TestHelper

  setup do
    @user = users(:user)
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

  test "show reports availability and auth state" do
    get :show
    assert_response :success
    assert_equal true, response.parsed_body["available"]
    assert_equal false, response.parsed_body["signed_in"]

    sign_in @user
    get :show
    assert_response :success
    assert_equal true, response.parsed_body["signed_in"]
  end

  test "messages requires a signed-in user" do
    post :messages, params: { question: "How do polls work?" }
    assert_response :unauthorized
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

    HelpAssistantService.stub(:ask, result) do
      post :messages, params: { question: "How do anonymous polls work?", source: "sidebar" }
    end

    assert_response :success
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
