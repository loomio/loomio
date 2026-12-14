# frozen_string_literal: true

require "json"
require "net/http"

module Crm
  class HttpClient
    Error = Class.new(StandardError) do
      attr_reader :status, :last_cursor_position, :response_body

      def initialize(message, status:, response_body:, last_cursor_position: nil)
        super(message)
        @status = status
        @response_body = response_body
        @last_cursor_position = last_cursor_position
      end
    end

    def self.from_env
      url = Crm::Config.url || raise(KeyError, "LOOMIO_CRM_URL is not configured")
      token = Crm::Config.api_token || raise(KeyError, "LOOMIO_CRM_API_TOKEN is not configured")
      new(url: url, token: token)
    end

    def initialize(url:, token:, path: "/api/events", timeout: 30)
      @uri = URI.join(url, path)
      @checkpoint_uri = URI.join(url, "/api/relay_checkpoint")
      @token = token
      @timeout = timeout
    end

    def fetch_checkpoint!(source:, stream:, version:, cursor_type:)
      identity = { source: source, stream: stream, version: version, cursor_type: cursor_type }
      response = lookup_checkpoint(identity)
      if response.fetch("state") == "missing"
        if response.fetch("legacy_events") || response.fetch("other_versions").any?
          raise Error.new("CRM checkpoint bootstrap required for #{source}/#{stream}/v#{version}", status: 409, response_body: "")
        end
        response = request!(@checkpoint_uri, Net::HTTP::Post, identity.merge(operation: "initialize"))
      end
      validate_checkpoint!(response, identity)
    end

    def bootstrap_checkpoint!(source:, stream:, version:, cursor_type:, position:)
      identity = { source: source, stream: stream, version: version, cursor_type: cursor_type }
      response = request!(@checkpoint_uri, Net::HTTP::Post, identity.merge(operation: "bootstrap", position: position))
      validate_checkpoint!(response, identity)
    end

    def reset_checkpoint!(source:, stream:, version:, cursor_type:)
      identity = { source: source, stream: stream, version: version, cursor_type: cursor_type }
      current = lookup_checkpoint(identity)
      response = request!(@checkpoint_uri, Net::HTTP::Post, identity.merge(operation: "reset", generation: current["generation"]))
      validate_checkpoint!(response, identity)
    end

    def post_events!(source:, stream:, events:, checkpoint:)
      response = request!(@uri, Net::HTTP::Post, { source: source, stream: stream, events: events, checkpoint: checkpoint })
      expected = { source: source, stream: stream, version: checkpoint.fetch("version"), cursor_type: checkpoint.fetch("cursor_type") }
      confirmed = validate_checkpoint!(response.fetch("checkpoint"), expected)
      unless confirmed.fetch("generation") == checkpoint.fetch("generation") && confirmed.fetch("position") == checkpoint.fetch("to")
        raise Error.new("CRM returned an unexpected checkpoint acknowledgement", status: 502, response_body: "")
      end
      response
    end

    # State notifications use the existing upsert endpoint independently of
    # stream cursors. The job remains queued until CRM acknowledges the write.
    def post_group_state!(source:, group_id:, discarded_at:, deleted:, observed_at:)
      event = {
        external_id: "group:#{group_id}:state", kind: "group_state_snapshot",
        occurred_at: observed_at, group_id: group_id,
        meta_json: { discarded_at: discarded_at, deleted: deleted }
      }
      post_notification!(source: source, stream: "group_states", event: event)
    end

    def post_group_onboarding!(source:, group_id:, person_email:, person_name:, category:, pain_points:, trial_intent:, onboarding_completed_at:, observed_at:)
      event = {
        external_id: "group:#{group_id}:onboarding", kind: "group_onboarding_completed",
        occurred_at: observed_at, group_id: group_id,
        person_email: person_email, person_name: person_name,
        meta_json: {
          category: category,
          pain_points: pain_points,
          trial_intent: trial_intent,
          onboarding_completed_at: onboarding_completed_at
        }.compact
      }
      post_notification!(source: source, stream: "group_onboarding", event: event)
    end

    def post_user_deletion!(source:, user_id:, observed_at:)
      event = {
        external_id: "user:#{user_id}:deleted", kind: "user_deleted",
        occurred_at: observed_at, meta_json: { user_id: user_id }
      }
      post_notification!(source: source, stream: "user_deletions", event: event)
    end

    private

    def post_notification!(source:, stream:, event:)
      response = request!(@uri, Net::HTTP::Post, { source: source, stream: stream, events: [ event ] })
      unless response["status"] == "ok" && response["source"] == source && response["stream"] == stream
        raise Error.new("CRM did not acknowledge the #{stream} notification", status: 502, response_body: "")
      end
      response
    end

    def lookup_checkpoint(identity)
      uri = @checkpoint_uri.dup
      uri.query = URI.encode_www_form(identity)
      request!(uri, Net::HTTP::Get)
    end

    def validate_checkpoint!(response, identity)
      valid = response.is_a?(Hash) && response["state"].in?([ nil, "ready" ]) &&
        identity.all? { |key, value| response[key.to_s] == value } &&
        response["generation"].is_a?(String) && response["generation"].present? &&
        response["position"].is_a?(Hash) && response["position"]["id"].is_a?(Integer)
      unless valid
        raise Error.new("CRM returned an invalid checkpoint", status: 502, response_body: "")
      end
      position = response.fetch("position")
      valid_position = position.fetch("id") >= 0 && (position["sort"].nil? || position["sort"].is_a?(Integer))
      valid_position &&= response.fetch("cursor_type") == "id" ? position["sort"].nil? : !position["sort"].nil? || position.fetch("id").zero?
      raise Error.new("CRM returned an invalid checkpoint position", status: 502, response_body: "") unless valid_position
      response
    end

    def request!(uri, request_class, body = nil)
      request = request_class.new(uri)
      request["Authorization"] = "Bearer #{@token}"
      request["Accept"] = "application/json"
      if body
        request["Content-Type"] = "application/json"
        request.body = JSON.generate(body)
      end
      response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: uri.scheme == "https", open_timeout: @timeout, read_timeout: @timeout) { |http| http.request(request) }
      parsed = JSON.parse(response.body)
      unless response.is_a?(Net::HTTPSuccess)
        raise Error.new(parsed["error"].presence || "Loomio CRM request failed", status: response.code.to_i, response_body: response.body, last_cursor_position: parsed["last_cursor_position"])
      end
      parsed
    rescue JSON::ParserError
      raise Error.new("CRM returned an invalid JSON response", status: response.code.to_i, response_body: "")
    end
  end
end
