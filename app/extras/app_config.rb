class AppConfig
  CONFIG_FILES = %w[
    webhook_event_kinds
    colors
    emojis
    poll_types
    poll_templates
    discussion_templates
    providers
    doctypes
    locales
    time_zones
  ]

  BANNED_CHARS = %(\\s:,;\\[\\]'"`<>)
  EMAIL_REGEX  = /[^#{BANNED_CHARS}]+?@[^#{BANNED_CHARS}]+/
  URL_REGEX    = %r{https?://(www\.)?[-a-zA-Z0-9@:%._+~#=]{2,256}\.[a-z]{2,6}\b([-a-zA-Z0-9@:%_+.~#?&//=]*)}

  CONFIG_FILES.each do |config|
    define_singleton_method(config) do
      instance_variable_get(:"@#{config}") ||
        instance_variable_set(:"@#{config}", YAML.load_file(Rails.root.join("config", "#{config}.yml")))
    end
  end

  def self.release
    @release ||= `git rev-parse HEAD`.strip.presence || File.mtime("app").to_i.to_s
  end

  def self.discarded_group_deletion_after_days
    positive_integer_env("LOOMIO_DELETE_DISCARDED_GROUPS_AFTER_X_DAYS")
  end

  def self.discarded_subgroup_deletion_after_days
    positive_integer_env("LOOMIO_DELETE_DISCARDED_SUBGROUPS_AFTER_X_DAYS")
  end

  def self.discarded_thread_deletion_after_days
    positive_integer_env("LOOMIO_DELETE_DISCARDED_THREADS_AFTER_X_DAYS")
  end

  def self.orphan_user_deletion_after_days
    positive_integer_env("LOOMIO_DELETE_ORPHAN_USERS_AFTER_X_DAYS")
  end

  def self.positive_integer_env(key)
    value = ENV[key]
    value.to_i if value&.match?(/\A[1-9][0-9]*\z/)
  end
  private_class_method :positive_integer_env

  def self.default_onboarding_group_id
    ENV["DEFAULT_ONBOARDING_GROUP_ID"].presence&.to_i
  end

  def self.local_login_enabled?
    !ENV.key?('FEATURES_DISABLE_LOCAL_LOGIN') && !ENV.key?('FEATURES_DISABLE_EMAIL_LOGIN')
  end

  def self.sso_update_user_profile_on_login?
    ENV['LOOMIO_SSO_FORCE_USER_ATTRS'].present? ||
      ENV['LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN'].present?
  end

  def self.sso_disable_edit_user_profile?
    ENV['LOOMIO_SSO_FORCE_USER_ATTRS'].present? ||
      ENV['LOOMIO_DISABLE_EDIT_USER_PROFILE'].present?
  end

  def self.oauth_authorization_url
    ENV.fetch('OAUTH_AUTH_URL')
  end

  def self.oauth_scope
    ENV.fetch('OAUTH_SCOPE')
  end

  def self.saml_allow_idp_initiated?
    ENV['SAML_ALLOW_IDP_INITIATED'].present?
  end

  def self.saml_attribute_email
    ENV['SAML_ATTR_EMAIL'].presence
  end

  def self.saml_attribute_name
    ENV['SAML_ATTR_NAME'].presence
  end

  def self.saml_attribute_given_name
    ENV['SAML_ATTR_GIVEN_NAME'].presence
  end

  def self.saml_attribute_family_name
    ENV['SAML_ATTR_FAMILY_NAME'].presence
  end

  def self.saml_idp_metadata
    ENV['SAML_IDP_METADATA']
  end

  def self.saml_idp_metadata_url
    ENV.fetch('SAML_IDP_METADATA_URL')
  end

  def self.saml_issuer
    ENV.fetch('SAML_ISSUER', nil)
  end

  def self.image_regex
    doctypes.detect { |type| type['name'] == 'image' }['regex']
  end

  def self.theme
    brand_colors = {
      yellow50: "#FFF7E0",
      yellow425: "#F5C401",
      blue35: "#F1F8FF",
      blue50: "#EBF4FF",
      blue400: "#1F87FF",
      blue500: "#0070E0",
      green50: "#EDFAF3",
      green400: "#22B866",
      green600: "#0D7A3C",
      red50: "#FEF1F1",
      red400: "#F05252",
      red500: "#D43030",
      grey50: "#F5F5F5",
      grey100: "#E8E8E8",
      grey700: "#212121",
      grey800: "#121212",
      white: "#FFFFFF"
    }

    light = {
      background: ENV['THEME_LIGHT_BACKGROUND'],
      "on-background": ENV['THEME_LIGHT_ON_BACKGROUND'],
      surface: ENV['THEME_LIGHT_SURFACE'],
      "on-surface": ENV['THEME_LIGHT_ON_SURFACE'],
      "on-primary": ENV['THEME_LIGHT_ON_PRIMARY'],
      "on-accent": ENV['THEME_LIGHT_ON_ACCENT'],
      appbar: ENV['THEME_LIGHT_APPBAR'],
      "appbar-scrolled": ENV['THEME_LIGHT_APPBAR_SCROLLED'],
      drawer: ENV['THEME_LIGHT_DRAWER'],
      "thread-drawer": ENV['THEME_LIGHT_THREAD_DRAWER'],
      primary: ENV['THEME_LIGHT_PRIMARY'],
      accent: ENV['THEME_LIGHT_ACCENT'],
      anchor: ENV['THEME_LIGHT_ANCHOR'],
      info: ENV['THEME_LIGHT_INFO'],
      success: ENV['THEME_LIGHT_SUCCESS'],
      error: ENV['THEME_LIGHT_ERROR'],
      warning: ENV['THEME_LIGHT_WARNING']
    }

    dark = {
      background: ENV['THEME_DARK_BACKGROUND'],
      "on-background": ENV['THEME_DARK_ON_BACKGROUND'],
      surface: ENV['THEME_DARK_SURFACE'],
      "on-surface": ENV['THEME_DARK_ON_SURFACE'],
      "on-primary": ENV['THEME_DARK_ON_PRIMARY'],
      "on-accent": ENV['THEME_DARK_ON_ACCENT'],
      appbar: ENV['THEME_DARK_APPBAR'],
      "appbar-scrolled": ENV['THEME_DARK_APPBAR_SCROLLED'],
      drawer: ENV['THEME_DARK_DRAWER'],
      "thread-drawer": ENV['THEME_DARK_THREAD_DRAWER'],
      primary: ENV['THEME_DARK_PRIMARY'],
      accent: ENV['THEME_DARK_ACCENT'],
      anchor: ENV['THEME_DARK_ANCHOR'],
      info: ENV['THEME_DARK_INFO'],
      success: ENV['THEME_DARK_SUCCESS'],
      error: ENV['THEME_DARK_ERROR'],
      warning: ENV['THEME_DARK_WARNING']
    }

    site_name = ENV['SITE_NAME'].presence || ENV['CANONICAL_HOST'].presence

    {
      brand_colors: brand_colors,
      site_name: site_name,
      site_short_name: ENV['SITE_SHORT_NAME'].presence || site_name,
      site_description: ENV.fetch('SITE_DESCRIPTION', I18n.t('email.loomio_app_description')),
      terms_url: ENV['TERMS_URL'],
      privacy_url: ENV['PRIVACY_URL'],
      canonical_host: ENV['CANONICAL_HOST'],
      reply_hostname: ENV['REPLY_HOSTNAME'],
      help_url: ENV.fetch('HELP_URL', '/docs/en'),
      icon_src: ENV.fetch('THEME_ICON_SRC', "/brand/favicon-yellow-on-transparent.svg"),
      favicon16_src: ENV.fetch('THEME_FAVICON_16_SRC', ENV.fetch('THEME_ICON_SRC', "/brand/favicon-yellow-on-transparent-16.png")),
      favicon32_src: ENV.fetch('THEME_FAVICON_32_SRC', ENV.fetch('THEME_ICON_SRC', "/brand/favicon-yellow-on-transparent-32.png")),
      touch_icon_src: ENV.fetch('THEME_TOUCH_ICON_SRC', ENV.fetch('THEME_ICON_SRC', "/brand/icon-yellow-on-white-256.png")),
      icon192_src: ENV.fetch('THEME_ICON_192_SRC', ENV.fetch('THEME_ICON_SRC', "/brand/icon-yellow-on-white-192.png")),
      icon512_src: ENV.fetch('THEME_ICON_512_SRC', ENV.fetch('THEME_ICON_SRC', "/brand/icon-yellow-on-white-512.png")),
      icon_maskable192_src: ENV['THEME_ICON_MASKABLE_192_SRC'].presence || ("/brand/icon-maskable-192.png" if ENV['THEME_ICON_192_SRC'].blank? && ENV['THEME_ICON_SRC'].blank?),
      icon_maskable512_src: ENV['THEME_ICON_MASKABLE_512_SRC'].presence || ("/brand/icon-maskable-512.png" if ENV['THEME_ICON_512_SRC'].blank? && ENV['THEME_ICON_SRC'].blank?),
      app_logo_src: ENV.fetch('THEME_APP_LOGO_SRC', "/brand/logo-current-color.svg"),
      saml_login_provider_name: ENV.fetch('SAML_LOGIN_PROVIDER_NAME', 'SAML'),
      oauth_login_provider_name: ENV.fetch('OAUTH_LOGIN_PROVIDER_NAME', 'OAUTH'),
      # used in emails
      email_header_logo_src: ENV.fetch('THEME_EMAIL_HEADER_LOGO_SRC', "/brand/logo-yellow-96h.png"),
      email_footer_logo_src: ENV.fetch('THEME_EMAIL_FOOTER_LOGO_SRC', "/brand/logo-yellow-48h.png"),
      primary_color: light[:primary].presence || brand_colors[:blue500],
      dark_primary_color: dark[:primary].presence || brand_colors[:yellow425],
      accent_color: light[:accent].presence || ENV.fetch('THEME_ACCENT_COLOR', brand_colors[:yellow425]),
      dark_accent_color: dark[:accent].presence || brand_colors[:yellow425],
      text_on_primary_color: light[:"on-primary"].presence || ENV.fetch('THEME_TEXT_ON_PRIMARY_COLOR', '#ffffff'),
      dark_text_on_primary_color: dark[:"on-primary"].presence || brand_colors[:grey700],
      text_on_accent_color: light[:"on-accent"].presence || ENV.fetch('THEME_TEXT_ON_ACCENT_COLOR', brand_colors[:grey700]),
      dark_text_on_accent_color: dark[:"on-accent"].presence || brand_colors[:grey700],
      default_invitation_message: ENV['THEME_DEFAULT_INVITATION_MESSAGE'],
      default_dark_theme: ENV.fetch('THEME_DEFAULT_DARK_THEME', 'dark'),
      default_light_theme: ENV.fetch('THEME_DEFAULT_LIGHT_THEME', 'light'),
      background_gradient: {
        light: ENV['THEME_LIGHT_BACKGROUND_GRADIENT'],
        dark: ENV['THEME_DARK_BACKGROUND_GRADIENT']
      },
      light: light,
      dark: dark
    }
  end

  def self.demo_groups_enabled?
    ENV['LOOMIO_DEMO_GROUPS'].present?
  end

  def self.public_demo_groups_enabled?
    ENV['LOOMIO_PUBLIC_DEMO_GROUPS'].present?
  end

  def self.subscriptions_enabled?
    ENV["LOOMIO_SUBSCRIPTIONS"].present?
  end

  def self.trial_days
    raw = ENV["LOOMIO_TRIAL_DAYS"].presence || ENV["TRIAL_DAYS"].presence
    days = raw.to_i
    days if days.positive?
  end

  def self.trial_invitations_rate_limit
    raw = ENV["LOOMIO_TRIAL_INVITATIONS_RATE_LIMIT"].presence || ENV["TRIAL_INVITATIONS_RATE_LIMIT"].presence
    raw&.to_i
  end

  def self.disposable_email_guard_enabled?
    ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"].present?
  end

  def self.app_features
    subscriptions = subscriptions_enabled?
    days = trial_days

    {
      env: Rails.env,
      subscriptions: subscriptions,
      loomio_subscriptions: subscriptions,
      demos: demo_groups_enabled?,
      public_demos: public_demo_groups_enabled?,
      trials: subscriptions && days.present?,
      trial_days: days,
      training_call_url: ENV['LOOMIO_TRAINING_CALL_URL'].presence,
      gray_sidebar_logo_in_dark_mode: ENV.fetch('FEATURES_GRAY_SIDEBAR_LOGO_IN_DARK_MODE', false),
      new_thread_button: !!ENV.fetch('FEATURES_NEW_THREAD_BUTTON', false),
      local_login: local_login_enabled?,
      create_user: !ENV['FEATURES_DISABLE_CREATE_USER'],
      reveal_email_account_status: ENV['FEATURES_REVEAL_EMAIL_ACCOUNT_STATUS'].present?,
      create_group: !ENV['FEATURES_DISABLE_CREATE_GROUP'],
      public_groups: !ENV['FEATURES_DISABLE_PUBLIC_GROUPS'],
      help_link: !ENV['FEATURES_DISABLE_HELP_LINK'],
      ai_help: HelpAssistantService.available?,
      public_ai_help: HelpAssistantService.public_available?,
      example_content: !ENV['FEATURES_DISABLE_EXAMPLE_CONTENT'],
      thread_from_mail: !ENV['FEATURES_DISABLE_THREAD_FROM_MAIL'],
      explore_public_groups: ENV.fetch('FEATURES_EXPLORE_PUBLIC_GROUPS', false),
      restrict_explore_to_signed_in_users: ENV.fetch('LOOMIO_RESTRICT_EXPLORE_TO_SIGNED_IN_USERS', false),
      template_gallery: ENV.fetch('FEATURES_TEMPLATE_GALLERY', false),
      show_contact: ENV['FEATURES_SHOW_CONTACT'].present?,
      show_contact_consent: ENV.fetch('FEATURES_SHOW_CONTACT_CONSENT', false),
      sso_disable_edit_profile: sso_disable_edit_user_profile?,
      sentry_sample_rate: ENV.fetch('SENTRY_SAMPLE_RATE', 0.05).to_f,
      hidden_poll_templates: [],
      transcription: false,
      max_message_length: ENV.fetch('LMO_MAX_MESSAGE_LENGTH', 100000)
    }
  end

  def self.user_manual
    {
      title: ENV['LOOMIO_HELP_TITLE'].presence,
      subtitle: ENV['LOOMIO_HELP_SUBTITLE'].presence,
      url: ENV['LOOMIO_HELP_URL'].presence
    }
  end

  def self.json_parse_or_false(name)
    if ENV[name]
      JSON.parse(ENV[name])
    else
      false
    end
  end
end
