require_relative "test_helper"

class FCMClientTest < Minitest::Test
  def setup
    @private_key = OpenSSL::PKey::RSA.generate(2048)
    @config = {
      project_id: "loomio-mobile-test",
      client_email: "push-relay@loomio-mobile-test.iam.gserviceaccount.com",
      private_key: @private_key
    }
    @time = 1_700_000_000
    @requests = []
    @fcm_response = [200, JSON.generate(name: "projects/loomio-mobile-test/messages/1")]
    @client = PushRelay::FCMClient.new(@config, clock: -> { @time }, transport: ->(url, headers, body) {
      @requests << [url, headers, body]
      if url == PushRelay::FCMClient::DEFAULT_TOKEN_URI
        [200, JSON.generate(access_token: "ya29.test-access-token", expires_in: 3600)]
      else
        @fcm_response
      end
    })
    @registration = {
      id: SecureRandom.uuid,
      platform: "android",
      apns_token: "fcm-device-token-" + ("b" * 40),
      environment: "production"
    }
    @event = { "event_id" => SecureRandom.uuid, "kind" => "notification" }
  end

  def test_signs_service_account_jwt_and_caches_access_token
    token = @client.access_token
    assert_equal "ya29.test-access-token", token
    assert_equal token, @client.access_token
    assert_equal 1, @requests.length

    url, _headers, body = @requests.first
    assert_equal PushRelay::FCMClient::DEFAULT_TOKEN_URI, url
    params = URI.decode_www_form(body).to_h
    payload, header = JWT.decode(params.fetch("assertion"), @private_key.public_key, true, algorithm: "RS256", verify_expiration: false)
    assert_equal "RS256", header.fetch("alg")
    assert_equal @config[:client_email], payload.fetch("iss")
    assert_equal PushRelay::FCMClient::SCOPE, payload.fetch("scope")

    @time += 3_600
    assert_equal "ya29.test-access-token", @client.access_token
    assert_equal 2, @requests.length
  end

  def test_sends_zero_knowledge_data_only_fcm_message
    assert_equal :delivered, @client.send_notification!(@registration, @event.merge("badge" => 4))
    url, headers, body = @requests.last
    assert_equal "https://fcm.googleapis.com/v1/projects/loomio-mobile-test/messages:send", url
    assert_equal "Bearer ya29.test-access-token", headers.fetch("authorization")

    parsed = JSON.parse(body).fetch("message")
    assert_equal @registration[:apns_token], parsed.fetch("token")
    assert_equal "high", parsed.fetch("android").fetch("priority")
    assert_equal "86400s", parsed.fetch("android").fetch("ttl")
    assert_equal @registration[:id], parsed.fetch("android").fetch("collapse_key")
    refute parsed.key?("notification")
    assert_equal(
      {
        "registration_id" => @registration[:id],
        "event_id" => @event["event_id"],
        "kind" => "notification",
        "badge" => "4"
      },
      parsed.fetch("data")
    )
  end

  def test_distinguishes_permanent_and_transient_fcm_failures
    @fcm_response = [404, JSON.generate(error: { status: "NOT_FOUND", details: [{ errorCode: "UNREGISTERED" }] })]
    assert_equal :permanent, @client.send_notification!(@registration, @event)

    @fcm_response = [503, JSON.generate(error: { status: "UNAVAILABLE", details: [{ errorCode: "UNAVAILABLE" }] })]
    error = assert_raises(PushRelay::FCMClient::DeliveryError) { @client.send_notification!(@registration, @event) }
    assert_equal "UNAVAILABLE", error.reason
  end

  def test_android_registration_and_delivery_through_app
    key = Random.bytes(32)
    dir = Dir.mktmpdir
    db = PushRelay::Database.open(File.join(dir, "relay.sqlite3"))
    PushRelay::Database.migrate(db)
    repo = PushRelay::Repository.new(db, key)

    reg_id = SecureRandom.uuid
    delivery_key = Base64.urlsafe_encode64(Random.bytes(32), padding: false)
    verifier = Struct.new(:result) { def verify(_origin, _auth); result; end }.new(
      { "registration_id" => reg_id, "delivery_key" => delivery_key }
    )
    apns_stub = Struct.new(:calls) { def send_notification!(*args); calls << args; :delivered; end }.new([])
    app = PushRelay::App.new(repository: repo, verifier: verifier, apns: apns_stub, fcm: @client, clock: -> { @time })

    reg_body = JSON.generate(
      host_origin: "https://www.loomio.com",
      authorization: "lm_ra_" + ("a" * 43),
      platform: "android",
      fcm_token: @registration[:apns_token],
      environment: "production"
    )
    status, _headers, body = app.call(rack_env("POST", "/v1/registrations", reg_body))
    assert_equal 201, status
    assert_equal reg_id, JSON.parse(body.join).fetch("registration_id")

    stored = repo.find_registration(reg_id)
    assert_equal "android", stored.fetch(:platform)

    event_body = JSON.generate(event_id: @event["event_id"], kind: "notification")
    path = "/v1/registrations/#{reg_id}/events"
    nonce = Base64.urlsafe_encode64(Random.bytes(24), padding: false)
    canonical = ["POST", path, @time.to_s, nonce, Digest::SHA256.hexdigest(event_body)].join("\n")
    sig = Base64.urlsafe_encode64(OpenSSL::HMAC.digest("SHA256", delivery_key, canonical), padding: false)
    env = rack_env("POST", path, event_body).merge(
      "HTTP_X_LOOMIO_TIMESTAMP" => @time.to_s,
      "HTTP_X_LOOMIO_NONCE" => nonce,
      "HTTP_X_LOOMIO_SIGNATURE" => sig
    )
    status, _headers, _body = app.call(env)
    assert_equal 202, status
    assert_empty apns_stub.calls
    assert_equal "https://fcm.googleapis.com/v1/projects/loomio-mobile-test/messages:send", @requests.last.first
  ensure
    repo&.close
    FileUtils.rm_rf(dir) if dir
  end

  private

  def rack_env(method, path, body)
    {
      "REQUEST_METHOD" => method,
      "PATH_INFO" => path,
      "QUERY_STRING" => "",
      "CONTENT_TYPE" => "application/json",
      "REMOTE_ADDR" => "198.51.100.10",
      "rack.input" => StringIO.new(body)
    }
  end
end
