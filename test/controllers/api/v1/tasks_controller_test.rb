require 'test_helper'
require_relative '../../../support/access_volume_matrix'

class Api::V1::TasksControllerTest < ActionController::TestCase
  setup do
    @author = User.find_or_create_by!(email: "taskauthor@example.com") do |u|
      u.name = "author"
      u.username = "taskauthor"
      u.password_digest = "$2a$12$K3E5h0VGlqmXL8HqWw7mIe3qP0XjQSfZ1jK4PqYX7Qq5N9YK6L4/K"
      u.email_verified = true
    end

    @doer = User.find_or_create_by!(email: "taskdoer@example.com") do |u|
      u.name = "doer"
      u.username = "taskdoer"
      u.password_digest = "$2a$12$K3E5h0VGlqmXL8HqWw7mIe3qP0XjQSfZ1jK4PqYX7Qq5N9YK6L4/K"
      u.email_verified = true
    end

    @group = groups(:group)
    @group.add_admin! @author
    @group.add_member! @doer

    @discussion = DiscussionService.create(params: { title: "Checklists #{SecureRandom.hex(4)}", group_id: @group.id }, actor: @author)
    @discussion.description_format = 'html'
    @discussion.description = "<ul data-type='taskList'>
  <li data-checked='false' data-type='taskItem'>
    <p><span class='mention' data-mention-id='#{@doer.username}'>@#{@doer.name}</span> do the dishes</p>
  </li>
