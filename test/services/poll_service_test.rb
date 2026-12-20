require 'test_helper'

class PollServiceTest < ActiveSupport::TestCase
  inline_jobs "expires a lapsed poll",
              "scheduled polls open at the selected minute",
              "open_scheduled_polls opens scheduled polls and sends poll_announced when notify_on_open is true",
              "open_scheduled_polls opens scheduled polls without poll_announced when notify_on_open is false",
              "open_scheduled_polls delivers no emails to voters when notify_on_open is false",
              "open_scheduled_polls delivers emails to voters when notify_on_open is true",
              "poll opening notification owns loud recipient email over topic publication"
  setup do
    @user = users(:user)
    @admin = users(:admin)
    @group = groups(:group)
  end

  # -- discard --

  test "discarding a standalone poll discards its topic" do
    poll = create_poll

    PollService.discard(poll: poll, actor: @user)

    assert poll.reload.discarded?
    assert poll.topic.reload.discarded_at.present?
  end

  test "discarding a poll in a thread leaves the thread's topic" do
    topic = discussions(:discussion).topic
    poll = create_poll(topic_id: topic.id)

    PollService.discard(poll: poll, actor: @user)

    assert poll.reload.discarded?
    assert_nil topic.reload.discarded_at
  end

  # -- create_stances --
  # Note: Use specified_voters_only polls so auto-creation doesn't preempt create_stances

  test "creates stance by user id" do
    poll = create_poll(specified_voters_only: true)
    member = create_unique_user("stancemember")
    @group.add_member!(member)

    assert_equal 0, Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
    PollService.create_stances(poll: poll, actor: @user, user_ids: [member.id])
    assert_equal 1, Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
  end

  test "creates stance by email" do
    poll = create_poll(specified_voters_only: true)
    member = create_unique_user("stanceemail")
    @group.add_member!(member)

    PollService.create_stances(poll: poll, actor: @user, emails: [member.email])
    assert_equal 1, Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
  end

  test "creates stance by audience" do
    poll = create_poll(specified_voters_only: true)
    member = create_unique_user("stanceaudience")
    @group.add_member!(member)

    PollService.create_stances(poll: poll, actor: @user, audience: 'group')
    assert_equal 1, Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
  end

  test "only creates stances once per user" do
    poll = create_poll(specified_voters_only: true)
    member = create_unique_user("stanceonce")
    @group.add_member!(member)

    PollService.create_stances(poll: poll, actor: @user, user_ids: [member.id])
    count = Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
    assert_equal 1, count
    PollService.create_stances(poll: poll, actor: @user, user_ids: [member.id])
    assert_equal count, Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
    PollService.create_stances(poll: poll, actor: @user, emails: [member.email])
    assert_equal count, Stance.where(participant_id: member.id, poll: poll).where(revoked_at: nil).count
  end

  test "creates stances for specified voters" do
    poll = create_poll(specified_voters_only: true)
    member = create_unique_user("voldefault")
    @group.add_member!(member)

    PollService.create_stances(poll: poll, actor: @user, user_ids: [member.id])
    assert Stance.where(participant_id: member.id, poll: poll).exists?
  end

  test "reinviting a voter preserves their latest vote and historical revisions" do
    poll = create_poll
    stance = poll.stances.latest.find_by!(participant_id: @user.id)
    stance.choice = poll.poll_options.first.name
    stance.reason = 'Original vote'
    StanceService.create(stance: stance, actor: @user)
    assert stance.reload.cast_at
    stance.update_column(:updated_at, 20.minutes.ago)
    current_stance = StanceService.update(stance: stance, actor: @user,
      params: { stance_choices_attributes: [{ poll_option_id: poll.poll_options.last.id }], reason: 'Changed vote' })
    revisions = poll.stances.where(participant_id: @user.id).order(:id)
    original = revisions.pluck(:id, :latest, :option_scores, :cast_at)
    revisions.update_all(revoked_at: Time.current, revoker_id: @admin.id)
    poll.update_counts!
    assert_not @user.can?(:vote_in, poll)

    invited = PollService.create_stances(poll: poll, actor: @admin, user_ids: [@user.id])

    assert_equal [current_stance.id], invited.pluck(:id)
    assert_equal original, revisions.pluck(:id, :latest, :option_scores, :cast_at)
    assert revisions.all? { |revision| revision.revoked_at.nil? }
    assert @user.can?(:vote_in, poll.reload)
    assert_equal poll.voters.count, poll.vote_count_eligible
    assert_equal 1, poll.poll_options.last.reload.total_score.to_i
  end

  test "notified invitation rolls back its stance when notification creation fails" do
    poll = create_poll(specified_voters_only: true)
    member = create_unique_user("atomicpollinvite")
    @group.add_member!(member)

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        PollService.invite(
          poll: poll,
          actor: @user,
          params: { recipient_user_ids: [ member.id ], notify_recipients: true }
        )
      end
    end

    assert_not Stance.exists?(poll: poll, participant: member)
  end

  test "private anonymous poll invitation gives a former group member guest access" do
    former_member = create_unique_user("formeranonymousvoter")
    membership = @group.add_member!(former_member)
    unrelated_discussion = DiscussionService.create(
      params: { title: "Unrelated private discussion", group_id: @group.id, private: true },
      actor: @admin
    )
    MembershipService.revoke(membership: membership, actor: @admin)
    poll = PollService.create(
      params: poll_params(
        anonymous: true,
        specified_voters_only: true,
        private: true,
        notify_on_open: false
      ),
      actor: @admin
    )

    PollService.invite(
      poll: poll,
      actor: @admin,
      params: { recipient_emails: [ former_member.email ] }
    )

    reader = TopicReader.active.find_by!(topic: poll.topic, user: former_member)
    assert membership.reload.revoked_at
    assert poll.voters_unmasked.exists?(former_member.id)
    assert reader.guest
    assert former_member.can?(:show, poll)
    assert former_member.can?(:vote_in, poll)
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(
        anonymous_ballot_choices_attributes: [ { poll_option_id: poll.poll_options.first.id, score: 1 } ]
      ),
      actor: former_member
    )
    assert poll.voters_cast_unmasked.exists?(former_member.id)
    assert_not former_member.can?(:show, unrelated_discussion)
    assert_not users(:alien).can?(:show, poll)
    assert_not users(:alien).can?(:vote_in, poll)
    assert_not LoggedOutUser.new.can?(:show, poll)
    assert_not LoggedOutUser.new.can?(:vote_in, poll)
  end

  test "private identified poll invitation gives a former group member guest access" do
    former_member = create_unique_user("formeridentifiedvoter")
    membership = @group.add_member!(former_member)
    MembershipService.revoke(membership: membership, actor: @admin)
    poll = PollService.create(
      params: poll_params(
        anonymous: false,
        specified_voters_only: true,
        private: true,
        notify_on_open: false
      ),
      actor: @admin
    )

    PollService.invite(
      poll: poll,
      actor: @admin,
      params: { recipient_emails: [ former_member.email ] }
    )

    reader = TopicReader.active.find_by!(topic: poll.topic, user: former_member)
    assert membership.reload.revoked_at
    assert poll.voters.exists?(former_member.id)
    assert reader.guest
    assert former_member.can?(:show, poll)
    assert former_member.can?(:vote_in, poll)
  end

  # -- create --

  test "creating a poll preserves an end-of-day deadline in different time zones" do
    [ '+00:00', '+05:45', '-03:30' ].each do |offset|
      deadline = Time.iso8601("#{3.days.from_now.to_date}T23:59:00#{offset}")
      poll = create_poll(closing_at: deadline.iso8601)

      assert_equal deadline, poll.reload.closing_at
      travel_to(deadline - 1.second) { assert @user.can?(:vote_in, poll) }
      travel_to(deadline) { assert_not @user.can?(:vote_in, poll) }
    end
  end

  test "scheduled polls open at the selected minute" do
    opening = 3.days.from_now.change(hour: 23, min: 59, sec: 0)
    deadline = opening + 1.day
    poll = create_poll(opening_at: opening.iso8601, closing_at: deadline.iso8601)

    assert_equal opening, poll.reload.opening_at
    assert_equal deadline, poll.closing_at
    travel_to(opening - 1.second) do
      PollService.open_scheduled_polls
      assert_not poll.reload.opened?
      assert_not @user.can?(:vote_in, poll)
    end
    travel_to(opening) do
      PollService.open_scheduled_polls
      assert poll.reload.opened?
      assert @user.can?(:vote_in, poll)
    end
  end

  test "creates a new poll" do
    poll = nil
    assert_difference 'Poll.count', 1 do
      poll = PollService.create(params: poll_params, actor: @user)
    end

    reader = TopicReader.for(user: @user, topic: poll.topic)
    assert reader.reload.has_read?(poll.created_topic_item.sequence_id)
    assert_equal 0, reader.unread_items_count
    assert_not Notification.about(poll).exists?(kind: "poll_created")
  end

  test "poll opening notification owns loud recipient email over topic publication" do
    subscriber = users(:member)
    subscriber.memberships.find_by!(group: @group).update!(volume_email: :loud, volume_push: :quiet)
    ActionMailer::Base.deliveries.clear

    poll = PollService.create(params: poll_params, actor: @user)

    assert_includes ActionMailer::Base.deliveries.flat_map(&:to), subscriber.email
    delivery_count = ActionMailer::Base.deliveries.count
    PublishSubscriberEmailsTopicItemWorker.perform_now(poll.created_topic_item.id)
    assert_equal delivery_count, ActionMailer::Base.deliveries.count
    assert_not Notification.about(poll).exists?(kind: "poll_created")
  end

  test "anonymous poll creation does not use voter records as poll-created recipients" do
    voter = users(:member)
    poll = PollService.create(
      params: poll_params(
        anonymous: true,
        specified_voters_only: true,
        recipient_user_ids: [ voter.id ],
        notify_on_open: false
      ),
      actor: @user
    )
    assert poll.anonymous?
    assert poll.anonymous_poll_voters.exists?(voter: voter)
    assert_not Stance.exists?(poll: poll, participant: voter)
    assert_not Notification.about(poll).exists?(kind: "poll_created")
  end

  test "anonymous poll creation does not depend on notification creation" do
    voter = users(:member)

    poll = nil
    NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
      poll = PollService.create(
        params: poll_params(
          anonymous: true,
          specified_voters_only: true,
          recipient_user_ids: [ voter.id ],
          notify_on_open: false
        ),
        actor: @user
      )
    end

    assert_predicate poll, :persisted?
    assert poll.anonymous_poll_voters.exists?(voter: voter)
    assert poll.created_topic_item
  end

  test "populates custom poll options" do
    poll = PollService.create(params: poll_params(
      poll_type: "poll",
      poll_option_names: ["green"]
    ), actor: @user)
    assert_equal 1, poll.reload.poll_options.count
    assert_equal "green", poll.poll_options.first.name
  end

  test "does not create an invalid poll" do
    topic_item_was_yielded = false

    assert_no_difference 'Poll.count' do
      poll = PollService.create(params: poll_params(title: ""), actor: @user) { topic_item_was_yielded = true }

      assert_predicate poll, :invalid?
      assert_not poll.persisted?
    end
    assert_not topic_item_was_yielded
  end

  test "does not allow unauthorized users to create polls" do
    outsider = create_unique_user("pollunauthorized")
    assert_raises CanCan::AccessDenied do
      PollService.create(params: poll_params, actor: outsider)
    end
  end

  test "poll_created creates poll_announced notification when notify_on_open is true" do
    poll = PollService.create(params: poll_params(notify_on_open: true), actor: @user)
    assert poll.opened?
    assert Notification.about(poll).exists?(kind: "poll_announced")
  end

  test "poll_created does not publish poll_announced when notify_on_open is false" do
    poll = PollService.create(params: poll_params(notify_on_open: false), actor: @user)
    assert poll.opened?
    refute Notification.about(poll).exists?(kind: "poll_announced")
  end

  test "publish_topic_if_active queues topic broadcast excluding group records" do
    poll = create_poll
    publications = []

    MessageChannelService.stub(:publish_serialized_records, ->(*, **) { flunk "published synchronously in request" }) do
      assert_enqueued_with(job: PublishTopicModelWorker, args: ["Topic", poll.topic_id, { exclude_types: ["group"] }]) do
        PollService.publish_topic_if_active(poll)
      end
    end

    publish = ->(data, group_id: nil, user_id: nil, topic_id: nil) { publications << { data: data, group_id: group_id, user_id: user_id } }
    MessageChannelService.stub(:publish_serialized_records, publish) do
      PublishTopicModelWorker.perform_now("Topic", poll.topic_id, exclude_types: ["group"])
    end

    cache = RecordCache.for_collection([poll.topic], nil, ['group'])

    assert_not_empty publications
    assert publications.any? { |pub| pub[:group_id] == poll.group_id }
    assert publications.all? { |pub| pub[:data].deep_stringify_keys.key?("topics") }
    assert publications.none? { |pub| pub[:data].deep_stringify_keys.key?("groups") }
    assert_nil cache.scope[:groups_by_id]
    assert_nil cache.scope[:subscriptions_by_group_id]
  end

  # Note: poll mention notification test omitted due to asset pipeline dependency
  # (poll_mailer/vote-button-.png). Mention notifications are covered in discussion_service_test.

  # -- update --

  test "editing a poll preserves an end-of-day deadline" do
    poll = create_poll
    deadline = 5.days.from_now.change(hour: 23, min: 59, sec: 0)

    PollService.update(poll: poll, params: { closing_at: deadline.iso8601 }, actor: @user)

    assert_equal deadline, poll.reload.closing_at
    travel_to(deadline - 1.second) { assert @user.can?(:vote_in, poll) }
    travel_to(deadline) { assert_not @user.can?(:vote_in, poll) }
  end

  test "updates an existing poll" do
    poll = create_poll
    PollService.update(poll: poll, params: { details: "A new description" }, actor: @user)
    assert_equal "A new description", poll.reload.details
  end

  test "updating a poll preserves its discussion topic tags" do
    discussion = discussions(:discussion)
    discussion.topic.update!(tags: [ 'literature' ])
    poll = PollService.build(params: poll_params(topic_id: discussion.topic_id), actor: @user)
    poll.save!

    TopicItems::PollEdited.stub(:create!, nil) do
      PollService.update(
        poll: poll,
        params: { details: 'Updated poll details', tags: [] },
        actor: @admin
      )
    end

    assert_equal [ 'literature' ], discussion.topic.reload.tags
  end

  test "does not transfer poll topic group on update" do
    poll = create_poll
    original_group_id = poll.topic.group_id
    other_group = Group.create!(
      name: "Other Poll Group",
      handle: "otherpollgroup-#{SecureRandom.hex(4)}"
    )
    other_group.add_admin!(@user)

    PollService.update(poll: poll, params: { group_id: other_group.id }, actor: @user)

    assert_equal original_group_id, poll.reload.topic.group_id
  end

  test "does not allow unauthorized users to update polls" do
    poll = create_poll
    outsider = create_unique_user("pollupdate")
    assert_raises CanCan::AccessDenied do
      PollService.update(poll: poll, params: { details: "Hacked" }, actor: outsider)
    end
    assert_not_equal "Hacked", poll.reload.details
  end

  test "does not save an invalid poll on update" do
    poll = create_poll
    old_title = poll.title
    topic_item_was_yielded = false
    updated_poll = PollService.update(poll: poll, params: { title: "" }, actor: @user) { topic_item_was_yielded = true }

    assert_same poll, updated_poll
    assert_predicate updated_poll, :invalid?
    assert_not topic_item_was_yielded
    assert_equal old_title, poll.reload.title
  end

  test "does not create a poll edited topic_item for a title change without a message" do
    poll = create_poll
    assert_no_difference "TopicItems::PollEdited.where(kind: :poll_edited).count" do
      PollService.update(poll: poll, params: { title: "BIG CHANGES!" }, actor: @user)
    end
  end

  test "does not create a poll edited topic_item for option changes without a message" do
    poll = create_poll
    assert_no_difference "TopicItems::PollEdited.where(kind: :poll_edited).count" do
      PollService.update(poll: poll, params: { poll_option_names: ["new_option"] }, actor: @user)
    end
  end

  test "poll edit keeps its history topic_item and creates one logical notification" do
    poll = create_poll
    recipient = users(:member)
    TopicReader.for(user: recipient, topic: poll.topic).set_volume!(email: :normal, push: :quiet)

    topic_item = nil
    updated_poll = PollService.update(
      poll: poll,
      params: {
        title: "Notification-backed poll edit",
        recipient_user_ids: [ recipient.id ],
        recipient_message: "Please review the poll changes"
      },
      actor: @user
    ) { |created_topic_item| topic_item = created_topic_item }
    assert_equal poll, updated_poll
    notification = Notification.find_by!(kind: "poll_edited", subject: topic_item)

    assert_equal "poll_edited", topic_item.kind
    assert_equal poll.topic_id, topic_item.topic_id
    assert_not_respond_to topic_item, :recipient_message
    assert_equal "TopicItem", notification.subject_type
    assert_equal topic_item.id, notification.subject_id
    assert_equal [ recipient.id ], notification.recipient_user_ids
    assert_equal "Please review the poll changes", notification.recipient_message
    assert_equal 1, Notification.where(kind: "poll_edited", subject: topic_item).count

    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
  end

  test "poll edit leaves a newly mentioned explicit recipient to the mention notification" do
    poll = create_poll
    recipient = users(:member)
    recipient.update!(username: "pollmention#{SecureRandom.hex(4)}")
    TopicReader.for(user: recipient, topic: poll.topic).set_volume!(email: :normal, push: :quiet)

    PollService.update(
      poll: poll,
      params: {
        details: "Please review this, @#{recipient.username}",
        details_format: "md",
        recipient_user_ids: [ recipient.id ]
      },
      actor: @user
    )
    notification = Notification.about(poll).find_by!(kind: "poll_edited")

    assert_equal [ recipient.id ], notification.recipient_context["newly_mentioned_user_ids"]
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_empty notification.notification_deliveries
    assert Notification.about(poll).exists?(kind: "user_mentioned")
  end

  test "eventless poll edit without a direct recipients does not create a notification" do
    poll = create_poll

    assert_no_difference "TopicItem.where(kind: 'poll_edited').count" do
      NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
        PollService.update(
          poll: poll,
          params: { title: "Saved without a notification" },
          actor: @user
        )
      end
    end

    assert_equal "Saved without a notification", poll.reload.title
  end

  # -- close --

  test "closes a poll" do
    poll = create_poll
    topic_item = nil
    PollService.close(poll: poll, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    assert_not_nil poll.reload.closed_at
    assert_equal poll.topic_id, topic_item.topic_id
    assert_not Notification.about(poll).exists?(kind: "poll_closed_by_user")
  end

  test "poll close resolves subscribed chatbot delivery without a per-user notification" do
    poll = create_poll
    chatbot = nil
    SafeHttpService.stub(:safe_to_fetch?, true) do
      chatbot = Chatbot.create!(
        group: @group,
        author: @user,
        name: "Poll close chatbot",
        server: "https://poll-close.example.test/hook",
        webhook_kind: "markdown",
        kind: "webhook",
        event_kinds: [ "poll_closed_by_user" ]
      )
    end

    stub_request(:post, chatbot.server).to_return(status: 200)
    topic_item = nil
    PollService.close(poll: poll, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    Resolv.stub(:getaddresses, [ "93.184.216.34" ]) do
      PublishChatbotTopicItemWorker.perform_now(topic_item.id)
    end

    assert_requested :post, chatbot.server, times: 1
    assert_not Notification.about(poll).exists?(kind: "poll_closed_by_user")
  end

  test "poll close does not depend on notification creation" do
    poll = create_poll

    topic_item = nil
    NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
      PollService.close(poll: poll, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    end

    assert_not_nil poll.reload.closed_at
    assert_equal topic_item.id, TopicItem.find_by!(kind: "poll_closed_by_user", itemable: poll).id
  end

  test "closing reveals hidden reasons with one parent count update per batch" do
    poll = create_poll(hide_results: :until_closed)
    voters = users(:user, :admin, :member)
    voters.each do |voter|
      stance = poll.stances.latest.find_by!(participant_id: voter.id)
      stance.choice = poll.poll_option_names.first
      stance.reason = "Hidden response from #{voter.id}"
      StanceService.create(stance: stance, actor: voter)
      assert_not TopicItem.exists?(itemable: stance, kind: 'stance_created')
    end
    updates = []
    subscriber = ActiveSupport::Notifications.subscribe('sql.active_record') do |*, payload|
      updates << payload[:sql] if payload[:sql].match?(/UPDATE "topic_items" SET "child_count" = COALESCE/)
    end

    PollService.close(poll: poll, actor: @user)

    # One combined increment for all reasons, then one for the closing item.
    assert_equal 2, updates.length
    parent = poll.created_topic_item.reload
    assert_equal 4, parent.child_count
    assert_equal 3, parent.children.where(kind: 'stance_created').count
    TopicService.verify_integrity!(poll.topic_id)
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  test "does not allow change from anonymous to normal after voting opens" do
    poll = create_poll(anonymous: true)
    poll.anonymous = false
    assert_not poll.save
  end

  test "does not allow revealing results after voting opens" do
    poll = create_poll
    poll.update!(hide_results: :until_closed)
    poll.hide_results = :off
    assert_not poll.save
  end

  test "allows changing details and result visibility before voting opens" do
    %w[off until_vote].each do |visibility|
      poll = create_poll(opening_at: 3.days.from_now, closing_at: 5.days.from_now, hide_results: 'until_closed')
      assert_not poll.opened?

      PollService.update(poll: poll, actor: @user, params: {
        title: 'Revised scheduled vote', details: '<p>Updated before opening</p>', hide_results: visibility
      })

      assert_empty poll.errors
      poll.reload
      assert_equal visibility, poll.hide_results
      assert_equal 'Revised scheduled vote', poll.title
      assert_equal '<p>Updated before opening</p>', poll.details
      assert_not poll.opened?
    end
  end

  test "result visibility can change in the same edit that opens a scheduled poll" do
    poll = create_poll(opening_at: 3.days.from_now, closing_at: 5.days.from_now, hide_results: 'until_closed')
    PollService.update(poll: poll, actor: @user, params: {hide_results: 'off', opening_at: Time.current})
    assert_empty poll.errors
    assert poll.reload.opened?
    assert_equal 'off', poll.hide_results
  end

  test "an edit loaded before opening cannot reveal results after voting opens" do
    poll = create_poll(opening_at: 3.days.from_now, closing_at: 5.days.from_now, hide_results: 'until_closed')
    stale = Poll.find(poll.id)
    PollService.update(poll: poll, actor: @user, params: {opening_at: Time.current})
    assert poll.reload.opened?

    PollService.update(poll: stale, actor: @user, params: {hide_results: 'off'})
    assert stale.errors.added?(:hide_results, :cannot_show_results_early)
    assert_equal 'until_closed', poll.reload.hide_results
  end

  test "a stale result setting cannot bypass the current privacy lock" do
    poll = create_poll(opening_at: 3.days.from_now, closing_at: 5.days.from_now, hide_results: 'off')
    stale = Poll.find(poll.id)
    PollService.update(poll: poll, actor: @user, params: {opening_at: Time.current, hide_results: 'until_closed'})
    assert poll.reload.opened?

    PollService.update(poll: stale, actor: @user, params: {hide_results: 'until_vote'})
    assert stale.errors.added?(:hide_results, :cannot_show_results_early)
    assert_equal 'until_closed', poll.reload.hide_results
  end

  test "disallows new stances after close" do
    poll = create_poll
    stance = Stance.new(poll: poll)
    assert @user.ability.can?(:create, stance)
    PollService.close(poll: poll, actor: @user)
    assert_not @user.ability.can?(:create, stance)
  end

  # -- expire_lapsed_polls --

  test "expires a lapsed poll" do
    poll = create_poll
    poll.update_attribute(:closing_at, 1.day.ago)
    PollService.expire_lapsed_polls
    assert_not_nil poll.reload.closed_at
  end

  test "does not expire active poll" do
    poll = create_poll
    PollService.expire_lapsed_polls
    assert_nil poll.reload.closed_at
  end

  test "does not touch already closed polls" do
    poll = create_poll
    poll.update!(closing_at: 1.day.ago, closed_at: 1.day.ago)
    original_closed_at = poll.reload.closed_at
    PollService.expire_lapsed_polls
    assert_equal original_closed_at, poll.reload.closed_at
  end

  # -- members who join after a poll starts --

  test "members who join before a scheduled poll opens get a stance and a live update" do
    poll = create_poll(closing_at: 7.days.from_now, opening_at: 3.days.from_now)
    member = create_unique_user("latejoiner")
    @group.add_member!(member)
    assert_not poll.stances.latest.exists?(participant_id: member.id)

    published_user_ids = []
    publish = ->(models, user_id: nil, **) { published_user_ids << user_id if models == [ poll ] }
    MessageChannelService.stub(:publish_models, publish) do
      PollService.group_members_added(@group.id)
    end

    assert poll.stances.latest.exists?(participant_id: member.id)
    assert_equal [ member.id ], published_user_ids
  end

  test "members who join a weighted poll's group vote with their membership weight" do
    poll = PollService.create(params: poll_params(weighted_voting: true), actor: @admin)
    member = create_unique_user("weightedjoiner")
    @group.add_member!(member).update!(weight: 2.5)

    PollService.group_members_added(@group.id)

    stance = poll.stances.latest.find_by!(participant_id: member.id)
    assert_equal 2.5, stance.weight
    assert member.can?(:vote_in, poll.reload)
  end

  test "members who join an anonymous poll's group get a voter record and a live update" do
    poll = create_poll(anonymous: true)
    member = create_unique_user("anonjoiner")
    @group.add_member!(member)
    assert_not member.can?(:vote_in, poll.reload)

    published_user_ids = []
    publish = ->(models, user_id: nil, **) { published_user_ids << user_id if models == [ poll ] }
    MessageChannelService.stub(:publish_models, publish) do
      PollService.group_members_added(@group.id)
    end

    assert poll.anonymous_poll_voters.exists?(voter_id: member.id)
    assert_equal [ member.id ], published_user_ids
    assert member.can?(:vote_in, poll.reload)
  end

  # -- scheduled opening (opening_at) --

  test "scheduled poll is not opened at create time" do
    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      notify_on_open: true
    ), actor: @user)
    refute poll.opened?, "poll should not be opened when opening_at is in the future"
    refute Notification.about(poll).exists?(kind: "poll_announced"),
      "no poll_announced notification should be created for scheduled poll at create time"
  end

  test "open_scheduled_polls opens scheduled polls and sends poll_announced when notify_on_open is true" do
    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      notify_on_open: true
    ), actor: @user)
    refute poll.opened?

    poll.update_column(:opening_at, 1.minute.ago)

    PollService.open_scheduled_polls
    poll.reload
    assert poll.opened?, "poll should be opened after open_scheduled_polls runs"
    assert Notification.about(poll).exists?(kind: "poll_announced"),
      "poll_announced notification should be created when notify_on_open is true"
  end

  test "open_scheduled_polls opens scheduled polls without poll_announced when notify_on_open is false" do
    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      notify_on_open: false
    ), actor: @user)
    poll.update_column(:opening_at, 1.minute.ago)

    PollService.open_scheduled_polls
    poll.reload
    assert poll.opened?, "poll should be opened after open_scheduled_polls runs"
    refute Notification.about(poll).exists?(kind: "poll_announced"),
      "no poll_announced topic_item when notify_on_open is false"
  end

  test "open_scheduled_polls does not open polls whose opening_at is still in the future" do
    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      notify_on_open: true
    ), actor: @user)
    PollService.open_scheduled_polls
    poll.reload
    refute poll.opened?, "poll should not be opened when opening_at is still in the future"
  end

  # -- reopen --

  test "reopen does not send notifications when notify_on_open is true" do
    poll = create_poll(notify_on_open: true)
    PollService.close(poll: poll, actor: @user)
    poll.reload
    notification_count_before = Notification.about(poll).count
    topic_item = nil

    NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
      PollService.reopen(poll: poll, params: { closing_at: 7.days.from_now }, actor: @user) do |created_topic_item|
        topic_item = created_topic_item
      end
    end
    poll.reload

    assert poll.opened?, "poll should be opened after reopen"
    assert_nil poll.opening_at, "opening_at should be nil after reopen"
    assert_equal "poll_reopened", topic_item.kind
    assert_equal notification_count_before, Notification.about(poll).count
  end

  test "reopen returns an invalid poll without yielding a topic item" do
    poll = create_poll
    PollService.close(poll: poll, actor: @user)
    poll.reload
    topic_item_was_yielded = false

    reopened_poll = PollService.reopen(
      poll: poll,
      params: { closing_at: 1.day.ago },
      actor: @user
    ) { topic_item_was_yielded = true }

    assert_same poll, reopened_poll
    assert_predicate reopened_poll, :invalid?
    assert_not topic_item_was_yielded
  end

  test "until-closed polls can be extended while active but cannot reopen after closing" do
    poll = create_poll(hide_results: 'until_closed')
    deadline = 7.days.from_now.beginning_of_hour
    PollService.update(poll: poll, params: {closing_at: deadline}, actor: @user)
    assert_equal deadline, poll.reload.closing_at
    assert_nil poll.closed_at
    PollService.close(poll: poll, actor: @user)
    closed_at = poll.reload.closed_at

    assert_no_difference ['TopicItem.count', 'Notification.count'] do
      assert_raises(CanCan::AccessDenied) do
        PollService.reopen(poll: poll, params: {closing_at: 10.days.from_now}, actor: @user)
      end
    end
    assert_equal closed_at, poll.reload.closed_at
    poll.closed_at = nil
    assert_not poll.valid?, 'model writes must also reject reopening'
    assert_includes poll.errors.attribute_names, :closed_at
  end

  test "reopening checks stored result settings instead of stale poll attributes" do
    poll = create_poll
    PollService.close(poll: poll, actor: @user)
    stale = Poll.find(poll.id)
    poll.update!(hide_results: 'until_closed')

    assert_raises(CanCan::AccessDenied) do
      PollService.reopen(poll: stale, params: {closing_at: 7.days.from_now}, actor: @user)
    end
    assert poll.reload.closed?
  end

  test "failed reopening rolls back the poll when timeline creation fails" do
    travel_to(Time.current.change(nsec: 123_456_789), with_usec: true) do
      poll = create_poll(hide_results: 'until_vote')
      PollService.close(poll: poll, actor: @user)
      closed_at = poll.reload.closed_at
      TopicItems::PollReopened.stub(:create!, ->(**) { raise 'Timeline failed' }) do
        assert_raises(RuntimeError) do
          PollService.reopen(poll: poll, params: {closing_at: 7.days.from_now}, actor: @user)
        end
      end
      assert_equal closed_at, poll.reload.closed_at
    end
  end

  # -- invite to scheduled poll --

  test "invite to scheduled poll creates stances but does not send poll_announced" do
    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      specified_voters_only: true,
      notify_on_open: true
    ), actor: @user)
    refute poll.opened?

    member = create_unique_user("scheduledinvite")
    Membership.create!(user: member, group: @group, accepted_at: Time.current)

    PollService.invite(poll: poll, actor: @user, params: {
      recipient_user_ids: [member.id],
      notify_recipients: false
    })

    assert Stance.where(participant_id: member.id, poll: poll).exists?,
      "stance should be created for invited user"
    refute Notification.about(poll).exists?(kind: "poll_announced"),
      "no poll_announced when inviting to scheduled poll without notify_recipients"
  end

  # -- email delivery --

  test "open_scheduled_polls delivers emails to voters when notify_on_open is true" do
    member = create_unique_user("emailvoter")
    Membership.create!(user: member, group: @group, accepted_at: Time.current)

    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      notify_on_open: true
    ), actor: @user)
    ActionMailer::Base.deliveries.clear

    poll.update_column(:opening_at, 1.minute.ago)
    PollService.open_scheduled_polls

    announced_emails = ActionMailer::Base.deliveries.select { |m| m.to.include?(member.email) }
    assert_operator announced_emails.size, :>=, 1,
      "voter should receive email when poll opens with notify_on_open=true"
  end

  test "open_scheduled_polls delivers no emails to voters when notify_on_open is false" do
    member = create_unique_user("noemailvoter")
    Membership.create!(user: member, group: @group, accepted_at: Time.current)

    poll = PollService.create(params: poll_params(
      closing_at: 7.days.from_now,
      opening_at: 3.days.from_now,
      notify_on_open: false
    ), actor: @user)
    ActionMailer::Base.deliveries.clear

    poll.update_column(:opening_at, 1.minute.ago)
    PollService.open_scheduled_polls

    announced_emails = ActionMailer::Base.deliveries.select { |m| m.to.include?(member.email) }
    assert_equal 0, announced_emails.size,
      "voter should not receive email when poll opens with notify_on_open=false"
  end

  # -- group_members_added --

  test "adds new group members to non-specified-voters-only polls" do
    poll = create_poll(specified_voters_only: false)
    PollService.group_members_added(@group.id)
    count = poll.voters.count

    new_member = create_unique_user("newgroupmember")
    Membership.create!(user: new_member, group: @group, accepted_at: Time.current)
    PollService.group_members_added(@group.id)
    assert_equal count + 1, poll.voters.count
  end

  test "adds new group members to active anonymous polls after voting starts" do
    poll = create_poll(specified_voters_only: false, anonymous: true)
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(
        anonymous_ballot_choices_attributes: [{ poll_option_id: poll.poll_options.first.id, score: 1 }]
      ),
      actor: @user
    )
    vote_count_eligible = poll.reload.vote_count_eligible
    vote_count_uncast = poll.vote_count_uncast

    new_member = create_unique_user("newanonymousmember")
    Membership.create!(user: new_member, group: @group, accepted_at: Time.current)
    PollService.group_members_added(@group.id)

    assert poll.anonymous_poll_voters.exists?(voter: new_member, ballot_submitted: false)
    assert_equal vote_count_eligible + 1, poll.reload.vote_count_eligible
    assert_equal vote_count_uncast + 1, poll.vote_count_uncast
  end

  test "does not add bot users to polls" do
    poll = create_poll(specified_voters_only: false)
    PollService.group_members_added(@group.id)
    count = poll.voters.count

    bot = User.create!(name: 'Bot', email: "bot#{SecureRandom.hex(4)}@example.com",
                       email_verified: true, username: "bot#{SecureRandom.hex(4)}", bot: true)
    Membership.create!(user: bot, group: @group, accepted_at: Time.current)
    PollService.group_members_added(@group.id)
    assert_equal count, poll.voters.count
  end

  test "group_members_added bypasses invitation limit for existing group members" do
    poll = create_poll(specified_voters_only: false)
    new_member = create_unique_user("overlimitmember")
    Membership.create!(user: new_member, group: @group, accepted_at: Time.current)

    original = UserInviter.method(:check_invitation_limit!)
    UserInviter.define_singleton_method(:check_invitation_limit!) { |**| raise ThrottleService::LimitReached }
    begin
      assert_nothing_raised do
        PollService.group_members_added(@group.id)
      end
      assert poll.voters.exists?(id: new_member.id)
    ensure
      UserInviter.define_singleton_method(:check_invitation_limit!, original)
    end
  end

  test "creates public topic when group requires public discussions" do
    open_group = Group.new(
      name: "Open Group #{SecureRandom.hex(4)}",
      group_privacy: 'open'
    )
    open_group.save!
    Membership.create!(user: @user, group: open_group, accepted_at: Time.current, admin: true)

    poll = PollService.create(
      params: poll_params(group_id: open_group.id),
      actor: @user
    )

    assert open_group.public_discussions_only?, "group should require public discussions"
    assert_equal false, poll.topic.private, "topic should be public for an open group"
  end

  test "regular group-thread guest cannot create a poll, while thread-admin guest keeps guest status" do
    topic = topics(:discussion_topic)
    guest = users(:guest_normal)
    guest_reader = TopicReader.find_by!(user: guest, topic: topic)
    assert guest_reader.guest
    assert_not guest_reader.admin

    assert_raises(CanCan::AccessDenied) do
      PollService.create(params: poll_params(topic_id: topic.id, group_id: nil), actor: guest)
    end

    guest_admin = users(:guest_admin_normal)
    admin_reader = TopicReader.find_by!(user: guest_admin, topic: topic)
    original_inviter_id = admin_reader.inviter_id
    assert admin_reader.guest
    assert admin_reader.admin

    poll = PollService.create(params: poll_params(topic_id: topic.id, group_id: nil), actor: guest_admin)

    admin_reader.reload
    assert admin_reader.guest, "creating a poll must not clear a guest's guest status on a group thread"
    assert_equal original_inviter_id, admin_reader.inviter_id, "creating a poll must preserve the guest's inviter"
    assert_equal topic.id, poll.reload.topic_id
  end

  test "group member or direct guest creating a poll in an existing thread does not become thread admin" do
    group_topic = topics(:discussion_topic)
    member = users(:member_normal)
    assert_not group_topic.admins_include?(member)

    member_poll = PollService.create(params: poll_params(topic_id: group_topic.id, group_id: nil), actor: member)
    assert_not group_topic.admins_include?(member), "a group member adding a poll must not become thread admin"
    assert member.can?(:update, member_poll)
    assert_not member.can?(:move, group_topic)
    assert_not member.can?(:discard, group_topic)

    direct_topic = topics(:direct_topic)
    direct_guest = users(:guest_normal)
    direct_reader = TopicReader.find_by!(user: direct_guest, topic: direct_topic)
    assert direct_reader.guest
    assert_not direct_reader.admin

    direct_poll = PollService.create(params: poll_params(topic_id: direct_topic.id, group_id: nil), actor: direct_guest)
    direct_reader.reload
    assert direct_reader.guest
    assert_not direct_reader.admin, "a non-admin direct guest adding a poll must not become thread admin"
    assert direct_guest.can?(:update, direct_poll)
    assert_not direct_guest.can?(:move, direct_topic)
    assert_not direct_guest.can?(:discard, direct_topic)
    assert_raises(CanCan::AccessDenied) do
      PollService.update(poll: direct_poll, params: { allow_comments: false }, actor: direct_guest)
    end
    assert_raises(CanCan::AccessDenied) do
      PollService.update(poll: direct_poll, params: { topic_id: group_topic.id }, actor: direct_guest)
    end
    assert_equal direct_topic.id, direct_poll.reload.topic_id
  end

  test "standalone poll author becomes thread admin with expected guest flag" do
    direct_poll = PollService.create(params: poll_params(group_id: nil, private: true), actor: @user)
    direct_reader = TopicReader.find_by!(user: @user, topic: direct_poll.topic)
    assert direct_reader.guest, "a standalone direct poll's author is a guest of the thread they created"
    assert direct_reader.admin, "a standalone direct poll's author administers the thread they created"
    assert_equal @user.id, direct_reader.inviter_id
    assert direct_poll.voters_unmasked.exists?(@user.id)

    group_poll = PollService.create(params: poll_params(group_id: @group.id), actor: @user)
    group_reader = TopicReader.find_by!(user: @user, topic: group_poll.topic)
    assert_not group_reader.guest, "a standalone group poll's member author is not a guest"
    assert group_reader.admin, "a standalone group poll's author administers the thread they created"
    assert_equal @user.id, group_reader.inviter_id
  end

  private

  def poll_params(overrides = {})
    {
      title: "Test Poll #{SecureRandom.hex(4)}",
      poll_type: "proposal",
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current,
      closing_at: 3.days.from_now,
      group_id: @group.id
    }.merge(overrides)
  end

  def create_poll(overrides = {})
    PollService.create(params: poll_params(overrides), actor: @user)
  end

  def create_unique_user(prefix)
    User.create!(
      name: prefix.titleize,
      email: "#{prefix}#{SecureRandom.hex(4)}@example.com",
      email_verified: true,
      username: "#{prefix}#{SecureRandom.hex(4)}"
    )
  end
end
