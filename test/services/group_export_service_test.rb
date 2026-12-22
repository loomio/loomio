require 'test_helper'

class GroupExportServiceTest < ActiveSupport::TestCase
  test 'legacy archives rebuild renamed participation counters and preserve notification audiences' do
    group, admin, voter = create_detached_export_group
    poll_template = PollTemplate.create!(title: 'Legacy reminder', poll_type: 'poll', group: group, author: admin,
      process_name: 'Decision', process_subtitle: 'Choose an option', notify_on_closing_soon: 'voters_uncast')
    poll = PollService.create(params: {
      title: 'Legacy participation export', poll_type: 'poll', group_id: group.id,
      poll_template_id: poll_template.id, notify_on_closing_soon: 'voters_uncast',
      poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 1.day.from_now, notify_on_open: false
    }, actor: admin)
    stance = poll.stances.latest.find_by!(participant: voter)
    stance.choice = 'Yes'
    StanceService.create(stance: stance, actor: voter)
    template = DiscussionTemplate.create!(title: 'Legacy recipients', group: group, author: admin,
      process_name: 'Discussion', process_subtitle: 'Share ideas', recipient_audience: 'voters_uncast')
    notification = Notification.create!(kind: 'poll_announced', subject: poll, actor: admin,
      recipient_audience: 'voters_cast', recipient_user_ids: [voter.id])
    filename = GroupExportService.export(group.all_groups, group.name)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }
    archive.each do |item|
      record = item.fetch('record')
      if %w[polls poll_templates].include?(item['table'])
        record['notify_on_closing_soon'] = 'undecided_voters'
      end
      if item['table'] == 'polls'
        {'vote_count_eligible' => 'voters_count', 'vote_count_uncast' => 'undecided_voters_count',
         'vote_count_none_of_the_above' => 'none_of_the_above_count', 'scores_by_option' => 'stance_counts'}.each do |current, legacy|
          record[legacy] = record.delete(current)
        end
        GroupExportService::POLL_SETTING_COLUMNS_RENAMED.each { |legacy, current| record[legacy] = record.delete(current) }
      elsif item['table'] == 'notifications' && record['id'] == notification.id
        record['recipient_audience'] = 'decided_voters'
      elsif item['table'] == 'discussion_templates' && record['id'] == template.id
        record['recipient_audience'] = 'undecided_voters'
      end
    end
    File.write(filename, archive.map(&:to_json).join("\n"))

    group.destroy!
    GroupExportService.import(filename)
    imported = Poll.where.not(id: poll.id).find_by!(title: poll.title)
    assert_equal 2, imported.vote_count_eligible
    assert_equal 1, imported.vote_count_cast
    assert_equal 1, imported.vote_count_uncast
    assert_equal [1, 0], imported.scores_by_option
    assert_equal 'voters_uncast', imported.notify_on_closing_soon
    assert_equal poll.slice(:score_min, :score_max, :choice_count_min, :choice_count_max, :points_per_voter),
      imported.slice(:score_min, :score_max, :choice_count_min, :choice_count_max, :points_per_voter)
    assert_equal 'voters_uncast', PollTemplate.find_by!(group_id: imported.group_id, title: poll_template.title).notify_on_closing_soon
    imported_notification = Notification.find_by!(subject: imported, kind: 'poll_announced')
    assert_equal 'voters_cast', imported_notification.recipient_audience
    assert_equal [voter.id], imported_notification.recipient_user_ids
    assert_equal 'voters_uncast', DiscussionTemplate.where.not(id: template.id).find_by!(title: template.title).recipient_audience
  end

  test 'portable exports do not copy delivery transport identity' do
    group, admin, member = create_detached_export_group
    notification = Notification.create!(kind: 'membership_created', subject: group, actor: admin,
      recipient_user_ids: [member.id])
    delivery = NotificationDelivery.create!(notification: notification, recipient: member, channel: 'email',
      email_message_id: 'unique-local-message@loomio.test',
      provider_message_id: 'ses-transport-identity', delivered_at: Time.current)
    event = delivery.events.create!(kind: 'complained', source_key: 'test:complaint', occurred_at: Time.current)
    EmailSuppressionService.record!(email: member.email, reason: 'complaint', source_key: 'test:export', event: event)
    filename = GroupExportService.export(group.all_groups, group.name)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }
    refute archive.any? { |item| %w[email_suppressions notification_delivery_events].include?(item['table']) }
    record = archive.find { |item| item['table'] == 'notification_deliveries' && item.dig('record', 'id') == delivery.id }.fetch('record')
    %w[email_message_id provider_message_id].each do |column|
      refute record.key?(column), column
    end
    assert record.fetch('delivered_at')

    assert_difference 'NotificationDelivery.count', 1 do
      GroupExportService.import(filename, reset_keys: true)
    end
    imported = NotificationDelivery.where.not(id: delivery.id).order(:id).last!
    assert_nil imported.email_message_id
    assert_nil imported.provider_message_id
  end

  test 'old user exports cannot restore retired email counters or transport blocks' do
    user = users(:member_normal)
    record = GroupExportService.export_record(user, 'users').merge('bounces_count' => 9, 'complaints_count' => 3)
    record['key'] = "legacy-email-export-#{SecureRandom.hex(8)}"
    record['email'] = "legacy-email-import-#{SecureRandom.hex(4)}@example.com"
    record['username'] = nil
    Tempfile.create(['legacy-email-counts', '.json']) do |file|
      file.puts({table: 'users', record: record}.to_json)
      file.flush
      assert_no_difference 'EmailSuppression.count' do
        GroupExportService.import(file.path)
      end
    end
    imported = User.find_by!(key: record.fetch('key'))
    refute imported.email_delivery_blocked?
  end

  test 'old task exports keep completion in done_at and drop retired columns' do
    discussion = discussions(:discussion)
    updated_at = 2.days.ago.change(usec: 0)
    records = [
      [true, nil],
      [false, 3.days.ago.change(usec: 0)]
    ].each_with_index.map do |(done, done_at), index|
      task = Task.create!(record: discussion, name: "Legacy #{index}", position: index)
      GroupExportService.export_record(task, 'tasks')
        .merge('done' => done, 'done_at' => done_at, 'updated_at' => updated_at, 'uid' => 900 + index, 'author_id' => discussion.author_id, 'due_on' => '2026-01-01')
        .tap { task.destroy! }
    end

    Tempfile.create(['legacy-tasks', '.json']) do |file|
      records.each { |record| file.puts({table: 'tasks', record: record}.to_json) }
      file.flush
      GroupExportService.import(file.path)
    end

    assert_equal updated_at, Task.find_by!(name: 'Legacy 0').done_at
    assert_nil Task.find_by!(name: 'Legacy 1').done_at
  end

  test "simultaneous same-name exports never share a temporary file" do
    freeze_time do
      filenames = 2.times.map { GroupExportService.export_filename_for("Same group") }
      assert_equal 2, filenames.uniq.length
    end
  end

  test "export filenames stay in the temporary directory for group names containing path separators" do
    ['../../etc/passwd', '/etc/passwd', '..\\..\\secrets', 'A group/with\\separators'].each do |name|
      filename = GroupExportService.export_filename_for(name)

      assert_equal '/tmp', File.dirname(File.expand_path(filename)), name
      assert_equal '.json', File.extname(filename), name
      assert_match(/\A[\w-]+\.json\z/, File.basename(filename), name)
    end
  end

  test "notification recipient audiences remap embedded group ids" do
    migrate_ids = { "users" => {}, "groups" => { 42 => 84 } }

    %w[group delegates].each do |kind|
      attrs = {
        "recipient_user_ids" => [],
        "recipient_audience" => "#{kind}-42",
        "recipient_context" => {}
      }

      GroupExportService.translate_notification_payload!(attrs, migrate_ids)

      assert_equal "#{kind}-84", attrs["recipient_audience"]
    end
  end

  def create_detached_export_group
    admin = User.create!(
      email: "anonymous-export-admin-#{SecureRandom.hex(4)}@example.com",
      name: "Anonymous export admin",
      password: "password",
      email_verified: true
    )
    voter = User.create!(
      email: "anonymous-export-voter-#{SecureRandom.hex(4)}@example.com",
      name: "Anonymous export voter",
      password: "password",
      email_verified: true
    )
    group = Group.create!(name: "anonymous-export-#{SecureRandom.hex(4)}", creator: admin)
    group.add_admin!(admin)
    group.add_member!(voter)

    [group, admin, voter]
  end

  def create_detached_export_poll(group:, admin:, voter:, title:, topic_id: nil, close: true)
    params = {
      title: title,
      poll_type: "proposal",
      anonymous: true,
      opening_at: Time.current, closing_at: 1.day.from_now,
      notify_on_open: false,
      specified_voters_only: topic_id.present?,
      poll_option_names: %w[Agree Disagree]
    }
    params[topic_id ? :topic_id : :group_id] = topic_id || group.id
    poll = PollService.create(params: params, actor: admin)
    if topic_id
      PollService.invite(
        poll: poll,
        actor: admin,
        params: {recipient_user_ids: [voter.id]}
      )
    end

    ballot = poll.anonymous_ballots.build(
      anonymous_ballot_choices_attributes: [
        {poll_option_id: poll.poll_options.find_by!(name: "Agree").id}
      ]
    )
    AnonymousBallotService.create(anonymous_ballot: ballot, actor: voter)
    if close
      PollService.close(poll: poll, actor: admin)
      LegacyAnonymousVoteReason.create!(anonymous_ballot: ballot, body: "A plain text legacy reason")
    end

    [poll, ballot]
  end

  def create_scenario
    admin = User.create!(email: "exportadmin#{SecureRandom.hex(4)}@example.com", name: 'admin', password: 'password', email_verified: true)
    member = User.create!(email: "exportmember#{SecureRandom.hex(4)}@example.com", name: 'member', password: 'password')
    alien = User.create!(email: "exportother#{SecureRandom.hex(4)}@example.com", name: 'alien', password: 'password')

    group = Group.create!(name: "exportgroup#{SecureRandom.hex(4)}", creator_id: admin.id)
    subgroup = Group.create!(name: "exportsubgroup#{SecureRandom.hex(4)}", creator_id: admin.id, parent_id: group.id)
    another_group = Group.create!(name: "exportanothergroup#{SecureRandom.hex(4)}", creator_id: alien.id)

    group.add_admin!(admin)
    group.add_member!(member)
    subgroup.add_admin!(admin)
    subgroup.add_member!(member)
    another_group.add_admin!(alien)

    discussion_template = DiscussionTemplate.create!(title: 'discussion_template', group: group, process_name: 'process_name', process_subtitle: 'process_subtitle', author: admin)
    poll_template = PollTemplate.create!(title: 'poll_template', group: group, process_name: 'process_name', process_subtitle: 'process_subtitle', poll_type: 'proposal', author: admin)

    tag = Tag.create!(name: "exptag#{SecureRandom.hex(4)}", group: group, color: '#abcdef')

    discussion = DiscussionService.create(params: { title: "export_discussion#{SecureRandom.hex(4)}", group_id: group.id, discussion_template_id: discussion_template.id, tags: [tag.name] }, actor: admin)
    sub_discussion = DiscussionService.create(params: { title: "export_sub_discussion#{SecureRandom.hex(4)}", group_id: subgroup.id }, actor: admin)

    comment = Comment.new(parent: discussion, body: 'export_comment')
    CommentService.create(comment: comment, actor: admin)
    sub_comment = Comment.new(parent: sub_discussion, body: 'export_sub_comment')
    CommentService.create(comment: sub_comment, actor: admin)

    poll = PollService.create(params: { title: "export_poll#{SecureRandom.hex(4)}", group_id: group.id, poll_type: 'proposal', opening_at: Time.current, closing_at: 1.day.from_now, poll_option_names: %w[Agree Disagree], poll_template_id: poll_template.id }, actor: admin)
    sub_poll = PollService.create(params: { title: "export_sub_poll#{SecureRandom.hex(4)}", group_id: subgroup.id, poll_type: 'proposal', opening_at: Time.current, closing_at: 1.day.from_now, poll_option_names: %w[Agree Disagree] }, actor: admin)
    topic_poll = PollService.create(params: { title: "topic_poll#{SecureRandom.hex(4)}", topic_id: discussion.topic_id, poll_type: 'proposal', opening_at: Time.current, closing_at: 1.day.from_now, poll_option_names: %w[Agree Disagree] }, actor: admin)

    # PollService.create already created poll options and stances for group members
    # Cast stances for the main poll
    admin_stance = poll.stances.find_by(participant_id: admin.id, latest: true)
    admin_stance.update!(choice: 'Agree', cast_at: Time.current)
    member_stance = poll.stances.find_by(participant_id: member.id, latest: true)
    member_stance.update!(choice: 'Disagree', cast_at: Time.current)
    admin_topic_stance = topic_poll.stances.find_by(participant_id: admin.id, latest: true)
    admin_topic_stance.update!(choice: 'Agree', cast_at: Time.current)

    topic_stance_comment = Comment.new(parent: admin_topic_stance, body: 'topic stance comment')
    CommentService.create(comment: topic_stance_comment, actor: admin)

    poll.update_counts!
    sub_poll.update_counts!

    PollService.close(poll: poll, actor: admin)
    PollService.close(poll: sub_poll, actor: admin)
    PollService.close(poll: topic_poll, actor: admin)

    # Services already created topic_items and topic readers
    discussion_event = discussion.created_topic_item

    Reaction.create!(reactable: discussion, user: member)
    Reaction.create!(reactable: poll, user: member)
    Reaction.create!(reactable: comment, user: member)

    {
      admin: admin, member: member, alien: alien,
      group: group, subgroup: subgroup, another_group: another_group,
      discussion: discussion, sub_discussion: sub_discussion,
      comment: comment, poll: poll, sub_poll: sub_poll, topic_poll: topic_poll, topic_stance_comment: topic_stance_comment,
      tag: tag, discussion_template: discussion_template, poll_template: poll_template
    }
  end

  test "group export excludes user credentials" do
    group, admin, member = create_detached_export_group

    filename = GroupExportService.export(group.all_groups, group.name)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }
    exported_users = archive.select { |item| item['table'] == 'users' }.index_by { |item| item.dig('record', 'id') }

    [admin, member].each do |user|
      record = exported_users.fetch(user.id).fetch('record')

      assert_equal user.email, record['email']
      assert_equal user.name, record['name']
      %w[api_key email_api_key password_digest secret_token unsubscribe_token].each do |credential|
        assert_not record.key?(credential), "expected #{credential} to be excluded"
      end
    end
  end

  test "group export and import preserve detached anonymous polls with fresh ballot ids" do
    group, admin, voter = create_detached_export_group
    poll, ballot = create_detached_export_poll(
      group: group,
      admin: admin,
      voter: voter,
      title: "Detached anonymous group export"
    )

    filename = GroupExportService.export(group.all_groups, group.name)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }
    archived_ballot = archive.find { |item| item["table"] == "anonymous_ballots" }.fetch("record")
    archived_choice = archive.find { |item| item["table"] == "anonymous_ballot_choices" }.fetch("record")
    archived_reason = archive.find { |item| item["table"] == "legacy_anonymous_vote_reasons" }.fetch("record")
    archived_voters = archive.select { |item| item["table"] == "anonymous_poll_voters" }.map { |item| item.fetch("record") }

    refute_equal ballot.id, archived_ballot.fetch("id")
    assert_equal archived_ballot.fetch("id"), archived_choice.fetch("anonymous_ballot_id")
    assert_equal archived_ballot.fetch("id"), archived_reason.fetch("anonymous_ballot_id")
    assert_equal 2, archived_voters.length
    assert archived_voters.none? { |record| record.key?("anonymous_ballot_id") }

    second_filename = GroupExportService.export(group.all_groups, group.name)
    second_archive = File.readlines(second_filename, chomp: true).map { |line| JSON.parse(line) }
    second_archived_ballot = second_archive.find { |item| item["table"] == "anonymous_ballots" }.fetch("record")
    refute_equal archived_ballot.fetch("id"), second_archived_ballot.fetch("id")

    subscriber = voter
    TopicReader.for(user: subscriber, topic: poll.topic).set_volume!(email: :loud, push: :quiet)
    notification = NotificationService.create!(
      kind: "poll_announced",
      subject: poll,
      actor: admin,
      recipient_user_ids: [ subscriber.id ]
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_equal [ subscriber.id ], notification.notification_deliveries
                                                .where(channel: "email", recipient_type: "User")
                                                .pluck(:recipient_id)
    filename = GroupExportService.export(group.all_groups, group.name)
    delivery_archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }
    assert delivery_archive.any? { |item| item["table"] == "notification_deliveries" && item.dig("record", "notification_id") == notification.id }

    GroupExportService.import(filename, reset_keys: true)

    imported_poll = Poll.where(title: poll.title).where.not(id: poll.id).order(:id).last!
    imported_ballot = imported_poll.anonymous_ballots.sole
    refute_equal ballot.id, imported_ballot.id
    refute_equal archived_ballot.fetch("id"), imported_ballot.id
    assert_equal [["Agree", 1]], imported_ballot.anonymous_ballot_choices.includes(:poll_option).map { |choice| [choice.poll_option.name, choice.score] }
    assert_equal "A plain text legacy reason", imported_ballot.legacy_anonymous_vote_reason.body
    assert_equal(
      {admin.email => false, voter.email => true},
      imported_poll.anonymous_poll_voters.includes(:voter).to_h { |record| [record.voter.email, record.ballot_submitted?] }
    )
    assert_empty imported_poll.stances

    imported_notification = Notification.about(imported_poll).find_by!(kind: "poll_announced")
    imported_recipient_ids = imported_notification.notification_deliveries
                                                    .where(channel: "email", recipient_type: "User")
                                                    .pluck(:recipient_id)
    assert_equal [ User.find_by!(email: subscriber.email).id ], imported_recipient_ids
  end

  test "group export excludes active detached anonymous polls and their records" do
    group, admin, voter = create_detached_export_group
    poll, ballot = create_detached_export_poll(
      group: group,
      admin: admin,
      voter: voter,
      title: "Active detached anonymous export",
      close: false
    )

    filename = GroupExportService.export(group.all_groups, group.name)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }

    refute_includes archive.select { |item| item["table"] == "polls" }.map { |item| item.dig("record", "id") }, poll.id
    refute_includes File.read(filename), ballot.id
    assert_empty archive.select { |item| %w[anonymous_ballots anonymous_ballot_choices anonymous_poll_voters legacy_anonymous_vote_reasons].include?(item["table"]) }
  end

  test "import rebuilds counts when an open anonymous poll is omitted from its thread" do
    group, admin, voter = create_detached_export_group
    discussion = DiscussionService.create(params: {title: 'Imported thread', group_id: group.id}, actor: admin)
    create_detached_export_poll(
      group: group, admin: admin, voter: voter, topic_id: discussion.topic_id,
      title: 'Omitted open anonymous poll', close: false
    )
    assert_equal 1, group.reload.polls_count
    assert_equal 1, discussion.topic.reload.active_polls_count

    filename = GroupExportService.export(group.all_groups, group.name)
    GroupExportService.import(filename, reset_keys: true)
    imported_group = Group.where(name: group.name).where.not(id: group.id).sole
    assert_equal 0, imported_group.polls_count
    assert_equal 2, imported_group.memberships_count
    assert_equal 1, imported_group.admin_memberships_count
    assert_equal 0, imported_group.pending_memberships_count
    assert_equal 2, imported_group.org_members_count
    imported_group.topics.each do |topic|
      assert_equal 0, topic.active_polls_count
      assert_equal topic.topic_readers.where.not(last_read_at: nil).count, topic.seen_by_count
    end
  end

  test "direct-topic export and import preserve detached anonymous records" do
    group, admin, voter = create_detached_export_group
    discussion = DiscussionService.create(
      params: {title: "Direct export discussion", group_id: group.id},
      actor: admin
    )
    discussion.topic.update!(group_id: nil)
    TopicReader.for(user: admin, topic: discussion.topic).update!(admin: true, guest: true)
    poll, ballot = create_detached_export_poll(
      group: group,
      admin: admin,
      voter: voter,
      topic_id: discussion.topic_id,
      title: "Detached anonymous direct export"
    )

    filename = GroupExportService.export_direct_topics(group.id)
    archive = File.readlines(filename, chomp: true).map { |line| JSON.parse(line) }
    tables = archive.pluck("table")
    assert_includes tables, "anonymous_ballots"
    assert_includes tables, "anonymous_ballot_choices"
    assert_includes tables, "anonymous_poll_voters"
    assert_includes tables, "legacy_anonymous_vote_reasons"

    GroupExportService.import(filename, reset_keys: true)

    imported_poll = Poll.where(title: poll.title).where.not(id: poll.id).order(:id).last!
    imported_ballot = imported_poll.anonymous_ballots.sole
    refute_equal ballot.id, imported_ballot.id
    assert_equal ["Agree"], imported_ballot.poll_options.pluck(:name)
    assert_equal "A plain text legacy reason", imported_ballot.legacy_anonymous_vote_reason.body
    assert imported_poll.anonymous_poll_voters.find_by!(voter: voter).ballot_submitted?
  end

  test "import reuses an existing redacted user with the same key" do
    user = User.create!(
      email: "redacted-export-#{SecureRandom.hex(4)}@example.com",
      name: 'Redacted export user'
    )
    group = Group.create!(name: "Redacted user import group #{SecureRandom.hex(4)}")
    user.update_columns(
      email: nil,
      name: nil,
      username: nil,
      deactivated_at: Time.current
    )
    membership = Membership.new(
      id: Membership.maximum(:id).to_i + 10_000,
      user: user,
      group: group,
      accepted_at: Time.current
    )

    Tempfile.create(['redacted-user-export', '.json']) do |file|
      file.puts({ table: 'users', record: GroupExportService.export_record(user, 'users') }.to_json)
      file.puts({ table: 'memberships', record: membership.attributes }.to_json)
      file.flush

      assert_no_difference('User.count') do
        assert_difference('Membership.count', 1) do
          GroupExportService.import(file.path)
        end
      end
    end

    assert_equal user.id, User.find_by!(key: user.key).id
    assert Membership.find_by!(user: user, group: group)
    assert_equal 1, group.reload.memberships_count
    assert_equal 0, group.pending_memberships_count
    assert_equal 1, group.org_members_count
    assert_equal 1, user.reload.memberships_count
  end

  test "export, truncate specific records, and import recreates the scenario" do
    data = create_scenario
    group = data[:group]
    admin = data[:admin]
    member = data[:member]

    filename = GroupExportService.export(group.all_groups, group.name)
    # Exercise archives that list dependent records before their parents.
    archive = File.readlines(filename).map { |line| JSON.parse(line) }
    # Exports from before counter retirement must still import. These stale
    # derived values must not override the actual imported records.
    archive.each do |data|
      columns = {
        'groups' => %w[closed_polls_count delegates_count discussion_templates_count subgroups_count],
        'topics' => %w[anonymous_polls_count closed_polls_count members_count],
        'tags' => %w[taggings_count]
      }.fetch(data['table'], [])
      columns.each { |column| data['record'][column] = 999 }
    end
    archive.sort_by! do |record|
      if record['table'] == 'stance_choices'
        0
      elsif record['table'] == 'groups' && record.dig('record', 'parent_id')
        1
      else
        2
      end
    end
    topic_item_indexes = archive.each_index.select { |index| archive[index]['table'] == 'topic_items' }
    topic_items = topic_item_indexes.map { |index| archive[index] }
                                    .sort_by { |data| data.dig('record', 'parent_id') ? 0 : 1 }
    topic_item_indexes.zip(topic_items).each do |index, data|
      archive[index] = data
    end
    File.write(filename, archive.map(&:to_json).join("\n") + "\n")

    # Delete just the records we created (not all tables, to preserve fixtures)
    group_ids = group.all_groups.pluck(:id)
    admin_id = admin.id
    member_id = member.id
    alien_id = data[:alien].id

    # Clean up in reverse dependency order
    # Polls and discussions are now found via topics.group_id
    group_poll_ids = Poll.joins(:topic).where(topics: { group_id: group_ids }).pluck(:id)
    group_discussion_ids = Discussion.joins(:topic).where(topics: { group_id: group_ids }).pluck(:id)

    group_topic_ids = Topic.where(group_id: group_ids).pluck(:id)
    comment_ids = TopicItem.where(topic_id: group_topic_ids, itemable_type: 'Comment').pluck(:itemable_id)

    Reaction.where(user_id: [admin_id, member_id]).delete_all
    NotificationDelivery.where(
      recipient_type: "User",
      recipient_id: [ admin_id, member_id ]
    ).delete_all
    TopicItem.where(topic_id: group_topic_ids).delete_all
    TopicReader.where(topic_id: group_topic_ids).delete_all
    StanceChoice.where(stance: Stance.where(poll_id: group_poll_ids)).delete_all
    Stance.where(poll_id: group_poll_ids).delete_all
    PollOption.where(poll_id: group_poll_ids).delete_all
    Outcome.where(poll_id: group_poll_ids).delete_all
    Poll.where(id: group_poll_ids).delete_all
    Comment.where(id: comment_ids).delete_all
    Topic.where(id: group_topic_ids).delete_all
    Discussion.where(id: group_discussion_ids).delete_all
    DiscussionTemplate.where(group_id: group_ids).delete_all
    PollTemplate.where(group_id: group_ids).delete_all
    Tag.where(group_id: group_ids).delete_all
    Membership.where(group_id: group_ids).delete_all
    Membership.where(group_id: data[:another_group].id).delete_all
    Group.where(id: data[:another_group].id).delete_all
    Group.where(id: group_ids).delete_all
    Identity.where(user_id: [admin_id, member_id, alien_id]).delete_all
    Session.where(user_id: [admin_id, member_id, alien_id]).delete_all
    User.where(id: [admin_id, member_id, alien_id]).delete_all

    GroupExportService.import(filename)

    # Verify import recreated the data
    imported_admin = User.find_by!(email: admin.email)
    imported_member = User.find_by!(email: member.email)
    assert_nil User.find_by(email: data[:alien].email), "alien should not be imported"

    imported_group = Group.find_by!(name: group.name)
    imported_subgroup = Group.find_by!(name: data[:subgroup].name)
    assert_nil Group.find_by(name: data[:another_group].name), "another_group should not be imported"

    # Memberships
    assert Membership.find_by(user: imported_admin, group: imported_group, admin: true)
    assert Membership.find_by(user: imported_admin, group: imported_subgroup, admin: true)
    assert Membership.find_by(user: imported_member, group: imported_group, admin: false)
    assert Membership.find_by(user: imported_member, group: imported_subgroup, admin: false)

    # Discussions (group_id is on topics, not discussions)
    imported_discussion = imported_group.discussions.find_by!(title: data[:discussion].title, author: imported_admin)
    imported_sub_discussion = imported_subgroup.discussions.find_by!(title: data[:sub_discussion].title, author: imported_admin)

    # Topics — 1 discussion + 1 standalone poll per group
    assert_equal 2, Topic.where(group_id: imported_group.id).count
    assert_equal 2, Topic.where(group_id: imported_subgroup.id).count

    assert imported_discussion.topic.persisted?
    assert_equal imported_group.id, imported_discussion.topic.group_id
    assert_equal 'Discussion', imported_discussion.topic.topicable_type
    assert_equal imported_discussion.id, imported_discussion.topic.topicable_id

    assert imported_sub_discussion.topic.persisted?
    assert_equal imported_subgroup.id, imported_sub_discussion.topic.group_id
    assert_equal 'Discussion', imported_sub_discussion.topic.topicable_type
    assert_equal imported_sub_discussion.id, imported_sub_discussion.topic.topicable_id

    assert_equal 1, imported_discussion.topic.tags.count
    assert_equal data[:tag].name, imported_discussion.topic.tags.first

    Tag.find_by!(name: data[:tag].name, group: imported_group, color: '#abcdef')

    # Comments
    imported_comment = imported_discussion.comments.find_by!(user: imported_admin, body: 'export_comment')

    # Polls and stances (group_id is on topics, not polls)
    imported_poll = imported_group.polls.find_by!(title: data[:poll].title, author: imported_admin)
    imported_sub_poll = imported_subgroup.polls.find_by!(title: data[:sub_poll].title, author: imported_admin)
    imported_topic_poll = imported_group.polls.find_by!(title: data[:topic_poll].title, author: imported_admin)

    imported_topic_stance_comment = imported_group.comments.find_by!(body: "topic stance comment")
    assert_equal imported_topic_stance_comment.parent.poll.id, imported_topic_poll.id

    # Poll topics
    assert imported_poll.topic.persisted?
    assert_equal imported_group.id, imported_poll.topic.group_id
    assert_equal 'Poll', imported_poll.topic.topicable_type
    assert_equal imported_poll.id, imported_poll.topic.topicable_id

    assert imported_sub_poll.topic.persisted?
    assert_equal imported_subgroup.id, imported_sub_poll.topic.group_id

    imported_poll.update_counts!
    imported_sub_poll.update_counts!

    assert_equal [1, 1], imported_poll.scores_by_option
    assert_equal [0, 0], imported_sub_poll.scores_by_option

    # Templates
    DiscussionTemplate.find_by!(title: 'discussion_template', group: imported_group, author: imported_admin)
    PollTemplate.find_by!(title: 'poll_template', group: imported_group, author: imported_admin)

    assert_equal 2, imported_group.memberships_count
    assert_equal 2, imported_group.org_members_count
    assert_equal 1, imported_group.admin_memberships_count
    assert_equal 0, imported_group.pending_memberships_count
    assert_equal 2, imported_group.polls_count
    assert_equal 1, imported_group.discussions_count
    assert_equal 1, imported_group.poll_templates_count
    assert_equal 1, GroupSerializer.new(imported_group).subgroups_count
    assert_equal 2, imported_admin.memberships_count
    assert_equal 2, imported_member.memberships_count
    assert_equal 0, imported_discussion.versions_count
    assert_equal 0, imported_comment.versions_count
    imported_group.all_topic_items.each do |item|
      assert_equal item.children.count, item.child_count
    end

    # Reactions
    Reaction.find_by!(reactable: imported_discussion, user: imported_member)
    Reaction.find_by!(reactable: imported_poll, user: imported_member)
  end
end
