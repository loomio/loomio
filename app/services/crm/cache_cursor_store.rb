# frozen_string_literal: true

module Crm
  # CRM PostgreSQL owns acknowledged delivery positions. Rails.cache holds a
  # disposable checkpoint copy, including its reset generation and version.
  class CacheCursorStore
    DEFAULT_CURSOR_VERSION = 2
    CURSOR_VERSIONS = {
      # Loomio 3.4 moved invitation acceptance from events to notifications.
      "membership_acceptances" => 3
    }.freeze

    def initialize(cache: Rails.cache)
      @cache = cache
    end

    def cursor(source:, stream:)
      value = @cache.read(key(source, stream))
      return [ nil, 0 ] if value.blank?
      return [ value.fetch("position")["sort"], value.fetch("position").fetch("id") ] if value.is_a?(Hash)
      return [ value[0]&.to_i, value[1].to_i ] if value.is_a?(Array)

      [ nil, value.to_i ]
    end

    def advance!(source:, stream:, sort:, id:)
      current_sort, current_id = cursor(source:, stream:)
      next_cursor = if sort.nil?
        [ nil, [ current_id, id.to_i ].max ]
      elsif current_sort.nil? || ([ sort.to_i, id.to_i ] <=> [ current_sort, current_id ]) == 1
        [ sort.to_i, id.to_i ]
      else
        [ current_sort, current_id ]
      end

      @cache.write(key(source, stream), next_cursor, expires_in: nil)
    end

    def version(stream:)
      CURSOR_VERSIONS.fetch(stream.to_s, DEFAULT_CURSOR_VERSION)
    end

    def fetch_checkpoint(source:, stream:, client:, cursor_type:)
      value = @cache.read(key(source, stream))
      return value if value.is_a?(Hash)

      checkpoint = client.fetch_checkpoint!(source: source, stream: stream, version: version(stream: stream), cursor_type: cursor_type)
      store_checkpoint!(source: source, stream: stream, checkpoint: checkpoint)
      checkpoint
    end

    def store_checkpoint!(source:, stream:, checkpoint:)
      @cache.write(key(source, stream), checkpoint, expires_in: nil)
    end

    def reset!(source:, stream:)
      @cache.delete(key(source, stream))
    end

    private

    def key(source, stream)
      version = CURSOR_VERSIONS.fetch(stream.to_s, DEFAULT_CURSOR_VERSION)
      "loomio/crm/cursor/v#{version}/#{source}/#{stream}"
    end
  end
end
