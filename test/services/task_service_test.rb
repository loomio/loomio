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

  test "checklist updates are published asynchronously to the group and current guests of group and direct topics" do
    [topics(:discussion_topic), topics(:direct_topic)].each do |topic|
      record = topic.topicable
      record.update!(description: "<ul data-type='taskList'><li data-type='taskItem' data-checked='false'><p>Item</p></li></ul>")
      clear_enqueued_jobs

      MessageChannelService.stub(:publish_serialized_records, ->(*, **) { flunk "published synchronously in request" }) do
        TaskService.update_done(record.tasks.sole, record.author, true)
      end

      queued_args = enqueued_jobs
        .select { |job| job["job_class"] == "PublishTopicModelWorker" }
        .map { |job| job["arguments"].first(2) }
      assert_equal [[record.class.name, record.id], ["Topic", topic.id]], queued_args

      publications_by_class = Hash.new { |hash, key| hash[key] = [] }
      queued_args.each do |class_name, id|
        publish = lambda do |data, group_id: nil, user_id: nil, topic_id: nil|
          publications_by_class[class_name] << { data: data.deep_stringify_keys, group_id: group_id, user_id: user_id }
        end

        MessageChannelService.stub(:publish_serialized_records, publish) do
          PublishTopicModelWorker.perform_now(class_name, id)
        end
      end

      record_publications = publications_by_class.fetch(record.class.name)
      topic_publications = publications_by_class.fetch("Topic")
      assert_equal topic.group_id ? [topic.group_id] : [], record_publications.filter_map { |publication| publication[:group_id] }
      assert_equal topic.group_id ? [topic.group_id] : [], topic_publications.filter_map { |publication| publication[:group_id] }
      guest_fixtures = %i[guest_quiet guest_normal guest_admin_normal guest_loud]
      if topic.group_id
        membership = memberships(:former_member_guest_membership)
        reader = topic_readers(:former_member_guest_reader)
        assert_operator reader.created_at, :>, membership.revoked_at
        guest_fixtures << :former_member_guest
      end
      guest_ids = guest_fixtures.map { |fixture| users(fixture).id }
      assert_equal guest_ids.sort, record_publications.filter_map { |publication| publication[:user_id] }.sort
      assert_equal guest_ids.sort, topic_publications.filter_map { |publication| publication[:user_id] }.sort
      assert record_publications.all? { |publication| publication[:data].fetch("discussions").map { |d| d["id"] } == [record.id] }
      assert topic_publications.all? { |publication| publication[:data].fetch("topics").map { |t| t["id"] } == [topic.id] }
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
    assert_equal discussion.topic.id, discussion.tasks.sole.topic_id
  end

  test "preloads and serializes topic checklist progress across discussion, comments, polls, and outcomes excluding dismissed and discarded items" do
    topic = @discussion.topic
    @discussion.update!(
      description_format: 'html',
      description: <<~HTML
        <ul data-type="taskList">
          <li data-type="taskItem" data-checked="true"><p>Discussion done</p></li>
          <li data-type="taskItem" data-checked="false" data-dismissed="true"><p>Discussion dismissed</p></li>
        </ul>
      HTML
    )

    comment = CommentService.create(
      comment: Comment.new(
        parent: @discussion,
        body_format: 'md',
        body: "- [ ] Comment open\n- [x] Comment done"
      ),
      actor: @member
    )

    discarded_comment = CommentService.create(
      comment: Comment.new(
        parent: @discussion,
        body_format: 'md',
        body: "- [ ] Should not count"
      ),
      actor: @member
    )
    CommentService.discard(comment: discarded_comment, actor: @member)

    poll = PollService.create(
      params: {
        title: "Checklist poll",
        poll_type: "proposal",
        details_format: "md",
        details: "- [ ] Poll open",
        topic_id: topic.id,
        closing_at: 2.days.from_now
      },
      actor: @member
    )
    outcome = Outcome.create!(
      poll: poll,
      author: @member,
      statement_format: "md",
      statement: "- [x] Outcome done\n- [-] Outcome dismissed"
    )

    assert_equal topic.id, comment.tasks.first.topic_id
    assert_equal topic.id, poll.tasks.sole.topic_id
    assert_equal topic.id, outcome.tasks.first.topic_id
    assert_not_nil discarded_comment.tasks.sole.discarded_at

    # Done: Discussion done, Comment done, Outcome done (3)
    # Active total: 3 done + Comment open + Poll open (5); 2 dismissed + 1 discarded excluded
    assert_equal({ done: 3, total: 5 }, topic.tasks_counts)

    cache = RecordCache.for_collection([topic], @member.id, [])
    serialized = TopicSerializer.new(topic, scope: { cache: cache, current_user_id: @member.id }).as_json[:topic]
    assert_equal 3, serialized[:tasks_done_count]
    assert_equal 5, serialized[:tasks_total_count]

    CommentService.undiscard(comment: discarded_comment, actor: @member)
    assert_nil discarded_comment.tasks.sole.discarded_at
    assert_equal({ done: 3, total: 6 }, topic.tasks_counts)
  end

  test "moving a comment updates its checklist items topic_id" do
    topic = @discussion.topic
    target_discussion = DiscussionService.create(
      params: {
        title: "Target thread",
        description: "<p>Target</p>",
        description_format: "html",
        group_id: @group.id,
        private: true
      },
      actor: @member
    )
    comment = CommentService.create(
      comment: Comment.new(parent: @discussion, body_format: "md", body: "- [x] Move me"),
      actor: @member
    )
    assert_equal topic.id, comment.tasks.sole.topic_id

    MoveCommentsWorker.new.perform([comment.created_topic_item.id], topic.id, target_discussion.topic.id, @member.id)

    assert_equal target_discussion.topic.id, comment.tasks.sole.reload.topic_id
    assert_equal({ done: 0, total: 0 }, topic.tasks_counts)
    assert_equal({ done: 1, total: 1 }, target_discussion.topic.tasks_counts)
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

  test "does not materialize checklist items on poll templates, stances, or user bios, while supporting groups" do
    checklist_md = "- [ ] Non-topical item @#{@member.username}"

    poll_template = PollTemplate.create!(
      group: @group,
      author: @member,
      process_name: "Checklist poll template",
      process_subtitle: "subtitle",
      poll_type: "proposal",
      details_format: "md",
      details: checklist_md
    )
    assert_empty poll_template.tasks

    @member.update!(short_bio_format: "md", short_bio: checklist_md)
    assert_empty @member.tasks

    poll = PollService.create(
      params: {
        title: "Stance checklist poll",
        poll_type: "proposal",
        group_id: @group.id,
        closing_at: 2.days.from_now
      },
      actor: @member
    )
    stance = poll.stances.find_by!(participant: @member)
    stance.update!(reason_format: "md", reason: checklist_md)
    assert_empty stance.tasks
    assert_equal({ done: 0, total: 0 }, poll.topic.tasks_counts)

    @group.update!(description_format: "md", description: checklist_md)
    group_task = @group.tasks.sole
    assert_nil group_task.topic_id
    assert_equal [ @member.id ], group_task.user_ids
  end
end
