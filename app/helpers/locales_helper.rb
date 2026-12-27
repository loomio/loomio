module LocalesHelper
  def process_time_zone(&block)
    Time.use_zone(TimeZoneToCity.convert(current_user.time_zone.to_s), &block)
  end

  def use_preferred_locale
    if params[:locale].present? && respond_to?(:session) && session
      normalized = normalize(params[:locale])
      session[:preferred_locale] = normalized if supported_locales.include?(normalized)
    end
    I18n.with_locale(preferred_locale) do
      yield if block_given?
      save_detected_locale
    end
  end

  def preferred_locale
    # allow unsupported locales via params
    normalize(params[:locale]) ||
    first_supported_locale(user_selected_locale,
                           session_selected_locale,
                           browser_detected_locales,
                           user_detected_locale)
  end

  def logged_out_preferred_locale
    normalize(params[:locale]) ||
    first_supported_locale(session_selected_locale,
                           browser_detected_locales)
  end

  def session_selected_locale
    session[:preferred_locale] if respond_to?(:session) && session
  end

  def supported_locales
    AppConfig.locales['supported']
  end

  def save_detected_locale(user = current_user)
    if user.is_logged_in? && browser_detected_locales.any?
      user.update_detected_locale(first_supported_locale browser_detected_locales)
    end
  end

  def first_supported_locale(*locales)
    Array(locales).flatten.compact.map do |locale|
      [normalize(locale),
       strip_dialect(locale),
       fallback_for(locale)].detect do |version|
        supported_locales.include? version
      end
    end.compact.first || I18n.default_locale
  end

  def help_manual_locale(locale)
    "en"
  end

  private

  def normalize(locale)
    return unless locale
    lang, dialect = locale.to_s.sub('-', '_').split('_')
    [lang&.downcase, dialect&.upcase].compact.join('_')
  end


  def strip_dialect(locale)
    locale.to_s.split('_').first
  end

  def fallback_for(locale)
    fallbacks[locale] || fallbacks[strip_dialect(locale)]
  end

  def fallbacks
    AppConfig.locales['fallbacks']
  end

  def user_selected_locale
    return nil unless current_user&.is_logged_in?
    current_user.selected_locale
  end

  def user_detected_locale
    return unless current_user&.is_logged_in?
    current_user.detected_locale
  end

  def browser_detected_locales
    parse_accept_language(request.env["HTTP_ACCEPT_LANGUAGE"]).map { |locale| normalize(locale) }
  end

  def parse_accept_language(header)
    return [] if header.blank?

    entries = header.to_s.split(",").each_with_index.filter_map do |part, index|
      tag, *params = part.strip.split(";").map(&:strip)
      next unless tag&.match?(/\A[a-zA-Z]{1,8}(?:-[a-zA-Z0-9]{1,8})*\z/)

      quality = 1.0
      q_param = params.find { |param| param.start_with?("q=", "Q=") }
      if q_param
        raw_q = q_param.split("=", 2).last
        next unless raw_q&.match?(/\A(?:0(?:\.\d{0,3})?|1(?:\.0{0,3})?)\z/)

        quality = raw_q.to_f
      end
      next if quality <= 0.0

      [ tag, quality, index ]
    end

    entries.sort_by { |_, quality, index| [ -quality, index ] }.map(&:first)
  end
end
