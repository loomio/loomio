require 'test_helper'

class Api::V1::GroupExternalCalendarsTest < ActionController::TestCase
  include ActiveJob::TestHelper
  tests Api::V1::GroupExternalCalendarsController

  setup do
    @group = groups(:group)
    @group.update!(calendar_enabled: true)
    @external = @group.group_external_calendars.create!(
      name: 'Board schedule',
      url: 'https://calendar.example.org/secret-token-123/board.ics',
      color: 'purple',
      creator: users(:admin),
      cached_events: [
        {
          'uid' => 'ext-1',
          'name' => 'Board sync',
          'start' => 2.days.from_now.utc.iso8601,
          'end' => (2.days.from_now.utc + 1.hour).iso8601,
          'timed' => true,
          'location' => 'Room B'
        }
      ]
    )
  end

  test 'group admins can list with url, create, sync, update, and destroy external calendars' do
    sign_in users(:admin)

    get :index, params: { group_id: @group.id }
    assert_response :success
    list = JSON.parse(response.body).fetch('external_calendars')
    assert_equal 1, list.length
    assert_equal @external.url, list.first['url']

    assert_enqueued_jobs 1, only: SyncExternalCalendarsWorker do
      assert_difference 'GroupExternalCalendar.count', 1 do
        post :create, params: { group_id: @group.id, name: 'Public holidays', url: 'https://calendar.example.org/holidays.ics', color: 'teal' }
      end
    end
    assert_response :created
    created_id = JSON.parse(response.body).dig('external_calendar', 'id')
    assert_equal true, JSON.parse(response.body)['syncing']

    assert_enqueued_with(job: SyncExternalCalendarsWorker, args: [created_id]) do
      post :sync, params: { group_id: @group.id, id: created_id }
    end
    assert_response :accepted

    assert_no_enqueued_jobs only: SyncExternalCalendarsWorker do
      patch :update, params: { group_id: @group.id, id: created_id, name: 'National holidays', color: 'orange' }
    end
    assert_response :success
    assert_equal 'National holidays', JSON.parse(response.body).dig('external_calendar', 'name')

    assert_enqueued_with(job: SyncExternalCalendarsWorker, args: [created_id]) do
      patch :update, params: { group_id: @group.id, id: created_id, url: 'https://calendar.example.org/holidays-v2.ics' }
    end
    assert_response :success

    assert_difference 'GroupExternalCalendar.count', -1 do
      delete :destroy, params: { group_id: @group.id, id: created_id }
    end
    assert_response :no_content
  end

  test 'ordinary members can see calendar metadata without the secret url and cannot modify calendars' do
    sign_in users(:member_normal)

    get :index, params: { group_id: @group.id }
    assert_response :success
    list = JSON.parse(response.body).fetch('external_calendars')
    assert_equal 'Board schedule', list.first['name']
    assert_not list.first.key?('url')
    assert_not_includes response.body, 'secret-token-123'

    assert_no_difference 'GroupExternalCalendar.count' do
      post :create, params: { group_id: @group.id, name: 'Unauthorized', url: 'https://calendar.example.org/x.ics' }
    end
    assert_response :forbidden

    delete :destroy, params: { group_id: @group.id, id: @external.id }
    assert_response :forbidden
  end

  test 'outsiders and revoked members cannot list or manage external calendars' do
    %i[alien_loud former_member_loud inactive_member_loud].each do |role|
      sign_in users(role)
      get :index, params: { group_id: @group.id }
      assert_includes [401, 403, 404], response.status, role.to_s
    end
  end

  test 'external events appear in group and dashboard UI entries but never in the outbound ICS feed' do
    range_start = Date.current.in_time_zone('UTC')
    range_end = 14.days.from_now.in_time_zone('UTC')

    group_service = GroupCalendarService.new(group: @group, user: users(:member_normal), starts_at: range_start, ends_at: range_end)
    assert_includes group_service.entries.map { |e| e[:name] }, 'Board sync'
    assert_not_includes group_service.to_ical, 'Board sync'

    dashboard_service = GroupCalendarService.new(group: nil, user: users(:member_normal), starts_at: range_start, ends_at: range_end)
    ext = dashboard_service.entries.find { |e| e[:name] == 'Board sync' }
    assert ext
    assert_equal 'external', ext[:kind]
    assert_equal @group.name, ext[:group_name]
    assert_equal 'Board schedule', ext[:calendar_name]
  end

  test 'discarded groups exclude external events from dashboard and disabled calendars skip background sync' do
    range_start = Date.current.in_time_zone('UTC')
    range_end = 14.days.from_now.in_time_zone('UTC')

    @group.update!(calendar_enabled: false)
    synced = false
    ExternalCalendarSyncService.stub(:sync, ->(_) { synced = true }) do
      SyncExternalCalendarsWorker.perform_now(@external.id)
      SyncExternalCalendarsWorker.perform_now
    end
    assert_not synced

    @group.update!(calendar_enabled: true, discarded_at: Time.current)
    dashboard_service = GroupCalendarService.new(group: nil, user: users(:member_normal), starts_at: range_start, ends_at: range_end)
    assert_not_includes dashboard_service.entries.map { |e| e[:name] }, 'Board sync'
  end

  test 'signed-out requests cannot probe group existence' do
    get :index, params: { group_id: 999_999_999 }
    assert_response :forbidden
  end
end
