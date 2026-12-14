# frozen_string_literal: true

class DisposableEmailDomains
  def self.files
    [
      Rails.root.join("config/disposable_email_domains.txt"),
      Rails.root.join("config/disposable_email_domains_extra.txt")
    ]
  end

  def self.domains
    @domains ||= load_domains
  end

  def self.reset!
    @domains = nil
  end

  def self.blocked?(email)
    domain = extract_domain(email)
    return false if domain.blank?

    parts = domain.split(".")
    return false if parts.length < 2

    (0..(parts.length - 2)).any? do |index|
      domains.include?(parts[index..].join("."))
    end
  end

  def self.extract_domain(email)
    return nil if email.blank?

    address = email.to_s.strip.downcase
    return nil unless address.include?("@")

    address.split("@").last&.sub(/\A\[|\]\z/, "")&.chomp(".")
  end
  private_class_method :extract_domain

  def self.load_domains
    set = Set.new
    files.each do |path|
      next unless File.exist?(path)

      File.foreach(path, chomp: true) do |line|
        entry = line.strip.downcase
        next if entry.empty? || entry.start_with?("#")

        set.add(entry)
      end
    end
    set.freeze
  end
  private_class_method :load_domains
end
