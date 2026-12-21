class GroupCalendarService
  include PrettyUrlHelper

  ITEMS_MAX = 1000

  def initialize(user:, starts_at:, ends_at:, group: nil, direct: false)
    @group, @user, @starts_at, @ends_at, @direct = group, user, starts_at, ends_at, direct
  end

  def entries
    (items.map { |item| item.except(:component) } + external_entries).sort_by { |item| [item[:start], item[:id]] }
  end

  def to_ical
    calendar = Icalendar::Calendar.new
    calendar.prodid = '-//Loomio//Group calendar//EN'
    calendar.append_custom_property('X-WR-CALNAME', @group.name)
    items.each { |item| calendar.add_event(item.fetch(:component)) }
    calendar.to_ical
  end

  private

  # Query visibility afresh for each fetch. No participant data, poll results,
  # reasons, or discussion bodies enter the subscription representation.
  def items
    @items ||= begin
      polls = if @group
        PollQuery.visible_to(user: @user, chain: Poll.kept, group_ids: [@group.id])
          .joins(:topic).where('topics.group_id': @group.id)
      elsif @direct
        PollQuery.relevant_to(user: @user, chain: Poll.kept.includes(:topic))
          .joins(:topic)
          .where(topics: { group_id: nil })
      else
        enabled_group_ids = Group.where(calendar_enabled: true).select(:id)
        PollQuery.relevant_to(user: @user, chain: Poll.kept.includes(topic: :group))
          .joins(:topic)
          .where('topics.group_id IS NULL OR topics.group_id IN (?)', enabled_group_ids)
      end
      events = polls.where(poll_type: 'event').where('event_starts_at < ? AND event_ends_at >= ?', @ends_at, @starts_at)
        .order(:event_starts_at, :id).limit(ITEMS_MAX).map { |poll| event_item(poll) }
      poll_start_sql = 'COALESCE(polls.opened_at, polls.opening_at, polls.created_at)'
      poll_end_sql = 'COALESCE(polls.closed_at, polls.closing_at, polls.opened_at, polls.opening_at, polls.created_at)'
      non_event_polls = polls.where.not(poll_type: 'event')
        .where("#{poll_start_sql} < ? AND #{poll_end_sql} >= ?", @ends_at, @starts_at)
        .order(Arel.sql("#{poll_start_sql}, polls.id")).limit(ITEMS_MAX).map { |poll| poll_item(poll) }
      reviews = Outcome.latest.where(poll_id: polls.except(:includes).select(:id), review_on: @starts_at.to_date...@ends_at.to_date)
        .includes(poll: {topic: :group}).order(:review_on, :id).limit(ITEMS_MAX).map { |outcome| review_item(outcome) }
      (events + non_event_polls + reviews).sort_by { |item| [item[:start], item[:id]] }
    end
  end

  def event_item(poll)
    component = EventCalendarService.new.event(poll, include_details: false)
    component.transp = 'TRANSPARENT'
    starts_at = poll.event_all_day? ? poll.event_starts_at.in_time_zone(poll.time_zone).to_date.iso8601 : poll.event_starts_at.iso8601
    ends_at = poll.event_all_day? ? poll.event_ends_at.in_time_zone(poll.time_zone).to_date.iso8601 : poll.event_ends_at.iso8601
    {id: poll.calendar_uid, name: poll.title, start: starts_at, end: ends_at, timed: !poll.event_all_day?,
     kind: 'event', cancelled: poll.event_cancelled?, group_name: group_name_for(poll), url: poll_url(poll), component: component}.compact
  end

  def poll_item(poll)
    starts_at = poll.opened_at || poll.opening_at || poll.created_at
    ends_at = [poll.closed_at || poll.closing_at || starts_at, starts_at].max
    component = marker(uid: "poll-#{poll.key}@loomio", name: poll.title, url: poll_url(poll), updated_at: poll.updated_at)
    component.dtstart = EventCalendarService.utc_time(starts_at)
    component.dtend = EventCalendarService.utc_time(ends_at)
    kind = poll.closed_at.present? ? 'closed_poll' : 'poll'
    {id: component.uid.to_s, name: poll.title, start: starts_at.iso8601, end: ends_at.iso8601,
     timed: true, kind: kind, group_name: group_name_for(poll), url: poll_url(poll), component: component}.compact
  end

  def review_item(outcome)
    name = I18n.t('calendar.review', title: outcome.poll.title)
    component = marker(uid: "review-#{outcome.id}@loomio", name: name, url: poll_url(outcome.poll), updated_at: [outcome.updated_at, outcome.poll.updated_at].max)
    component.dtstart = Icalendar::Values::Date.new(outcome.review_on)
    component.dtend = Icalendar::Values::Date.new(outcome.review_on + 1.day)
    {id: component.uid.to_s, name: name, start: outcome.review_on.iso8601, end: (outcome.review_on + 1.day).iso8601,
     timed: false, kind: 'review', group_name: group_name_for(outcome.poll), url: poll_url(outcome.poll), component: component}.compact
  end

  def group_name_for(poll)
    return nil if @group || poll.group_id.nil?

    poll.group.name
  end

  # External calendar feeds are shown only in Loomio's calendar UI and never
  # re-exported in /calendar/group.ics so subscribing cannot create sync loops.
  def external_entries
    return [] if @direct

    calendars = if @group
      @group.group_external_calendars.order(:id)
    else
      GroupExternalCalendar.joins(:group).merge(Group.enabled)
        .where(group_id: @user.memberships.active.select(:group_id), groups: { calendar_enabled: true })
        .includes(:group).order(:id)
    end

    calendars.flat_map do |calendar|
      calendar.cached_events.filter_map do |event|
        next unless external_event_in_range?(event)

        {
          id: "ext-#{calendar.id}-#{event['uid']}",
          name: event['name'],
          start: event['start'],
          end: event['end'],
          timed: event['timed'],
          kind: 'external',
          cancelled: event['cancelled'] || false,
          calendar_name: calendar.name,
          color: calendar.color,
          location: event['location'],
          description: event['description'],
          external_url: event['external_url'],
          group_name: @group ? nil : calendar.group.name
        }.compact
      end
    end
  end

  def external_event_in_range?(event)
    if event['timed']
      event_start = Time.iso8601(event['start'])
      event_end = Time.iso8601(event['end'])
      event_start < @ends_at && event_end >= @starts_at
    else
      event_start = Date.iso8601(event['start'])
      event_end = Date.iso8601(event['end'])
      event_start < @ends_at.to_date && event_end >= @starts_at.to_date
    end
  rescue ArgumentError, TypeError
    false
  end

  def marker(uid:, name:, url:, updated_at:)
    Icalendar::Event.new.tap do |item|
      item.uid = uid
      item.summary = name
      item.url = url
      item.description = url
      item.dtstamp = EventCalendarService.utc_time(updated_at)
      item.last_modified = EventCalendarService.utc_time(updated_at)
      item.transp = 'TRANSPARENT'
      item.ip_class = 'PRIVATE'
    end
  end
end
