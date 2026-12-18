# frozen_string_literal: true

require "json"
require "pathname"
require "yaml"

module Docs
  # Loads the merged All Hands Sailing Club screenshot content pack for a locale.
  #
  # English ("en") merges:
  #   1. config/demo_groups/member_orgs.yml (canonical cast, assets, tags, 5 core threads & polls)
  #   2. docs/help/screenshot_content/en.yml (manual-only scenarios, templates, calendar & Playwright inputs)
  #
  # Translated locales overlay docs/help/screenshot_content/locales/<locale>.yml on top of the
  # English base structure, keeping non-translatable structural fields (keys, usernames, emails,
  # asset paths, numeric config) intact while replacing every user-visible string.
  module ScreenshotContent
    ROOT = Pathname(__dir__).parent.parent.freeze
    BASE_TEMPLATE_PATH = ROOT.join("config/demo_groups/member_orgs.yml").freeze
    CONTENT_DIR = ROOT.join("docs/help/screenshot_content").freeze
    ENGLISH_PATH = CONTENT_DIR.join("en.yml").freeze
    LOCALES_DIR = CONTENT_DIR.join("locales").freeze

    def self.load(locale = "en")
      code = normalize_locale(locale)
      base = build_english
      return base if code == "en"

      overlay_path = locale_path(code)
      return base unless overlay_path&.file?

      overlay = YAML.safe_load_file(overlay_path, aliases: false) || {}
      deep_merge(base, overlay)
    end

    def self.export_json(locale = "en")
      JSON.generate(load(locale))
    end

    def self.normalize_locale(locale)
      raw = locale.to_s.strip
      return "en" if raw.empty? || raw == "en"

      raw.tr("_", "-").downcase
    end

    def self.locale_path(code)
      candidates = [
        LOCALES_DIR.join("#{code}.yml"),
        LOCALES_DIR.join("#{code.tr('-', '_')}.yml"),
        LOCALES_DIR.join("#{code.split('-').first}.yml")
      ].uniq
      candidates.find(&:file?)
    end

    def self.build_english
      demo = YAML.safe_load_file(BASE_TEMPLATE_PATH, aliases: false)
      manual = YAML.safe_load_file(ENGLISH_PATH, aliases: false)

      base_group = {
        "name" => demo.fetch("name"),
        "description" => demo.fetch("description"),
        "cover_photo" => demo.fetch("cover_photo"),
        "logo" => demo.fetch("logo"),
        "facilitator" => demo.fetch("facilitator")
      }

      base_tags = demo.fetch("tags").each_with_index.to_h do |name, idx|
        keys = %w[start_here elections_dues regatta_funding safety_racing club_fleet]
        [ keys.fetch(idx, "tag_#{idx}"), name ]
      end

      people = demo.fetch("people").each_with_object({}) do |person, acc|
        acc[person.fetch("key")] = person.dup
      end

      discussions = demo.fetch("discussions").each_with_object({}) do |disc, acc|
        acc[disc.fetch("key")] = disc.dup
      end

      polls = demo.fetch("polls").each_with_object({}) do |poll, acc|
        acc[poll.fetch("key")] = poll.dup
      end

      merged = {
        "base" => {
          "group" => base_group,
          "tags" => base_tags,
          "people" => people,
          "discussions" => discussions,
          "polls" => polls,
          "poll_comments" => demo.fetch("poll_comments", []),
          "notifications" => demo.fetch("notifications", [])
        }
      }

      deep_merge(merged, manual)
    end

    def self.deep_merge(left, right)
      return right unless left.is_a?(Hash) && right.is_a?(Hash)

      left.merge(right) do |_key, old_val, new_val|
        if old_val.is_a?(Hash) && new_val.is_a?(Hash)
          deep_merge(old_val, new_val)
        else
          new_val
        end
      end
    end
  end
end

if $PROGRAM_NAME == __FILE__
  locale = ARGV[0] || "en"
  puts Docs::ScreenshotContent.export_json(locale)
end
