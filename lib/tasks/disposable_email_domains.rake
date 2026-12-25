# frozen_string_literal: true

namespace :loomio do
  desc "Refresh config/disposable_email_domains.txt from disposable-email-domains/disposable-email-domains"
  task update_disposable_email_domains: :environment do
    require "net/http"
    uri = URI(DisposableEmailDomains::BLOCKLIST_URL)
    response = Net::HTTP.get_response(uri)
    abort "Failed to fetch blocklist: HTTP #{response.code}" unless response.is_a?(Net::HTTPSuccess)

    domains = DisposableEmailDomains.parse_domains(response.body)
    if domains.length < DisposableEmailDomains::REMOTE_DOMAINS_MIN
      abort "Refusing to write blocklist: only #{domains.length} valid domains parsed"
    end

    path = DisposableEmailDomains.base_file
    File.write(path, "#{domains.join("\n")}\n")
    DisposableEmailDomains.reset!
    puts "Updated #{path} (#{domains.length} domains)"
  end
end
