require "test_helper"

class MembershipRequestNotificationTest < ActiveSupport::TestCase
  setup do
    @actor = users(:admin)
    @group = groups(:group)
    @group.update!(is_visible_to_public: true)
    memberships(:admin_membership).update!(volume_email: "normal")
    hex = SecureRandom.hex(4)
    @requestor = User.create!(
      name: "Requestor #{hex}",
      email: "requestor-#{hex}@example.com",
      username: "requestor-#{hex}",
      email_verified: true
    )
  end

  test "requesting membership notifies eligible admins" do
    request = MembershipRequest.new(group: @group, introduction: "Please let me join")

    assert_equal request, MembershipRequestService.create(
      membership_request: request,
      actor: @requestor
    )

    notification = Notification.find_by!(
      kind: "membership_requested",
      subject: request
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_includes notification.notification_deliveries.where(channel: "in_app").pluck(:recipient_id), @actor.id
    assert_includes notification.notification_deliveries.where(channel: "email").pluck(:recipient_id), @actor.id
  end

  test "visible groups reject membership requests when joining does not require approval" do
    requestor = users(:alien)
    assert requestor.can?(:show, @group)

    %w[request invitation].each do |mode|
      @group.update!(membership_granted_upon: mode)
      request = MembershipRequest.new(group: @group, introduction: 'Please let me join')

      assert_no_difference ['MembershipRequest.count', 'Notification.count'] do
        assert_raises(CanCan::AccessDenied) do
          MembershipRequestService.create(membership_request: request, actor: requestor)
        end
      end
    end
  end

  test "requesting membership without an account name identifies the requestor by email" do
    requestor = User.create!(email: "nameless-#{SecureRandom.hex(4)}@example.com", email_verified: true)
    request = MembershipRequest.new(group: @group, introduction: "Please let me join")

    assert_equal request, MembershipRequestService.create(
      membership_request: request,
      actor: requestor
    )

    notification = Notification.find_by!(
      kind: "membership_requested",
      subject: request
    )
    assert_equal requestor.email, notification.translation_values["name"]
  end

  test "approving membership notifies the requestor" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    assert_equal request, MembershipRequestService.approve(
      membership_request: request,
      actor: @actor
    )

    membership = Membership.find_by!(group: @group, user: @requestor)
    notification = Notification.find_by!(
      kind: "membership_request_approved",
      subject: membership
    )
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_not_nil request.reload.approved_at
    assert_nil request.declined_at
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
    assert_equal [ @requestor.id ], notification.notification_deliveries.distinct.pluck(:recipient_id)
  end

  test "approving membership falls back to the group title when its translation has no title field" do
    @actor.update!(selected_locale: "pl", auto_translate: true)
    @group.update_columns(content_locale: "en")
    Translation.create!(
      translatable: @group,
      language: "pl",
      fields: { "name" => "Przetłumaczona nazwa grupy" }
    )
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    TranslationService.stub(:available?, true) do
      assert_equal request, MembershipRequestService.approve(
        membership_request: request,
        actor: @actor
      )
    end

    membership = Membership.find_by!(group: @group, user: @requestor)
    notification = Notification.find_by!(
      kind: "membership_request_approved",
      subject: membership
    )
    assert_equal @group.full_name, notification.translation_values["title"]
  end

  test "approving a former member restores topic access and active poll voting" do
    member = users(:member_normal)
    poll = PollService.create(params: {
      title: 'Return through an approved request', poll_type: 'poll', group_id: @group.id,
      poll_option_names: %w[Yes No], opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: @actor)
    stance = poll.stances.latest.find_by!(participant: member)
    reader = TopicReader.for(user: member, topic: topics(:discussion_topic))
    reader.update!(guest: true)
    MembershipService.revoke(membership: @group.membership_for(member), actor: member)
    request = MembershipRequest.create!(group: @group, requestor: member)

    MembershipRequestService.approve(membership_request: request, actor: @actor)

    assert_not_nil request.reload.approved_at
    assert_nil reader.reload.revoked_at
    assert_nil stance.reload.revoked_at
    assert member.can?(:vote_in, poll)
  end

  test "notification failure rolls back request creation" do
    request = MembershipRequest.new(group: @group)

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        MembershipRequestService.create(membership_request: request, actor: @requestor)
      end
    end

    assert_not request.persisted?
  end

  test "notification failure rolls back approval and membership creation" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        MembershipRequestService.approve(membership_request: request, actor: @actor)
      end
    end

    assert_nil request.reload.approved_at
    assert_not Membership.exists?(group: @group, user: @requestor)
  end

  test "declining membership notifies the requestor and emails the reason" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    assert_equal request, MembershipRequestService.decline(
      membership_request: request,
      actor: @actor,
      decline_reason: "Please answer the join prompt"
    )

    notification = Notification.find_by!(kind: "membership_request_declined", subject: request)
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert_not_nil request.reload.declined_at
    assert_equal "Please answer the join prompt", request.decline_reason
    assert_equal %w[email in_app], notification.notification_deliveries.order(:channel).pluck(:channel)
    assert_equal [ @requestor.id ], notification.notification_deliveries.distinct.pluck(:recipient_id)
    assert_not notification.translation_values.key?("reason")

    email_delivery = notification.notification_deliveries.find_by!(channel: "email")
    email = NotificationMailer.notification(email_delivery.id).message
    assert_includes email.body.encoded, "Please answer the join prompt"
  end

  test "decline email cannot be disabled by notification preferences" do
    @requestor.update!(volume_email_default: :quiet)
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    MembershipRequestService.decline(
      membership_request: request,
      actor: @actor,
      decline_reason: "Please answer the join prompt"
    )

    notification = Notification.find_by!(kind: "membership_request_declined", subject: request)
    RouteNotificationDeliveriesWorker.perform_now(notification.id)

    assert notification.notification_deliveries.exists?(channel: "email", recipient: @requestor)
  end

  test "decline email sanitizes the reason" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    MembershipRequestService.decline(
      membership_request: request,
      actor: @actor,
      decline_reason: "Please try again <img src=x onerror=alert(1)>"
    )

    notification = Notification.find_by!(kind: "membership_request_declined", subject: request)
    RouteNotificationDeliveriesWorker.perform_now(notification.id)
    email_delivery = notification.notification_deliveries.find_by!(channel: "email")
    body = NotificationMailer.notification(email_delivery.id).message.body.encoded

    assert_includes body, "Please try again"
    assert_not_includes body, "onerror"
  end

  test "notification failure rolls back a decline" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)

    assert_raises RuntimeError do
      NotificationService.stub(:create!, ->(**) { raise "notification failed" }) do
        MembershipRequestService.decline(
          membership_request: request,
          actor: @actor,
          decline_reason: "Please answer the join prompt"
        )
      end
    end

    assert_nil request.reload.declined_at
    assert_nil request.decline_reason
  end

  test "requestor can apply again after being declined" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)
    MembershipRequestService.decline(
      membership_request: request,
      actor: @actor,
      decline_reason: "Please answer the join prompt"
    )

    replacement = MembershipRequest.new(group: @group, introduction: "A corrected introduction")
    assert_equal replacement, MembershipRequestService.create(membership_request: replacement, actor: @requestor)
    assert replacement.persisted?
  end

  test "requestor cannot apply again after being ignored" do
    request = MembershipRequest.create!(group: @group, requestor: @requestor)
    MembershipRequestService.ignore(membership_request: request, actor: @actor)

    replacement = MembershipRequest.new(group: @group, introduction: "Another introduction")
    assert_equal replacement, MembershipRequestService.create(membership_request: replacement, actor: @requestor)
    assert_not replacement.persisted?
    assert_predicate replacement.errors[:requestor], :present?
  end
end
