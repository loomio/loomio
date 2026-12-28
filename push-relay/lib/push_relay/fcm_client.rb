require "httpx"
require "jwt"
require "json"
require "uri"

module PushRelay
  class FCMClient
    class DeliveryError < StandardError
      attr_reader :reason
      def initialize(reason = "fcm_unavailable")
        @reason = reason
        super("FCM delivery failed")
      end
    end

    SCOPE = "https://www.googleapis.com/auth/firebase.messaging"
    DEFAULT_TOKEN_URI = "https://oauth2.googleapis.com/token"
    PERMANENT_ERROR_CODES = %w[UNREGISTERED].freeze

    def initialize(config, clock: -> { Time.now.to_i }, transport: nil)
      @config, @clock = config, clock
      @transport = transport || method(:request)
      @cached_token = nil
      @mutex = Mutex.new
    end

    def access_token
      @mutex.synchronize do
        now = @clock.call
        return @cached_token[:token] if @cached_token && now < @cached_token[:expires_at] - 60

        token_uri = @config[:token_uri] || DEFAULT_TOKEN_URI
        assertion = JWT.encode(
          {
            iss: @config.fetch(:client_email),
            sub: @config.fetch(:client_email),
            aud: token_uri,
            scope: SCOPE,
            iat: now,
            exp: now + 3_600
          },
          @config.fetch(:private_key),
          "RS256"
        )
        body = URI.encode_www_form(
          grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
          assertion: assertion
        )
        status, response_body = @transport.call(
          token_uri,
          { "content-type" => "application/x-www-form-urlencoded", "accept" => "application/json" },
          body
        )
        raise DeliveryError.new("fcm_auth_unavailable") unless status == 200

        parsed = JSON.parse(response_body)
        token = parsed["access_token"].to_s
        expires_in = parsed["expires_in"].to_i
        raise DeliveryError.new("fcm_auth_invalid") if token.empty? || expires_in <= 0

        @cached_token = { token: token, expires_at: now + expires_in }
        token
      rescue JSON::ParserError
        raise DeliveryError.new("fcm_auth_invalid")
      end
    end

    def self.payload(fcm_token:, registration_id:, event_id:, kind:, badge: nil)
      data = {
        registration_id: registration_id,
        event_id: event_id,
        kind: kind
      }
      data[:badge] = badge.to_s if badge.is_a?(Integer) && badge >= 0
      android = { priority: "high", ttl: "86400s" }
      android[:collapse_key] = registration_id.to_s.slice(0, 64) unless kind == "test"
      JSON.generate(
        message: {
          token: fcm_token,
          android: android,
          data: data
        }
      )
    end

    def send_notification!(registration, event)
      url = "https://fcm.googleapis.com/v1/projects/#{@config.fetch(:project_id)}/messages:send"
      payload = self.class.payload(
        fcm_token: registration.fetch(:apns_token),
        registration_id: registration.fetch(:id),
        event_id: event.fetch("event_id"),
        kind: event.fetch("kind"),
        badge: event["badge"]
      )
      headers = {
        "authorization" => "Bearer #{access_token}",
        "content-type" => "application/json",
        "accept" => "application/json"
      }
      status, body = @transport.call(url, headers, payload)
      return :delivered if status == 200

      error_code = extract_error_code(body)
      return :permanent if status == 404 || PERMANENT_ERROR_CODES.include?(error_code)

      raise DeliveryError.new(error_code || "fcm_unavailable")
    end

    private

    def extract_error_code(body)
      parsed = JSON.parse(body)
      error = parsed.is_a?(Hash) ? parsed["error"] : nil
      return nil unless error.is_a?(Hash)

      details = Array(error["details"])
      fcm_detail = details.find { |d| d.is_a?(Hash) && d["errorCode"].is_a?(String) }
      code = fcm_detail ? fcm_detail["errorCode"] : error["status"]
      code.is_a?(String) ? code.slice(0, 128) : nil
    rescue JSON::ParserError
      nil
    end

    def request(url, headers, body)
      client = HTTPX.with(timeout: { connect_timeout: 5, operation_timeout: 10, request_timeout: 10 })
      response = client.post(url, headers: headers, body: body)
      raise DeliveryError if response.is_a?(HTTPX::ErrorResponse)
      [response.status, response.to_s]
    rescue HTTPX::Error, IOError, SystemCallError, OpenSSL::SSL::SSLError
      raise DeliveryError
    ensure
      client&.close
    end
  end
end
