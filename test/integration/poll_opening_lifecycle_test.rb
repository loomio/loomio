require "test_helper"

class PollOpeningLifecycleTest < ActionDispatch::IntegrationTest
  setup do
    @group = groups(:group)
    @admin = users(:admin)
    @voter_a = users(:user)
    @voter_b = users(:member_normal)
    @outsider = users(:alien)
  end

  test "opening_at nil creates an unopened draft even when closing_at is set, and does not auto-expire" do
    poll = PollService.create(
      params: {
        title: "Draft proposal",
        poll_type: "proposal",
        group_id: @group.id,
        poll_option_names: %w[agree disagree],
        specified_voters_only: true,
        closing_at: 2.days.from_now
      },
      actor: @admin
    )

    assert poll.persisted?
    assert poll.draft?
    assert_not poll.opened?
    assert_not poll.scheduled?
    assert_not poll.active?
    assert_equal 0, poll.vote_count_eligible

    travel_to 3.days.from_now do
      assert_not Poll.lapsed_but_not_closed.exists?(poll.id)
      PollService.expire(poll: poll)
      assert_nil poll.reload.closed_at

      # Attempting to open with a lapsed closing_at fails and rolls back pending recipients.
      PollService.open(poll: poll, actor: @admin, params: { recipient_user_ids: [ @voter_a.id ] })
      assert poll.errors[:closing_at].any?
      assert_not poll.reload.opened?
      assert_equal 0, poll.stances.latest.count

      # Editing closing_at into the future allows opening.
      PollService.update(poll: poll, actor: @admin, params: { closing_at: 2.days.from_now })
      assert_empty poll.errors
      PollService.open(poll: poll, actor: @admin, params: { recipient_user_ids: [ @voter_a.id ], notify_recipients: false })
      assert_empty poll.errors
      assert poll.reload.opened?
      assert_equal [ @voter_a.id ], poll.voters_unmasked.pluck(:id)
    end
  end

  test "PollService.open requires at least one voter and rolls back on invalid schedule" do
    poll = PollService.create(
      params: {
        title: "Needs voters",
        poll_type: "poll",
        group_id: @group.id,
        poll_option_names: %w[Yes No],
        specified_voters_only: true,
        closing_at: 3.days.from_now
      },
      actor: @admin
    )

    PollService.open(poll: poll, actor: @admin)
    assert poll.errors[:base].any?
    assert_not poll.reload.opened?

    # Scheduling after closing_at rolls back pending recipients as well.
    PollService.open(
      poll: poll,
      actor: @admin,
      params: { recipient_user_ids: [ @voter_a.id ], opening_at: 5.days.from_now }
    )
    assert poll.errors[:opening_at].any?
    assert_not poll.reload.scheduled?
    assert_equal 0, poll.stances.latest.count

    # Scheduling before closing_at with a voter succeeds without opening yet.
    PollService.open(
      poll: poll,
      actor: @admin,
      params: { recipient_user_ids: [ @voter_a.id ], opening_at: 1.day.from_now, notify_on_open: false }
    )
    assert_empty poll.errors
    assert poll.reload.scheduled?
    assert_not poll.opened?
    assert_equal false, poll.notify_on_open
    assert_equal [ @voter_a.id ], poll.voters_unmasked.pluck(:id)
  end

  test "scheduled poll with zero voters does not open automatically until a voter is added" do
    poll = PollService.create(
      params: {
        title: "Scheduled empty",
        poll_type: "poll",
        group_id: @group.id,
        poll_option_names: %w[Yes No],
        specified_voters_only: true,
        opening_at: 1.hour.from_now,
        closing_at: 2.days.from_now,
        notify_on_open: false
      },
      actor: @admin
    )
    assert poll.scheduled?
    assert_equal 0, poll.voters_unmasked.count

    travel_to 2.hours.from_now do
      assert_equal false, PollService.open_poll_if_ready(poll)
      assert_not poll.reload.opened?

      PollService.invite(poll: poll, actor: @admin, params: { recipient_user_ids: [ @voter_a.id ], notify_recipients: false })
      assert_equal true, PollService.open_poll_if_ready(poll)
      assert poll.reload.opened?
    end
  end

  test "unopened direct anonymous weighted poll allows custom weights and voter removal before opening and locks them once opened" do
    poll = PollService.create(
      params: {
        title: "Direct anonymous weighted",
        poll_type: "proposal",
        anonymous: true,
        weighted_voting: true,
        poll_option_names: %w[agree disagree],
        specified_voters_only: true,
        closing_at: 3.days.from_now
      },
      actor: @admin
    )
    assert poll.draft?
    assert_nil poll.group_id

    # Invite three voters while unopened — no notifications are sent yet.
    assert_no_difference "Notification.where(kind: 'poll_announced').count" do
      PollService.invite(
        poll: poll,
        actor: @admin,
        params: {
          recipient_user_ids: [ @admin.id, @voter_a.id, @voter_b.id ],
          include_actor: true,
          notify_recipients: true
        }
      )
    end
    assert_equal 3, poll.anonymous_poll_voters.count

    # Non-admin voter and outsider are forbidden from editing weights, removing voters, or opening.
    [ @voter_a, @outsider ].each do |unauthorized|
      sign_in_as(unauthorized)
      patch "/api/v1/polls/#{poll.id}/set_voter_weight", params: { voter_id: @voter_a.id, weight: "5" }, as: :json
      assert_response :forbidden

      patch "/api/v1/stances/reset_weights", params: { poll_id: poll.id, mode: "value", weight: "5" }, as: :json
      assert_response :forbidden

      post "/api/v1/stances/revoke", params: { poll_id: poll.id, participant_id: @voter_b.id }, as: :json
      assert_response :forbidden

      post "/api/v1/polls/#{poll.key}/open", params: { notify_recipients: false }, as: :json
      assert_response :forbidden
    end

    sign_in_as(@admin)

    # Bulk reset weights on unopened anonymous poll.
    patch "/api/v1/stances/reset_weights", params: { poll_id: poll.id, mode: "value", weight: "2" }, as: :json
    assert_response :success
    assert_equal [ BigDecimal("2"), BigDecimal("2"), BigDecimal("2") ], poll.anonymous_poll_voters.pluck(:weight)

    # Custom weight for one voter.
    patch "/api/v1/polls/#{poll.id}/set_voter_weight", params: { voter_id: @voter_a.id, weight: "3.5" }, as: :json
    assert_response :success
    assert_equal "3.5", response.parsed_body["weight"]
    assert_equal BigDecimal("3.5"), poll.anonymous_poll_voters.find_by!(voter_id: @voter_a.id).weight

    # Remove a voter before opening (records revocation instead of deleting).
    post "/api/v1/stances/revoke", params: { poll_id: poll.id, participant_id: @voter_b.id }, as: :json
    assert_response :success
    assert_not poll.anonymous_poll_voters.active.exists?(voter_id: @voter_b.id)
    revoked_voter = poll.anonymous_poll_voters.revoked.find_by!(voter_id: @voter_b.id)
    assert_equal @admin.id, revoked_voter.revoker_id
    assert_not_nil revoked_voter.revoked_at
    assert_equal 2, poll.reload.vote_count_eligible

    # Revoking an already-removed voter returns 404.
    post "/api/v1/stances/revoke", params: { poll_id: poll.id, participant_id: @voter_b.id }, as: :json
    assert_response :not_found

    # Open the poll via API and verify notifications go to the remaining non-actor voter.
    assert_difference "Notification.where(kind: 'poll_announced').count", 1 do
      post "/api/v1/polls/#{poll.key}/open", params: { notify_recipients: true }, as: :json
      assert_response :success
    end
    assert poll.reload.opened?

    # Once opened, weight edits and voter removal are permanently forbidden.
    patch "/api/v1/polls/#{poll.id}/set_voter_weight", params: { voter_id: @voter_a.id, weight: "9" }, as: :json
    assert_response :forbidden

    patch "/api/v1/stances/reset_weights", params: { poll_id: poll.id, mode: "value", weight: "1" }, as: :json
    assert_response :forbidden

    post "/api/v1/stances/revoke", params: { poll_id: poll.id, participant_id: @voter_a.id }, as: :json
    assert_response :forbidden

    # Voting uses the locked custom weights.
    agree, disagree = poll.poll_options.order(:priority).to_a
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(anonymous_ballot_choices_attributes: [ { poll_option_id: agree.id, score: 1 } ]),
      actor: @voter_a
    )
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(anonymous_ballot_choices_attributes: [ { poll_option_id: disagree.id, score: 1 } ]),
      actor: @admin
    )
    PollService.close(poll: poll, actor: @admin)

    assert_equal BigDecimal("3.5"), agree.reload.total_score
    assert_equal BigDecimal("2"), disagree.reload.total_score
  end

  test "removing a voter from an unopened anonymous group poll with open electorate prevents re-enrolment" do
    poll = PollService.create(
      params: {
        title: "Open electorate anon",
        poll_type: "proposal",
        group_id: @group.id,
        anonymous: true,
        weighted_voting: true,
        poll_option_names: %w[agree disagree],
        specified_voters_only: false,
        closing_at: 3.days.from_now
      },
      actor: @admin
    )
    assert poll.anonymous_poll_voters.active.exists?(voter_id: @voter_b.id)

    sign_in_as(@admin)
    post "/api/v1/stances/revoke", params: { poll_id: poll.id, participant_id: @voter_b.id }, as: :json
    assert_response :success
    assert_not poll.reload.specified_voters_only?
    assert_not poll.anonymous_poll_voters.active.exists?(voter_id: @voter_b.id)
    revoked = poll.anonymous_poll_voters.revoked.find_by!(voter_id: @voter_b.id)
    assert_equal @admin.id, revoked.revoker_id

    # Neither group_members_added nor inviting the group audience with auto-issue re-enrols a revoked voter.
    PollService.group_members_added(@group.id)
    assert_not poll.anonymous_poll_voters.active.exists?(voter_id: @voter_b.id)

    PollService.invite(
      poll: poll,
      actor: @admin,
      params: { recipient_audience: "group-#{@group.id}", issue_votes_to_new_members: true, notify_recipients: false }
    )
    assert_not poll.anonymous_poll_voters.active.exists?(voter_id: @voter_b.id)

    # Explicitly re-inviting the individual before opening restores their eligibility.
    PollService.invite(
      poll: poll,
      actor: @admin,
      params: { recipient_user_ids: [ @voter_b.id ], notify_recipients: false }
    )
    assert poll.anonymous_poll_voters.active.exists?(voter_id: @voter_b.id)
    assert_nil poll.anonymous_poll_voters.find_by!(voter_id: @voter_b.id).revoked_at

    # Revoke again before opening, open voting without them, then explicitly re-invite while open.
    post "/api/v1/stances/revoke", params: { poll_id: poll.id, participant_id: @voter_b.id }, as: :json
    assert_response :success
    eligible_without_b = poll.reload.vote_count_eligible
    PollService.open(poll: poll, actor: @admin, params: { notify_recipients: false })
    assert_not @voter_b.can?(:vote_in, poll)
    assert_not poll.voters_unmasked.exists?(@voter_b.id)

    assert_difference "Notification.where(kind: 'poll_announced').count", 1 do
      PollService.invite(
        poll: poll,
        actor: @admin,
        params: { recipient_user_ids: [ @voter_b.id ], notify_recipients: true }
      )
    end
    assert_equal eligible_without_b + 1, poll.reload.vote_count_eligible
    assert @voter_b.can?(:vote_in, poll)
    agree = poll.poll_options.order(:priority).first
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(anonymous_ballot_choices_attributes: [ { poll_option_id: agree.id, score: 1 } ]),
      actor: @voter_b
    )
    assert poll.anonymous_poll_voters.active.find_by!(voter_id: @voter_b.id).ballot_submitted?
  end

  test "POST /api/v1/polls with open_now opens immediately on the server clock and rejects unparseable opening_at on open" do
    sign_in_as(@admin)
    closing_at = 4.days.from_now.change(usec: 0)

    assert_difference "Notification.where(kind: 'poll_announced').count", 1 do
      post "/api/v1/polls", params: {
        poll: {
          title: "Open now poll",
          poll_type: "proposal",
          group_id: @group.id,
          poll_options_attributes: [
            { name: "agree", priority: 0 },
            { name: "disagree", priority: 1 }
          ],
          specified_voters_only: false,
          include_actor: true,
          recipient_audience: "group-#{@group.id}",
          open_now: true,
          opening_at: nil,
          closing_at: closing_at.iso8601,
          notify_recipients: true,
          recipient_message: "Server clock open"
        }
      }, as: :json
      assert_response :success
    end

    poll = Poll.find(response.parsed_body.fetch("polls").first.fetch("id"))
    assert poll.opened?
    assert_not poll.scheduled?
    notification = Notification.where(kind: "poll_announced", subject: poll.created_topic_item).last
    assert_equal "Server clock open", notification.recipient_message

    draft = PollService.create(
      params: {
        title: "Invalid schedule string",
        poll_type: "poll",
        group_id: @group.id,
        poll_option_names: %w[Yes No],
        specified_voters_only: false,
        closing_at: 3.days.from_now
      },
      actor: @admin
    )
    PollService.open(poll: draft, actor: @admin, params: { opening_at: "not-a-timestamp" })
    assert draft.errors[:opening_at].any?
    assert_not draft.reload.opened?
  end

  test "user0 API treats omitted opening_at as draft and current opening_at as open" do
    @admin.update_columns(api_key: SecureRandom.hex(32))
    headers = { "Authorization" => "Bearer #{@admin.api_key}" }

    post "/api/user0/polls", params: {
      group_id: @group.id,
      title: "API draft poll",
      poll_type: "poll",
      options: %w[Yes No],
      closing_at: 3.days.from_now.iso8601
    }, headers: headers, as: :json
    assert_response :success
    draft = Poll.find(response.parsed_body.fetch("polls").first.fetch("id"))
    assert draft.draft?
    assert_nil draft.opened_at

    post "/api/user0/polls", params: {
      group_id: @group.id,
      title: "API immediate open poll",
      poll_type: "poll",
      options: %w[Yes No],
      opening_at: Time.current.iso8601,
      closing_at: 3.days.from_now.iso8601
    }, headers: headers, as: :json
    assert_response :success
    opened = Poll.find(response.parsed_body.fetch("polls").first.fetch("id"))
    assert opened.opened?
    assert_not opened.draft?
  end

  test "3-step draft poll created without dates opens via API with closing_at and reminder" do
    poll = PollService.create(
      params: {
        title: "Three-step proposal",
        poll_type: "proposal",
        group_id: @group.id,
        poll_option_names: %w[agree disagree],
        specified_voters_only: true
      },
      actor: @admin
    )
    assert poll.draft?
    assert_nil poll.opening_at
    assert_nil poll.closing_at

    PollService.invite(poll: poll, actor: @admin, params: { recipient_user_ids: [ @voter_a.id ], notify_recipients: false })

    sign_in_as(@admin)
    closing_at = 5.days.from_now.change(usec: 0)
    post "/api/v1/polls/#{poll.key}/open", params: {
      closing_at: closing_at.iso8601,
      notify_on_closing_soon: "voters",
      notify_recipients: true,
      recipient_message: "Voting is open"
    }, as: :json
    assert_response :success

    poll.reload
    assert poll.opened?
    assert_in_delta closing_at.to_i, poll.closing_at.to_i, 1
    assert_equal "voters", poll.notify_on_closing_soon
  end

  test "single-request POST /api/v1/polls creates and opens with audience, guest email, and custom message" do
    sign_in_as(@admin)
    closing_at = 4.days.from_now.change(usec: 0)

    assert_difference "Notification.where(kind: 'poll_announced').count", 1 do
      post "/api/v1/polls", params: {
        poll: {
          title: "Wizard single-request poll",
          poll_type: "proposal",
          group_id: @group.id,
          poll_options_attributes: [
            { name: "agree", priority: 0 },
            { name: "disagree", priority: 1 }
          ],
          specified_voters_only: false,
          include_actor: true,
          recipient_audience: "group-#{@group.id}",
          recipient_emails: [ "wizard-guest@example.com" ],
          opening_at: Time.current.iso8601,
          closing_at: closing_at.iso8601,
          notify_recipients: true,
          recipient_message: "Please cast your vote"
        }
      }, as: :json
      assert_response :success
    end

    poll = Poll.find(response.parsed_body.fetch("polls").first.fetch("id"))
    guest = User.find_by!(email: "wizard-guest@example.com")
    assert poll.opened?
    assert_not poll.specified_voters_only?
    assert_includes poll.voters_unmasked.pluck(:id), @admin.id
    assert_includes poll.voters_unmasked.pluck(:id), @voter_a.id
    assert_includes poll.voters_unmasked.pluck(:id), guest.id
    assert poll.topic.topic_readers.exists?(user_id: guest.id, guest: true)

    notification = Notification.where(kind: "poll_announced", subject: poll.created_topic_item).last
    assert_equal "Please cast your vote", notification.recipient_message
  end

  test "single-request POST /api/v1/polls creates direct anonymous poll with author and invited guest" do
    sign_in_as(@admin)

    assert_no_difference "Notification.where(kind: 'poll_announced').count" do
      post "/api/v1/polls", params: {
        poll: {
          title: "Direct anonymous wizard poll",
          poll_type: "proposal",
          anonymous: true,
          weighted_voting: true,
          poll_options_attributes: [
            { name: "agree", priority: 0 },
            { name: "disagree", priority: 1 }
          ],
          specified_voters_only: false,
          include_actor: true,
          recipient_emails: [ "direct-anon-guest@example.com" ],
          opening_at: nil,
          closing_at: nil,
          notify_recipients: false
        }
      }, as: :json
      assert_response :success
    end

    poll = Poll.find(response.parsed_body.fetch("polls").first.fetch("id"))
    assert_includes response.parsed_body.fetch("topic_items").pluck("id"), poll.created_topic_item.id
    guest = User.find_by!(email: "direct-anon-guest@example.com")
    assert poll.draft?
    assert_nil poll.group_id
    assert_equal [ @admin.id, guest.id ].sort, poll.anonymous_poll_voters.pluck(:voter_id).sort
  end

  test "available_audiences with exclude_members omits group when all members are already anonymous voters" do
    poll = PollService.create(
      params: {
        title: "Already-issued anonymous draft",
        poll_type: "proposal",
        group_id: @group.id,
        anonymous: true,
        poll_option_names: %w[agree disagree],
        specified_voters_only: false
      },
      actor: @admin
    )

    sign_in_as(@admin)
    get "/api/v1/announcements/available_audiences", params: { poll_id: poll.id, exclude_members: 1, include_actor: 1 }, as: :json
    assert_response :success
    audience_ids = response.parsed_body.fetch("audiences").pluck("id")
    assert_not_includes audience_ids, "group-#{@group.id}"
    assert_not_includes audience_ids, "group"
  end

  private

  def sign_in_as(user)
    reset!
    token = LoginToken.create!(user: user)
    get login_token_path(token.token)
    follow_redirect!
    post "/api/v1/sessions", as: :json
    assert_response :success
  end
end
