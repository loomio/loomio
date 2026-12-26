require 'test_helper'

class Api::V1::StancesControllerTest < ActionController::TestCase
  setup do
    @admin = users(:admin)
    @user = users(:user)
    @group = groups(:group)

    @discussion = discussions(:discussion)
    @poll = PollService.create(params: {
      title: "Test Poll",
      poll_type: "proposal",
      topic_id: @discussion.topic.id,
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 5.days.from_now
    }, actor: @admin)
  end

  test "a former group member cannot cast a retained stance after a closed poll reopens" do
    member = users(:member_normal)
    stance = @poll.stances.latest.find_by!(participant: member)
    PollService.close(poll: @poll, actor: @admin)
    MembershipService.revoke(membership: @group.membership_for(member), actor: member)
    PollService.reopen(poll: @poll, params: {closing_at: 3.days.from_now}, actor: @admin)
    sign_in member

    patch :update, params: {id: stance.id, stance: {
      stance_choices_attributes: [{poll_option_id: @poll.poll_options.first.id, score: 1}]
    }}

    assert_response :forbidden
    assert_nil stance.reload.cast_at

    get :my_stances
    assert_response :success
    assert_not JSON.parse(response.body).fetch('polls', []).any? { |poll| poll.fetch('id') == @poll.id }
    assert_not JSON.parse(response.body).fetch('stances').any? { |item| item.fetch('id') == stance.id }
  end

  %w[deactivate redact].each do |operation|
    test "#{operation} preserves a submitted vote without allowing an existing session to change it" do
      member = users(:member_normal)
      stance = @poll.stances.latest.find_by!(participant: member)
      stance.choice = @poll.poll_options.first.name
      stance.reason = 'Preserved reason'
      StanceService.create(stance: stance, actor: member)
      sign_in member
      session_id = Current.session.id
      if operation == 'redact'
        NewsletterService.stub(:unsubscribe, nil) { RedactUserWorker.perform_now(member.id, member.id, false) }
      else
        DeactivateUserWorker.perform_now(member.id, member.id)
      end
      Current.reset

      patch :update, params: {id: stance.id, stance: {reason: 'Blocked change'}}

      assert_response :forbidden
      if operation == 'redact'
        assert_not Session.exists?(session_id)
      else
        refute Session.find(session_id).active?
      end
      assert_nil stance.reload.revoked_at
      assert_equal 'Preserved reason', stance.reason

      sign_in @admin
      get :index, params: {poll_id: @poll.id}
      assert_response :success
      serialized_stance = JSON.parse(response.body).fetch('stances').find { |item| item.fetch('id') == stance.id }
      assert_equal 'Preserved reason', serialized_stance.fetch('reason')
      assert_equal stance.option_scores, serialized_stance.fetch('option_scores')
    end
  end

  # -- Index tests --

  test "generic stance index does not include votes page voter details" do
    sign_in @admin

    get :index, params: {poll_id: @poll.id, per: 1, from: 0}

    assert_response :success
    json = JSON.parse(response.body)
    assert_equal 1, json.fetch('stances').length
    refute json.fetch('meta').key?('voter_details_by_user_id')
  end

  test "generic stance index omits voter details for an ordinary voter" do
    sign_in @user

    get :index, params: {poll_id: @poll.id, per: 1}

    assert_response :success
    json = JSON.parse(response.body)
    refute json.fetch('meta').key?('show_voter_email')
    refute json.fetch('meta').key?('voter_details_by_user_id')
  end

  test "unweighted identified votes serialize the effective weight of one" do
    stance = @poll.stances.latest.find_by!(participant: @user)
    stance.update!(weight: '2.33')
    sign_in @admin

    get :index, params: {poll_id: @poll.id}

    assert_response :success
    serialized_stance = JSON.parse(response.body).fetch('stances').find { |item| item['id'] == stance.id }
    assert_equal '1', serialized_stance.fetch('weight')
    assert_equal '1', VoteWeight.format(stance.reload.weight)
  end

  test "voter management pages users and only includes weights for that page" do
    @poll.update_column(:weighted_voting, true)
    sign_in @admin

    get :users, params: {poll_id: @poll.id, per: 1, from: 0}
    first = JSON.parse(response.body)
    get :users, params: {poll_id: @poll.id, per: 1, from: 1}
    second = JSON.parse(response.body)

    assert_response :success
    assert_operator first.fetch('meta').fetch('total'), :>, 1
    refute_equal first.fetch('users').first.fetch('id'), second.fetch('users').first.fetch('id')
    assert_equal first.fetch('users').map { |user| user.fetch('id').to_s }.sort, first.fetch('meta').fetch('weights_by_user_id').keys.sort
    assert_equal second.fetch('users').map { |user| user.fetch('id').to_s }.sort, second.fetch('meta').fetch('weights_by_user_id').keys.sort
    assert_equal ['1'], first.fetch('meta').fetch('weights_by_user_id').values
  end

  test "voter management lists newly added voters first even after another voter revises a vote" do
    new_voter = users(:alien)
    @group.add_member!(new_voter)
    PollService.invite(poll: @poll, actor: @admin, params: {recipient_user_ids: [new_voter.id], notify_recipients: false})
    sign_in @admin

    get :users, params: {poll_id: @poll.id}
    assert_equal new_voter.id, JSON.parse(response.body).fetch('users').first.fetch('id')

    older_stance = @poll.stances.latest.where.not(participant_id: new_voter.id).order(:id).first
    replacement = older_stance.build_replacement
    older_stance.update!(latest: false)
    replacement.save!

    get :users, params: {poll_id: @poll.id}
    assert_equal new_voter.id, JSON.parse(response.body).fetch('users').first.fetch('id')
  end

  test "voter management lists newly added anonymous poll voters first" do
    poll = create_detached_anonymous_poll
    new_voter = users(:alien)
    @group.add_member!(new_voter)
    PollService.invite(poll: poll, actor: @admin, params: {recipient_user_ids: [new_voter.id], notify_recipients: false})
    sign_in @admin

    get :users, params: {poll_id: poll.id}

    assert_response :success
    assert_equal new_voter.id, JSON.parse(response.body).fetch('users').first.fetch('id')
  end

  test "voter management searches identified and detached anonymous electorates" do
    sign_in @admin

    [@poll, create_detached_anonymous_poll].each do |poll|
      get :users, params: {poll_id: poll.id, query: @user.email}

      assert_response :success
      json = JSON.parse(response.body)
      assert_equal [@user.id], json.fetch('users').pluck('id')
      assert_equal 1, json.fetch('meta').fetch('total')
    end
  end

  test "non coordinator cannot page through voter management" do
    sign_in users(:alien)

    get :users, params: {poll_id: @poll.id, per: 1}

    assert_response :forbidden
  end

  test "invalid stance weights are rejected" do
    @poll.update_columns(weighted_voting: true)
    stance = @poll.stances.latest.find_by!(participant: @user)
    sign_in @admin

    patch :set_weight, params: {id: stance.id, weight: '-2'}
    assert_response :unprocessable_entity

    patch :reset_weights, params: {poll_id: @poll.id, mode: 'value', weight: '1e3'}
    assert_response :unprocessable_entity

    assert_equal 1, stance.reload.weight
  end

  test "poll admin updates stance weight before voting opens" do
    @poll.update_columns(opened_at: nil, closing_at: nil, weighted_voting: true)
    stance = @poll.stances.latest.find_by!(participant: @user)
    sign_in @admin

    patch :set_weight, params: {id: stance.id, weight: 0}

    assert_response :success
    assert_equal 0, stance.reload.weight
  end

  test "poll admin sets a fractional stance weight" do
    @poll.update_columns(opened_at: nil, closing_at: nil, weighted_voting: true)
    stance = @poll.stances.latest.find_by!(participant: @user)
    sign_in @admin

    patch :set_weight, params: {id: stance.id, weight: '0.5'}

    assert_response :success
    assert_equal BigDecimal('0.5'), stance.reload.weight
  end

  test "poll admin cannot set stance weights when vote weights are disabled" do
    stance = @poll.stances.latest.find_by!(participant: @user)
    sign_in @admin

    patch :set_weight, params: {id: stance.id, weight: 2}

    assert_response :forbidden
    assert_equal 1, stance.reload.weight
  end

  test "poll admin updates stance weight after voting opens" do
    @poll.update_column(:weighted_voting, true)
    stance = @poll.stances.latest.find_by!(participant: @user)
    sign_in @admin

    patch :set_weight, params: {id: stance.id, weight: 0}

    assert_response :success
    assert_equal 0, stance.reload.weight
  end

  test "poll admin cannot update stance weight after voting closes" do
    stance = @poll.stances.latest.find_by!(participant: @user)
    @poll.update_columns(weighted_voting: true, closed_at: Time.current)
    sign_in @admin

    patch :set_weight, params: {id: stance.id, weight: 0}

    assert_response :forbidden
    assert_equal 1, stance.reload.weight
  end

  test "poll admin resets every voter weight" do
    @poll.update_column(:weighted_voting, true)
    sign_in @admin

    patch :reset_weights, params: {poll_id: @poll.id, weight: '2.33'}

    assert_response :success
    assert @poll.stances.latest.all? { |stance| stance.reload.weight == BigDecimal('2.33') }
  end

  test "poll admin restores current member weights and defaults other voters to one" do
    @poll.update_column(:weighted_voting, true)
    @group.membership_for(@user).update!(weight: '2.33')
    option = @poll.poll_options.first
    member_stance = @poll.stances.latest.find_by!(participant: @user)
    member_stance.update!(weight: '0.5', cast_at: Time.current,
                          stance_choices_attributes: [{poll_option_id: option.id, score: 1}])
    guest = User.create!(name: 'Guest voter', email: "guest-voter-#{SecureRandom.hex(4)}@example.test")
    guest_stance = Stance.create!(poll: @poll, participant: guest, inviter: @admin, weight: 3)
    sign_in @admin

    patch :reset_weights, params: {poll_id: @poll.id, mode: 'membership'}

    assert_response :success
    assert_equal BigDecimal('2.33'), member_stance.reload.weight
    assert_equal 1, guest_stance.reload.weight
    assert_equal BigDecimal('2.33'), option.reload.total_score
  end

  test "voter cannot reset poll weights" do
    @poll.update_column(:weighted_voting, true)

    patch :reset_weights, params: {poll_id: @poll.id, weight: '0.5'}

    assert_response :forbidden
    assert @poll.stances.latest.all? { |stance| stance.reload.weight == 1 }
  end

  test "poll admin cannot reset weights after closing" do
    @poll.update_columns(weighted_voting: true, closed_at: Time.current)
    sign_in @admin

    patch :reset_weights, params: {poll_id: @poll.id, weight: '0.5'}

    assert_response :forbidden
    assert @poll.stances.latest.all? { |stance| stance.reload.weight == 1 }
  end

  test "poll admin cannot reset weights on an anonymous poll" do
    @poll.update_columns(anonymous: true)
    sign_in @admin

    patch :reset_weights, params: {poll_id: @poll.id, weight: '0.5'}

    assert_response :forbidden
    assert @poll.stances.latest.all? { |stance| stance.reload.weight == 1 }
  end

  test "index returns stances for a poll" do
    sign_in @admin
    get :index, params: { poll_id: @poll.id }
    assert_response :success

    json = JSON.parse(response.body)
    assert json['stances'].is_a?(Array)
    stance = json['stances'].first
    assert stance.key?('cast_at')
    assert stance.key?('created_at')
    assert stance.key?('updated_at')
    assert stance.key?('order_at')
  end

  test "index returns voter rows with a total for paginated votes" do
    sign_in @admin

    get :index, params: {poll_id: @poll.id, per: 1, from: 0}
    first = JSON.parse(response.body)
    get :index, params: {poll_id: @poll.id, per: 1, from: 1}
    second = JSON.parse(response.body)

    assert_response :success
    assert_equal @poll.stances.latest.count, first.fetch('meta').fetch('total')
    assert_equal first.fetch('meta').fetch('total'), second.fetch('meta').fetch('total')
    assert_equal 1, first.fetch('stances').length
    assert_equal 1, second.fetch('stances').length
    refute_equal first.fetch('stances').first.fetch('id'), second.fetch('stances').first.fetch('id')
  end

  test "stance weight is visible to viewers of identified polls" do
    @poll.update_column(:weighted_voting, true)
    weighted_stance = @poll.stances.latest.find_by!(participant: @user)
    weighted_stance.update!(weight: 2)

    sign_in @admin
    get :index, params: {poll_id: @poll.id}
    admin_stance = JSON.parse(response.body).fetch('stances').find { |stance| stance['id'] == weighted_stance.id }
    assert_equal '2', admin_stance.fetch('weight')

    sign_in users(:alien)
    public_poll = Poll.create!(
      title: 'Public weighted poll',
      poll_type: 'proposal',
      topic: discussions(:public_discussion).topic,
      author: @admin,
      weighted_voting: true,
      poll_option_names: ['Agree', 'Disagree'],
      opening_at: Time.current, closing_at: 1.day.from_now
    )
    public_stance = Stance.create!(poll: public_poll, participant: @user, weight: 2)
    get :index, params: {poll_id: public_poll.id}
    response_json = JSON.parse(response.body)
    viewer_stance = response_json.fetch('stances').find { |stance| stance['id'] == public_stance.id }
    assert_equal '2', viewer_stance.fetch('weight')
    assert_not response_json.fetch('meta').key?('voter_details_by_user_id')
  end

  test "my_stances serializes the filtered collection" do
    sign_in @admin

    get :my_stances

    assert_response :success
    stance_ids = JSON.parse(response.body).fetch('stances').pluck('id')
    assert_includes stance_ids, @poll.stances.find_by!(participant_id: @admin.id).id
  end

  test "my_stances loads pending votes once without a primary-key first-row probe" do
    sign_in @admin
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") do |_name, _started, _finished, _id, payload|
      sql = payload[:sql]
      queries << sql if sql.start_with?('SELECT "stances".*') && sql.include?('INNER JOIN "polls"') && !payload[:cached]
    end

    ActiveRecord::Base.uncached { get :my_stances }

    assert_response :success
    assert_equal 1, queries.size, queries.join("\n")
    refute_match(/ORDER BY|LIMIT/, queries.first)
    assert_includes JSON.parse(response.body).fetch('stances').pluck('id'), @poll.stances.latest.find_by!(participant: @admin).id
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  test "my_stances keeps group and direct pending votes private to their participant" do
    participant = users(:guest_normal)
    other = users(:guest_loud)
    existing = @poll.stances.latest.find_by!(participant: participant).id
    pending = [topics(:discussion_topic), topics(:direct_topic)].map do |topic|
      poll = Poll.create!(title: "Pending vote", poll_type: "proposal", topic: topic, author: @admin,
                          specified_voters_only: true, opened_at: Time.current, opening_at: Time.current, closing_at: 1.day.from_now,
                          poll_option_names: %w[Agree Disagree])
      Stance.create!(poll: poll, participant: other, reason: "Another participant's private draft")
      Stance.create!(poll: poll, participant: participant)
    end
    sign_in participant

    %w[off until_vote until_closed].each do |hide_results|
      pending.each { |stance| stance.poll.update!(hide_results: hide_results) }
      get :my_stances
      assert_response :success
      assert_equal (pending.map(&:id) + [existing]).sort, JSON.parse(response.body).fetch('stances').pluck('id').sort
      assert_equal [participant.id], JSON.parse(response.body).fetch('stances').pluck('participant_id').uniq
      refute_includes response.body, "Another participant's private draft"
    end

    get :my_stances, params: {discussion_id: @discussion.id}
    assert_response :success
    assert_equal [existing, pending.first.id].sort, JSON.parse(response.body).fetch('stances').pluck('id').sort

    get :my_stances, params: {group_id: @group.id}
    assert_response :forbidden

    member = users(:member_normal)
    sign_in member
    get :my_stances, params: {group_id: @group.id}
    assert_response :success
    assert_equal [@poll.stances.latest.find_by!(participant: member).id], JSON.parse(response.body).fetch('stances').pluck('id')

    sign_in users(:alien_loud)
    get :my_stances, params: {discussion_id: @discussion.id}
    assert_response :forbidden
  end

  test "my_stances is empty for a signed-out visitor" do
    get :my_stances

    assert_response :success
    assert_empty JSON.parse(response.body).fetch('stances')
  end

  test "my_stances omits historical revoked and cast votes and polls that are not active" do
    sign_in @user
    pending = @poll.stances.latest.find_by!(participant: @user)
    scenarios = [
      [pending, {latest: false}],
      [pending, {revoked_at: Time.current}],
      [pending, {cast_at: Time.current}],
      [@poll, {closed_at: Time.current}],
      [@poll, {discarded_at: Time.current}],
      [@poll, {opened_at: nil}],
      [@poll, {closing_at: nil}]
    ]
    scenarios.each do |record, attributes|
      previous = record.attributes.slice(*attributes.keys.map(&:to_s))
      record.update_columns(attributes)
      get :my_stances
      assert_response :success
      refute_includes JSON.parse(response.body).fetch('stances').pluck('id'), pending.id, attributes.inspect
      record.update_columns(previous)
    end
  end

  test "until vote has the same backend response as results off" do
    @poll.update!(hide_results: 'until_vote')
    admin_stance = @poll.stances.find_by!(participant_id: @admin.id)
    admin_stance.update!(
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      cast_at: Time.current
    )

    sign_in @user
    get :index, params: { poll_id: @poll.id }

    assert_response :success
    until_vote_payload = JSON.parse(response.body)
    until_vote_poll = until_vote_payload['polls'].find { |poll| poll['id'] == @poll.id }

    @poll.update!(hide_results: 'off')
    get :index, params: { poll_id: @poll.id }

    assert_response :success
    results_off_payload = JSON.parse(response.body)
    results_off_poll = results_off_payload['polls'].find { |poll| poll['id'] == @poll.id }
    assert_equal results_off_payload['stances'], until_vote_payload['stances']
    assert_equal results_off_poll.except('hide_results'), until_vote_poll.except('hide_results')
  end

  test "users action returns the named electorate for detached anonymous polls with an empty query" do
    poll = create_detached_anonymous_poll
    sign_in @admin

    get :users, params: { poll_id: poll.id, query: "" }

    assert_response :success
    user_ids = JSON.parse(response.body).fetch("users").pluck("id")
    assert_equal poll.anonymous_poll_voters.pluck(:voter_id).sort, user_ids.sort
  end

  test "users action denies a detached anonymous poll participant" do
    poll = create_detached_anonymous_poll
    assert poll.anonymous_poll_voters.exists?(voter_id: @user.id)
    sign_in @user

    get :users, params: { poll_id: poll.id, query: "" }

    assert_response :forbidden
  end

  test "users action denies a signed-out detached anonymous poll viewer" do
    poll = create_detached_anonymous_poll

    get :users, params: { poll_id: poll.id, query: "" }

    assert_response :forbidden
  end

  test "users action denies an ordinary poll participant" do
    sign_in @user

    get :users, params: { poll_id: @poll.id }

    assert_response :forbidden
  end

  test "users action denies a public poll viewer" do
    public_poll = Poll.create!(
      title: 'Public roster poll',
      poll_type: 'proposal',
      topic: discussions(:public_discussion).topic,
      author: @admin,
      poll_option_names: ['Agree', 'Disagree'],
      opening_at: Time.current, closing_at: 5.days.from_now
    )
    public_viewer = users(:alien)
    assert public_viewer.ability.can?(:show, public_poll)
    sign_in public_viewer

    get :users, params: { poll_id: public_poll.id }

    assert_response :forbidden
  end

  test "index does not allow unauthorized users" do
    outsider = User.create!(name: 'Outsider', email: "outsider#{SecureRandom.hex(4)}@example.com",
                            email_verified: true, username: "outsider#{SecureRandom.hex(4)}")
    sign_in outsider
    get :index, params: { poll_id: @poll.id }
    assert_response :forbidden
  end

  test "index does not use a foreign stance to include participant emails" do
    @group.membership_for(@user).update!(admin: true)
    source_poll = PollService.create(params: {
      title: "Email scope source",
      poll_type: "proposal",
      group_id: @group.id,
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: @user)
    source_stance = source_poll.stances.find_by!(participant_id: @user.id)

    hex = SecureRandom.hex(4)
    owner = User.create!(
      name: "Email scope owner",
      email: "email-scope-owner-#{hex}@example.com",
      email_verified: true,
      username: "emailscopeowner#{hex}"
    )
    victim = User.create!(
      name: "Email scope victim",
      email: "email-scope-victim-#{hex}@example.com",
      email_verified: true,
      username: "emailscopevictim#{hex}"
    )
    target_group = Group.create!(
      name: "Email scope target",
      handle: "email-scope-target-#{hex}",
      group_privacy: "secret",
      creator: owner
    )
    Membership.create!(group: target_group, user: owner, admin: true, accepted_at: Time.current)
    Membership.create!(group: target_group, user: @user, admin: false, accepted_at: Time.current)
    Membership.create!(group: target_group, user: victim, admin: false, accepted_at: Time.current)
    target_poll = PollService.create(params: {
      title: "Email scope target poll",
      poll_type: "proposal",
      group_id: target_group.id,
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 1.day.from_now
    }, actor: owner)

    sign_in @user
    get :index, params: {poll_id: target_poll.id, id: source_stance.id}

    assert_response :success
    serialized_victim = JSON.parse(response.body).fetch('users').find { |user| user['id'] == victim.id }
    assert_not_nil serialized_victim
    assert_not serialized_victim.key?('email')
  end

  # -- Revoke actions --

  test "revoke with permission sets revoked_at" do
    voter = User.create!(name: 'Voter', email: "voter#{SecureRandom.hex(4)}@example.com",
                         email_verified: true, username: "voter#{SecureRandom.hex(4)}")
    @group.add_member!(voter)
    stance = @poll.stances.find_by(participant_id: voter.id) ||
             @poll.stances.create!(participant_id: voter.id, latest: true)

    assert_nil stance.reload.revoked_at

    sign_in @admin  # admin
    post :revoke, params: { participant_id: stance.participant_id, poll_id: stance.poll_id }
    assert_response :success
    assert_not_nil stance.reload.revoked_at
  end

  test "revoke without permission returns 403" do
    voter = User.create!(name: 'Voter2', email: "voter2#{SecureRandom.hex(4)}@example.com",
                         email_verified: true, username: "voter2#{SecureRandom.hex(4)}")
    @group.add_member!(voter)
    stance = @poll.stances.find_by(participant_id: voter.id) ||
             @poll.stances.create!(participant_id: voter.id, latest: true)

    outsider = User.create!(name: 'Outsider', email: "outsider2#{SecureRandom.hex(4)}@example.com",
                            email_verified: true, username: "outsider2#{SecureRandom.hex(4)}")

    sign_in outsider
    post :revoke, params: { participant_id: stance.participant_id, poll_id: stance.poll_id }
    assert_response :forbidden
    assert_nil stance.reload.revoked_at
  end

  test "redact with permission sets redacted_at and hides reason in response" do
    sign_in @user
    stance = @poll.stances.find_by(participant_id: @user.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "moderate this"
    }
    post :update, params: { id: stance.id, stance: stance_params }
    assert_response :success

    sign_in @admin
    patch :redact, params: { id: stance.id }
    assert_response :success

    json = JSON.parse(response.body)
    redacted_stance = json['stances'].find { |record| record['id'] == stance.id }
    assert_not_nil stance.reload.redacted_at
    assert_not_nil redacted_stance['redacted_at']
    assert_not redacted_stance.key?('reason')
    assert_not redacted_stance.key?('attachments')
    assert_not redacted_stance.key?('link_previews')
    assert redacted_stance.key?('option_scores')
  end

  test "unredact restores reason visibility" do
    sign_in @user
    stance = @poll.stances.find_by(participant_id: @user.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "restore this"
    }
    post :update, params: { id: stance.id, stance: stance_params }
    assert_response :success

    sign_in @admin
    patch :redact, params: { id: stance.id }
    assert_response :success
    assert_not_nil stance.reload.redacted_at

    patch :unredact, params: { id: stance.id }
    assert_response :success
    assert_nil stance.reload.redacted_at

    json = JSON.parse(response.body)
    restored_stance = json['stances'].find { |s| s['id'] == stance.id }
    assert restored_stance.key?('reason')
  end

  test "unredact without permission returns 403" do
    sign_in @user
    stance = @poll.stances.find_by(participant_id: @user.id)
    stance.update!(redacted_at: Time.zone.now)

    patch :unredact, params: { id: stance.id }
    assert_response :forbidden
    assert_not_nil stance.reload.redacted_at
  end

  test "redact without permission returns 403" do
    sign_in @user
    stance = @poll.stances.find_by(participant_id: @user.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "moderate this"
    }
    post :update, params: { id: stance.id, stance: stance_params }
    assert_response :success

    patch :redact, params: { id: stance.id }
    assert_response :forbidden
    assert_nil stance.reload.redacted_at
  end

  # -- Uncast tests --

  test "uncast sets cast_at to nil for own vote" do
    voter = User.create!(name: 'UncastVoter', email: "uncastvoter#{SecureRandom.hex(4)}@example.com",
                         email_verified: true, username: "uncastvoter#{SecureRandom.hex(4)}")
    @group.add_member!(voter)

    stances = PollService.invite(poll: @poll, actor: @admin, params: { recipient_emails: [voter.email] })
    stance = @poll.stances.latest.find_by(participant_id: voter.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my vote"
    }
    StanceService.update(stance: stance, actor: voter, params: stance_params)
    assert_not_nil stance.reload.cast_at

    sign_in voter
    put :uncast, params: { id: stance.id }
    assert_response :success
    assert_nil @poll.stances.latest.find_by(participant_id: voter.id).cast_at
  end

  test "uncast does not allow uncasting another user's vote" do
    voter = User.create!(name: 'UncastVoter2', email: "uncastvoter2#{SecureRandom.hex(4)}@example.com",
                         email_verified: true, username: "uncastvoter2#{SecureRandom.hex(4)}")
    @group.add_member!(voter)

    PollService.invite(poll: @poll, actor: @admin, params: { recipient_emails: [voter.email] })
    stance = @poll.stances.latest.find_by(participant_id: voter.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my vote"
    }
    StanceService.update(stance: stance, actor: voter, params: stance_params)

    sign_in @admin  # not the voter
    put :uncast, params: { id: stance.id }
    assert_includes [403, 404], response.status
    assert_not_nil stance.reload.cast_at
  end

  test "uncast returns 403 when poll is closed" do
    voter = User.create!(name: 'UncastVoter3', email: "uncastvoter3#{SecureRandom.hex(4)}@example.com",
                         email_verified: true, username: "uncastvoter3#{SecureRandom.hex(4)}")
    @group.add_member!(voter)

    PollService.invite(poll: @poll, actor: @admin, params: { recipient_emails: [voter.email] })
    stance = @poll.stances.latest.find_by(participant_id: voter.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my vote"
    }
    StanceService.update(stance: stance, actor: voter, params: stance_params)
    @poll.update!(closed_at: Time.now)

    sign_in voter
    put :uncast, params: { id: stance.id }
    assert_response :forbidden
  end

  # -- Create tests --

  test "create returns 403 for logged out users" do
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my stance"
    }
    post :create, params: { stance: stance_params }
    assert_response :forbidden
  end

  test "create denies access for non-members" do
    outsider = User.create!(name: 'NonMember', email: "nonmember#{SecureRandom.hex(4)}@example.com",
                            email_verified: true, username: "nonmember#{SecureRandom.hex(4)}")
    sign_in outsider
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my stance"
    }
    post :create, params: { stance: stance_params }
    assert_response :forbidden
  end

  test "create allows group member to vote" do
    sign_in @user
    stance = @poll.stances.find_by(participant_id: @user.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "here is my stance"
    }
    post :update, params: { id: stance.id, stance: stance_params }
    assert_response :success
  end

  test "a voter submitting a stale form is told the poll has closed" do
    sign_in @user
    stance = @poll.stances.latest.find_by!(participant: @user)
    assert @user.can?(:update, stance)
    PollService.close(poll: @poll, actor: @admin)

    patch :update, params: { id: stance.id, stance: {
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }]
    } }

    assert_response :forbidden
    assert_nil stance.reload.cast_at
    assert_empty stance.stance_choices
    assert_equal I18n.t!("errors.voting_closed"), JSON.parse(response.body).fetch("error")
  end

  test "a vote at the deadline reports closure before the closing job runs" do
    sign_in @user

    travel_to @poll.reload.closing_at, with_usec: true do
      post :create, params: { stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }]
      } }
    end

    assert_response :forbidden
    assert_empty @poll.stances.cast
    assert_equal I18n.t!("errors.voting_closed"), JSON.parse(response.body).fetch("error")
  end

  test "editing another voter's stance does not reveal the poll has closed" do
    sign_in @user
    stance = @poll.stances.latest.find_by!(participant: users(:member_normal))
    params = { id: stance.id, stance: { reason: "Change" } }
    patch :update, params: params
    assert_response :forbidden
    denial = JSON.parse(response.body)

    PollService.close(poll: @poll, actor: @admin)
    patch :update, params: params
    assert_response :forbidden
    assert_equal denial, JSON.parse(response.body)
  end

  test "vote without a timeline item returns the saved stance" do
    sign_in @user
    stance = @poll.stances.find_by!(participant_id: @user.id)

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [ { poll_option_id: @poll.poll_options.first.id } ],
        reason: ""
      }
    }

    assert_response :success
    payload = JSON.parse(response.body)
    saved_stance = payload.fetch("stances").find { |record| record["id"] == stance.id }
    assert saved_stance.fetch("cast_at")
    assert_not payload.key?("topic_items")
  end

  test "in-place update returns the existing topic item with the updated stance" do
    sign_in @user
    stance = @poll.stances.find_by!(participant_id: @user.id)
    option = @poll.poll_options.first

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [ { poll_option_id: option.id } ],
        reason: "Initial response"
      }
    }
    assert_response :success
    topic_item = TopicItem.find_by!(itemable: stance, kind: "stance_created")

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [ { poll_option_id: option.id } ],
        reason: "Edited response"
      }
    }

    assert_response :success
    payload = JSON.parse(response.body)
    assert_equal [ topic_item.id ], payload.fetch("topic_items").pluck("id")
    assert_equal "Edited response", payload.fetch("stances").find { |record| record["id"] == stance.id }.fetch("reason")
  end

  test "update requires a reason when disagreeing" do
    @poll.update!(stance_reason_required: "required_for_disagree_or_block")
    stance = @poll.stances.find_by!(participant_id: @user.id)
    disagreement = @poll.poll_options.last
    disagreement.update!(icon: "disagree")
    sign_in @user

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [{poll_option_id: disagreement.id}],
        reason: ""
      }
    }

    assert_response :unprocessable_entity
    assert_nil stance.reload.cast_at
  end

  test "update accepts disagreement with a reason" do
    @poll.update!(stance_reason_required: "required_for_disagree_or_block")
    stance = @poll.stances.find_by!(participant_id: @user.id)
    disagreement = @poll.poll_options.last
    disagreement.update!(icon: "disagree")
    sign_in @user

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [{poll_option_id: disagreement.id}],
        reason: "I have an objection"
      }
    }

    assert_response :success
    assert_equal "I have an objection", @poll.stances.latest.find_by!(participant_id: @user.id).reason
  end

  test "specified_voters_only true prevents group member from voting via create" do
    @poll.update!(specified_voters_only: true)
    new_member = User.create!(name: 'NewMember', email: "newmember#{SecureRandom.hex(4)}@example.com",
                              email_verified: true, username: "newmember#{SecureRandom.hex(4)}")
    @group.add_member!(new_member)
    sign_in new_member
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my stance"
    }
    post :create, params: { stance: stance_params }
    assert_response :forbidden
  end

  test "specified_voters_only true allows poll guest to vote" do
    @poll.update!(specified_voters_only: true)
    guest = User.create!(name: 'PollGuest', email: "pollguest#{SecureRandom.hex(4)}@example.com",
                         email_verified: true, username: "pollguest#{SecureRandom.hex(4)}")
    stance = @poll.stances.create!(participant_id: guest.id, inviter: @admin)
    @poll.add_guest!(guest, @admin)
    sign_in guest
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [{ poll_option_id: @poll.poll_options.first.id }],
      reason: "my stance"
    }
    post :update, params: { id: stance.id, stance: stance_params }
    assert_response :success
  end

  test "validates minimum stance choices for proposals" do
    sign_in @user
    stance = @poll.stances.find_by(participant_id: @user.id)
    stance_params = {
      poll_id: @poll.id,
      stance_choices_attributes: [],
      reason: "empty vote"
    }
    assert_no_difference 'Stance.count' do
      post :update, params: { id: stance.id, stance: stance_params }
    end
    assert_response :unprocessable_entity
  end

  test "rejects contradictory proposal choices and negative scores" do
    sign_in @user
    stance = @poll.stances.find_by!(participant_id: @user.id)

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: @poll.poll_options.map do |option|
          { poll_option_id: option.id, score: option == @poll.poll_options.first ? 1 : -2 }
        end
      }
    }

    assert_response :unprocessable_entity
    assert_nil stance.reload.cast_at
    assert_empty stance.stance_choices
    assert_equal [0, 0], @poll.reload.scores_by_option
  end

  test "rejects duplicate options as invalid ballot input" do
    sign_in @user
    stance = @poll.stances.find_by!(participant_id: @user.id)
    option = @poll.poll_options.first

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [
          { poll_option_id: option.id, score: 1 },
          { poll_option_id: option.id, score: 1 }
        ]
      }
    }

    assert_response :unprocessable_entity
    assert_nil stance.reload.cast_at
    assert_empty stance.stance_choices
    assert_equal [0, 0], @poll.reload.scores_by_option
  end

  test "rejects options belonging to another poll as invalid ballot input" do
    other_poll = PollService.create(params: {
      title: "Other proposal",
      poll_type: "proposal",
      group_id: @group.id,
      poll_option_names: ["Agree", "Disagree"],
      opening_at: Time.current, closing_at: 5.days.from_now
    }, actor: @admin)
    sign_in @user
    stance = @poll.stances.find_by!(participant_id: @user.id)

    post :update, params: {
      id: stance.id,
      stance: {
        poll_id: @poll.id,
        stance_choices_attributes: [
          { poll_option_id: other_poll.poll_options.first.id, score: 1 }
        ]
      }
    }

    assert_response :unprocessable_entity
    assert_nil stance.reload.cast_at
    assert_empty stance.stance_choices
    assert_equal [0, 0], @poll.reload.scores_by_option
  end

  test "anonymous weighted poll users endpoint returns read-only weights and reset_weights is denied" do
    @group.membership_for(@user).update!(weight: BigDecimal("2.75"))
    poll = PollService.create(params: {
      title: "Anonymous weighted voters meta",
      poll_type: "proposal",
      group_id: @group.id,
      anonymous: true,
      weighted_voting: true,
      poll_option_names: %w[Agree Disagree],
      opening_at: Time.current, closing_at: 5.days.from_now
    }, actor: @admin)
    sign_in @admin

    get :users, params: { poll_id: poll.id }
    assert_response :success
    meta = JSON.parse(response.body).fetch("meta")
    assert_nil meta["stance_ids_by_user_id"]
    assert_equal "2.75", meta.fetch("weights_by_user_id").fetch(@user.id.to_s)

    patch :reset_weights, params: { poll_id: poll.id, mode: "value", weight: "1" }
    assert_response :forbidden
    assert_equal BigDecimal("2.75"), poll.anonymous_poll_voters.find_by!(voter: @user).weight
  end

  test "users meta gates anonymous voter weights to poll admins and self" do
    @group.update!(members_can_raise_motions: true)
    @group.membership_for(@admin).update!(weight: BigDecimal("9.5"))
    @group.membership_for(@user).update!(weight: BigDecimal("2.75"))
    discussion = DiscussionService.create(params: { group_id: @group.id, title: "Admin thread" }, actor: @admin)
    poll = PollService.create(
      params: {
        title: "Inline anonymous weighted poll",
        poll_type: "proposal",
        topic_id: discussion.topic_id,
        anonymous: true,
        weighted_voting: true,
        poll_option_names: [ "Agree", "Disagree" ],
        closing_at: 5.days.from_now
      },
      actor: @user
    )

    # Non-admin poll author can list voters, but sees only their own weight.
    sign_in @user
    get :users, params: { poll_id: poll.id }
    assert_response :success
    weights = JSON.parse(response.body).dig("meta", "weights_by_user_id")
    assert_equal "2.75", weights[@user.id.to_s]
    assert_nil weights[@admin.id.to_s]

    # Group/thread admin sees all voters' weights.
    sign_in @admin
    get :users, params: { poll_id: poll.id }
    assert_response :success
    admin_weights = JSON.parse(response.body).dig("meta", "weights_by_user_id")
    assert_equal "2.75", admin_weights[@user.id.to_s]
    assert_equal "9.5", admin_weights[@admin.id.to_s]
  end

  test "index blocks email and LIKE wildcard probes for logged-out visitors, guests, and non-admins" do
    victim = User.create!(
      name: "Vera Voter",
      username: "veravoter",
      email: "voter.secret@confidential.example.org",
      email_verified: true
    )
    public_group = groups(:public_group)
    public_group.add_admin!(@admin)
    public_group.add_member!(@user, inviter: @admin)
    public_group.add_member!(victim, inviter: @admin)
    public_poll = PollService.create(
      params: {
        title: "Public stance search poll",
        poll_type: "proposal",
        group_id: public_group.id,
        private: false,
        poll_option_names: ["Agree", "Disagree"],
        opening_at: Time.current,
        closing_at: 2.days.from_now
      },
      actor: @admin
    )

    # Logged-out visitor on a public poll cannot probe by email or wildcards.
    sign_out @admin
    [ "%@confidential.example.org", "voter.secret", victim.email, "_oter%" ].each do |probe|
      get :index, params: { poll_id: public_poll.id, name: probe }
      assert_response :success
      assert_empty response.parsed_body.fetch("stances"), "expected no match for signed-out probe #{probe.inspect}"
    end

    get :index, params: { poll_id: public_poll.id, name: "Vera" }
    assert_response :success
    assert_includes response.parsed_body.fetch("stances").pluck("participant_id"), victim.id

    # Non-admin member cannot probe by email either.
    sign_in @user
    get :index, params: { poll_id: public_poll.id, name: "voter.secret" }
    assert_response :success
    assert_empty response.parsed_body.fetch("stances")

    # Poll admin can still search by email prefix, with LIKE wildcards escaped.
    sign_in @admin
    get :index, params: { poll_id: public_poll.id, name: "voter.secret" }
    assert_response :success
    assert_includes response.parsed_body.fetch("stances").pluck("participant_id"), victim.id

    get :index, params: { poll_id: public_poll.id, name: "%@confidential.example.org" }
    assert_response :success
    assert_empty response.parsed_body.fetch("stances")
  end

  test "poll creators, moderators, and group admins only see emails of accepted members in groups they administer" do
    hex = SecureRandom.hex(4)
    victim = User.create!(
      name: "Group Peer #{hex}",
      username: "grouppeer#{hex}",
      email: "grouppeer.secret.#{hex}@confidential.example.org",
      email_verified: true
    )
    external_guest = User.create!(
      name: "External Guest #{hex}",
      username: "extguest#{hex}",
      email: "extguest.secret.#{hex}@confidential.example.org",
      email_verified: true
    )
    @group.add_member!(victim, inviter: @admin)
    @group.update!(members_can_raise_motions: true)

    member_poll = PollService.create(
      params: {
        title: "Member authored poll #{hex}",
        poll_type: "proposal",
        group_id: @group.id,
        specified_voters_only: false,
        poll_option_names: [ "Agree", "Disagree" ],
        opening_at: Time.current,
        closing_at: 2.days.from_now
      },
      actor: @user
    )
    PollService.invite(poll: member_poll, actor: @admin, params: { recipient_emails: [ external_guest.email ] })

    # Ordinary member who authored the poll (thread/poll admin) and group moderator cannot see or prefix-search peer emails.
    [ @user, users(:moderator) ].each do |non_admin|
      sign_in non_admin
      get :index, params: { poll_id: member_poll.id }
      assert_response :success
      refute_includes response.body, victim.email
      refute_includes response.body, external_guest.email

      get :index, params: { poll_id: member_poll.id, name: "grouppeer.secret.#{hex}" }
      assert_response :success
      assert_empty response.parsed_body.fetch("stances")

      get :users, params: { poll_id: member_poll.id }
      assert_response :success
      refute_includes response.body, victim.email
      refute_includes response.body, external_guest.email

      get :users, params: { poll_id: member_poll.id, query: "grouppeer.secret.#{hex}" }
      assert_response :success
      assert_empty response.parsed_body.fetch("users")
    end

    # Group admin sees accepted group member emails, but not verified external guest voter emails.
    sign_in @admin
    get :users, params: { poll_id: member_poll.id }
    assert_response :success
    users_by_id = response.parsed_body.fetch("users").index_by { |u| u["id"] }
    assert_equal victim.email, users_by_id.fetch(victim.id).fetch("email")
    refute users_by_id.fetch(external_guest.id).key?("email")
    refute_includes response.body, external_guest.email

    get :users, params: { poll_id: member_poll.id, query: "extguest.secret.#{hex}" }
    assert_response :success
    assert_empty response.parsed_body.fetch("users")
  end

  private

  def create_detached_anonymous_poll
    PollService.create(
      params: {
        title: "Detached anonymous poll",
        poll_type: "proposal",
        group_id: @group.id,
        anonymous: true,
        poll_option_names: ["Agree", "Disagree"],
        opening_at: Time.current, closing_at: 5.days.from_now
      },
      actor: @admin
    )
  end

end
