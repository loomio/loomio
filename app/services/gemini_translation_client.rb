# frozen_string_literal: true

require "net/http"
require "json"
require "stringio"
require "googleauth"
require Rails.root.join("lib/translation_glossary")

# Translates Loomio record fields in a single structured JSON call to Gemini
# (via Vertex AI service account credentials or a Gemini API key), injecting
# locale style rules and matching Loomio glossary terms from
# config/locales/glossary.yml.
class GeminiTranslationClient
  DEFAULT_MODEL = "gemini-3.5-flash"
  GEMINI_API_BASE = "https://generativelanguage.googleapis.com/v1beta/models"
  CLOUD_PLATFORM_SCOPE = "https://www.googleapis.com/auth/cloud-platform"
  OPEN_TIMEOUT_SECONDS = 5
  READ_TIMEOUT_SECONDS = 25

  class Error < StandardError
  end

  def self.available?
    vertex_credentials_json.present? || ENV["LOOMIO_GEMINI_API_KEY"].present?
  end

  def self.model
    ENV["LOOMIO_GEMINI_TRANSLATION_MODEL"].presence || DEFAULT_MODEL
  end

  def self.vertex_credentials_json
    ENV["LOOMIO_VERTEXAI_CREDENTIALS"].presence || ENV["VERTEXAI_CREDENTIALS"].presence
  end

  def self.vertex_location
    ENV["LOOMIO_VERTEXAI_LOCATION"].presence || ENV["VERTEXAI_LOCATION"].presence
  end

  def self.translate_fields(fields, to:, from: nil, html_fields: [])
    if (raw_creds = vertex_credentials_json)
      new(vertex_credentials: raw_creds, location: vertex_location, model: model)
        .translate_fields(fields, to: to, from: from, html_fields: html_fields)
    else
      new(api_key: ENV.fetch("LOOMIO_GEMINI_API_KEY"), model: model)
        .translate_fields(fields, to: to, from: from, html_fields: html_fields)
    end
  end

  def initialize(api_key: nil, vertex_credentials: nil, location: nil, model: DEFAULT_MODEL)
    @api_key = api_key
    @vertex_credentials = vertex_credentials
    @location = location
    @model = model
  end

  def translate_fields(fields, to:, from: nil, html_fields: [])
    return {} if fields.empty?

    payload = {
      systemInstruction: {
        parts: [ { text: system_prompt(to: to, from: from, fields: fields, html_fields: html_fields) } ]
      },
      contents: [
        {
          role: "user",
          parts: [ { text: JSON.generate(fields) } ]
        }
      ],
      generationConfig: {
        temperature: 0.1,
        responseMimeType: "application/json",
        thinkingConfig: {
          thinkingLevel: "low"
        }
      }
    }

    response_body = post_json(payload)
    parse_response(response_body, expected_keys: fields.keys)
  end

  private

  attr_reader :api_key, :vertex_credentials, :location, :model

  def system_prompt(to:, from:, fields:, html_fields:)
    glossary_locale = resolve_glossary_locale(to)
    target_name = glossary_locale ? "#{TranslationGlossary.language(glossary_locale)} (#{to})" : to.to_s
    lines = [
      "You are translating user-generated governance and collaboration content for Loomio into #{target_name}.",
      "Return ONLY a JSON object with the exact same keys as the input JSON.",
      "Preserve names of people, URLs, email addresses, code, and numbers accurately."
    ]
    lines << "Source language hint: #{from}." if from.present?
    if html_fields.any?
      lines << "Fields containing HTML (#{html_fields.join(', ')}): preserve all HTML tags, attributes, tables, marks, and links verbatim; translate only human-readable text."
    end

    if glossary_locale
      style = TranslationGlossary.style(glossary_locale)
      lines << "Locale style guide: #{style}" if style.present?

      terms = TranslationGlossary.prompt(glossary_locale, english: fields.values.join("\n"))
      if terms.present?
        lines << "Loomio terminology glossary (use these exact terms when translating Loomio concepts):\n#{terms}"
      end
    end

    lines.join("\n\n")
  end

  def resolve_glossary_locale(locale)
    locales = TranslationGlossary.data.fetch("locales")
    raw = locale.to_s.strip
    normalized = raw.tr("-", "_")
    candidates = [
      raw,
      normalized,
      normalized.split("_").then { |parts| parts.length == 2 ? "#{parts[0].downcase}_#{parts[1].upcase}" : parts[0].downcase },
      normalized.split("_").first&.downcase
    ].compact.uniq

    match = candidates.find { |code| locales.key?(code) }
    return match if match

    base = normalized.split("_").first&.downcase
    locales.keys.find { |code| code.split("_").first.downcase == base } if base.present?
  end

  def post_json(payload)
    uri, auth_header = request_endpoint_and_auth
    request = Net::HTTP::Post.new(uri)
    request["Content-Type"] = "application/json"
    request[auth_header.first] = auth_header.last
    request.body = JSON.generate(payload)

    response = Net::HTTP.start(
      uri.host,
      uri.port,
      use_ssl: true,
      open_timeout: OPEN_TIMEOUT_SECONDS,
      read_timeout: READ_TIMEOUT_SECONDS
    ) { |http| http.request(request) }

    unless response.is_a?(Net::HTTPSuccess)
      raise Error, "Gemini translation HTTP #{response.code}"
    end

    response.body
  rescue Timeout::Error, SocketError, SystemCallError, IOError, OpenSSL::SSL::SSLError => error
    raise Error, "Gemini translation network error: #{error.class}: #{error.message}"
  end

  def request_endpoint_and_auth
    if vertex_credentials.present?
      if location.blank?
        raise Error, "LOOMIO_VERTEXAI_LOCATION must be set when using Vertex AI credentials"
      end

      parsed = normalize_vertex_credentials(vertex_credentials)
      project_id = ENV["LOOMIO_VERTEXAI_PROJECT_ID"].presence || ENV["VERTEXAI_PROJECT_ID"].presence || parsed.fetch("project_id")
      host = location == "global" ? "aiplatform.googleapis.com" : "#{location}-aiplatform.googleapis.com"
      uri = URI("https://#{host}/v1/projects/#{project_id}/locations/#{location}/publishers/google/models/#{model}:generateContent")
      authorizer = Google::Auth::ServiceAccountCredentials.make_creds(
        json_key_io: StringIO.new(JSON.generate(parsed)),
        scope: CLOUD_PLATFORM_SCOPE
      )
      token = authorizer.fetch_access_token!.fetch("access_token")
      [ uri, [ "Authorization", "Bearer #{token}" ] ]
    else
      uri = URI("#{GEMINI_API_BASE}/#{model}:generateContent")
      [ uri, [ "x-goog-api-key", api_key ] ]
    end
  end

  def normalize_vertex_credentials(raw)
    parsed = raw.is_a?(Hash) ? raw.dup : JSON.parse(raw)
    private_key = parsed["private_key"]
    if private_key.is_a?(String) && !private_key.include?("\n") && private_key.include?("\\n")
      parsed["private_key"] = private_key.gsub("\\n", "\n")
    end
    parsed
  rescue JSON::ParserError => error
    raise Error, "Invalid Vertex AI credentials JSON: #{error.message}"
  end

  def parse_response(body, expected_keys:)
    parsed = JSON.parse(body)
    text = parsed.dig("candidates", 0, "content", "parts", 0, "text")
    raise Error, "Gemini translation returned empty content" if text.blank?

    translated = JSON.parse(text)
    raise Error, "Gemini translation did not return a JSON object" unless translated.is_a?(Hash)

    expected_keys.each_with_object({}) do |key, result|
      value = translated[key.to_s]
      raise Error, "Gemini translation missing key #{key.inspect}" unless value.is_a?(String) && value.present?

      result[key.to_s] = value
    end
  rescue JSON::ParserError => error
    raise Error, "Gemini translation invalid JSON: #{error.message}"
  end
end
