# frozen_string_literal: true

require "digest/sha1"
require "net/http"

# Checks passwords against Have I Been Pwned's k-anonymity range API, sending
# only the first 5 SHA-1 hex characters and failing open if the upstream
# service is unreachable.
class PwnedPasswordValidator < ActiveModel::EachValidator
  RANGE_API_URL = "https://api.pwnedpasswords.com/range/"
  TIMEOUT_OPEN_SECONDS = 2
  TIMEOUT_READ_SECONDS = 5

  def validate_each(record, attribute, value)
    return if value.blank?

    record.errors.add(attribute, :pwned_password) if self.class.pwned?(value)
  end

  def self.pwned?(password)
    sha1 = Digest::SHA1.hexdigest(password.to_s).upcase
    prefix = sha1[0, 5]
    suffix = sha1[5..]

    body = fetch_range(prefix)
    return false if body.blank?

    body.each_line.any? do |line|
      hash_suffix, count = line.strip.split(":", 2)
      hash_suffix&.casecmp?(suffix) && count.to_i > 0
    end
  end

  def self.fetch_range(prefix)
    uri = URI("#{RANGE_API_URL}#{prefix}")
    request = Net::HTTP::Get.new(uri)
    request["Add-Padding"] = "true"
    request["User-Agent"] = "Loomio"

    response = Net::HTTP.start(
      uri.host,
      uri.port,
      use_ssl: true,
      open_timeout: TIMEOUT_OPEN_SECONDS,
      read_timeout: TIMEOUT_READ_SECONDS
    ) { |http| http.request(request) }

    response.is_a?(Net::HTTPSuccess) ? response.body : nil
  rescue Timeout::Error, SocketError, SystemCallError, IOError, OpenSSL::SSL::SSLError
    nil
  end
  private_class_method :fetch_range
end
