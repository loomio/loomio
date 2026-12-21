# frozen_string_literal: true

require "fileutils"
require "json"
require "open3"
require "pathname"
require "tempfile"
require "time"
require "tmpdir"
require "yaml"

module Docs
  # The cache has one PNG per language/path and one manifest, never historical
  # copies. Regeneration is selected explicitly; filenames stay stable.
  module Screenshots
    ROOT = Pathname(__dir__).parent.parent.freeze
    URL_ROOT = "/docs-screenshots"
    HOSTED_ROOT = "https://user-manual-screenshots.loomio.com"
    BUCKET = "user-manual-screenshots"
    THEMES = %w[light dark].freeze

    def self.validate_theme!(theme)
      raise ArgumentError, "Unknown screenshot theme: #{theme}" unless THEMES.include?(theme)
    end

    def self.key(locale, recipe, theme: "light")
      validate_theme!(theme)
      image = recipe.fetch("image")
      theme == "dark" ? "#{locale}/dark/#{image}" : "#{locale}/#{image}"
    end

    def self.manifest_key(locale, theme: "light")
      validate_theme!(theme)
      theme == "dark" ? "#{locale}/dark/.generation.json" : "#{locale}/.generation.json"
    end

    def self.manifest_entries(manifest, locale, theme: "light")
      validate_theme!(theme)
      if theme == "dark"
        manifest.select { |entry_key, _| entry_key.start_with?("#{locale}/dark/") }
      else
        manifest.select { |entry_key, _| entry_key.start_with?("#{locale}/") && !entry_key.start_with?("#{locale}/dark/") }
      end
    end

    def self.catalog
      @catalog ||= begin
        output, status = Open3.capture2("node", ROOT.join("docs/help/screenshot_catalog.mjs").to_s)
        raise "Cannot discover screenshot recipes" unless status.success?
        JSON.parse(output)
      end
    end

    def self.images
      @images ||= catalog.to_h { |recipe| [recipe.fetch("image"), recipe] }
    end

    def self.labels(app_locale)
      # Specs mix fixed fictional content with interface text. Keep the fixed
      # content and accept locale equivalents for literal interface assertions.
      flatten = lambda do |values, prefix = "", result = {}|
        values.each do |key, value|
          name = "#{prefix}#{key}"
          value.is_a?(Hash) ? flatten.call(value, "#{name}.", result) : result[name] = value
        end
        result
      end
      result = Hash.new { |hash, key| hash[key] = [] }
      Dir.glob(ROOT.join("config/locales/*.en.yml")).sort.each do |source|
        kind = File.basename(source, ".en.yml")
        english = flatten.call(YAML.safe_load_file(ROOT.join("config/locales/#{kind}.en.yml")).fetch("en"))
        translated = flatten.call(YAML.safe_load_file(ROOT.join("config/locales/#{kind}.#{app_locale}.yml")).fetch(app_locale))
        english.each do |key, value|
          target = translated[key]
          next unless value.is_a?(String) && target.is_a?(String) && !value.include?("%{")
          result[value] << target unless result[value].include?(target)
        end
      end
      result
    end

    def self.rsync_target
      target = ENV["DOCS_SCREENSHOTS_RSYNC_TARGET"].to_s.strip
      return target unless target.empty?

      env_file = ROOT.join(".env.development.local")
      return nil unless env_file.file?

      line = env_file.readlines.find { |l| l.start_with?("DOCS_SCREENSHOTS_RSYNC_TARGET=") }
      line&.split("=", 2)&.last&.strip&.delete_prefix('"')&.delete_suffix('"')&.delete_prefix("'")&.delete_suffix("'")
    end

    # Publish existing local captures via rsync, then their generation metadata.
    # A failed image upload leaves the previous hosted manifest in place.
    def self.publish(locale, recipes, directory, theme: "light")
      validate_theme!(theme)
      target = rsync_target
      raise "Set DOCS_SCREENSHOTS_RSYNC_TARGET (in env or .env.development.local) before publishing" if target.to_s.empty?

      directory = Pathname(directory)
      destination = target.end_with?("/") ? target : "#{target}/"
      relative_paths = recipes.map { |recipe| key(locale, recipe, theme: theme) }
      return false unless system("rsync", "-azR", "--chmod=Du=rwx,Dg=rx,Do=rx,Fu=rw,Fg=r,Fo=r",
        *relative_paths, destination, chdir: directory.to_s)

      manifest = JSON.parse(directory.join(".generation.json").read)
      entries = manifest_entries(manifest, locale, theme: theme)
      entries.transform_values! { |entry| entry.slice("generated_at") }
      manifest_relative = manifest_key(locale, theme: theme)
      Dir.mktmpdir("screenshot-manifest-") do |tmp|
        manifest_file = Pathname(tmp).join(manifest_relative)
        FileUtils.mkdir_p(manifest_file.dirname)
        manifest_file.write(JSON.pretty_generate(entries) + "\n")
        system("rsync", "-azR", "--chmod=Du=rwx,Dg=rx,Do=rx,Fu=rw,Fg=r,Fo=r",
          manifest_relative, destination, chdir: tmp)
      end
    end

    class Cache
      def initialize(directory)
        @directory = Pathname(directory).expand_path
        @manifest_path = @directory.join(".generation.json")
        @manifest = @manifest_path.file? ? JSON.parse(@manifest_path.read) : {}
      end

      def status(locale, recipe, theme: "light")
        key = Screenshots.key(locale, recipe, theme: theme)
        @directory.join(key).file? ? "present" : "missing"
      end

      def store(locale, recipe, source, theme: "light")
        key = Screenshots.key(locale, recipe, theme: theme)
        destination = @directory.join(key)
        raise "Capture missing: #{source}" unless Pathname(source).file?
        atomic_write(destination, File.binread(source))
        @manifest[key] = {"generated_at" => Time.now.utc.iso8601}
        atomic_write(@manifest_path, JSON.pretty_generate(@manifest.sort.to_h) + "\n")
      end

      private

      def atomic_write(destination, bytes)
        FileUtils.mkdir_p(destination.dirname)
        Tempfile.create([".capture-", destination.extname], destination.dirname) do |file|
          file.binmode
          file.write(bytes)
          file.flush
          file.chmod(0o644)
          File.rename(file.path, destination)
        end
      end
    end
  end
end
