# frozen_string_literal: true

require "test_helper"

class GeminiHelpClientTest < ActiveSupport::TestCase
  test "posts to Gemini API with invariant static system instruction and parses structured JSON" do
    captured_payloads = []
    api_response = {
      candidates: [
        {
          content: {
            parts: [
              {
                text: JSON.generate(
                  answer: "Turn on **Anonymous voting** in poll settings.",
                  citations: [ { path: "user_manual/polls/anonymous_voting", anchor: "" } ],
                  answered_from_docs: true,
                  question_summary: "How to enable anonymous voting on a poll"
                )
              }
            ]
          }
        }
      ]
    }

    stub_request(:post, "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent")
      .with(headers: { "x-goog-api-key" => "test-key" })
      .to_return do |request|
        captured_payloads << JSON.parse(request.body)
        { status: 200, body: JSON.generate(api_response), headers: { "Content-Type" => "application/json" } }
      end

    client = GeminiHelpClient.new(api_key: "test-key", model: "gemini-3.5-flash")
    first = client.ask(question: "How do I make a poll anonymous?", locale: "en", visitor_status: "signed in, already belongs to a group")
    second = client.ask(question: "Comment activer le vote anonyme ?", locale: "fr", visitor_status: "signed out (not logged in; live example groups and free trials are available)")

    assert_equal "Turn on **Anonymous voting** in poll settings.", first[:answer]
    assert_equal true, first[:answered_from_docs]
    assert_equal "How to enable anonymous voting on a poll", first[:question_summary]
    assert_equal [ { path: "user_manual/polls/anonymous_voting", anchor: nil } ], first[:citations]
    assert_equal true, second[:answered_from_docs]

    # System instruction must remain byte-for-byte identical across users,
    # visitor states, and locales so Gemini's implicit prefix caching applies.
    assert_equal captured_payloads[0]["systemInstruction"], captured_payloads[1]["systemInstruction"]
    assert_equal GeminiHelpClient::MAX_OUTPUT_TOKENS, captured_payloads[0].dig("generationConfig", "maxOutputTokens")
    assert_includes captured_payloads[0].dig("systemInstruction", "parts", 0, "text"), "group admin"
    assert_includes captured_payloads[0].dig("systemInstruction", "parts", 0, "text"), "/how-it-works/"
    assert_includes captured_payloads[0].dig("systemInstruction", "parts", 0, "text"), "/try"
    first_turn = captured_payloads[0].dig("contents", 0, "parts", 0, "text")
    assert_includes first_turn, "Visitor status: signed in, already belongs to a group"
    # Non-English turn receives the full locale glossary even without English words in the question.
    french_turn = captured_payloads[1].dig("contents", 0, "parts", 0, "text")
    assert_includes french_turn, "Visitor status: signed out"
    assert_includes french_turn, "Preferred Loomio terms:"
    assert_includes french_turn, "group admin"
  end

  test "raises GeminiHelpClient::Error on non-success HTTP status" do
    stub_request(:post, "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent")
      .to_return(status: 500, body: "Internal error")

    client = GeminiHelpClient.new(api_key: "test-key", model: "gemini-3.5-flash")
    assert_raises(GeminiHelpClient::Error) do
      client.ask(question: "How do polls work?")
    end
  end

  test "raises GeminiHelpClient::Error on invalid JSON content" do
    api_response = {
      candidates: [ { content: { parts: [ { text: "not valid json" } ] } } ]
    }
    stub_request(:post, "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent")
      .to_return(status: 200, body: JSON.generate(api_response))

    client = GeminiHelpClient.new(api_key: "test-key", model: "gemini-3.5-flash")
    assert_raises(GeminiHelpClient::Error) do
      client.ask(question: "How do polls work?")
    end
  end
end
