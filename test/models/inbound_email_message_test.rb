require 'test_helper'

class InboundEmailMessageTest < ActiveSupport::TestCase
  def email_with(auth_results)
    headers = { 'From' => 'alice@partner.example' }
    headers['Authentication-Results'] = auth_results if auth_results
    InboundEmailMessage.new(build_inbound_email(headers: headers))
  end

  test "sender_authentication_failed? is true when DMARC fails" do
    assert email_with('mx.loomio.com; spf=pass smtp.mailfrom=x; dkim=pass; dmarc=fail header.from=partner.example').sender_authentication_failed?
  end

  test "sender_authentication_failed? is true when both DKIM and SPF fail" do
    assert email_with('mx.loomio.com; spf=fail smtp.mailfrom=x; dkim=fail header.d=partner.example').sender_authentication_failed?
  end

  test "sender_authentication_failed? is false when DMARC passes" do
    assert_not email_with('mx.loomio.com; spf=pass; dkim=pass; dmarc=pass header.from=partner.example').sender_authentication_failed?
  end

  test "sender_authentication_failed? is false when only SPF fails but DKIM passes" do
    assert_not email_with('mx.loomio.com; spf=fail; dkim=pass; dmarc=pass').sender_authentication_failed?
  end

  test "sender_authentication_failed? is false when the header is absent (cannot prove failure)" do
    assert_not email_with(nil).sender_authentication_failed?
  end

  test "recipient_emails prefers SMTP envelope recipients from Haraka" do
    email = InboundEmailMessage.new(build_inbound_email(headers: {
      'To' => 'Mailing list <list@example.com>',
      'harakadata' => {
        rcpt_to: ['first@loomio.example', 'second@loomio.example']
      }.to_json
    }))

    assert_equal ['first@loomio.example', 'second@loomio.example'], email.recipient_emails
  end

  test "recipient_emails falls back to the To header without Haraka metadata" do
    email = InboundEmailMessage.new(build_inbound_email(headers: { 'To' => 'Group <group@loomio.example>' }))

    assert_equal ['group@loomio.example'], email.recipient_emails
  end

  test "recipient_emails falls back to the To header for malformed Haraka metadata" do
    email = InboundEmailMessage.new(build_inbound_email(headers: {
      'To' => 'Group <group@loomio.example>',
      'harakadata' => '{not-json'
    }))

    assert_equal ['group@loomio.example'], email.recipient_emails
  end

  test "route_address matches comma-separated REPLY_HOSTNAMES" do
    with_env('REPLY_HOSTNAMES' => 'loomio.com, loomio.eu , reply.loomio.com', 'REPLY_HOSTNAME' => 'loomio.com', 'OLD_REPLY_HOSTNAME' => nil) do
      email = InboundEmailMessage.new(build_inbound_email(headers: { 'To' => 'reply+abc@LOOMIO.EU' }))
      assert_equal 'reply+abc@LOOMIO.EU', email.route_address
      assert_equal 'reply+abc', email.route_path
    end
  end

  test "route_address falls back to REPLY_HOSTNAME and OLD_REPLY_HOSTNAME when REPLY_HOSTNAMES is unset" do
    with_env('REPLY_HOSTNAMES' => nil, 'REPLY_HOSTNAME' => 'loomio.com', 'OLD_REPLY_HOSTNAME' => 'reply.loomio.com') do
      email = InboundEmailMessage.new(build_inbound_email(headers: { 'To' => 'reply+xyz@reply.loomio.com' }))
      assert_equal 'reply+xyz@reply.loomio.com', email.route_address
    end
  end

  private

  def with_env(overrides)
    previous = overrides.keys.index_with { |k| ENV[k] }
    overrides.each { |k, v| v.nil? ? ENV.delete(k) : ENV[k] = v }
    yield
  ensure
    previous.each { |k, v| v.nil? ? ENV.delete(k) : ENV[k] = v }
  end
end
