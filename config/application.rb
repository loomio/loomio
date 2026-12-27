require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

require_relative '../lib/version'
require_relative '../lib/test_database_url'
require_relative '../lib/spam_rules_middleware'
require_relative '../lib/immutable_asset_cache_middleware'
require_relative '../lib/spam_mail_interceptor'
require_relative '../lib/active_model_serializers'

def lmo_asset_host(path = nil)
  parts = []
  parts << (ENV['FORCE_SSL'] ? 'https://' : 'http://')
  parts << ENV['CANONICAL_HOST']
  if ENV['CANONICAL_PORT']
    parts << ':'
    parts << ENV['CANONICAL_PORT']
  end
  parts << path
  parts.compact.join('')
end

module Loomio
  class Application < Rails::Application
    # Dotenv has loaded by the time this class body runs. Keep explicit database
    # configuration, otherwise isolate linked worktrees from the main test DB.
    if Rails.env.test?
      ENV["DATABASE_URL"] ||= ENV["TEST_DATABASE_URL"] || TestDatabaseUrl.resolve(root: Rails.root)
    end

    config.load_defaults 6.0
    config.yjit = false
    config.zjit = !Rails.env.local?
    config.middleware.insert_before 0, ImmutableAssetCacheMiddleware
    config.middleware.use Rack::Deflater
    config.middleware.use Rack::Attack
    config.middleware.use SpamRulesMiddleware
    config.active_job.queue_adapter = :solid_queue
    config.mission_control.jobs.http_basic_auth_enabled = false

    config.generators do |g|
      g.test_framework  :rspec, :fixture => false
    end

    config.active_record.belongs_to_required_by_default = false

    config.force_ssl = ENV['FORCE_SSL'].present?
    config.assume_ssl = ENV['ASSUME_SSL'].present?

    config.ssl_options = { redirect: { exclude: -> request { request.path =~ /(email_processor|up|inbound_emails)/ } } }

    config.i18n.enforce_available_locales = false
    config.i18n.fallbacks = [:en]

    config.action_controller.action_on_unpermitted_parameters = :raise

    if ENV['HOTCELL_ROOT'].present?
      config.active_storage.variant_processor = ActiveStorage::HotCell::Client::Transformers::Image::Vips
      config.active_storage.analyzers = [
        ActiveStorage::HotCell::Client::Analyzers::Image::Vips,
        ActiveStorage::HotCell::Client::Analyzers::Video::FFprobe,
        ActiveStorage::HotCell::Client::Analyzers::Audio::FFprobe
      ]
      config.active_storage.previewers = [
        ActiveStorage::HotCell::Client::Previewers::Pdf::Poppler,
        ActiveStorage::HotCell::Client::Previewers::Video::FFmpeg
      ]
    else
      config.active_storage.variant_processor = :vips
    end

    if ENV['AWS_BUCKET']
      config.active_storage.service = :amazon
    else
      config.active_storage.service = ENV.fetch('ACTIVE_STORAGE_SERVICE', :local)
    end

    config.action_mailbox.ingress = :relay
    config.action_mailbox.incinerate_after = 60.days

    config.action_mailer.raise_delivery_errors = true
    config.action_mailer.perform_deliveries = true

    if ENV['SMTP_SERVER']
      config.action_mailer.delivery_method = :smtp
      config.action_mailer.smtp_settings = {
        address: ENV['SMTP_SERVER'],
        port: ENV['SMTP_PORT'],
        authentication: ENV['SMTP_AUTH'],
        user_name: ENV['SMTP_USERNAME'],
        password: ENV['SMTP_PASSWORD'],
        domain: ENV['SMTP_DOMAIN'],
        ssl: ENV['SMTP_USE_SSL'].present?,
        openssl_verify_mode: ENV.fetch('SMTP_SSL_VERIFY_MODE', 'none') # options: none, peer, client_once, fail_if_no_peer_cert
      }.compact
    else
      config.action_mailer.delivery_method = :test
    end

    config.action_mailer.default_url_options = config.action_controller.default_url_options = {
      host:     ENV['CANONICAL_HOST'],
      port:     ENV['CANONICAL_PORT'],
      protocol: ENV['FORCE_SSL'] ? 'https' : 'http'
    }.compact

    config.action_mailer.asset_host = lmo_asset_host

    config.action_controller.include_all_helpers = false

    config.action_cable.url = ENV['ACTION_CABLE_URL'] if ENV['ACTION_CABLE_URL']
    config.action_cable.allowed_request_origins = [
      /https?:\/\/#{Regexp.escape(ENV['CANONICAL_HOST'].to_s)}/,
      /https?:\/\/localhost:\d+/
    ]

    redis_url = ENV['REDIS_CACHE_URL'].presence || ENV['REDIS_URL'].presence

    config.cache_store =
      if redis_url.nil?
        :solid_cache_store
      else
        [:redis_cache_store, {
          url: redis_url,
          namespace: Rails.env,
          pool: { size: Integer(ENV.fetch('REDIS_POOL_SIZE', 5)) },
          # Treat Redis outages as cache misses rather than crashing requests
          error_handler: ->(method:, returning:, exception:) {
            Rails.logger.error("redis cache #{method} failed: #{exception.class}: #{exception.message}")
          }
        }]
      end
    config.action_dispatch.use_cookies_with_metadata = false

    if ENV['DISABLE_IPSPOOFINGCHECK']
      config.action_dispatch.ip_spoofing_check = false
    end

    config.action_dispatch.default_headers = {
      'X-Frame-Options' => 'SAMEORIGIN',
      'X-XSS-Protection' => '1; mode=block',
      'X-Content-Type-Options' => 'nosniff',
      'X-Download-Options' => 'noopen',
      'X-Permitted-Cross-Domain-Policies' => 'none',
      'Referrer-Policy' => 'strict-origin-when-cross-origin'
    }

    config.active_storage.content_types_allowed_inline = %w(audio/webm video/webm image/png image/gif image/jpeg image/tiff image/vnd.adobe.photoshop image/vnd.microsoft.icon application/pdf)

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.add_autoload_paths_to_load_path = false
    config.autoload_lib(ignore: %w[assets tasks collab_server collab_server.rb active_model_serializers active_model_serializers.rb])
  end
end
