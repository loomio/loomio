# frozen_string_literal: true

require "test_helper"

class Admin::HelpQuestionsControllerTest < ActionController::TestCase
  setup do
    @admin = users(:admin)
    @answered = HelpBotQuestion.create!(
      summary: "How to enable anonymous voting on a poll",
      question: "Comment activer le vote anonyme dans un sondage ?",
      answer: "Open poll settings and select Anonymous voting.",
      conversation_id: "conv-alpha-1",
      turn_number: 1,
      locale: "fr",
      source: "docs",
      cited_paths: [ "user_manual/polls/anonymous_voting" ],
      answered_from_docs: true
    )
    @followup = HelpBotQuestion.create!(
      summary: "Can admins see anonymous voters",
      question: "Est-ce que les admins peuvent voir qui a voté ?",
      answer: "No, anonymous votes cannot be linked back to voters.",
      conversation_id: "conv-alpha-1",
      turn_number: 2,
      locale: "fr",
      source: "docs",
      cited_paths: [ "user_manual/polls/anonymous_voting" ],
      answered_from_docs: true
    )
    @unanswered = HelpBotQuestion.create!(
      summary: "How to download a VAT invoice",
      question: "Where do I download our EU VAT receipt?",
      answer: "This isn't covered in the documentation.",
      conversation_id: "conv-beta-2",
      turn_number: 1,
      locale: "en",
      source: "sidebar",
      answered_from_docs: false,
      reported_at: Time.current
    )
  end

  test "only instance admins can view or export help questions" do
    [ nil, users(:user) ].each do |user|
      user ? sign_in(user) : sign_out
      get :index
      assert_redirected_to dashboard_path

      get :index, format: :csv
      assert_redirected_to dashboard_path
    end
  end

  test "admin can filter summaries, search raw Q&A, view a conversation, and export CSV" do
    sign_in @admin

    get :index
    assert_response :success
    assert_includes response.body, @answered.summary
    assert_includes response.body, @answered.question
    assert_includes response.body, @unanswered.summary

    get :index, params: { status: "unanswered" }
    assert_includes response.body, @unanswered.summary
    refute_includes response.body, @answered.summary

    get :index, params: { status: "reported" }
    assert_includes response.body, @unanswered.summary
    refute_includes response.body, @answered.summary

    get :index, params: { locale: "fr" }
    assert_includes response.body, @answered.summary
    refute_includes response.body, @unanswered.summary

    get :index, params: { q: "EU VAT receipt" }
    assert_includes response.body, @unanswered.summary
    refute_includes response.body, @answered.summary

    get :index, params: { conversation_id: "conv-alpha-1" }
    assert_includes response.body, @answered.summary
    assert_includes response.body, @followup.summary
    refute_includes response.body, @unanswered.summary
    assert_operator response.body.index(@answered.summary), :<, response.body.index(@followup.summary)

    get :index, format: :csv
    assert_response :success
    assert_equal "text/csv; charset=utf-8", response.content_type
    assert_includes response.body, "asked_at,conversation_id,turn_number,summary,question,answer,answered_from_docs"
    assert_includes response.body, @answered.question
    assert_includes response.body, @answered.answer
    assert_includes response.body, @unanswered.summary
  end
end
