# frozen_string_literal: true

module Crm
  module Config
    DEFAULT_BATCH_SIZE = 1_000
    DEFAULT_MAX_BATCHES_PER_STREAM = 0

    module_function

    def url
      ENV["LOOMIO_CRM_URL"].presence || ENV["LOOMIO_CMS_URL"].presence
    end

    def api_token
      ENV["LOOMIO_CRM_API_TOKEN"].presence || ENV["LOOMIO_CMS_API_TOKEN"].presence
    end

    def source
      ENV["LOOMIO_CRM_SOURCE"].presence || ENV["LOOMIO_CMS_SOURCE"].presence
    end

    def batch_size
      (ENV["LOOMIO_CRM_SYNC_BATCH_SIZE"].presence || ENV["LOOMIO_CMS_SYNC_BATCH_SIZE"].presence || DEFAULT_BATCH_SIZE).to_i
    end

    def max_batches_per_stream
      (ENV["LOOMIO_CRM_SYNC_MAX_BATCHES_PER_STREAM"].presence ||
        ENV["LOOMIO_CMS_SYNC_MAX_BATCHES_PER_STREAM"].presence ||
        DEFAULT_MAX_BATCHES_PER_STREAM).to_i
    end

    def enabled?
      source.present? && url.present? && api_token.present?
    end
  end
end
