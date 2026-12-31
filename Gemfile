source 'https://rubygems.org'

ruby file: '.ruby-version'
gem 'rails', github: 'rails/rails', branch: 'main'
gem 'json'
gem 'uri'
gem 'rake'
gem 'pg'
gem 'phlex-rails'
gem 'bcrypt'
gem 'cancancan'
gem 'nokogiri'
gem 'redcarpet', '~> 3.6.1'
gem 'paper_trail', '~> 17.0.1'
gem 'solid_queue'
gem 'mission_control-jobs'
gem 'friendly_id', '~> 5.7.0'
gem 'faraday', '~> 2.17'
gem 'faraday-follow_redirects', '~> 0.5'
gem 'csv'
gem 'rubyzip', '~> 3.10', require: false
gem 'browser', '~> 6.2.0'
gem "aws-sdk-s3", require: false
gem "aws-sdk-sesv2", require: false
gem "googleauth"
gem 'activestorage-hotcell-client'
gem 'image_processing', '~> 2.2', require: false
gem 'mini_magick', '~> 5.4', require: false
gem "ruby-vips", require: false
gem "stackprof"
gem "sentry-rails"
gem 'propshaft', '~> 1.3'
gem 'maxminddb'
gem "cld"
gem 'premailer-rails'
gem 'icalendar'
gem 'rack-attack'
gem 'bootsnap', require: false
gem 'solid_cache'
gem 'solid_cable'
gem 'redis', '< 6' # optional: used for cache + cable when REDIS_CACHE_URL is set (else solid_*)
gem 'ruby-saml'
gem 'puma'
gem 'reverse_markdown'
gem 'discard', '~> 2.0'
gem 'terminal-table'
gem 'tzinfo-data'
gem 'pg_search'
gem 'actionpack-cloudflare'
gem 'web-push'
gem 'webauthn'
gem 'websocket-driver' # lib/collab_server
gem 'nio4r' # lib/collab_server

group :development, :test do
  gem 'byebug'
  gem 'factory_bot_rails'
  gem 'faker'
  gem 'dotenv-rails'
  gem 'rails-controller-testing'
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem 'web-console'
end

group :test do
  gem 'minitest', '~> 6.1'
  gem 'minitest-mock'
  gem 'webmock'
  gem 'rack_session_access'
  gem 'drb'
end

group :production do
  gem 'rack-timeout'
  gem 'thruster'
end

