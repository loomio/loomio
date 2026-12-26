require 'test_helper'

class Api::V1::TopicReadersControllerTest < ActionController::TestCase
  setup do
    @admin = users(:admin)
    @user = users(:user)
    @alien = users(:alien)
    @group = groups(:group)
    @discussion = discussions(:discussion)
    ActionMailer::Base.deliveries.clear
  end

  test "index serializes the filtered collection" do
    @discussion.topic.add_guest!(@alien, @admin)
    sign_in @admin

    get :index, params: { topic_id: @discussion.topic_id }

    assert_response :success
    reader_ids = JSON.parse(response.body).fetch('topic_readers').pluck('id')
    assert_includes reader_ids, TopicReader.find_by!(topic: @discussion.topic, user: @alien).id
  end

  test "index pages active readers newest first and counts matching readers" do
    topic = @discussion.topic
    topic.add_guest!(@alien, @admin)
    newest = TopicReader.find_by!(topic: topic, user: @alien)
    sign_in @admin

    get :index, params: {topic_id: topic.id, active_only: 1, per: 1, from: 0}
    first = JSON.parse(response.body)
    assert_response :success
    assert_equal newest.id, first.fetch('topic_readers').first.fetch('id')
    assert_operator first.fetch('meta').fetch('total'), :>, 1

    newest.update!(revoked_at: Time.current, revoker_id: @admin.id)
    get :index, params: {topic_id: topic.id, active_only: 1, per: 1, from: 0}
    active = JSON.parse(response.body)
    assert_equal first.fetch('meta').fetch('total') - 1, active.fetch('meta').fetch('total')
    assert_not_equal newest.id, active.fetch('topic_readers').first.fetch('id')

    get :index, params: {topic_id: topic.id, per: 1, from: 0}
    assert_response :success
    assert_equal newest.id, response.parsed_body.fetch('topic_readers').first.fetch('id')
  end

  test "reader emails are exposed only to group admins of accepted members and inviters of unverified guests" do
    %i[discussion_topic direct_topic].each do |fixture|
      %i[guest_normal guest_admin_normal].each do |role|
        actor = users(role)
        sign_in actor
        get :index, params: {topic_id: topics(fixture).id, per: 50}

        assert_response :success
        serialized = response.parsed_body.fetch('users').index_by { |user| user.fetch('id') }
        assert_equal actor.email, serialized.fetch(actor.id).fetch('email')
        other = serialized.fetch(users(:guest_loud).id)
        refute other.key?('email')
        refute_includes response.body, users(:guest_loud).email
      end
    end

    # Group admin sees accepted group members' emails on the thread, not verified external guests' emails.
    sign_in @admin
    get :index, params: {topic_id: topics(:discussion_topic).id, per: 50}
    assert_response :success
    serialized = response.parsed_body.fetch('users').index_by { |user| user.fetch('id') }
    assert_equal users(:reader_loud).email, serialized.fetch(users(:reader_loud).id).fetch('email')
    refute serialized.fetch(users(:guest_loud).id).key?('email')
    refute serialized.fetch(users(:former_member_guest).id).key?('email')
    refute_includes response.body, "\"#{users(:guest_loud).email}\""

    # Direct thread creator cannot expose a verified co-member's or an unverified pending invitee's email
    # by adding them to a direct thread.
    hex = SecureRandom.hex(4)
    verified_peer = User.create!(
      name: "Peer Reader #{hex}",
      username: "peerreader#{hex}",
      email: "peer.reader.#{hex}@confidential.example.org",
      email_verified: true
    )
    unverified_guest = User.create!(
      email: "unverified.guest.#{hex}@example.org",
      username: "unvguest#{hex}",
      email_verified: false
    )
    @group.add_member!(verified_peer, inviter: @admin)
    Membership.create!(group: @group, user: unverified_guest, inviter: @admin, accepted_at: nil)
    direct = DiscussionService.create(params: { title: "Direct reader test #{hex}" }, actor: @user)
    direct.topic.add_guest!(verified_peer, @user)
    direct.topic.add_guest!(unverified_guest, @user)

    sign_in @user
    get :index, params: {topic_id: direct.topic_id, per: 50}
    assert_response :success
    direct_users = response.parsed_body.fetch('users').index_by { |user| user.fetch('id') }
    refute direct_users.fetch(verified_peer.id).key?('email')
    refute direct_users.fetch(unverified_guest.id).key?('email')
    refute_includes response.body, unverified_guest.email

    [ "peer.reader.#{hex}", "unverified.guest.#{hex}" ].each do |probe|
      get :index, params: {topic_id: direct.topic_id, query: probe}
      assert_response :success
      assert_empty response.parsed_body.fetch('topic_readers')
    end
  end

  test "index does not reveal private thread members to an unrelated user" do
    sign_in @alien

    get :index, params: {topic_id: @discussion.topic_id, active_only: 1, per: 50}

    assert_response :forbidden
  end

  # -- make_admin --

  test "make_admin with permission makes user admin of topic" do
    @discussion.topic.add_guest!(@alien, @admin)
    reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)

    sign_in @admin
    post :make_admin, params: { id: reader.id }
    assert_response :success
    assert reader.reload.admin
    assert_equal reader.id, response.parsed_body.fetch('topic_readers').first.fetch('id')
    assert_equal true, response.parsed_body.fetch('topic_readers').first.fetch('admin')
  end

  test "make_admin denied for non-admin" do
    @discussion.topic.add_guest!(@alien, @admin)
    reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)

    sign_in @user
    post :make_admin, params: { id: reader.id }
    assert_response :forbidden
    assert_not reader.reload.admin
  end

  # -- remove_admin --

  test "remove_admin with permission removes admin from topic" do
    @discussion.topic.add_guest!(@alien, @admin)
    reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)
    reader.update!(admin: true)

    sign_in @admin
    post :remove_admin, params: { id: reader.id }
    assert_response :success
    assert_not reader.reload.admin
    assert_equal reader.id, response.parsed_body.fetch('topic_readers').first.fetch('id')
    assert_equal false, response.parsed_body.fetch('topic_readers').first.fetch('admin')
  end

  test "remove_admin denied for non-admin" do
    @discussion.topic.add_guest!(@alien, @admin)
    reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)
    reader.update!(admin: true)

    sign_in @user
    post :remove_admin, params: { id: reader.id }
    assert_response :forbidden
    assert reader.reload.admin
  end

  # -- revoke --

  test "revoke with permission revokes guest" do
    @discussion.topic.add_guest!(@alien, @admin)
    reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)
    assert reader.guest
    assert_nil reader.revoked_at

    sign_in @admin
    post :revoke, params: { id: reader.id }
    assert_response :success
    assert_not_nil reader.reload.revoked_at
    assert_equal @admin.id, reader.revoker_id
    assert_equal reader.id, response.parsed_body.fetch('topic_readers').first.fetch('id')
    assert_not_nil response.parsed_body.fetch('topic_readers').first.fetch('revoked_at')
  end

  test "revoke denied for non-admin" do
    @discussion.topic.add_guest!(@alien, @admin)
    reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)

    sign_in @user
    post :revoke, params: { id: reader.id }
    assert_response :forbidden
    assert_nil reader.reload.revoked_at
  end

  test "revoke denied for non-guest reader" do
    reader = TopicReader.for(user: @user, topic: @discussion.topic)
    reader.save!
    assert_not reader.guest

    sign_in @admin
    post :revoke, params: { id: reader.id }
    assert_response :forbidden
    assert_nil reader.reload.revoked_at
  end

  # -- topic admin (not group admin) managing guests --

  test "topic admin can make guest admin" do
    # Make @user a topic admin (not group admin)
    topic_admin_reader = TopicReader.for(user: @user, topic: @discussion.topic)
    topic_admin_reader.update!(admin: true)

    @discussion.topic.add_guest!(@alien, @admin)
    guest_reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)

    sign_in @user
    post :make_admin, params: { id: guest_reader.id }
    assert_response :success
    assert guest_reader.reload.admin
  end

  test "topic admin can revoke guest" do
    topic_admin_reader = TopicReader.for(user: @user, topic: @discussion.topic)
    topic_admin_reader.update!(admin: true)

    @discussion.topic.add_guest!(@alien, @admin)
    guest_reader = TopicReader.find_by(topic: @discussion.topic, user: @alien)

    sign_in @user
    post :revoke, params: { id: guest_reader.id }
    assert_response :success
    assert_not_nil guest_reader.reload.revoked_at
  end

  test "index blocks email and LIKE wildcard probes for guests, logged-out visitors, and non-admins" do
    victim = User.create!(
      name: "Vera Victim",
      username: "veravictim",
      email: "secret.handle@confidential.example.org",
      email_verified: true
    )
    @group.add_member!(victim, inviter: @admin)
    TopicReader.for(user: victim, topic: @discussion.topic).save!
    @discussion.topic.add_guest!(@alien, @admin)

    # Guest on a private thread cannot match by email prefix, exact email, or LIKE wildcards.
    sign_in @alien
    [ "%@confidential.example.org", "secret.handle", victim.email, "_ecret%" ].each do |probe|
      get :index, params: { topic_id: @discussion.topic_id, query: probe }
      assert_response :success
      assert_empty response.parsed_body.fetch("topic_readers"), "expected no match for guest probe #{probe.inspect}"
    end

    get :index, params: { topic_id: @discussion.topic_id, query: "Vera" }
    assert_response :success
    assert_includes response.parsed_body.fetch("topic_readers").pluck("user_id"), victim.id

    # Topic admin can still search by email prefix, while LIKE wildcards are escaped.
    sign_in @admin
    get :index, params: { topic_id: @discussion.topic_id, query: "secret.handle" }
    assert_response :success
    assert_includes response.parsed_body.fetch("topic_readers").pluck("user_id"), victim.id

    get :index, params: { topic_id: @discussion.topic_id, query: "%@confidential.example.org" }
    assert_response :success
    assert_empty response.parsed_body.fetch("topic_readers")

    # Logged-out visitor on a public thread cannot match by email or LIKE wildcards.
    public_group = groups(:public_group)
    public_group.add_admin!(@admin)
    public_group.add_member!(victim, inviter: @admin)
    public_discussion = DiscussionService.create(
      params: { title: "Public thread", description: "Public body", group_id: public_group.id, private: false },
      actor: @admin
    )
    TopicReader.for(user: victim, topic: public_discussion.topic).save!

    sign_out @admin
    [ "%@confidential.example.org", "secret.handle", victim.email ].each do |probe|
      get :index, params: { topic_id: public_discussion.topic_id, query: probe }
      assert_response :success
      assert_empty response.parsed_body.fetch("topic_readers"), "expected no match for signed-out probe #{probe.inspect}"
    end

    get :index, params: { topic_id: public_discussion.topic_id, query: "Vera" }
    assert_response :success
    assert_includes response.parsed_body.fetch("topic_readers").pluck("user_id"), victim.id
  end
end
