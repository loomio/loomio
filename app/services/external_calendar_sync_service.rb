class ExternalCalendarSyncService
  FEED_BYTES_MAX = 2.megabytes
  REQUEST_TIMEOUT_SECONDS = 10
  EVENTS_MAX = 500
  RECURRENCE_OCCURRENCES_MAX = 200
  WINDOW_PAST = 6.months
  WINDOW_FUTURE = 2.years

  WEEKDAY_MAP = {
    'SU' => 0, 'MO' => 1, 'TU' => 2, 'WE' => 3, 'TH' => 4, 'FR' => 5, 'SA' => 6
  }.freeze

  def self.sync(external_calendar)
    new(external_calendar).sync
  end

  def initialize(external_calendar)
    @external_calendar = external_calendar
  end

  def sync
    response = fetch_feed(@external_calendar.url)
    unless response
      record_error('Could not reach calendar feed')
      return false
    end

    if response.code.to_i == 304
      @external_calendar.update!(last_synced_at: Time.current, last_error: nil)
      return true
    end

    unless response.code.to_i == 200
      record_error("Calendar feed returned HTTP #{response.code}")
      return false
    end

    events = parse_events(response.body.to_s)
    @external_calendar.update!(
      cached_events: events,
      etag: response['etag']&.truncate(255),
      last_modified: response['last-modified']&.truncate(255),
      last_synced_at: Time.current,
      last_error: nil
    )
    true
  rescue Icalendar::Parser::ParseError, ArgumentError, TypeError
    record_error('Calendar feed could not be parsed')
    false
  end

  private

  def record_error(message)
    @external_calendar.update!(last_error: message.truncate(255))
  end

  # Follow up to MAX_REDIRECTS HTTPS hops, re-validating DNS and IP ranges on
  # every hop via SafeHttpService.
  def fetch_feed(url, redirect_depth: 0)
    uri = URI.parse(url.to_s)
    return nil unless uri.scheme == 'https' && uri.host.present? && uri.userinfo.blank?

    headers = { 'Accept' => 'text/calendar, */*;q=0.1', 'User-Agent' => 'Loomio Calendar Sync' }
    if redirect_depth == 0
      headers['If-None-Match'] = @external_calendar.etag if @external_calendar.etag.present?
      headers['If-Modified-Since'] = @external_calendar.last_modified if @external_calendar.last_modified.present?
    end

    response = SafeHttpService.pinned_request(
      :get, url, headers: headers, timeout: REQUEST_TIMEOUT_SECONDS, max_bytes: FEED_BYTES_MAX
    )
    return nil unless response

    if [301, 302, 303, 307, 308].include?(response.code.to_i) && response['location'].present?
      return nil if redirect_depth >= SafeHttpService::MAX_REDIRECTS

      next_url = URI.join(url, response['location']).to_s
      return fetch_feed(next_url, redirect_depth: redirect_depth + 1)
    end

    response
  rescue URI::InvalidURIError
    nil
  end

  def parse_events(body)
    calendars = Icalendar::Calendar.parse(body)
    return [] if calendars.empty?

    window_start = WINDOW_PAST.ago.utc
    window_end = WINDOW_FUTURE.from_now.utc
    items = []

    calendars.each do |calendar|
      calendar.events.each do |event|
        break if items.length >= EVENTS_MAX

        occurrences = expand_event(event, window_start, window_end)
        occurrences.each do |occurrence|
          break if items.length >= EVENTS_MAX
          items << occurrence
        end
      end
    end

    items.sort_by { |item| [item['start'], item['uid'].to_s] }
  end

  def expand_event(event, window_start, window_end)
    return [] unless event.dtstart

    all_day = event.dtstart.is_a?(Icalendar::Values::Date)
    base_start = to_utc_time(event.dtstart)
    base_end = compute_end(event, base_start, all_day)
    return [] unless base_start && base_end && base_end > base_start

    duration = base_end - base_start
    rrule = Array(event.rrule).first
    starts = if rrule
      expand_rrule(rrule, base_start, exdates_for(event), window_start, window_end)
    else
      base_start < window_end && base_end >= window_start ? [base_start] : []
    end

    starts.map do |occ_start|
      occ_end = occ_start + duration
      serialize_occurrence(event, occ_start, occ_end, all_day)
    end
  end

  def serialize_occurrence(event, occ_start, occ_end, all_day)
    uid = event.uid.to_s.presence || SecureRandom.uuid
    start_str = all_day ? occ_start.to_date.iso8601 : occ_start.utc.iso8601
    end_str = all_day ? occ_end.to_date.iso8601 : occ_end.utc.iso8601

    {
      'uid' => "#{uid}:#{start_str}",
      'name' => sanitize_text(event.summary, 200).presence || 'Untitled event',
      'start' => start_str,
      'end' => end_str,
      'timed' => !all_day,
      'cancelled' => event.status.to_s.upcase == 'CANCELLED',
      'location' => sanitize_text(event.location, 300),
      'description' => sanitize_text(event.description, 500),
      'external_url' => safe_external_url(event.url)
    }.compact
  end

  def to_utc_time(value)
    return nil unless value

    if value.is_a?(Icalendar::Values::Date)
      value.to_date.in_time_zone('UTC')
    else
      value.to_time.utc
    end
  rescue ArgumentError, TypeError
    nil
  end

  def compute_end(event, base_start, all_day)
    if event.dtend
      to_utc_time(event.dtend)
    elsif event.duration
      base_start + duration_seconds(event.duration)
    else
      all_day ? base_start + 1.day : base_start + 1.hour
    end
  end

  def duration_seconds(duration)
    sign = duration.past ? -1 : 1
    total = (duration.weeks.to_i * 7 + duration.days.to_i) * 86_400 +
      duration.hours.to_i * 3600 + duration.minutes.to_i * 60 + duration.seconds.to_i
    [sign * total, 60].max
  end

  def exdates_for(event)
    Array(event.exdate).flatten.filter_map { |value| to_utc_time(value)&.to_date }.to_set
  end

  # Bounded RRULE expander for common calendar recurrences (DAILY, WEEKLY,
  # MONTHLY, YEARLY). Caps total iterations so adversarial rules cannot stall sync.
  def expand_rrule(rrule, base_start, exdates, window_start, window_end)
    freq = rrule.frequency.to_s.upcase
    return [base_start] unless %w[DAILY WEEKLY MONTHLY YEARLY].include?(freq)

    interval = [rrule.interval.to_i, 1].max
    max_count = rrule.count ? [rrule.count.to_i, RECURRENCE_OCCURRENCES_MAX].min : nil
    until_time = rrule.until ? (Time.iso8601(rrule.until.to_s).utc rescue Time.parse(rrule.until.to_s).utc rescue nil) : nil
    limit_end = until_time ? [until_time, window_end].min : window_end
    by_day = Array(rrule.by_day).filter_map { |token| WEEKDAY_MAP[token.to_s[-2..]] }.uniq.sort

    results = []
    emitted = 0
    cursor = base_start
    iterations = 0

    while cursor <= limit_end && iterations < 1000 && results.length < RECURRENCE_OCCURRENCES_MAX
      iterations += 1
      candidates = if freq == 'WEEKLY' && by_day.any?
        week_start = cursor - cursor.wday.days
        by_day.map { |wday| week_start + wday.days }.select { |dt| dt >= base_start && dt <= limit_end }
      else
        [cursor]
      end

      candidates.each do |candidate|
        break if max_count && emitted >= max_count

        emitted += 1
        next if exdates.include?(candidate.to_date)

        results << candidate if candidate >= window_start
      end

      break if max_count && emitted >= max_count

      cursor = case freq
               when 'DAILY' then cursor + interval.days
               when 'WEEKLY' then cursor + interval.weeks
               when 'MONTHLY' then cursor.advance(months: interval)
               when 'YEARLY' then cursor.advance(years: interval)
               end
    end

    results
  end

  def sanitize_text(value, max_length)
    text = value.to_s.strip
    return nil if text.empty?

    text.truncate(max_length)
  end

  def safe_external_url(value)
    raw = value.to_s.strip
    return nil if raw.empty?

    uri = URI.parse(raw)
    %w[http https].include?(uri.scheme) && uri.host.present? ? raw.truncate(1000) : nil
  rescue URI::InvalidURIError
    nil
  end
end
