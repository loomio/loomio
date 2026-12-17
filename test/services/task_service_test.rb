require 'test_helper'

class TaskServiceTest < ActiveSupport::TestCase
  setup do
    @member = users(:user)
    @member.update(username: 'sam', name: 'Sam Sammy')
    @group = groups(:group)
    @discussion = discussions(:discussion)
  end

  test "parses checklist items from HTML by position" do
    rich_text = <<~HTML
      <ul data-type="taskList">
        <li data-type="taskItem" data-checked="false"><p>First item</p></li>
        <li data-type="taskItem" data-checked="true"><p>Second for <span data-mention-id="#{@member.username}">#{@member.name}</span></p></li>
      </ul>
    HTML
    tasks_data = TaskService.parse_tasks(rich_text, 'html')

    assert_equal 2, tasks_data.size
    assert_equal [0, 1], tasks_data.map { |t| t[:position] }
    assert_equal ["First item", "Second for Sam Sammy"], tasks_data.map { |t| t[:name] }
    assert_equal [false, true], tasks_data.map { |t| t[:done] }
    assert_empty tasks_data.first[:usernames]
    assert_equal ['sam'], tasks_data.second[:usernames]
  end

  test "excludes nested child checklist text and mentions from parent items" do
    rich_text = <<~HTML
      <ul data-type="taskList">
        <li data-type="taskItem" data-checked="false">
          <p>Parent item</p>
          <ul data-type="taskList">
            <li data-type="taskItem" data-checked="true"><p>Child for <span data-mention-id="#{@member.username}">#{@member.name}</span></p></li>
          </ul>
        </li>
      </ul>
    HTML
    tasks_data = TaskService.parse_tasks(rich_text, 'html')

    assert_equal ["Parent item", "Child for Sam Sammy"], tasks_data.map { |t| t[:name] }
    assert_empty tasks_data.first[:usernames]
    assert_equal ['sam'], tasks_data.second[:usernames]
  end

  test "parses checklist items from Markdown while ignoring fenced code blocks" do
    markdown = <<~MD
      Intro paragraph
      - [ ] First item for @sam
      - [x] Second done item
      ```
      - [ ] Ignored code example
      ```
      * [X] Third item
    MD

    tasks_data = TaskService.parse_tasks(markdown, 'md')

    assert_equal [0, 1, 2], tasks_data.map { |t| t[:position] }
    assert_equal ["First item for @sam", "Second done item", "Third item"], tasks_data.map { |t| t[:name] }
    assert_equal [false, true, true], tasks_data.map { |t| t[:done] }
    assert_equal ['sam'], tasks_data.first[:usernames]
  end

  test "creates, updates, and destroys checklist rows purely from content" do
    rich_text = "<ul data-type='taskList'><li data-type='taskItem' data-checked='false'><p>Original</p></li></ul>"
    TaskService.update_model(@discussion, TaskService.parse_tasks(rich_text, 'html'))
    task = @discussion.tasks.sole

    assert_equal 0, task.position
    assert_equal "Original", task.name
    assert_empty task.users
    assert_not task.done?

    updated_html = "<ul data-type='taskList'><li data-type='taskItem' data-checked='true'><p>Edited for <span data-mention-id='#{@member.username}'>#{@member.name}</span></p></li></ul>"
    freeze_time do
      TaskService.update_model(@discussion, TaskService.parse_tasks(updated_html, 'html'))
      task.reload
      assert_equal "Edited for Sam Sammy", task.name
      assert_includes task.users, @member
      assert task.done?
      assert_equal Time.current, task.done_at
    end

    done_at = task.done_at
    travel 1.hour do
      TaskService.update_model(@discussion, TaskService.parse_tasks(updated_html, 'html'))
      assert_equal done_at, task.reload.done_at
    end

    unchecked_html = "<ul data-type='taskList'><li data-type='taskItem' data-checked='false'><p>Edited</p></li></ul>"
    TaskService.update_model(@discussion, TaskService.parse_tasks(unchecked_html, 'html'))
    assert_not task.reload.done?
    assert_nil task.done_at

    TaskService.update_model(@discussion, [])
    assert_equal 0, @discussion.tasks.reload.count
  end

  test "toggles HTML checklist items by position and updates the matching checkbox" do
    @discussion.update!(description_format: 'html', description: <<~HTML)
      <ul data-type="taskList">
        <li data-type="taskItem" data-checked="false"><p>First item</p></li>
        <li data-type="taskItem" data-checked="false"><p>Second item</p></li>
      </ul>
    HTML
    first_task = @discussion.tasks.find_by!(position: 0)

    TaskService.update_done(first_task, @member, true)

    assert first_task.reload.done?
    doc = Nokogiri::HTML.fragment(@discussion.reload.description)
    items = doc.css('li[data-type="taskItem"]')
    assert_equal 'true', items[0]['data-checked']
    assert_equal 'false', items[1]['data-checked']

    TaskService.update_done(first_task, @member, false)
    assert_not first_task.reload.done?
    doc = Nokogiri::HTML.fragment(@discussion.reload.description)
    assert_equal 'false', doc.css('li[data-type="taskItem"]')[0]['data-checked']
  end

  test "toggles Markdown checklist items by position" do
    @discussion.update!(description_format: 'md', description: <<~MD)
      Checklist:
      - [ ] First item for @sam
      - [x] Second item
    MD
    first_task = @discussion.tasks.find_by!(position: 0)
    second_task = @discussion.tasks.find_by!(position: 1)

    TaskService.update_done(first_task, @member, true)
    assert first_task.reload.done?
    assert_includes @discussion.reload.description, "- [x] First item for @sam"

    TaskService.update_done(second_task, @member, false)
    assert_not second_task.reload.done?
    assert_includes @discussion.reload.description, "- [ ] Second item"
  end

  test "dismisses HTML and Markdown checklist items and reopens them cleanly" do
    @discussion.update!(description_format: 'html', description: '<ul data-type="taskList"><li data-type="taskItem" data-checked="false"><p>Cancel me</p></li></ul>')
    task = @discussion.tasks.sole

    TaskService.dismiss(task, @member)
    assert task.reload.dismissed?
    assert_not task.done?
    li = Nokogiri::HTML.fragment(@discussion.reload.description).at_css('li[data-type="taskItem"]')
    assert_equal 'true', li['data-dismissed']
    assert_equal 'false', li['data-checked']

    TaskService.update_done(task, @member, false)
    assert_not task.reload.dismissed?
    li = Nokogiri::HTML.fragment(@discussion.reload.description).at_css('li[data-type="taskItem"]')
    assert_nil li['data-dismissed']

    @discussion.update!(description_format: 'md', description: "- [ ] Cancel md\n- [~] Tilde dismissed\n")
    md_tasks = @discussion.tasks.order(:position).to_a
    assert_not md_tasks[0].dismissed?
    assert md_tasks[1].dismissed?

    TaskService.dismiss(md_tasks[0], @member)
    assert md_tasks[0].reload.dismissed?
    assert_includes @discussion.reload.description, "- [-] Cancel md"
  end

  test "checklist updates are published to the group and current guests of group and direct topics" do
    [topics(:discussion_topic), topics(:direct_topic)].each do |topic|
      record = topic.topicable
      record.update!(description: "<ul data-type='taskList'><li data-type='taskItem' data-checked='false'><p>Item</p></li></ul>")
      publications = []
      publish = lambda do |models, group_id: nil, user_id: nil|
        publications << { models: models, group_id: group_id, user_id: user_id }
      end

      MessageChannelService.stub(:publish_models, publish) do
        TaskService.update_done(record.tasks.sole, record.author, true)
      end

      assert_equal topic.group_id ? [topic.group_id] : [], publications.filter_map { |publication| publication[:group_id] }
      guest_fixtures = %i[guest_quiet guest_normal guest_admin_normal guest_loud]
      if topic.group_id
        membership = memberships(:former_member_guest_membership)
        reader = topic_readers(:former_member_guest_reader)
        assert_operator reader.created_at, :>, membership.revoked_at
        guest_fixtures << :former_member_guest
      end
      guest_ids = guest_fixtures.map { |fixture| users(fixture).id }
      assert_equal guest_ids.sort, publications.filter_map { |publication| publication[:user_id] }.sort
      assert publications.all? { |publication| publication[:models] == [record] }
    end
  end

  test "creating a discussion with checklist items in the description does not raise a SQL error" do
    task_body = "<ul data-type='taskList'><li data-type='taskItem' data-checked='false'><p>do the thing</p></li></ul>"

    discussion = nil
    assert_nothing_raised do
      discussion = DiscussionService.create(params: {
        title:              'Discussion with checklist',
        description:        task_body,
        description_format: 'html',
        group_id:           @group.id,
        private:            true
      }, actor: @member)
    end

    assert discussion.persisted?
    assert discussion.topic.persisted?
    assert_equal 1, discussion.tasks.count
  end

  test "materializes template checklist items only after creating a discussion" do
    description = "<ul data-type='taskList'><li data-type='taskItem' data-checked='false'><p>do the thing</p></li></ul>"
    template = DiscussionTemplate.create!(
      group: @group,
      process_name: "Checklist template",
      process_subtitle: "subtitle",
      description: description
    )

    assert_empty template.tasks

    discussion = DiscussionService.create(params: {
      title: "Discussion from checklist template",
      description: template.description,
      description_format: template.description_format,
      discussion_template_id: template.id,
      group_id: @group.id,
      private: true
    }, actor: @member)

    task = discussion.tasks.sole
    assert_equal "do the thing", task.name
    assert_equal 0, task.position
  end
end
