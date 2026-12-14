# frozen_string_literal: true

namespace :loomio do
  desc "Refresh config/disposable_email_domains.txt from disposable-email-domains/disposable-email-domains"
  task update_disposable_email_domains: :environment do
    require "net/http"
    uri = URI("https://raw.githubusercontent.com/disposable-email-domains/disposable-email-domains/main/disposable_email_blocklist.conf")
    response = Net::HTTP.get_response(uri)
    abort "Failed to fetch blocklist: HTTP #{response.code}" unless response.is_a?(Net::HTTPSuccess)

    domains = response.body.lines.map { |l| l.strip.downcase }.reject { |l| l.empty? || l.start_with?("#") }.uniq.sort
    path = Rails.root.join("config/disposable_email_domains.txt")
    File.write(path, "#{domains.join("\n")}\n")
    puts "Updated #{path} (#{domains.length} domains)"
  end
end
