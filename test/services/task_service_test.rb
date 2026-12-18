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

  test "parses future YYYY-MM-DD dates into reminder_dates and ignores past dates, invalid dates, and groups with tasks disabled" do
    travel_to Time.utc(2026, 12, 18, 9, 0, 0) do
      @discussion.update!(
        description_format: "md",
        description: <<~MD
          - [ ] Past date only 2026-12-17 @#{@member.username}
          - [ ] Invalid date 2026-02-31 @#{@member.username}
          - [ ] Review 2026-12-01 notes due 2026-12-25 (reminder 2026-12-20) @#{@member.username}
          - [ ] Today date 2026-12-18 @#{@member.username}
        MD
      )

      tasks = @discussion.tasks.order(:position).to_a
      assert_equal [], tasks[0].reminder_dates
      assert_equal [], tasks[1].reminder_dates
      assert_equal [ Date.new(2026, 12, 20), Date.new(2026, 12, 25) ], tasks[2].reminder_dates
      assert_equal [ Date.new(2026, 12, 18) ], tasks[3].reminder_dates

      # Preserves reminder_dates and per-user reminded_on across unrelated edits after the date passes
      tasks[3].tasks_users.update_all(reminded_on: Date.new(2026, 12, 18))
    end

    travel_to Time.utc(2026, 12, 20, 9, 0, 0) do
      @discussion.update!(
        description_format: "md",
        description: <<~MD
          - [ ] Past date only 2026-12-17 @#{@member.username}
          - [ ] Invalid date 2026-02-31 @#{@member.username}
          - [ ] Review 2026-12-01 notes due 2026-12-28 (reminder 2026-12-20) @#{@member.username}
          - [ ] Today date 2026-12-18 (updated copy) @#{@member.username}
        MD
      )

      reloaded = @discussion.tasks.order(:position).to_a
      assert_equal [ Date.new(2026, 12, 20), Date.new(2026, 12, 28) ], reloaded[2].reminder_dates
      assert_nil reloaded[2].tasks_users.sole.reminded_on
      assert_equal [ Date.new(2026, 12, 18) ], reloaded[3].reminder_dates
      assert_equal Date.new(2026, 12, 18), reloaded[3].tasks_users.sole.reminded_on

      # Groups with checklists turned off do not set reminders
      @group.update!(tasks_enabled: false)
      @discussion.update!(
        description_format: "md",
        description: "- [ ] Should not set reminder 2026-12-30 @#{@member.username}"
      )
      assert_equal [], @discussion.tasks.reload.sole.reminder_dates
    end
  end

  test "send_due_reminders fires at 7am on the date in each assigned user's timezone and respects state, locks, tasks_enabled, and notification preferences" do
    nz_user = @member
    la_user = users(:member_loud)
    nz_user.update!(time_zone: "Pacific/Auckland")
    la_user.update!(time_zone: "America/Los_Angeles")

    travel_to Time.utc(2026, 12, 17, 12, 0, 0) do
      @discussion.update!(
        description_format: "md",
        description: <<~MD
          - [ ] Send annual return 2026-12-18 @#{nz_user.username} @#{la_user.username}
          - [ ] Unassigned item 2026-12-18
          - [x] Already done 2026-12-18 @#{nz_user.username}
          - [-] Dismissed item 2026-12-18 @#{nz_user.username}
          - [ ] Future item 2026-12-20 @#{nz_user.username}
        MD
      )

      # 6:00 am NZDT on 2026-12-18 (2026-12-17 17:00 UTC) -> not yet 7am in Auckland
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 17, 17, 0, 0))
      end

      # Locked thread does not fire at 7:00 am NZDT on 2026-12-18 (2026-12-17 18:00 UTC)
      @discussion.topic.update!(locked_at: Time.current)
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 17, 18, 0, 0))
      end
      @discussion.topic.update!(locked_at: nil)

      # Group with tasks_enabled: false does not fire
      @group.update!(tasks_enabled: false)
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 17, 18, 0, 0))
      end
      @group.update!(tasks_enabled: true)

      # At 7:00 am NZDT on 2026-12-18 (2026-12-17 18:00 UTC), only nz_user is notified (la_user is at 10:00 am Dec 17 PST)
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 17, 18, 0, 0))
      end

      nz_notification = Notification.where(kind: "task_due").last
      assert_equal @discussion, nz_notification.subject
      assert_equal [ nz_user.id ], nz_notification.recipient_user_ids
      assert_equal "Send annual return 2026-12-18 @#{nz_user.username} @#{la_user.username}", nz_notification.recipient_message

      # Thread quiet preference suppresses email delivery while still delivering in-app
      TopicReader.for(topic: @discussion.topic, user: nz_user).update!(volume_email: :quiet, volume_push: :quiet)
      nz_deliveries = NotificationDeliveryRouter.for(nz_notification).route!
      assert_includes nz_deliveries.select { |d| d.channel == "in_app" }.map(&:recipient_id), nz_user.id
      assert_empty nz_deliveries.select { |d| d.channel == "email" }
      assert_empty nz_deliveries.select { |d| d.channel == "chatbot" }

      # At 6:00 am PST on 2026-12-18 (2026-12-18 14:00 UTC), la_user is not notified yet
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 18, 14, 0, 0))
      end

      # At 7:00 am PST on 2026-12-18 (2026-12-18 15:00 UTC), la_user is notified (and nz_user is NOT re-notified)
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 18, 15, 0, 0))
      end

      la_notification = Notification.where(kind: "task_due").last
      assert_equal [ la_user.id ], la_notification.recipient_user_ids
      la_deliveries = NotificationDeliveryRouter.for(la_notification).route!
      email_delivery = la_deliveries.find { |d| d.channel == "email" && d.recipient_id == la_user.id }
      assert_not_nil email_delivery
      mail = NotificationMailer.notification(email_delivery.id)
      assert_includes mail.subject, @discussion.title
      assert_includes((mail.html_part || mail).body.decoded, "Send annual return 2026-12-18")

      # Running again later does not re-notify either user
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 19, 15, 0, 0))
      end
    end
  end

  test "send_due_reminders skips users whose 7am on due_on already passed when the item was created" do
    nz_user = @member
    la_user = users(:member_loud)
    nz_user.update!(time_zone: "Pacific/Auckland")
    la_user.update!(time_zone: "America/Los_Angeles")

    # 2026-12-18 01:00 UTC is 2:00 pm NZDT Dec 18 (past 7am) and 5:00 pm PST Dec 17 (before 7am Dec 18)
    travel_to Time.utc(2026, 12, 18, 1, 0, 0) do
      @discussion.update!(
        description_format: "md",
        description: "- [ ] Afternoon note 2026-12-18 @#{nz_user.username} @#{la_user.username}"
      )

      # nz_user does not get a spurious reminder at 3:00 pm NZDT
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 18, 2, 0, 0))
      end

      # la_user still gets their 7:00 am PST reminder on 2026-12-18
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 18, 15, 0, 0))
      end
      assert_equal [ la_user.id ], Notification.where(kind: "task_due").last.recipient_user_ids
    end
  end

  test "send_due_reminders renders email cleanly for group description checklists and respects group volume" do
    @member.update!(time_zone: "UTC")
    travel_to Time.utc(2026, 12, 18, 6, 0, 0) do
      @group.update!(
        description_format: "md",
        description: "- [ ] Renew domain 2026-12-18 @#{@member.username}"
      )

      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 18, 7, 0, 0))
      end

      notification = Notification.where(kind: "task_due").last
      assert_equal @group, notification.subject
      deliveries = NotificationDeliveryRouter.for(notification).route!
      email_delivery = deliveries.find { |d| d.channel == "email" && d.recipient_id == @member.id }
      assert_not_nil email_delivery
      mail = NotificationMailer.notification(email_delivery.id)
      assert_includes mail.subject, @group.full_name
      assert_includes((mail.html_part || mail).body.decoded, "Renew domain 2026-12-18")
    end
  end

  test "send_due_reminders notifies on every date in a multi-date checklist item until completed or dismissed" do
    @member.update!(time_zone: "UTC")

    travel_to Time.utc(2026, 12, 18, 9, 0, 0) do
      @discussion.update!(
        description_format: "md",
        description: "- [ ] File grant (due 2026-12-31, reminder 2026-12-24) @#{@member.username}"
      )

      # Fires on first date (2026-12-24 07:00 UTC)
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 24, 7, 0, 0))
      end

      # Does not re-fire later on 2026-12-24
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 24, 15, 0, 0))
      end

      # Fires again on second date (2026-12-31 07:00 UTC) while still open
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 31, 7, 0, 0))
      end

      # Does not re-fire after all dates have been reminded
      assert_no_difference -> { Notification.where(kind: "task_due").count } do
        TaskService.send_due_reminders(now: Time.utc(2027, 1, 1, 7, 0, 0))
      end
    end
  end

  test "rewrite_legacy_due_dates! and rebuild_all! copy legacy dates into content and rebuild tasks cleanly" do
    @member.update!(time_zone: "UTC")

    travel_to Time.utc(2026, 12, 18, 9, 0, 0) do
      legacy_html = <<~HTML
        <ul data-type="taskList">
          <li data-uid="1" data-checked="false" data-due-on="2027-01-06" data-remind="0" data-type="taskItem">
            <span></span><div><p><span data-mention-id="#{@member.username}">@#{@member.name}</span> Renew fire alarm permit</p></div>
          </li>
          <li data-uid="2" data-checked="false" data-due-on="2026-12-31" data-remind="7" data-type="taskItem">
            <span></span><div><p><span data-mention-id="#{@member.username}">@#{@member.name}</span> Annual budget plan</p></div>
          </li>
          <li data-uid="3" data-checked="false" data-due-on="2026-12-18" data-remind="1" data-type="taskItem">
            <span></span><div><p><span data-mention-id="#{@member.username}">@#{@member.name}</span> Due today item</p></div>
          </li>
          <li data-uid="4" data-checked="true" data-due-on="2027-02-01" data-remind="7" data-type="taskItem">
            <span></span><div><p><span data-mention-id="#{@member.username}">@#{@member.name}</span> Already done future item</p></div>
          </li>
          <li data-uid="5" data-checked="false" data-dismissed="true" data-due-on="2027-02-02" data-type="taskItem">
            <span></span><div><p><span data-mention-id="#{@member.username}">@#{@member.name}</span> Dismissed future item</p></div>
          </li>
        </ul>
      HTML

      comment = CommentService.create(
        comment: Comment.new(parent: @discussion, body_format: "html", body: legacy_html),
        actor: @member
      )
      # Simulate corrupted positions and empty reminder_dates before rebuild
      comment.tasks.update_all(reminder_dates: [])
      first_task, second_task = comment.tasks.order(:position).limit(2)
      first_task.update_column(:position, 1)
      second_task.update_column(:position, 0)

      # Simulate an existing Markdown checklist never yet indexed in tasks
      text_comment = CommentService.create(
        comment: Comment.new(parent: @discussion, body_format: "md", body: "- [ ] Plain text 2027-01-20 @#{@member.username}"),
        actor: @member
      )
      text_comment.tasks.delete_all

      # Simulate a stale non-materialized Stance task row
      stale_stance_task = Task.create!(record_type: "Stance", record_id: 999_999, position: 0, name: "Stale stance item")

      # Locked thread is untouched by rewrite_legacy_due_dates!
      locked_discussion = DiscussionService.create(
        params: {
          title: "Locked legacy thread",
          description: %(<ul data-type="taskList"><li data-checked="false" data-due-on="2027-03-01" data-type="taskItem"><p><span data-mention-id="#{@member.username}">@#{@member.name}</span> Locked item</p></li></ul>),
          description_format: "html",
          group_id: @group.id,
          private: true
        },
        actor: @member
      )
      locked_discussion.tasks.update_all(reminder_dates: [])
      locked_discussion.topic.update!(locked_at: Time.current)

      TaskService.rewrite_legacy_due_dates!(today: Date.new(2026, 12, 18))
      TaskService.rebuild_all!
      # Running a second time is idempotent
      TaskService.rewrite_legacy_due_dates!(today: Date.new(2026, 12, 18))
      TaskService.rebuild_all!

      comment.reload
      tasks = comment.tasks.order(:position).to_a

      assert_includes comment.body, "Renew fire alarm permit (due 2027-01-06)"
      assert_equal 1, comment.body.scan("2027-01-06").length
      refute_includes comment.body, 'data-due-on="2027-01-06"'
      assert_equal [ Date.new(2027, 1, 6) ], tasks[0].reminder_dates
      assert_equal [ @member.id ], tasks[0].user_ids

      assert_includes comment.body, "Annual budget plan (due 2026-12-31, reminder 2026-12-24)"
      assert_equal [ Date.new(2026, 12, 24), Date.new(2026, 12, 31) ], tasks[1].reminder_dates

      refute_includes comment.body, "Due today item (due 2026-12-18)"
      assert_equal [], tasks[2].reminder_dates
      refute_includes comment.body, "Already done future item (due 2027-02-01"
      assert_equal [], tasks[3].reminder_dates
      refute_includes comment.body, "Dismissed future item (due 2027-02-02"
      assert_equal [], tasks[4].reminder_dates

      assert_equal [ Date.new(2027, 1, 20) ], text_comment.tasks.reload.sole.reminder_dates
      refute Task.exists?(stale_stance_task.id)
      assert_equal [], locked_discussion.tasks.reload.sole.reminder_dates
      refute_includes locked_discussion.reload.description, "Locked item (due 2027-03-01)"

      # Migrated dual-date task notifies on both 2026-12-24 and 2026-12-31
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 24, 7, 0, 0))
      end
      assert_includes Notification.where(kind: "task_due").last.recipient_message, "Annual budget plan (due 2026-12-31, reminder 2026-12-24)"

      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2026, 12, 31, 7, 0, 0))
      end

      # And single-date task notifies on 2027-01-06
      assert_difference -> { Notification.where(kind: "task_due").count }, 1 do
        TaskService.send_due_reminders(now: Time.utc(2027, 1, 6, 7, 0, 0))
      end
      assert_includes Notification.where(kind: "task_due").last.recipient_message, "Renew fire alarm permit (due 2027-01-06)"
    end
  end
end
