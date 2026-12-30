# frozen_string_literal: true

# Orchestrates Help Bot requests: enforces availability and per-user rate
# limits, grounds responses via GeminiHelpClient + HelpManualIndex, validates
# citation paths, renders sanitized HTML, and lets users report unsatisfactory
# answers directly to Loomio support via ContactMailer.
class HelpAssistantService
  SOURCES = %w[help sidebar docs].freeze
  QUESTION_LENGTH_MAX = 1_000
  REPORT_NOTE_LENGTH_MAX = 2_000
  HISTORY_TURNS_MAX = 8
  HISTORY_MESSAGE_LENGTH_MAX = 2_000
  CITATIONS_MAX = 5
  HOUR_LIMIT_MAX = 15
  DAY_LIMIT_MAX = 40
  APP_HOUR_LIMIT_MAX = 100
  APP_DAY_LIMIT_MAX = 1_000
  REPORT_HOUR_LIMIT_MAX = 10
  REPORT_TOKEN_TTL = 24.hours
  REPORT_TOKEN_PURPOSE = :help_assistant_report

  class Unavailable < StandardError; end
  class RateLimited < StandardError; end
  class InvalidQuestion < StandardError; end
  class InvalidReportToken < StandardError; end

  Citation = Data.define(:path, :anchor, :title, :section_title, :url)
  Result = Data.define(:answer, :answer_html, :citations, :answered_from_docs, :report_token)

  def self.enabled?
    ENV["LOOMIO_AI_HELP"].present?
  end

  def self.available?
    enabled? && GeminiHelpClient.available?
  end

  def self.ask(question:, actor:, history: [], locale: nil, source: "help", client: nil, manual_index: HelpManualIndex.instance)
    raise Unavailable, "Help Bot is not enabled" unless available?

    cleaned_question = question.to_s.strip
    if cleaned_question.blank? || cleaned_question.length > QUESTION_LENGTH_MAX
      raise InvalidQuestion, "Question must be between 1 and #{QUESTION_LENGTH_MAX} characters"
    end

    enforce_rate_limit!(actor)

    resolved_locale = (locale.presence || actor.locale.presence || "en").to_s.first(16)
    resolved_source = SOURCES.include?(source.to_s) ? source.to_s : "help"
    normalized_history = normalize_history(history)

    help_client = client || GeminiHelpClient.build
    response = help_client.ask(
      question: cleaned_question,
      history: normalized_history,
      locale: resolved_locale,
      manual_index: manual_index
    )

    citations = resolve_citations(response[:citations], locale: resolved_locale, manual_index: manual_index)
    answer_html = render_answer_html(response[:answer])

    question_log = log_question_summary(
      summary: response[:question_summary],
      locale: resolved_locale,
      source: resolved_source,
      cited_paths: citations.map(&:path),
      answered_from_docs: response[:answered_from_docs]
    )

    report_token = sign_report_payload(
      user_id: actor.id,
      question_log_id: question_log&.id,
      question: cleaned_question,
      answer: response[:answer],
      locale: resolved_locale,
      source: resolved_source,
      cited_paths: citations.map(&:path),
      cited_urls: citations.map(&:url),
      answered_from_docs: response[:answered_from_docs]
    )

    Result.new(
      answer: response[:answer],
      answer_html: answer_html,
      citations: citations,
      answered_from_docs: response[:answered_from_docs],
      report_token: report_token
    )
  end

  def self.report_unsatisfactory(token:, actor:, note: nil)
    raise CanCan::AccessDenied unless AppConfig.app_features[:show_contact]

    payload = verify_report_payload(token, actor: actor)
    raise InvalidReportToken, "Invalid or expired report token" unless payload

    unless ThrottleService.can?(key: "help_assistant_report", id: actor.id, max: REPORT_HOUR_LIMIT_MAX, per: "hour")
      raise RateLimited, "Hourly report limit reached"
    end

    cleaned_note = note.to_s.strip.first(REPORT_NOTE_LENGTH_MAX).presence
    subject = "Help Bot report: #{payload['question'].truncate(80)}"
    body = build_report_body(payload: payload, note: cleaned_note)
    details = {
      site: ENV["CANONICAL_HOST"],
      form_type: "Help Bot",
      user_id: actor.id,
      locale: payload["locale"],
      source: payload["source"],
      answered_from_docs: payload["answered_from_docs"] ? "Yes" : "No"
    }.compact

    ContactMailer.contact_message(
      actor.name,
      actor.email,
      subject,
      body,
      details
    ).deliver_later

    if payload["question_log_id"].present?
      HelpBotQuestion.where(id: payload["question_log_id"], reported_at: nil).update_all(reported_at: Time.current)
    end

    true
  end

  def self.report_verifier
    Rails.application.message_verifier(REPORT_TOKEN_PURPOSE)
  end

  def self.sign_report_payload(user_id:, question:, answer:, locale:, source:, cited_paths:, answered_from_docs:, question_log_id: nil, cited_urls: nil)
    payload = {
      "user_id" => user_id,
      "question_log_id" => question_log_id,
      "question" => question.to_s.first(QUESTION_LENGTH_MAX),
      "answer" => answer.to_s,
      "locale" => locale.to_s.first(16),
      "source" => SOURCES.include?(source.to_s) ? source.to_s : "help",
      "cited_paths" => Array(cited_paths).map(&:to_s),
      "cited_urls" => Array(cited_urls).map(&:to_s).presence,
      "answered_from_docs" => answered_from_docs == true
    }.compact

    report_verifier.generate(payload, expires_in: REPORT_TOKEN_TTL, purpose: REPORT_TOKEN_PURPOSE)
  end

  def self.verify_report_payload(token, actor:)
    return nil if token.blank? || actor.nil?

    payload = report_verifier.verified(token.to_s, purpose: REPORT_TOKEN_PURPOSE)
    return nil unless payload.is_a?(Hash) && payload["user_id"] == actor.id

    payload
  end
  private_class_method :verify_report_payload

  def self.build_report_body(payload:, note:)
    sections = []
    sections << "### Additional note from user\n\n#{note}" if note.present?
    sections << "### Question\n\n#{payload['question']}"
    sections << "### Help Bot answer\n\n#{payload['answer']}"
    cited_urls = Array(payload["cited_urls"]).presence ||
      Array(payload["cited_paths"]).map do |path|
        HelpManualIndex.instance.url_for(path, locale: payload["locale"]) || "/docs/#{payload['locale']}/#{path}"
      end
    if cited_urls.present?
      links = cited_urls.uniq.map { |url| "- `#{url}`" }.join("\n")
      sections << "### Cited pages\n\n#{links}"
    end
    sections.join("\n\n")
  end
  private_class_method :build_report_body

  def self.enforce_rate_limit!(actor)
    unless ThrottleService.can?(key: "help_assistant_hour", id: actor.id, max: HOUR_LIMIT_MAX, per: "hour")
      raise RateLimited, "Hourly help limit reached"
    end

    unless ThrottleService.can?(key: "help_assistant_day", id: actor.id, max: DAY_LIMIT_MAX, per: "day")
      raise RateLimited, "Daily help limit reached"
    end

    unless ThrottleService.can?(key: "help_assistant_app_hour", id: "application", max: APP_HOUR_LIMIT_MAX, per: "hour")
      raise RateLimited, "Application hourly help limit reached"
    end

    unless ThrottleService.can?(key: "help_assistant_app_day", id: "application", max: APP_DAY_LIMIT_MAX, per: "day")
      raise RateLimited, "Application daily help limit reached"
    end
  end
  private_class_method :enforce_rate_limit!

  def self.normalize_history(raw_history)
    Array(raw_history).filter_map do |entry|
      next unless entry.respond_to?(:[])

      role = (entry[:role] || entry["role"]).to_s
      next unless %w[user assistant].include?(role)

      content = (entry[:content] || entry["content"]).to_s.strip
      next if content.blank?

      { role: role, content: content.first(HISTORY_MESSAGE_LENGTH_MAX) }
    end.last(HISTORY_TURNS_MAX)
  end
  private_class_method :normalize_history

  def self.resolve_citations(raw_citations, locale:, manual_index:)
    seen = {}
    Array(raw_citations).filter_map do |item|
      page = manual_index.find_page(item[:path])
      next unless page

      anchor = item[:anchor].presence
      heading = manual_index.find_heading(page, anchor)
      valid_anchor = heading&.id
      localized_page_title = manual_index.localized_title(page, locale: locale)
      localized_section = valid_anchor ? manual_index.localized_heading_title(page, valid_anchor, locale: locale) : nil
      section_title = localized_section && localized_section != localized_page_title ? localized_section : nil
      key = [ page.path, valid_anchor ]
      next if seen[key]

      seen[key] = true
      Citation.new(
        path: page.path,
        anchor: valid_anchor,
        title: localized_page_title,
        section_title: section_title,
        url: manual_index.url_for(page, locale: locale, anchor: valid_anchor)
      )
    end.first(CITATIONS_MAX)
  end
  private_class_method :resolve_citations

  def self.log_question_summary(summary:, locale:, source:, cited_paths:, answered_from_docs:)
    cleaned = HelpBotQuestion.sanitize_summary(summary)
    return nil if cleaned.blank?

    HelpBotQuestion.create!(
      summary: cleaned,
      locale: locale,
      source: source,
      cited_paths: cited_paths.uniq,
      answered_from_docs: answered_from_docs == true
    )
  end
  private_class_method :log_question_summary

  def self.render_answer_html(markdown)
    HasRichText.sanitize_html(MarkdownService.render_html(markdown.to_s)).to_s
  end
  private_class_method :render_answer_html
end
