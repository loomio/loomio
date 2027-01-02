# frozen_string_literal: true

# Orchestrates Help Bot requests: enforces availability and per-user/per-IP
# rate limits, grounds responses via GeminiHelpClient + HelpManualIndex,
# validates citation paths, renders sanitized HTML, and lets signed-in or
# signed-out users escalate unsatisfactory answers to Loomio support via
# ContactMailer.
class HelpAssistantService
  SOURCES = %w[help sidebar docs].freeze
  QUESTION_LENGTH_MAX = 1_000
  REPORT_NOTE_LENGTH_MAX = 2_000
  REPORT_NAME_LENGTH_MAX = 100
  REPORT_EMAIL_LENGTH_MAX = 254
  HISTORY_TURNS_MAX = 8
  HISTORY_MESSAGE_LENGTH_MAX = 2_000
  CITATIONS_MAX = 5
  SCREENSHOTS_MAX = 3
  SCREENSHOT_TOKEN_PATTERN = /\[\[screenshot:([^\]]+)\]\]/i
  SCREENSHOT_PLACEHOLDER_PREFIX = "LOOMIOHELPBOTSCREENSHOTSLOT"
  HOUR_LIMIT_MAX = 15
  DAY_LIMIT_MAX = 40
  PUBLIC_HOUR_LIMIT_MAX = 10
  PUBLIC_DAY_LIMIT_MAX = 25
  APP_HOUR_LIMIT_MAX = 100
  APP_DAY_LIMIT_MAX = 1_000
  REPORT_HOUR_LIMIT_MAX = 10
  PUBLIC_REPORT_HOUR_LIMIT_MAX = 5
  REPORT_TOKEN_TTL = 24.hours
  REPORT_TOKEN_PURPOSE = :help_assistant_report

  class Unavailable < StandardError; end
  class RateLimited < StandardError; end
  class InvalidQuestion < StandardError; end
  class InvalidReportToken < StandardError; end
  class InvalidReportContact < StandardError; end

  Citation = Data.define(:path, :anchor, :title, :section_title, :url)
  Screenshot = Data.define(:key, :alt, :url, :light_urls, :dark_urls, :page_path, :page_url)
  Result = Data.define(:answer, :answer_html, :citations, :screenshots, :answered_from_docs, :report_token) do
    def initialize(answer:, answer_html:, citations:, answered_from_docs:, report_token:, screenshots: [])
      super
    end
  end

  def self.enabled?
    ENV["LOOMIO_AI_HELP"].present?
  end

  def self.available?
    enabled? && GeminiHelpClient.available?
  end

  def self.public_available?
    available? && ENV["LOOMIO_PUBLIC_AI_HELP"].present?
  end

  def self.ask(question:, actor: nil, client_ip: nil, history: [], locale: nil, source: "help", conversation_id: nil, client: nil, manual_index: HelpManualIndex.instance)
    raise Unavailable, "Help Bot is not enabled" unless available?

    signed_in_actor = actor&.is_logged_in? ? actor : nil

    cleaned_question = question.to_s.strip
    if cleaned_question.blank? || cleaned_question.length > QUESTION_LENGTH_MAX
      raise InvalidQuestion, "Question must be between 1 and #{QUESTION_LENGTH_MAX} characters"
    end

    enforce_rate_limit!(actor: signed_in_actor, client_ip: client_ip)

    resolved_locale = (locale.presence || signed_in_actor&.locale.presence || "en").to_s.first(16)
    resolved_source = SOURCES.include?(source.to_s) ? source.to_s : "help"
    resolved_conversation_id = HelpBotQuestion.normalize_conversation_id(conversation_id)
    normalized_history = normalize_history(history)
    turn_number = normalized_history.count { |entry| entry[:role] == "user" } + 1

    help_client = client || GeminiHelpClient.build
    response = help_client.ask(
      question: cleaned_question,
      history: normalized_history,
      locale: resolved_locale,
      visitor_status: visitor_status_for(signed_in_actor),
      manual_index: manual_index
    )

    citations = resolve_citations(response[:citations], locale: resolved_locale, manual_index: manual_index)
    clean_answer, answer_html, screenshots = resolve_answer_and_screenshots(
      response[:answer],
      locale: resolved_locale,
      manual_index: manual_index
    )

    question_log = log_question(
      summary: response[:question_summary],
      question: cleaned_question,
      answer: clean_answer,
      conversation_id: resolved_conversation_id,
      turn_number: turn_number,
      locale: resolved_locale,
      source: resolved_source,
      cited_paths: citations.map(&:path),
      answered_from_docs: response[:answered_from_docs]
    )

    report_token = sign_report_payload(
      user_id: signed_in_actor&.id,
      public_access: signed_in_actor.nil?,
      question_log_id: question_log&.id,
      question: cleaned_question,
      answer: clean_answer,
      locale: resolved_locale,
      source: resolved_source,
      cited_paths: citations.map(&:path),
      cited_urls: citations.map(&:url),
      answered_from_docs: response[:answered_from_docs]
    )

    Result.new(
      answer: clean_answer,
      answer_html: answer_html,
      citations: citations,
      screenshots: screenshots,
      answered_from_docs: response[:answered_from_docs],
      report_token: report_token
    )
  end

  def self.report_unsatisfactory(token:, actor: nil, client_ip: nil, name: nil, email: nil, note: nil)
    raise CanCan::AccessDenied unless AppConfig.app_features[:show_contact]

    signed_in_actor = actor&.is_logged_in? ? actor : nil
    payload = verify_report_payload(token, actor: signed_in_actor)
    raise InvalidReportToken, "Invalid or expired report token" unless payload

    if signed_in_actor
      sender_name = signed_in_actor.name
      sender_email = signed_in_actor.email
      unless ThrottleService.can?(key: "help_assistant_report", id: signed_in_actor.id, max: REPORT_HOUR_LIMIT_MAX, per: "hour")
        raise RateLimited, "Hourly report limit reached"
      end
    else
      sender_name, sender_email = resolve_public_report_contact!(name: name, email: email)
      SpamRules.authorize_email!(sender_email, action: "email")
      rate_id = client_ip.to_s.presence || "unknown"
      unless ThrottleService.can?(key: "help_assistant_report_public", id: rate_id, max: PUBLIC_REPORT_HOUR_LIMIT_MAX, per: "hour")
        raise RateLimited, "Hourly report limit reached"
      end
    end

    cleaned_note = note.to_s.strip.first(REPORT_NOTE_LENGTH_MAX).presence
    subject = "Help Bot support: #{payload['question'].truncate(80)}"
    body = build_report_body(payload: payload, note: cleaned_note)
    details = {
      site: ENV["CANONICAL_HOST"],
      form_type: "Help Bot",
      user_id: signed_in_actor&.id,
      signed_in: signed_in_actor ? "Yes" : "No",
      locale: payload["locale"],
      source: payload["source"],
      answered_from_docs: payload["answered_from_docs"] ? "Yes" : "No"
    }.compact

    ContactMailer.contact_message(
      sender_name,
      sender_email,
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

  def self.sign_report_payload(user_id:, question:, answer:, locale:, source:, cited_paths:, answered_from_docs:, question_log_id: nil, cited_urls: nil, public_access: false)
    payload = {
      "user_id" => user_id,
      "public" => (user_id.nil? && public_access == true) ? true : nil,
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
    return nil if token.blank?

    payload = report_verifier.verified(token.to_s, purpose: REPORT_TOKEN_PURPOSE)
    return nil unless payload.is_a?(Hash)

    if actor.present?
      return nil unless payload["user_id"] == actor.id
    else
      return nil unless payload["public"] == true && payload["user_id"].nil?
    end

    payload
  end
  private_class_method :verify_report_payload

  def self.resolve_public_report_contact!(name:, email:)
    cleaned_name = name.to_s.strip.first(REPORT_NAME_LENGTH_MAX)
    cleaned_email = email.to_s.strip.first(REPORT_EMAIL_LENGTH_MAX)
    if cleaned_name.blank? || cleaned_email.blank? || !ContactMessage.new(email: cleaned_email).valid?
      raise InvalidReportContact, I18n.t("errors.help_assistant_contact_required", default: "Please enter your name and a valid email address.")
    end

    [ cleaned_name, cleaned_email ]
  end
  private_class_method :resolve_public_report_contact!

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

  def self.enforce_rate_limit!(actor:, client_ip:)
    if actor
      unless ThrottleService.can?(key: "help_assistant_hour", id: actor.id, max: HOUR_LIMIT_MAX, per: "hour")
        raise RateLimited, "Hourly help limit reached"
      end

      unless ThrottleService.can?(key: "help_assistant_day", id: actor.id, max: DAY_LIMIT_MAX, per: "day")
        raise RateLimited, "Daily help limit reached"
      end
    else
      rate_id = client_ip.to_s.presence || "unknown"
      unless ThrottleService.can?(key: "help_assistant_public_hour", id: rate_id, max: PUBLIC_HOUR_LIMIT_MAX, per: "hour")
        raise RateLimited, "Hourly help limit reached"
      end

      unless ThrottleService.can?(key: "help_assistant_public_day", id: rate_id, max: PUBLIC_DAY_LIMIT_MAX, per: "day")
        raise RateLimited, "Daily help limit reached"
      end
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

  def self.log_question(summary:, question:, answer:, conversation_id:, turn_number:, locale:, source:, cited_paths:, answered_from_docs:)
    cleaned_summary = HelpBotQuestion.sanitize_summary(summary).presence || HelpBotQuestion.sanitize_summary(question)
    return nil if cleaned_summary.blank?

    HelpBotQuestion.create!(
      summary: cleaned_summary,
      question: question,
      answer: answer,
      conversation_id: conversation_id,
      turn_number: turn_number,
      locale: locale,
      source: source,
      cited_paths: cited_paths.uniq,
      answered_from_docs: answered_from_docs == true
    )
  end
  private_class_method :log_question

  def self.visitor_status_for(actor)
    features = AppConfig.app_features
    onboarding_available = features[:trials] || features[:public_demos]

    if actor.nil?
      onboarding_available ? "signed out (not logged in; live example groups and free trials are available)" : "signed out"
    elsif actor.groups.exists?
      "signed in, already belongs to a group"
    elsif onboarding_available
      "signed in, does not belong to any group yet (live example groups and free trials are available)"
    else
      "signed in, does not belong to any group yet (private server; do not recommend trials or public demos)"
    end
  end
  private_class_method :visitor_status_for

  def self.resolve_answer_and_screenshots(raw_answer, locale:, manual_index:)
    screenshots = []
    seen = {}
    # Keep screenshots placed between numbered/bulleted steps inside the
    # preceding list item so Redcarpet does not split <ol> and restart at 1.
    normalized_raw = raw_answer.to_s.gsub(
      /(^[ \t]*(?:\d+\.|[-*+])[ \t]+[^\n]+)\r?\n+[ \t]*(#{SCREENSHOT_TOKEN_PATTERN})/,
      "\\1\n   \\2"
    )
    markdown_with_slots = normalized_raw.gsub(SCREENSHOT_TOKEN_PATTERN) do
      raw_key = Regexp.last_match(1).to_s.strip
      record = manual_index.find_screenshot(raw_key)
      next "" unless record && !seen[record.key] && screenshots.length < SCREENSHOTS_MAX

      sources = manual_index.screenshot_sources(record, locale: locale)
      next "" unless sources

      seen[record.key] = true
      index = screenshots.length
      screenshots << Screenshot.new(
        key: sources[:key],
        alt: sources[:alt],
        url: sources[:url],
        light_urls: sources[:light_urls],
        dark_urls: sources[:dark_urls],
        page_path: sources[:page_path],
        page_url: sources[:page_url]
      )
      "   #{SCREENSHOT_PLACEHOLDER_PREFIX}#{index}END"
    end

    clean_answer = raw_answer.to_s
      .gsub(/^[ \t]*#{SCREENSHOT_TOKEN_PATTERN}[ \t]*\r?\n?/, "")
      .gsub(SCREENSHOT_TOKEN_PATTERN, "")
      .gsub(/\n{3,}/, "\n\n")
      .strip

    html = render_answer_html(markdown_with_slots)
    screenshots.each_with_index do |screenshot, index|
      token = "#{SCREENSHOT_PLACEHOLDER_PREFIX}#{index}END"
      figure = render_screenshot_figure(screenshot, index)
      html = html.gsub(%r{<p>\s*#{Regexp.escape(token)}\s*</p>}, figure)
      html = html.gsub(token, figure)
    end

    [ clean_answer, html, screenshots ]
  end
  private_class_method :resolve_answer_and_screenshots

  def self.render_screenshot_figure(screenshot, index)
    src = CGI.escape_html(screenshot.url.to_s)
    alt = CGI.escape_html(screenshot.alt.to_s)
    %(<figure class="help-assistant-screenshot" data-screenshot-index="#{index}">) +
      %(<img src="#{src}" alt="#{alt}" loading="lazy" decoding="async" data-screenshot-index="#{index}" />) +
      %(</figure>)
  end
  private_class_method :render_screenshot_figure

  def self.render_answer_html(markdown)
    HasRichText.sanitize_html(MarkdownService.render_html(markdown.to_s)).to_s
  end
  private_class_method :render_answer_html
end
