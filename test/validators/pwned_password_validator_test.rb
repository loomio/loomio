# frozen_string_literal: true

require "test_helper"

class PwnedPasswordValidatorTest < ActiveSupport::TestCase
  class DummyRecord
    include ActiveModel::Model
    attr_accessor :password
    validates :password, pwned_password: true
  end

  test "rejects a password present in the HIBP range response with a positive count" do
    sha1 = Digest::SHA1.hexdigest("password123").upcase
    prefix = sha1[0, 5]
    suffix = sha1[5..]

    WebMock.stub_request(:get, "https://api.pwnedpasswords.com/range/#{prefix}")
      .with(headers: { "Add-Padding" => "true" })
      .to_return(status: 200, body: "00000000000000000000000000000000000:42\r\n#{suffix}:12345\r\n")

    record = DummyRecord.new(password: "password123")
    refute record.valid?
    assert record.errors.added?(:password, :pwned_password)
  end

  test "accepts a password that is absent or only appears as a zero-count padding entry" do
    sha1 = Digest::SHA1.hexdigest("unique-safe-passphrase-99").upcase
    prefix = sha1[0, 5]
    suffix = sha1[5..]

    WebMock.stub_request(:get, "https://api.pwnedpasswords.com/range/#{prefix}")
      .to_return(status: 200, body: "#{suffix}:0\r\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA:5\r\n")

    record = DummyRecord.new(password: "unique-safe-passphrase-99")
    assert record.valid?
  end

  test "fails open when the HIBP range API errors or times out" do
    sha1 = Digest::SHA1.hexdigest("outage-test-password").upcase
    prefix = sha1[0, 5]

    WebMock.stub_request(:get, "https://api.pwnedpasswords.com/range/#{prefix}")
      .to_return(status: 503, body: "unavailable")

    assert DummyRecord.new(password: "outage-test-password").valid?

    WebMock.stub_request(:get, "https://api.pwnedpasswords.com/range/#{prefix}")
      .to_timeout

    assert DummyRecord.new(password: "outage-test-password").valid?
  end
end
