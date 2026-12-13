class SyncExternalCalendarsWorker < ApplicationJob
  queue_as :default

  def perform(external_calendar_id = nil)
    if external_calendar_id
      calendar = GroupExternalCalendar.find_by(id: external_calendar_id)
      ExternalCalendarSyncService.sync(calendar) if calendar&.group&.enabled?
    else
      GroupExternalCalendar.stale.joins(:group).merge(Group.enabled).find_each do |calendar|
        ExternalCalendarSyncService.sync(calendar)
      end
    end
  end
end
