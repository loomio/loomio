# frozen_string_literal: true

require "faraday"
require "json"
require "stringio"
require "googleauth"

# Translates Loomio record fields via the Google Cloud Translation v2 REST API
# using Faraday and Google service-account credentials (TRANSLATE_CREDENTIALS),
# without pulling in the v3 gRPC client stack.
class GoogleTranslationClient
  API_URL = "https://translate.googleapis.com"
  TRANSLATE_PATH = "/language/translate/v2"
  CLOUD_PLATFORM_SCOPE = "https://www.googleapis.com/auth/cloud-platform"
  TIMEOUT_OPEN_SECONDS = 5
  TIMEOUT_READ_SECONDS = 25

  class Error < StandardError
  end

  def self.available?
    ENV["TRANSLATE_CREDENTIALS"].present?
  end

  def self.translate_fields(fields, to:, html_fields: [])
    new(credentials: ENV["TRANSLATE_CREDENTIALS"]).translate_fields(fields, to: to, html_fields: html_fields)
  end

  def initialize(credentials: ENV["TRANSLATE_CREDENTIALS"], connection: nil)
    @credentials = credentials
    @connection = connection
  end

  def translate_fields(fields, to:, html_fields: [])
    return {} if fields.empty?

    fields.each_with_object({}) do |(key, content), translated|
      format = html_fields.include?(key.to_s) ? "html" : "text"
      translated[key.to_s] = translate(content, to: to, format: format)
    end
  end

  def translate(content, to:, format: "text")
    payload = { q: [ content.to_s ], target: to.to_s, format: format.to_s }
    response = post_json(payload)
    parse_response(response.body)
  end

  private

  attr_reader :credentials

  def post_json(payload)
    response = connection.post(TRANSLATE_PATH) do |request|
      request.headers["Content-Type"] = "application/json"
      request.headers["Authorization"] = "Bearer #{access_token}"
      request.headers["x-goog-user-project"] = quota_project_id if quota_project_id.present?
      request.body = JSON.generate(payload)
    end

    unless response.success?
      raise Error, "Google Translate HTTP #{response.status}"
    end

    response
  rescue Faraday::Error => error
    raise Error, "Google Translate network error: #{error.class}: #{error.message}"
  end

  def connection
    @connection ||= Faraday.new(
      url: API_URL,
      request: {
        open_timeout: TIMEOUT_OPEN_SECONDS,
        timeout: TIMEOUT_READ_SECONDS
      }
    )
  end

  def access_token
    @access_token ||= authorizer.fetch_access_token!.fetch("access_token")
  end

  def quota_project_id
    authorizer.quota_project_id if authorizer.respond_to?(:quota_project_id)
  end

  def authorizer
    @authorizer ||= Google::Auth::ServiceAccountCredentials.make_creds(
      json_key_io: StringIO.new(JSON.generate(parsed_credentials)),
      scope: CLOUD_PLATFORM_SCOPE
    )
  end

  def parsed_credentials
    raise Error, "TRANSLATE_CREDENTIALS must be set" if credentials.blank?

    raw = credentials.is_a?(Hash) ? credentials.dup : load_credentials_json(credentials)
    private_key = raw["private_key"]
    if private_key.is_a?(String) && !private_key.include?("\n") && private_key.include?("\\n")
      raw["private_key"] = private_key.gsub("\\n", "\n")
    end
    raw
  end

  def load_credentials_json(value)
    text = value.to_s.strip
    json = text.start_with?("{") ? text : File.read(text)
    JSON.parse(json)
  rescue Errno::ENOENT, JSON::ParserError => error
    raise Error, "Invalid TRANSLATE_CREDENTIALS: #{error.message}"
  end

  def parse_response(body)
    parsed = JSON.parse(body)
    text = parsed.dig("data", "translations", 0, "translatedText")
    raise Error, "Google Translate returned empty translation" unless text.is_a?(String) && text.present?

    text
  rescue JSON::ParserError => error
    raise Error, "Google Translate invalid JSON: #{error.message}"
  end
end
