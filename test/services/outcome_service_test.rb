require 'test_helper'

class OutcomeServiceTest < ActiveSupport::TestCase
  inline_jobs "publishes a due review, and only once"
  setup do
    @user = users(:user)
    @group = groups(:group)

    @poll = PollService.create(params: {
      title: "Test Poll",
      poll_type: "proposal",
      poll_option_names: [ "Yes", "No" ],
      opening_at: Time.current, closing_at: 3.days.from_now,
      group_id: @group.id
    }, actor: @user)
    PollService.close(poll: @poll, actor: @user)

    @outcome = Outcome.create(
      poll: @poll,
      author: @user,
      statement: "Test outcome"
    )

    @new_outcome = Outcome.new(
      poll: @poll,
      author: @user,
      statement: "New outcome"
    )

    ActionMailer::Base.deliveries.clear
  end

  test "creates a new outcome" do
    reader = TopicReader.for(user: @user, topic: @poll.topic)
    reader.viewed!(@poll.topic.ranges)

    @new_outcome.author = users(:alien)
    topic_item = nil
    assert_difference 'Outcome.count', 1 do
      OutcomeService.create(outcome: @new_outcome, actor: @user) { |created_topic_item| topic_item = created_topic_item }
    end

    assert_equal @new_outcome.statement, @poll.reload.current_outcome.statement
    assert_equal @user, @poll.current_outcome.author
    assert reader.reload.has_read?(topic_item.sequence_id)
    assert_equal 0, reader.unread_items_count
  end

  test "unauthorized actors cannot create update or announce an outcome" do
    actor = users(:alien)
    original_statement = @outcome.statement
    assert_no_difference ['Outcome.count', 'Notification.count', 'TopicItem.count'] do
      assert_raises(CanCan::AccessDenied) { OutcomeService.create(outcome: @new_outcome, actor: actor) }
      assert_raises(CanCan::AccessDenied) do
        OutcomeService.update(outcome: @outcome, actor: actor, params: {statement: 'Forbidden'})
      end
      assert_raises(CanCan::AccessDenied) do
        OutcomeService.invite(outcome: @outcome, actor: actor, params: {recipient_user_ids: [@user.id]})
      end
    end
    assert_equal original_statement, @outcome.reload.statement
  end

  test "outcome operations enforce topic guest invitation permission before changing records" do
    @poll.group.update!(members_can_add_guests: false)
    params = {recipient_emails: ['new-outcome-guest@example.com']}
    assert @user.can?(:create, @new_outcome)
    assert @user.can?(:update, @outcome)
    assert @user.can?(:announce, @outcome)
    assert_not @user.can?(:add_guests, @poll.topic)
    original_statement = @outcome.statement

    assert_no_difference ['User.count', 'Outcome.count', 'Notification.count', 'TopicItem.count'] do
      assert_raises(CanCan::AccessDenied) { OutcomeService.create(outcome: @new_outcome, actor: @user, params: params) }
      assert_raises(CanCan::AccessDenied) do
        OutcomeService.update(outcome: @outcome, actor: @user, params: params.merge(statement: 'Forbidden'))
      end
      assert_raises(CanCan::AccessDenied) { OutcomeService.invite(outcome: @outcome, actor: @user, params: params) }
    end
    assert_equal original_statement, @outcome.reload.statement
  end

  test "announcing an outcome returns recipients and associates its notification with the creation item" do
    OutcomeService.create(outcome: @new_outcome, actor: @user)
    recipient = users(:member)

    recipients = OutcomeService.invite(outcome: @new_outcome, actor: @user,
      params: {recipient_user_ids: [recipient.id]})

    assert_equal [recipient.id], recipients.pluck(:id)
    notification = Notification.find_by!(kind: 'outcome_announced', subject: @new_outcome.created_topic_item)
    assert_equal [recipient.id], notification.recipient_user_ids
  end

  test "reopening a poll prevents outcome announcements even when its author may invite recipients" do
    PollService.reopen(poll: @poll, actor: @user, params: {closing_at: 2.days.from_now})
    assert_predicate @poll.reload, :active?
    assert @user.can?(:announce, @poll)
    assert @user.can?(:add_members, @poll.topic)

    assert_no_difference 'Notification.count' do
      assert_raises(CanCan::AccessDenied) do
        OutcomeService.invite(outcome: @outcome, actor: @user,
          params: {recipient_user_ids: [users(:member).id]})
      end
    end
  end

  test "ordinary group editors can create and update a closed poll outcome without poll coordination" do
    topic = topics(:discussion_topic)
    editor = users(:member_normal)
    topic.group.update!(members_can_edit_discussions: true)
    poll = PollService.create(params: {
      title: 'Editable outcome', poll_type: 'proposal', poll_option_names: ['Yes', 'No'],
      opening_at: Time.current, closing_at: 3.days.from_now, topic_id: topic.id
    }, actor: users(:admin))
    PollService.close(poll: poll, actor: users(:admin))
    outcome = Outcome.new(poll: poll, author: editor, statement: 'Member conclusion')
    assert_not outcome.admins.exists?(editor.id)
    assert outcome.members.exists?(editor.id)

    OutcomeService.create(outcome: outcome, actor: editor)
    assert_predicate outcome, :persisted?
    OutcomeService.update(outcome: outcome, actor: editor, params: { statement: 'Revised member conclusion' })
    assert_equal 'Revised member conclusion', outcome.reload.statement

    topic.group.update!(members_can_edit_discussions: false)
    outcome = Outcome.find(outcome.id)
    assert_raises CanCan::AccessDenied do
      OutcomeService.update(outcome: outcome, actor: editor, params: { statement: 'Forbidden revision' })
    end
    assert_equal 'Revised member conclusion', outcome.reload.statement
  end

  test "rolls back outcome creation when topic_item creation fails" do
    current_outcome = @poll.current_outcome

    assert_raises RuntimeError do
      TopicItems::OutcomeCreated.stub(:create!, ->(**) { raise "topic_item failed" }) do
        OutcomeService.create(outcome: @new_outcome, actor: @user)
      end
    end

    assert_not Outcome.exists?(statement: @new_outcome.statement)
    assert_equal current_outcome, @poll.reload.current_outcome
  end

  test "outcome creation keeps its topic topic_item and creates one logical notification" do
    recipient = users(:member)
    TopicReader.for(user: recipient, topic: @poll.topic).set_volume!(email: :normal, push: :quiet)

    topic_item = nil
    created_outcome = OutcomeService.create(
      outcome: @new_outcome,
      actor: @user,
      params: { recipient_user_ids: [ recipient.id ] }
    ) { |created_topic_item| topic_item = created_topic_item }
    assert_equal @new_outcome, created_outcome
    notification = Notification.find_by!(kind: "outcome_created", subject: topic_item)

    assert_equal @poll.topic_id, topic_item.topic_id
    assert_equal [ recipient.id ], notification.recipient_user_ids
    assert_equal 1, Notification.where(kind: "outcome_created", subject: topic_item).count

    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
  end

  test "outcome update creates an eventless logical notification" do
    recipient = users(:member)
    TopicReader.for(user: recipient, topic: @poll.topic).set_volume!(email: :normal, push: :quiet)

    assert_no_difference -> { TopicItem.where(kind: "outcome_updated").count } do
      updated_outcome = OutcomeService.update(
        outcome: @outcome,
        actor: @user,
        params: {
          statement: "Updated outcome",
          recipient_user_ids: [ recipient.id ]
        }
      )
      assert_same @outcome, updated_outcome
    end
    notification = Notification.find_by!(kind: "outcome_updated", subject: @outcome)

    assert_equal [ recipient.id ], notification.recipient_user_ids

    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
  end

  test "outcome update leaves a newly mentioned explicit recipient to the mention notification" do
    recipient = users(:member)
    recipient.update!(username: "outcomemention#{SecureRandom.hex(4)}")
    TopicReader.for(user: recipient, topic: @poll.topic).set_volume!(email: :normal, push: :quiet)

    OutcomeService.update(
      outcome: @outcome,
      actor: @user,
      params: {
        statement: "Please review this, @#{recipient.username}",
        statement_format: "md",
        recipient_user_ids: [ recipient.id ]
      }
    )
    notification = Notification.find_by!(kind: "outcome_updated", subject: @outcome)

    assert_equal [ recipient.id ], notification.recipient_context["newly_mentioned_user_ids"]
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    assert_empty notification.notification_deliveries
    assert Notification.exists?(kind: "user_mentioned", subject: @outcome)
  end

  test "outcome update without a direct recipients does not create a notification" do
    NotificationService.stub(:create!, ->(**) { raise "notification creation is not expected" }) do
      OutcomeService.update(
        outcome: @outcome,
        actor: @user,
        params: { statement: "Saved without a notification" }
      )
    end

    assert_equal "Saved without a notification", @outcome.reload.statement
    assert_not TopicItem.exists?(kind: "outcome_updated", itemable: @outcome)
  end

  test "outcome creation rolls back when notification creation fails" do
    current_outcome = @poll.current_outcome

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        OutcomeService.create(
          outcome: @new_outcome,
          actor: @user,
          params: { recipient_user_ids: [ users(:member).id ] }
        )
      end
    end

    assert_not Outcome.exists?(statement: @new_outcome.statement)
    assert_equal current_outcome, @poll.reload.current_outcome
  end

  test "does not create an invalid outcome" do
    @new_outcome.statement = ""
    topic_item_was_yielded = false

    assert_difference 'Outcome.count', 0 do
      created_outcome = OutcomeService.create(outcome: @new_outcome, actor: @user) { topic_item_was_yielded = true }

      assert_same @new_outcome, created_outcome
      assert_predicate created_outcome, :invalid?
    end
    assert_not topic_item_was_yielded
  end

  test "returns an invalid outcome without updating it" do
    original_statement = @outcome.statement

    updated_outcome = OutcomeService.update(outcome: @outcome, actor: @user, params: { statement: "" })

    assert_same @outcome, updated_outcome
    assert_predicate updated_outcome, :invalid?
    assert_equal original_statement, @outcome.reload.statement
  end

  test "invitation rolls back a newly created recipient when notification creation fails" do
    email = "atomic-outcome-#{SecureRandom.hex(4)}@example.com"

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        OutcomeService.invite(
          outcome: @outcome,
          actor: @user,
          params: { recipient_emails: [ email ] }
        )
      end
    end

    assert_not User.exists?(email: email)
  end

  test "publishes a due review, and only once" do
    @outcome.update(review_on: Time.zone.today)

    ActionMailer::Base.deliveries.clear
    assert_difference "Notification.count", 1 do
      assert_no_difference -> { TopicItem.where(kind: "outcome_review_due").count } do
        OutcomeService.publish_review_due
      end
    end

    notification = Notification.find_by!(
      kind: "outcome_review_due",
      subject: @outcome
    )
    assert_not_nil notification.deliveries_generated_at
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)

    assert_no_difference [ "Notification.count", "NotificationDelivery.count" ] do
      OutcomeService.publish_review_due
    end

    last_email = ActionMailer::Base.deliveries.last
    assert_includes last_email.to, @outcome.author.email
  end

  test "publishes another review when the review date changes" do
    first_review_on = Time.zone.today
    @outcome.update!(review_on: first_review_on)
    OutcomeService.publish_review_due

    travel_to(1.day.from_now) do
      @outcome.update!(review_on: Time.zone.today)
      assert_difference -> { Notification.where(kind: "outcome_review_due", subject: @outcome).count }, 1 do
        OutcomeService.publish_review_due
      end
    end
  end

  test "does not publish null review_on" do
    @outcome.update(review_on: nil)

    assert_no_difference -> { TopicItem.where(kind: "outcome_review_due").count } do
      OutcomeService.publish_review_due
    end
  end
end
