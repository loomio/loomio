require 'test_helper'
require_relative '../../../support/event_poll_helper'

class Api::V1::GroupCalendarsTest < ActionController::TestCase
  tests Api::V1::GroupsController
  include EventPollHelper

  setup do
    @poll = create_event_poll
    @group = @poll.group
    @range = {id: @group.id, start: Date.current.iso8601, end: 14.days.from_now.to_date.iso8601}
  end

  test 'members get the same authorized calendar entries as group admins' do
    %i[member_normal admin].each do |role|
      sign_in users(role)
      get :calendar, params: @range
      assert_response :success
      entries = JSON.parse(response.body).fetch('entries')
      assert_includes entries.map { |entry| entry['id'] }, @poll.calendar_uid
      assert_not_includes response.body, 'Private meeting details'
      assert_not_includes response.body, users(:member_normal).email
    end
  end

  test 'subscription links belong to the current membership and can be reset independently' do
    sign_in users(:member_normal)
    post :calendar_subscription, params: {id: @group.id}
    assert_response :success
    first = JSON.parse(response.body).fetch('url')
    own = CalendarSubscription.find_by!(membership: memberships(:member_normal_membership))
    assert_includes first, own.token
    post :calendar_subscription, params: {id: @group.id}
    assert_equal first, JSON.parse(response.body).fetch('url')

    other = CalendarSubscription.create!(membership: memberships(:admin_membership))
    post :reset_calendar_subscription, params: {id: @group.id}
    assert_response :success
    assert_not_equal first, JSON.parse(response.body).fetch('url')
    assert_not CalendarSubscription.exists?(token: own.token)
    assert CalendarSubscription.exists?(other.id)
  end

  test 'guests outsiders revoked members and inactive users cannot create group calendar subscriptions' do
    %i[guest_normal guest_admin_normal non_guest_loud alien_loud former_member_loud inactive_member_loud].each do |role|
      sign_in users(role)
      assert_no_difference 'CalendarSubscription.count' do
        post :calendar_subscription, params: {id: @group.id}
      end
      assert_includes [401, 403, 404], response.status, role.to_s
    end
  end

  test 'calendar date ranges support full year views and reject oversized or malformed ranges' do
    sign_in users(:member_normal)
    get :calendar, params: @range.merge(start: '2026-01-01', end: '2027-01-01')
    assert_response :success
    assert_raises(ActionController::BadRequest) { get :calendar, params: @range.merge(end: 400.days.from_now.to_date.iso8601) }
    assert_raises(ActionController::BadRequest) { get :calendar, params: @range.merge(start: 'invalid') }
  end

  test 'dashboard calendar returns events across the signed-in member groups with group names' do
    sign_in users(:member_normal)
    get :calendar, params: @range.except(:id)
    assert_response :success
    entries = JSON.parse(response.body).fetch('entries')
    event = entries.find { |entry| entry['id'] == @poll.calendar_uid }
    assert event
    assert_equal @group.name, event['group_name']
  end

  test 'dashboard calendar excludes unrelated groups and rejects signed-out requests' do
    sign_in users(:alien_loud)
    get :calendar, params: @range.except(:id)
    assert_response :success
    entries = JSON.parse(response.body).fetch('entries')
    assert_not_includes entries.map { |entry| entry['id'] }, @poll.calendar_uid

    sign_out users(:alien_loud)
    get :calendar, params: @range.except(:id)
    assert_includes [401, 403], response.status
  end

  test 'disabling group calendar blocks group calendar access, feed subscriptions, and dashboard entries' do
    subscription = CalendarSubscription.create!(membership: memberships(:member_normal_membership))
    assert subscription.available?

    @group.update!(calendar_enabled: false)
    assert_not subscription.reload.available?

    sign_in users(:member_normal)
    get :calendar, params: @range
    assert_response :forbidden

    post :calendar_subscription, params: { id: @group.id }
    assert_response :forbidden

    get :calendar, params: @range.except(:id)
    assert_response :success
    entries = JSON.parse(response.body).fetch('entries')
    assert_not_includes entries.map { |entry| entry['id'] }, @poll.calendar_uid
  end

  test 'includes both open and past closed polls spanning their active duration' do
    open_poll = PollService.create(actor: users(:admin), params: {
      title: 'Budget allocation', poll_type: 'poll', group_id: @group.id,
      poll_option_names: %w[OptionA OptionB], opening_at: Time.current, closing_at: 5.days.from_now, notify_on_open: false
    })
    closed_poll = PollService.create(actor: users(:admin), params: {
      title: 'Past decision', poll_type: 'proposal', group_id: @group.id,
      poll_option_names: %w[agree abstain disagree], opening_at: Time.current, closing_at: 2.days.from_now, notify_on_open: false
    })
    closed_poll.update_columns(opened_at: 10.days.ago, closed_at: 4.days.ago)

    sign_in users(:member_normal)
    get :calendar, params: { id: @group.id, start: 14.days.ago.to_date.iso8601, end: 14.days.from_now.to_date.iso8601 }
    assert_response :success
    entries = JSON.parse(response.body).fetch('entries')

    open_entry = entries.find { |e| e['id'] == "poll-#{open_poll.key}@loomio" }
    assert open_entry
    assert_equal 'poll', open_entry['kind']
    assert_equal 'Budget allocation', open_entry['name']
    assert_equal open_poll.opened_at.iso8601, open_entry['start']
    assert_equal open_poll.closing_at.iso8601, open_entry['end']

    closed_entry = entries.find { |e| e['id'] == "poll-#{closed_poll.key}@loomio" }
    assert closed_entry
    assert_equal 'closed_poll', closed_entry['kind']
    assert_equal 'Past decision', closed_entry['name']
    assert_equal closed_poll.opened_at.iso8601, closed_entry['start']
    assert_equal closed_poll.closed_at.iso8601, closed_entry['end']
  end
end
