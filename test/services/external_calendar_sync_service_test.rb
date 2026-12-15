require 'test_helper'

class ExternalCalendarSyncServiceTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @calendar = @group.group_external_calendars.create!(
      name: 'Community events',
      url: 'webcal://calendar.example.org/community.ics',
      color: 'teal',
      creator: users(:admin)
    )
  end

  test 'normalizes webcal URLs to https and rejects non-https or self-referential feeds' do
    assert_equal 'https://calendar.example.org/community.ics', @calendar.url

    http_cal = @group.group_external_calendars.new(name: 'Insecure', url: 'http://calendar.example.org/feed.ics')
    assert_not http_cal.valid?
    assert http_cal.errors[:url].any?

    creds_cal = @group.group_external_calendars.new(name: 'Creds', url: 'https://user:pass@calendar.example.org/feed.ics')
    assert_not creds_cal.valid?
    assert creds_cal.errors[:url].any?

    with_env('CANONICAL_HOST' => 'loomio.example.org') do
      loop_cal = @group.group_external_calendars.new(name: 'Loop', url: 'https://loomio.example.org/calendar/group.ics?token=abc')
      assert_not loop_cal.valid?
      assert loop_cal.errors[:url].any?
    end
  end

  test 'parses timed, all-day, recurring, and cancelled events and strips unsafe URLs' do
    start_time = 2.days.from_now.utc.change(hour: 10, min: 0, sec: 0)
    end_time = start_time + 1.hour
    all_day = 5.days.from_now.to_date

    ics = <<~ICS
      BEGIN:VCALENDAR
      VERSION:2.0
      PRODID:-//Example//Test//EN
      BEGIN:VEVENT
      UID:weekly-standup@example.org
      DTSTART:#{start_time.strftime('%Y%m%dT%H%M%SZ')}
      DTEND:#{end_time.strftime('%Y%m%dT%H%M%SZ')}
      RRULE:FREQ=WEEKLY;COUNT=3
      EXDATE:#{(start_time + 1.week).strftime('%Y%m%dT%H%M%SZ')}
      SUMMARY:Weekly standup
      LOCATION:Main hall
      URL:https://example.org/standup
      END:VEVENT
      BEGIN:VEVENT
      UID:holiday@example.org
      DTSTART;VALUE=DATE:#{all_day.strftime('%Y%m%d')}
      DTEND;VALUE=DATE:#{(all_day + 1.day).strftime('%Y%m%d')}
      SUMMARY:Co-op day
      URL:javascript:alert(1)
      END:VEVENT
      BEGIN:VEVENT
      UID:cancelled@example.org
      DTSTART:#{(start_time + 1.day).strftime('%Y%m%dT%H%M%SZ')}
      DTEND:#{(end_time + 1.day).strftime('%Y%m%dT%H%M%SZ')}
      STATUS:CANCELLED
      SUMMARY:Cancelled workshop
      END:VEVENT
      END:VCALENDAR
    ICS

    fake_response = Struct.new(:code, :body, :headers) do
      def [](key)
        headers[key.downcase]
      end
    end.new('200', ics, { 'etag' => '"v1"', 'last-modified' => 'Sun, 13 Dec 2026 00:00:00 GMT' })

    SafeHttpService.stub(:pinned_request, fake_response) do
      assert ExternalCalendarSyncService.sync(@calendar)
    end

    @calendar.reload
    assert_nil @calendar.last_error
    assert_equal '"v1"', @calendar.etag
    assert_equal 4, @calendar.cached_events.length

    standups = @calendar.cached_events.select { |e| e['name'] == 'Weekly standup' }
    assert_equal 2, standups.length # 3 weekly occurrences minus 1 EXDATE
    assert_equal 'https://example.org/standup', standups.first['external_url']

    holiday = @calendar.cached_events.find { |e| e['name'] == 'Co-op day' }
    assert_equal false, holiday['timed']
    assert_nil holiday['external_url']

    cancelled = @calendar.cached_events.find { |e| e['name'] == 'Cancelled workshop' }
    assert_equal true, cancelled['cancelled']
  end

  test 'handles 304 Not Modified without wiping cached events' do
    @calendar.update!(cached_events: [{ 'uid' => 'keep', 'name' => 'Kept', 'start' => 1.day.from_now.iso8601, 'end' => 2.days.from_now.iso8601, 'timed' => true }], etag: '"v1"')
    not_modified = Struct.new(:code, :body) { def [](_); nil; end }.new('304', '')

    SafeHttpService.stub(:pinned_request, not_modified) do
      assert ExternalCalendarSyncService.sync(@calendar)
    end

    @calendar.reload
    assert_equal 1, @calendar.cached_events.length
    assert_nil @calendar.last_error
  end

  test 'records an error without wiping cached events when SafeHttpService blocks or fails' do
    @calendar.update!(cached_events: [{ 'uid' => 'keep', 'name' => 'Kept', 'start' => 1.day.from_now.iso8601, 'end' => 2.days.from_now.iso8601, 'timed' => true }])

    SafeHttpService.stub(:pinned_request, nil) do
      assert_not ExternalCalendarSyncService.sync(@calendar)
    end

    @calendar.reload
    assert_equal 1, @calendar.cached_events.length
    assert @calendar.last_error.present?
  end

  private

  def with_env(vars)
    previous = vars.keys.index_with { |k| ENV[k] }
    vars.each { |k, v| ENV[k] = v }
    yield
  ensure
    previous.each { |k, v| v.nil? ? ENV.delete(k) : ENV[k] = v }
  end
end
