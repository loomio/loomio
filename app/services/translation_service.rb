require "google/cloud/translate"

class TranslationService
  extend LocalesHelper

  CHARACTERS_MINUTE_MAX = 100_000
  CHARACTERS_DAY_MAX = 1_000_000
  DEMO_CHARACTERS_MINUTE_MAX = 1_000_000
  DEMO_CHARACTERS_DAY_MAX = 10_000_000

  class LimitReached < StandardError
  end

  GOOGLE_LOCALES = %w[af sq am ar hy as ay az bm eu be bn bho bs bg ca ceb zh-CN zh zh-TW co hr cs da dv doi nl en eo et ee fil fi fr fy gl ka de el gn gu ht ha haw he iw hi hmn hu is ig ilo id ga it ja jv jw kn kk km rw gom ko kri ku ckb ky lo la lv ln lt lg lb mk mai mg ms ml mt mi mr mni-Mtei lus mn my ne no ny or om ps fa pl pt pa qu ro ru sm sa gd nso sr st sn sd si sk sl so es su sw sv tl tg ta tt te th ti ts tr tk ak uk ur ug uz vi cy xh yi yo zu]

  KNOWN_I18N_LABEL_KEYS = %w[
    poll_proposal_options.*
    poll_count_options.*
    poll_templates.*
    discussion_templates.*
  ]

  def self.show_translation(model, recipient)
    recipient &&
    TranslationService.available? &&
    model.content_locale.present? &&
    model.content_locale != recipient.locale &&
    recipient.auto_translate
  end

  def self.plain_text(model, field, recipient)
    if show_translation(model, recipient)
      translated = TranslationService.create(model: model, to: recipient.locale).fields[String(field)]
      translated.presence || model.send(field)
    else
      model.send(field)
    end
  rescue LimitReached
    model.send(field)
  end

  def self.formatted_text(model, field, recipient)
    format_field = "#{field}_format"
    content_format = 'html'

    content = if show_translation(model, recipient)
      translation = TranslationService.create(model: model, to: recipient.locale)
      HasRichText.sanitize_html(translation.fields[String(field)])
    else
      content_format = 'md' if model.send("#{field}_format") == "md"
      model.send(field)
    end

    MarkdownService.render_rich_text(content, content_format)
  rescue LimitReached
    content_format = model.send("#{field}_format") == "md" ? 'md' : 'html'
    MarkdownService.render_rich_text(model.send(field), content_format)
  end


  def self.flatten_i18n_keys(obj, prefix)
    case obj
    when Hash
      obj.flat_map { |k, v| flatten_i18n_keys(v, "#{prefix}.#{k}") }
    else
      [prefix]
    end
  end

  def self.expand_known_i18n_keys(locale)
    base_locale = locale.to_s.split(/[-_]/).first.presence || 'en'
    KNOWN_I18N_LABEL_KEYS.flat_map do |pattern|
      if pattern.include?('*')
        scope = pattern.sub(/\.?\*+$/, '')
        base = I18n.t(scope, locale: base_locale, default: {})
        if base.is_a?(Hash)
          flatten_i18n_keys(base, scope)
        else
          []
        end
      else
        [pattern]
      end
    end.uniq
  end

  GOOGLE_LOCALE_ALIASES = {
    "nb" => "no",
    "nn" => "no"
  }.freeze

  def self.locale_for_google(locale)
    locale = locale.to_s.downcase.gsub("_", "-")
    return GOOGLE_LOCALE_ALIASES[locale] if GOOGLE_LOCALE_ALIASES.key?(locale)
    return locale if GOOGLE_LOCALES.include?(locale)

    base = locale.split("-")[0]
    GOOGLE_LOCALE_ALIASES.fetch(base, base)
  end

  def self.supported_locale?(locale)
    GOOGLE_LOCALES.include?(locale_for_google(locale))
  end

  def self.find_i18n_translation(value, from:, to:)
    return nil if value.blank?
    val = value.to_s.strip
    from_locale = from.to_s.split(/[-_]/).first.presence || 'en'
    to_locale = to.to_s.split(/[-_]/).first.presence || 'en'

    expand_known_i18n_keys(from_locale).each do |key|
      from_text = I18n.t(key, locale: from_locale, default: nil)
      next if from_text.blank? || from_text.is_a?(Hash)
      if from_text.to_s.strip == val
        to_text = I18n.t(key, locale: to_locale, default: nil)
        return to_text if to_text.present? && !to_text.is_a?(Hash)
      end
    end

    nil
  end

  def self.translated_fields_for(model, to:, throttle_scope: :user)
    fields = {}
    pending = {}
    html_fields = []
    from_locale = if model.respond_to?(:content_locale) && model.content_locale.present?
      model.content_locale
    else
      I18n.locale.to_s
    end

    model.class.translatable_fields.each do |field|
      content = model.send(field)
      key = field.to_s

      if content.blank?
        fields[key] = nil
        next
      end

      if (known = find_i18n_translation(content, from: from_locale, to: to))
        fields[key] = known
        next
      end

      format_field = "#{field}_format"
      if model.respond_to?(format_field)
        html_fields << key
        content = MarkdownService.render_html(content) if model.send(format_field) == 'md'
      end

      pending[key] = content
    end

    return fields if pending.empty?

    translation_limit!(pending.values.join, throttle_scope: throttle_scope)
    # External translation providers (including LLMs) return HTML that is stored
    # and rendered as rich text, so sanitize HTML fields before persisting them.
    translated = translate_pending_fields(pending, to: to, from: from_locale, html_fields: html_fields)
    html_fields.each do |key|
      translated[key] = HasRichText.sanitize_html(translated[key]) if translated.key?(key)
    end
    fields.merge(translated)
  end

  def self.translate_pending_fields(pending, to:, from:, html_fields:)
    if gemini_available?
      begin
        return GeminiTranslationClient.translate_fields(pending, to: to, from: from, html_fields: html_fields)
      rescue GeminiTranslationClient::Error => error
        raise unless google_available?

        Rails.logger.warn("Gemini translation failed, falling back to Google Translate: #{error.message}")
      end
    end

    service = Google::Cloud::Translate.translation_v2_service
    pending.each_with_object({}) do |(key, content), translated|
      format = html_fields.include?(key) ? :html : :text
      translated[key] = service.translate(content, to: to, format: format)
    end
  end
  private_class_method :translate_pending_fields

  def self.create(model:, to:, throttle_scope: :user)
    locale = locale_for_google(to)

    if translation = cached(model: model, to: locale)
      return translation
    end

    translation = Translation.new(translatable: model, language: locale, fields: {})
    translation.fields = translated_fields_for(model, to: locale, throttle_scope: throttle_scope)
    translation.save!
    translation
  end

  def self.cached(model:, to:)
    model.translations.find_by(language: locale_for_google(to))
  end

  def self.update_and_broadcast(translatable_type, translatable_id)
    return unless model = Object.const_get(translatable_type).find_by(id: translatable_id)

    Translation.where(translatable_type: translatable_type,
                      translatable_id: translatable_id).each do |translation|
      translation.fields = translated_fields_for(model, to: translation.language)
      translation.save!
      MessageChannelService.publish_models([translation], group_id: model.group_id)
    end
  rescue LimitReached => error
    Rails.logger.warn("Translation update skipped: #{error.message}")
  end

  # Charge only uncached text sent to the provider. User content and demo
  # pre-translation use separate buckets so bulk demo refreshes cannot exhaust
  # the runtime budget for live users. Locale-file imports use their own rake
  # task and intentionally bypass this guard.
  def self.translation_limit!(content, throttle_scope: :user)
    characters = content.to_s.length
    limits = translation_limits_for(throttle_scope)

    return if limits.all? do |limit|
      ThrottleService.can?(**limit, inc: characters)
    end

    message = throttle_scope == :demo ? "Demo translation character limit reached" : "Google Translation application character limit reached"
    raise LimitReached, message
  end

  def self.translation_limits_for(throttle_scope)
    case throttle_scope
    when :user
      [
        { key: 'TranslationCharactersMinute', id: 'application', max: CHARACTERS_MINUTE_MAX, per: 'minute' },
        { key: 'TranslationCharactersDay', id: 'application', max: CHARACTERS_DAY_MAX, per: 'day' }
      ]
    when :demo
      [
        {
          key: 'DemoTranslationCharactersMinute',
          id: 'demo',
          max: ENV.fetch('LOOMIO_DEMO_TRANSLATION_CHARACTERS_MINUTE_MAX', DEMO_CHARACTERS_MINUTE_MAX).to_i,
          per: 'minute'
        },
        {
          key: 'DemoTranslationCharactersDay',
          id: 'demo',
          max: ENV.fetch('LOOMIO_DEMO_TRANSLATION_CHARACTERS_DAY_MAX', DEMO_CHARACTERS_DAY_MAX).to_i,
          per: 'day'
        }
      ]
    else
      raise ArgumentError, "Unknown translation throttle scope: #{throttle_scope.inspect}"
    end
  end
  private_class_method :translation_limits_for

  def self.gemini_available?
    GeminiTranslationClient.available?
  end

  def self.google_available?
    ENV['TRANSLATE_CREDENTIALS'].present?
  end

  def self.available?
    gemini_available? || google_available?
  end

  def self.translate_group_content!(group, locale, cache_only = false, cached_only: false, throttle_scope: :user)
    return if locale == 'en'

    translate_group_record(group, group, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)

    group.discussions.each do |discussion|
      translate_group_record(group, discussion, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)
    end

    group.polls.each do |poll|
      translate_group_record(group, poll, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)

      poll.outcomes.each do |outcome|
        translate_group_record(group, outcome, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)
      end

      poll.poll_options.each do |poll_option|
        if poll.poll_option_name_format != 'plain'
          translate_group_record(group, poll_option, locale, cache_only, ignore: 'name', cached_only: cached_only, throttle_scope: throttle_scope)
        else
          translate_group_record(group, poll_option, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)
        end
      end

      poll.stances.each do |stance|
        translate_group_record(group, stance, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)
      end
    end

    group.comments.each do |comment|
      translate_group_record(group, comment, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)
    end

    tag_names = {}
    group.tags.each do |tag|
      name = tag.name
      translate_group_record(group, tag, locale, cache_only, cached_only: cached_only, throttle_scope: throttle_scope)
      tag_names[name] = tag.reload.name unless cache_only
    end

    translate_group_tag_names!(group, tag_names) unless cache_only
  end

  # Tags are stored both as group records and as name arrays on discussions,
  # polls, and topics. Keep those arrays aligned after translating the records.
  def self.translate_group_tag_names!(group, tag_names)
    [group.topics, group.discussions, group.polls].each do |relation|
      relation.find_each do |record|
        translated = record.tags.map { |name| tag_names.fetch(name, name) }
        record.update_columns(tags: translated) if translated != record.tags
      end
    end
  end

  def self.translate_group_record(group, record, locale, cache_only = false, ignore: [], cached_only: false, throttle_scope: :user)
    translate_record = if source_record_id = group.info.dig('source_record_ids', "#{record.class}-#{record.id}")
      record.class.find(source_record_id)
    else
      record
    end

    translation = if cached_only
      TranslationService.cached(model: translate_record, to: locale) || raise("missing cached demo translation for #{translate_record.class} #{translate_record.id}")
    else
      TranslationService.create(model: translate_record, to: locale, throttle_scope: throttle_scope)
    end

    return if cache_only

    ignore = Array(ignore)
    updates = translation.fields.reject { |k, _| ignore.include?(k) }
    updates['content_locale'] = translation.language if record.has_attribute?(:content_locale)
    record.update_columns(updates) if updates.any?
  end
end
