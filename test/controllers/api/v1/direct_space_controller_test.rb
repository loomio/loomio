require 'test_helper'
require_relative '../../../support/event_poll_helper'

class Api::V1::DirectSpaceControllerTest < ActionDispatch::IntegrationTest
  include EventPollHelper

  setup do
    @admin = users(:admin)
    @member = users(:member_normal)
    @alien = users(:alien_loud)
    [@admin, @member, @alien].each { |u| u.update_column(:legal_accepted_at, Time.current) }
    @group = groups(:group)
  end

  def sign_in_as(user)
    user.update!(password: 'TestPassword123!', legal_accepted_at: Time.current)
    post '/api/v1/sessions', params: { user: { email: user.email, password: 'TestPassword123!' } }, as: :json
    assert_response :success
    refute response.parsed_body['incomplete'], "sign_in_as(#{user.email}) returned incomplete"
  end

  test 'memberships/people with direct=1 returns only co-participants on direct topics' do
    direct_discussion = DiscussionService.create(params: { title: 'Direct chat', group_id: nil }, actor: @admin)
    TopicReader.find_or_create_by!(topic: direct_discussion.topic, user: @alien)

    sign_in_as(@admin)
    get '/api/v1/memberships/people', params: { direct: 1 }

    assert_response :success
    returned_ids = response.parsed_body.fetch('users').map { |u| u['id'] }
    assert_includes returned_ids, @alien.id
    refute_includes returned_ids, @admin.id
    refute_includes returned_ids, @member.id
  end

  test 'groups/calendar with direct=1 returns only direct polls and events readable by current user' do
    group_poll = create_event_poll(group: @group)
    direct_discussion = DiscussionService.create(params: { title: 'Direct sync', group_id: nil }, actor: @admin)
    direct_poll = PollService.create(actor: @admin, params: {
      title: 'Direct sync meeting',
      poll_type: 'poll',
      topic_id: direct_discussion.topic.id,
      poll_option_names: %w[Yes No],
      closing_at: 3.days.from_now,
      notify_on_open: false
    })

    other_direct_discussion = DiscussionService.create(params: { title: 'Secret alien direct', group_id: nil }, actor: @alien)
    other_direct_poll = PollService.create(actor: @alien, params: {
      title: 'Secret alien direct poll',
      poll_type: 'poll',
      topic_id: other_direct_discussion.topic.id,
      poll_option_names: %w[Yes No],
      closing_at: 3.days.from_now,
      notify_on_open: false
    })

    sign_in_as(@admin)
    get '/api/v1/groups/calendar', params: {
      direct: 1,
      start: Date.current.iso8601,
      end: 14.days.from_now.to_date.iso8601
    }

    assert_response :success
    entry_ids = response.parsed_body.fetch('entries').map { |e| e['id'] }
    assert_includes entry_ids, "poll-#{direct_poll.key}@loomio"
    refute_includes entry_ids, group_poll.calendar_uid
    refute_includes entry_ids, "poll-#{other_direct_poll.key}@loomio"
  end

  test 'tasks index with direct=1 returns only tasks on direct topics readable by current user' do
    direct_discussion = DiscussionService.create(params: { title: 'Direct thread', group_id: nil }, actor: @admin)
    direct_task = Task.create!(record: direct_discussion, name: 'Follow up directly', position: 0)

    group_discussion = DiscussionService.create(params: { title: 'Group thread', group_id: @group.id }, actor: @admin)
    group_task = Task.create!(record: group_discussion, name: 'Group task', position: 0)

    other_discussion = DiscussionService.create(params: { title: 'Alien direct', group_id: nil }, actor: @alien)
    other_task = Task.create!(record: other_discussion, name: 'Alien task', position: 0)

    sign_in_as(@admin)
    get '/api/v1/tasks', params: { direct: 1 }

    assert_response :success
    task_ids = response.parsed_body.fetch('tasks').map { |t| t['id'] }
    assert_includes task_ids, direct_task.id
    refute_includes task_ids, group_task.id
    refute_includes task_ids, other_task.id
  end
end
