# frozen_string_literal: true

require "digest"
require "net/http"

class DisposableEmailDomains
  BLOCKLIST_URL = "https://raw.githubusercontent.com/disposable-email-domains/disposable-email-domains/main/disposable_email_blocklist.conf"
  CACHE_KEY = "disposable_email_domains:remote:v1"
  VERSION_CACHE_KEY = "disposable_email_domains:remote:version:v1"
  ETAG_CACHE_KEY = "disposable_email_domains:remote:etag:v1"
  CACHE_TTL = 30.days
  CACHE_CHECK_INTERVAL = 10.minutes
  REMOTE_DOMAINS_MIN = 1_000
  HTTP_TIMEOUT_OPEN = 5
  HTTP_TIMEOUT_READ = 15
  DOMAIN_FORMAT = /\A[a-z0-9](?:[a-z0-9-]*[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]*[a-z0-9])?)+\z/

  State = Data.define(:domains, :version, :checked_at)

  def self.base_file
    Rails.root.join("config/disposable_email_domains.txt")
  end

  def self.extra_file
    Rails.root.join("config/disposable_email_domains_extra.txt")
  end

  def self.files
    [ base_file, extra_file ]
  end

  def self.domains
    now = monotonic_now
    state = @state
    return state.domains if state && (now - state.checked_at) < CACHE_CHECK_INTERVAL

    # Check the small version marker at most once per CACHE_CHECK_INTERVAL per
    # process so web workers pick up refreshes from background jobs without
    # re-reading the full list on every signup check.
    cached_version = Rails.cache.read(VERSION_CACHE_KEY)
    if state && state.version == cached_version
      @state = state.with(checked_at: now)
      return state.domains
    end

    loaded_domains, loaded_version = load_domains(cached_version)
    @state = State.new(domains: loaded_domains, version: loaded_version, checked_at: now)
    loaded_domains
  end

  def self.reset!
    @state = nil
  end

  def self.blocked?(email)
    domain = extract_domain(email)
    return false if domain.blank?

    parts = domain.split(".")
    return false if parts.length < 2

    current = domains
    (0..(parts.length - 2)).any? do |index|
      current.include?(parts[index..].join("."))
    end
  end

  def self.parse_domains(text)
    text.to_s.each_line(chomp: true).filter_map do |line|
      entry = line.strip.downcase
      next if entry.empty? || entry.start_with?("#")
      next unless DOMAIN_FORMAT.match?(entry)

      entry
    end.uniq.sort
  end

  # Fetch the upstream blocklist with conditional ETag caching and store it in
  # the shared Rails cache. Network or upstream payload errors log a warning and
  # leave the existing cached or bundled list intact.
  def self.refresh!(min_domains: REMOTE_DOMAINS_MIN)
    # Only send If-None-Match when the cached payload is still present so a
    # cache eviction triggers a full download on the next run.
    etag = Rails.cache.read(ETAG_CACHE_KEY) if Rails.cache.exist?(CACHE_KEY)
    response = fetch_remote(etag: etag)

    case response
    when Net::HTTPNotModified
      { status: :not_modified }
    when Net::HTTPSuccess
      parsed = parse_domains(response.body)
      if parsed.size < min_domains
        Rails.logger.warn("DisposableEmailDomains refresh rejected: only #{parsed.size} valid domains")
        return { status: :invalid, count: parsed.size }
      end

      payload = "#{parsed.join("\n")}\n"
      version = Digest::SHA256.hexdigest(payload)
      Rails.cache.write(CACHE_KEY, payload, expires_in: CACHE_TTL)
      Rails.cache.write(VERSION_CACHE_KEY, version, expires_in: CACHE_TTL)
      if response["etag"].present?
        Rails.cache.write(ETAG_CACHE_KEY, response["etag"], expires_in: CACHE_TTL)
      else
        Rails.cache.delete(ETAG_CACHE_KEY)
      end
      reset!
      { status: :updated, count: parsed.size }
    else
      Rails.logger.warn("DisposableEmailDomains refresh failed: HTTP #{response.code}")
      { status: :error, code: response.code }
    end
  rescue Timeout::Error, SocketError, SystemCallError, OpenSSL::SSL::SSLError, Net::HTTPError, IOError => error
    Rails.logger.warn("DisposableEmailDomains refresh failed: #{error.class}: #{error.message}")
    { status: :error, error: error.class.name }
  end

  def self.fetch_remote(etag: nil)
    uri = URI(BLOCKLIST_URL)
    request = Net::HTTP::Get.new(uri)
    request["User-Agent"] = "Loomio-DisposableEmailDomains-Updater"
    request["If-None-Match"] = etag if etag.present?

    Net::HTTP.start(
      uri.host,
      uri.port,
      use_ssl: uri.scheme == "https",
      open_timeout: HTTP_TIMEOUT_OPEN,
      read_timeout: HTTP_TIMEOUT_READ
    ) { |http| http.request(request) }
  end
  private_class_method :fetch_remote

  def self.extract_domain(email)
    return nil if email.blank?

    address = email.to_s.strip.downcase
    return nil unless address.include?("@")

    address.split("@").last&.sub(/\A\[|\]\z/, "")&.chomp(".")
  end
  private_class_method :extract_domain

  def self.load_domains(cached_version)
    set = Set.new
    loaded_version = nil

    if cached_version.present?
      cached_payload = Rails.cache.read(CACHE_KEY)
      if cached_payload.is_a?(String) && cached_payload.present?
        add_lines(set, cached_payload)
        loaded_version = cached_version
      end
    end

    add_file(set, base_file) if loaded_version.nil?
    add_file(set, extra_file)
    [ set.freeze, loaded_version ]
  end
  private_class_method :load_domains

  def self.add_file(set, path)
    return unless File.exist?(path)

    File.foreach(path, chomp: true) do |line|
      entry = line.strip.downcase
      next if entry.empty? || entry.start_with?("#")

      set.add(entry)
    end
  end
  private_class_method :add_file

  def self.add_lines(set, text)
    text.each_line(chomp: true) do |line|
      entry = line.strip.downcase
      next if entry.empty? || entry.start_with?("#")

      set.add(entry)
    end
  end
  private_class_method :add_lines

  def self.monotonic_now
    Process.clock_gettime(Process::CLOCK_MONOTONIC)
  end
  private_class_method :monotonic_now
end