</ul>"
    @discussion.save!

    sign_in @doer
  end

  test "fetch checklists assigned to current user" do
    get :index
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_equal 0, tasks[0]['position']
    assert_equal 1, tasks.size
  end

  test "personal index only returns items where user is mentioned, not unmentioned authored items" do
    sign_in @author
    get :index
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_empty tasks
  end

  test "personal index supports scope=authored and scope=all across record types" do
    topic = @discussion.topic
    topic.update!(polls_one_at_a_time: false)

    authored_comment = CommentService.create(
      comment: Comment.new(parent: @discussion, body: checklist_html(text: "Author comment item"), body_format: 'html'),
      actor: @author
    )
    authored_poll = PollService.create(
      params: {
        topic_id: topic.id, title: "Author poll", poll_type: "proposal",
        details: checklist_html(text: "Author poll item"), details_format: "html",
        poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 1.day.from_now
      },
      actor: @author
    )
    PollService.close(poll: authored_poll, actor: @author)
    authored_outcome = OutcomeService.create(
      outcome: Outcome.new(poll: authored_poll, statement: checklist_html(text: "Author outcome item"), statement_format: "html"),
      actor: @author
    )
    authored_group = Group.create!(
      name: "Author Checklist Group",
      creator: @author,
      description: checklist_html(text: "Author group item"),
      description_format: "html"
    )
    authored_group.add_admin!(@author)
    other_comment_assigning_author = CommentService.create(
      comment: Comment.new(parent: @discussion, body: checklist_html(text: "Doer assigned to author", assignee: @author), body_format: 'html'),
      actor: @doer
    )
    self_mentioned_comment = CommentService.create(
      comment: Comment.new(parent: @discussion, body: checklist_html(text: "Self mentioned item", assignee: @author), body_format: 'html'),
      actor: @author
    )

    sign_in @author

    get :index
    assert_response :success
    default_names = response.parsed_body.fetch('tasks').map { |t| t['name'] }
    assert_equal [ "@author Doer assigned to author", "@author Self mentioned item" ].sort, default_names.sort

    get :index, params: { scope: 'authored' }
    assert_response :success
    authored_names = response.parsed_body.fetch('tasks').map { |t| t['name'] }
    assert_includes authored_names, "@doer do the dishes"
    assert_includes authored_names, "Author comment item"
    assert_includes authored_names, "Author poll item"
    assert_includes authored_names, "Author outcome item"
    assert_includes authored_names, "Author group item"
    assert_includes authored_names, "@author Self mentioned item"
    refute_includes authored_names, "@author Doer assigned to author"

    get :index, params: { scope: 'all' }
    assert_response :success
    all_tasks = response.parsed_body.fetch('tasks')
    all_ids = all_tasks.map { |t| t['id'] }
    assert_equal all_ids.uniq, all_ids, "Expected no duplicate tasks when both assigned and authored"
    all_names = all_tasks.map { |t| t['name'] }
    assert_includes all_names, "Author comment item"
    assert_includes all_names, "@author Doer assigned to author"
    assert_includes all_names, "@author Self mentioned item"
  end

  test "personal index with scope=authored excludes locked threads, discarded records, and revoked groups" do
    locked_disc = DiscussionService.create(params: { title: "Locked authored disc", group_id: @group.id }, actor: @author)
    locked_disc.update!(description_format: 'html', description: checklist_html(text: "Locked item"))
    locked_disc.topic.update!(locked_at: Time.current)

    discarded_comment = CommentService.create(
      comment: Comment.new(parent: @discussion, body: checklist_html(text: "Discarded comment item"), body_format: 'html'),
      actor: @author
    )
    discarded_comment.discard!

    other_group = Group.create!(name: "Revoked Checklist Group", group_privacy: "secret", is_visible_to_public: false)
    other_group.add_admin!(@author)
    revoked_disc = DiscussionService.create(params: { title: "Revoked disc", group_id: other_group.id }, actor: @author)
    revoked_disc.update!(description_format: 'html', description: checklist_html(text: "Revoked group item"))
    Membership.where(group_id: other_group.id, user_id: @author.id).update_all(revoked_at: Time.current)

    sign_in @author
    get :index, params: { scope: 'authored' }
    assert_response :success
    names = response.parsed_body.fetch('tasks').map { |t| t['name'] }
    assert_includes names, "@doer do the dishes"
    refute_includes names, "Locked item"
    refute_includes names, "Discarded comment item"
    refute_includes names, "Revoked group item"
  end

  test "index excludes checklist items from locked threads" do
    @discussion.topic.update!(locked_at: Time.current)

    get :index
    assert_response :success
    assert_empty response.parsed_body.fetch('tasks')

    get :index, params: { group_id: @group.id }
    assert_response :success
    assert_empty response.parsed_body.fetch('tasks')
  end

  test "index includes the containing topic needed to label comment checklist items" do
    comment = comments(:public_discussion_comment)
    task = Task.create!(record: comment, name: "Follow up on the comment", position: 0)
    task.users << @doer

    get :index

    assert_response :success
    body = JSON.parse(response.body)
    assert_includes body.fetch("comments").map { |record| record.fetch("id") }, comment.id
    assert_includes body.fetch("topics").map { |record| record.fetch("id") }, comment.topic_id
  end

  test "index warms RecordCache for tasks without fallback queries" do
    comment = comments(:public_discussion_comment)
    task = Task.create!(record: comment, name: "Follow up on the comment", position: 0)
    task.users << @doer

    fallbacks = []
    subscriber = ActiveSupport::Notifications.subscribe('record_cache.fallback') do |_name, _start, _finish, _id, payload|
      fallbacks << payload
    end

    get :index
    assert_response :success
    assert_empty fallbacks
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  test "does not fetch tasks when record access is revoked" do
    Membership.where(group_id: @group.id, user_id: @doer.id).update_all(revoked_at: Time.current)
    @doer.reload
    sign_in @doer

    get :index
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_empty tasks
  end

  test "mark_as_done" do
    task = @discussion.tasks.first
    post :mark_as_done, params: { id: task.id }
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_equal task.id, tasks[0]['id']
    assert_not_nil tasks[0]['done_at']
    assert_equal 1, tasks.size

    doc = Nokogiri::HTML::DocumentFragment.parse(@discussion.reload.description)
    li = doc.css('li[data-type="taskItem"]')[0]
    assert_equal 'true', li['data-checked']
  end

  test "cannot mark task done when record access is revoked" do
    task = @discussion.tasks.first
    Membership.where(group_id: @group.id, user_id: @doer.id).update_all(revoked_at: Time.current)
    @doer.reload
    sign_in @doer

    post :mark_as_done, params: { id: task.id }
    assert_response :forbidden

    doc = Nokogiri::HTML::DocumentFragment.parse(@discussion.reload.description)
    li = doc.css('li[data-type="taskItem"]')[0]
    assert_equal 'false', li['data-checked']
  end

  test "update_done true and false by position" do
    task = @discussion.tasks.first
    post :update_done, params: { discussion_id: @discussion.id, position: task.position, done: 'true' }
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_equal task.id, tasks[0]['id']
    assert_not_nil tasks[0]['done_at']

    doc = Nokogiri::HTML::DocumentFragment.parse(@discussion.reload.description)
    assert_equal 'true', doc.css('li[data-type="taskItem"]')[0]['data-checked']

    post :update_done, params: { discussion_id: @discussion.id, position: task.position, done: 'false' }
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_nil tasks[0]['done_at']
    doc = Nokogiri::HTML::DocumentFragment.parse(@discussion.reload.description)
    assert_equal 'false', doc.css('li[data-type="taskItem"]')[0]['data-checked']
  end

  test "mark_as_not_done" do
    task = @discussion.tasks.first
    post :mark_as_done, params: { id: task.id }
    assert_response :success

    post :mark_as_not_done, params: { id: task.id }
    assert_response :success

    tasks = JSON.parse(response.body)['tasks']
    assert_equal task.id, tasks[0]['id']
    assert_nil tasks[0]['done_at']

    doc = Nokogiri::HTML::DocumentFragment.parse(@discussion.reload.description)
    assert_equal 'false', doc.css('li[data-type="taskItem"]')[0]['data-checked']
  end

  test "mentioned member can dismiss a checklist item in someone else's comment" do
    comment = CommentService.create(
      comment: Comment.new(
        parent: @discussion,
        body: checklist_html(text: "Print flyers", assignee: @doer),
        body_format: 'html'
      ),
      actor: @author
    )
    task = comment.tasks.sole
    assert_not @doer.can?(:update, comment)
    assert @doer.can?(:update, task)

    post :dismiss, params: { id: task.id }
    assert_response :success

    payload = response.parsed_body.fetch('tasks').sole
    assert_not_nil payload['dismissed_at']
    assert_nil payload['done_at']
    li = Nokogiri::HTML::DocumentFragment.parse(comment.reload.body).at_css('li[data-type="taskItem"]')
    assert_equal 'true', li['data-dismissed']
    assert_equal 'false', li['data-checked']
  end

  test "readable but unassigned members cannot change checklist status through any mutation route" do
    topic = topics(:discussion_topic)
    record = topic.topicable
    owner = users(:user)
    viewer = users(:member_normal)
    topic.group.update!(members_can_edit_discussions: false)
    record.update!(description_format: 'html', description: checklist_html)
    task = record.tasks.find_by!(position: 0)
    assert viewer.can?(:show, record)
    assert_not viewer.can?(:update, task)
    sign_in viewer

    {
      update_done: { discussion_id: record.id, position: task.position, done: 'true' },
      mark_as_done: { id: task.id },
      mark_as_not_done: { id: task.id },
      dismiss: { id: task.id }
    }.each do |action, params|
      TaskService.update_done(task, owner, action == :mark_as_not_done)
      before = task.reload.attributes
      body = record.reload.body

      post action, params: params

      assert_response :forbidden, action.to_s
      assert_equal before, task.reload.attributes, action.to_s
      assert_equal body, record.reload.body, action.to_s
    end
  end

  test "personal checklist index only returns items where the actor is mentioned and can read the record" do
    topic = topics(:discussion_topic)
    record = topic.topicable
    assignee = users(:guest_normal)
    record.update!(description_format: 'html', description: checklist_html(assignee: assignee))
    task = record.tasks.find_by!(position: 0)
    assert_equal [assignee.id], task.users.pluck(:id)

    (AccessVolumeMatrix::ROLES.map { |role| users(role) } + [users(:server_admin)]).each do |actor|
      expected_in_personal = (actor.id == assignee.id)
      assert_equal actor.can?(:show, record), actor.can?(:show, task), actor.email
      sign_in actor

      get :index

      assert_response :success
      assert_equal expected_in_personal, response.parsed_body.fetch('tasks').any? { |item| item['id'] == task.id }, actor.email
    end

    topic.group.update!(members_can_edit_discussions: false)
    assert assignee.can?(:update, Task.find(task.id))
  end

  test "update_done resolves comment poll and outcome checklists independently at the same position" do
    actor = users(:member_normal)
    topic = topics(:discussion_topic)
    topic.update!(polls_one_at_a_time: false)
    html = checklist_html
    comment = CommentService.create(comment: Comment.new(parent: topic.topicable, body: html, body_format: 'html'), actor: actor)
    poll = PollService.create(params: {
      topic_id: topic.id, title: 'Checklist record routing', poll_type: 'proposal',
      details: html, details_format: 'html', poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: actor)
    PollService.close(poll: poll, actor: actor)
    outcome = OutcomeService.create(outcome: Outcome.new(poll: poll, statement: html, statement_format: 'html'), actor: actor)
    sign_in actor

    [comment, poll, outcome].each do |record|
      task = record.tasks.find_by!(position: 0)
      params = { "#{record.class.name.underscore}_id" => record.id, position: 0, done: 'true' }

      post :update_done, params: params

      assert_response :success
      assert_equal [task.id], response.parsed_body.fetch('tasks').pluck('id')
      assert task.reload.done?
      checkbox = Nokogiri::HTML::DocumentFragment.parse(record.reload.body).at_css('li[data-type="taskItem"]')
      assert_equal 'true', checkbox['data-checked']
    end
  end

  test "group index returns readable group checklist items, supports user_id filter, and enforces group authorization" do
    bystander = User.create!(
      name: "Group Bystander",
      email: "task-bystander@example.com",
      username: "taskbystander",
      email_verified: true
    )
    @group.add_member!(bystander)
    sign_in bystander

    get :index, params: { group_id: @group.id }
    assert_response :success
    tasks = response.parsed_body.fetch('tasks')
    assert_equal [ @discussion.tasks.sole.id ], tasks.map { |t| t['id'] }

    get :index, params: { group_id: @group.id, user_id: @doer.id }
    assert_response :success
    assert_equal [ @discussion.tasks.sole.id ], response.parsed_body.fetch('tasks').map { |t| t['id'] }

    get :index, params: { group_id: @group.id, user_id: bystander.id }
    assert_response :success
    assert_empty response.parsed_body.fetch('tasks')

    sign_in users(:alien)
    @group.update!(is_visible_to_public: false)
    get :index, params: { group_id: @group.id }
    assert_response :forbidden
  end

  test "group index with subgroups includes readable subgroup checklists and excludes secret subgroups" do
    visible_sub = Group.create!(name: "Visible Sub", parent: @group, group_privacy: "parent_members", parent_members_can_see_discussions: true)
    visible_sub.add_admin!(@author)
    secret_sub = Group.create!(name: "Secret Sub", parent: @group, group_privacy: "secret", is_visible_to_parent_members: false)
    secret_sub.add_admin!(@author)

    visible_disc = DiscussionService.create(params: { title: "Sub task disc", group_id: visible_sub.id }, actor: @author)
    visible_disc.update!(description_format: 'html', description: checklist_html(text: "Visible sub item"))
    secret_disc = DiscussionService.create(params: { title: "Secret task disc", group_id: secret_sub.id }, actor: @author)
    secret_disc.update!(description_format: 'html', description: checklist_html(text: "Secret sub item"))

    sign_in @doer
    get :index, params: { group_id: @group.id, subgroups: 'all' }
    assert_response :success
    names = response.parsed_body.fetch('tasks').map { |t| t['name'] }
    assert_includes names, "Visible sub item"
    refute_includes names, "Secret sub item"
  end

  test "index batches visibility checks across discussions, polls, outcomes, and comments without N+1 queries" do
    topic = @discussion.topic
    topic.update!(polls_one_at_a_time: false)
    poll = PollService.create(params: {
      topic_id: topic.id, title: 'Batch visibility poll', poll_type: 'proposal',
      details: 'Poll details', details_format: 'html', poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: @author)
    PollService.close(poll: poll, actor: @author)
    outcome = OutcomeService.create(outcome: Outcome.new(poll: poll, statement: 'Outcome statement', statement_format: 'html'), actor: @author)
    kept_comment = CommentService.create(comment: Comment.new(parent: @discussion, body: 'Kept comment', body_format: 'html'), actor: @author)
    discarded_comment = CommentService.create(comment: Comment.new(parent: @discussion, body: 'Discarded comment', body_format: 'html'), actor: @author)
    discarded_comment.discard!

    secret_group = Group.create!(name: "Unrelated Secret Group", group_privacy: "secret", is_visible_to_public: false)
    secret_group.add_admin!(@author)
    secret_disc = DiscussionService.create(params: { title: "Secret disc", group_id: secret_group.id }, actor: @author)

    t_poll = Task.create!(record: poll, name: "Poll item", position: 0).tap { |t| t.users << @doer }
    t_outcome = Task.create!(record: outcome, name: "Outcome item", position: 0).tap { |t| t.users << @doer }
    t_comment = Task.create!(record: kept_comment, name: "Comment item", position: 0).tap { |t| t.users << @doer }
    t_discarded = Task.create!(record: discarded_comment, name: "Discarded comment item", position: 0).tap { |t| t.users << @doer }
    t_secret = Task.create!(record: secret_disc, name: "Secret item", position: 0).tap { |t| t.users << @doer }

    get :index
    assert_response :success
    returned_ids = response.parsed_body.fetch('tasks').map { |t| t['id'] }
    assert_includes returned_ids, t_poll.id
    assert_includes returned_ids, t_outcome.id
    assert_includes returned_ids, t_comment.id
    refute_includes returned_ids, t_discarded.id
    refute_includes returned_ids, t_secret.id

    count_union_queries = -> do
      queries = []
      callback = ->(_name, _start, _finish, _id, payload) do
        sql = payload[:sql].to_s
        queries << sql if sql.include?("UNION") && sql.include?("topics")
      end
      ActiveSupport::Notifications.subscribed(callback, "sql.active_record") { get :index }
      queries.size
    end

    before_unions = count_union_queries.call
    10.times do |i|
      d = DiscussionService.create(params: { title: "Extra disc #{i}", group_id: @group.id }, actor: @author)
      Task.create!(record: d, name: "Extra item #{i}", position: 0).tap { |t| t.users << @doer }
    end
    after_unions = count_union_queries.call

    assert_equal before_unions, after_unions, "Expected constant TopicQuery UNION count regardless of task count"
  end

  private

  def checklist_html(text: 'Follow up', assignee: nil)
    content = assignee ? "<span class='mention' data-mention-id='#{assignee.username}'>@#{assignee.name}</span> #{text}" : text
    "<ul data-type='taskList'><li data-checked='false' data-type='taskItem'><p>#{content}</p></li></ul>"
  end
end
