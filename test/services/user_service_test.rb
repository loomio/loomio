require 'test_helper'

class UserServiceTest < ActiveSupport::TestCase
  inline_jobs "deactivates the user",
              "deactivation revokes mobile devices",
              "redacts user and removes personally identifying information",
              "redaction removes mobile credentials",
              "reactivation restores voting in open polls"
  setup do
    @user = users(:user)
    @group = groups(:group)
    @original_disable_edit_user_profile = ENV['LOOMIO_DISABLE_EDIT_USER_PROFILE']
    @original_sso_force_user_attrs = ENV['LOOMIO_SSO_FORCE_USER_ATTRS']
    @original_default_onboarding_group_id = ENV.delete('DEFAULT_ONBOARDING_GROUP_ID')
  end

  teardown do
    ENV['LOOMIO_DISABLE_EDIT_USER_PROFILE'] = @original_disable_edit_user_profile
    ENV['LOOMIO_SSO_FORCE_USER_ATTRS'] = @original_sso_force_user_attrs
    ENV['DEFAULT_ONBOARDING_GROUP_ID'] = @original_default_onboarding_group_id
  end

  test "new users join the configured onboarding group when account completion supplies a name" do
    ENV['DEFAULT_ONBOARDING_GROUP_ID'] = @group.id.to_s

    user = UserService.create(params: { email: 'onboarding-user@example.com' })
    UserService.update(user: user, actor: user, params: { name: 'Onboarding User', legal_accepted: true })

    membership = Membership.find_by!(group: @group, user: user)
    assert membership.accepted_at
    refute membership.admin?
  end

  test "invited placeholder users join the configured onboarding group when registration completes" do
    invited_user = User.create!(email: 'invited-onboarding-user@example.com')
    ENV['DEFAULT_ONBOARDING_GROUP_ID'] = @group.id.to_s

    user = UserService.create(params: { email: invited_user.email })
    UserService.update(user: user, actor: user, params: { name: 'Invited Onboarding User', legal_accepted: true })

    assert_equal invited_user, user
    assert Membership.exists?(group: @group, user: user, accepted_at: ...Time.current)
  end

  test "deactivates the user" do
    new_user = User.create!(
      name: 'Deactivate Test',
      email: 'deactivate@example.com',
      email_verified: true,
      username: 'deactivatetest'
    )

    UserService.deactivate(user: new_user, actor: new_user)

    assert_not_nil new_user.reload.deactivated_at
  end

  test "reactivation restores voting in open polls" do
    admin = users(:admin)
    member = User.create!(name: "Returning member", email: "returning-#{SecureRandom.hex(4)}@example.com", email_verified: true)
    @group.add_member!(member)
    poll_params = -> { { title: "Poll #{SecureRandom.hex(4)}", poll_type: "proposal", poll_option_names: [ "Agree", "Disagree" ], opening_at: Time.current, closing_at: 3.days.from_now, group_id: @group.id } }
    voted_poll = PollService.create(params: poll_params.call, actor: admin)
    removed_poll = PollService.create(params: poll_params.call, actor: admin)
    removed_poll.stances.latest.find_by!(participant_id: member.id).update!(revoked_at: 1.day.ago, revoker_id: admin.id)

    UserService.deactivate(user: member, actor: member)
    assert_not member.reload.can?(:vote_in, voted_poll.reload)
    new_poll = PollService.create(params: poll_params.call, actor: admin)

    UserService.reactivate(member.id)

    member.reload
    assert member.can?(:vote_in, voted_poll.reload), "stance revoked by deactivation is restored"
    assert member.can?(:vote_in, new_poll.reload), "poll started while deactivated gives a stance"
    assert_not member.can?(:vote_in, removed_poll.reload), "stance an admin removed stays revoked"
  end

  test "deactivation revokes mobile devices" do
    device = @user.mobile_devices.create!(name: "Test iPhone", last_seen_at: Time.current)

    UserService.deactivate(user: @user, actor: @user)

    assert device.reload.revoked_at
  end

  test "deactivation does not change email address" do
    new_user = User.create!(
      name: 'Deactivate Test 2',
      email: 'deactivate2@example.com',
      email_verified: true,
      username: 'deactivatetest2'
    )
    email = new_user.email

    UserService.deactivate(user: new_user, actor: new_user)

    assert_equal email, new_user.reload.email
  end

  test "redacts user and removes personally identifying information" do
    discussion = discussions(:discussion)

    email = @user.email
    user_id = @user.id
    api_key = @user.api_key
    unsubscribe_token = @user.unsubscribe_token

    UserService.redact(user: @user, actor: @user)

    @user.reload

    # Verify deactivation
    assert_not_nil @user.deactivated_at

    # Verify PII removed
    assert_nil @user.email
    assert_nil @user[:name]
    assert_nil @user.username
    assert_nil @user.avatar_initials
    assert_nil @user.country
    assert_nil @user.region
    assert_nil @user.city
    assert_nil @user.current_sign_in_ip
    assert_nil @user.last_sign_in_ip
    assert_nil @user.password_digest
    assert_nil @user.detected_locale
    assert_nil @user.legal_accepted_at

    # Verify empty strings
    assert_equal '', @user.short_bio
    assert_equal '', @user.location

    # Verify false booleans
    assert_equal false, @user.email_newsletter
    assert_equal false, @user.email_verified

    # Verify required tokens remain present but are rotated
    assert_not_nil @user.api_key
    assert_not_nil @user.email_api_key
    assert_not_nil @user.secret_token
    assert_not_nil @user.unsubscribe_token
    refute_equal api_key, @user.api_key
    refute_equal unsubscribe_token, @user.unsubscribe_token

    # Verify email_sha256 is set
    assert_equal Digest::SHA256.hexdigest(email), @user.email_sha256

    # Verify versions removed
    assert_equal 0, PaperTrail::Version.where(item_type: 'User', item_id: user_id).count
  end

  test "redaction removes mobile credentials" do
    device = @user.mobile_devices.create!(name: "Test iPhone", last_seen_at: Time.current)
    registration = device.create_mobile_push_registration!(
      registration_id: SecureRandom.uuid,
      delivery_key_ciphertext: Mobile::RelayCredentialCipher.encrypt(SecureRandom.urlsafe_base64(32, false))
    )
    deleted_registration_id = nil

    Mobile::RelayService.stub(:delete!, ->(registration:) do
      deleted_registration_id = registration.registration_id
      true
    end) do
      UserService.redact(user: @user, actor: @user)
    end

    refute MobileDevice.exists?(device.id)
    assert_equal registration.registration_id, deleted_registration_id
  end

  test "changing a password revokes mobile devices" do
    device = @user.mobile_devices.create!(name: "Test iPhone", last_seen_at: Time.current)

    UserService.update(
      user: @user,
      actor: @user,
      params: { password: "a-new-secure-password", password_confirmation: "a-new-secure-password" }
    )

    assert device.reload.revoked_at
  end

  test "verifies email if unique" do
    new_user = User.create!(
      name: 'Unverified User',
      email: 'unverified-verify@example.com',
      email_verified: false,
      username: 'unverifiedverify'
    )

    verified_user = UserService.verify(user: new_user)

    assert_equal true, verified_user.email_verified
  end

  test "verify returns user if already verified" do
    verified_user = UserService.verify(user: @user)

    assert_equal true, verified_user.email_verified
  end

  test "disable edit user profile setting is presence-based and allows local fields" do
    ENV['LOOMIO_DISABLE_EDIT_USER_PROFILE'] = '0'
    original_name = @user.name
    original_email = @user.email
    original_username = @user.username
    original_avatar_kind = @user.avatar_kind

    UserService.update(
      user: @user,
      actor: @user,
      params: {
        name: 'Managed Name',
        email: "managed#{SecureRandom.hex(4)}@example.com",
        username: "managed#{SecureRandom.hex(4)}",
        avatar_kind: 'uploaded',
        short_bio: 'Local introduction',
        location: 'Local place'
      }
    )

    @user.reload
    assert_equal original_name, @user.name
    assert_equal original_email, @user.email
    assert_equal original_username, @user.username
    assert_equal original_avatar_kind, @user.avatar_kind
    assert_equal 'Local introduction', @user.short_bio
    assert_equal 'Local place', @user.location
  end
end
