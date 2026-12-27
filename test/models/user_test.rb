require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test "parent members can browse public and parent-visible subgroups without inheriting secret groups" do
    subgroup = groups(:parent_join_subgroup)
    subgroup.parent.update!(group_privacy: 'closed')
    parent_roles = %i[admin member_normal reader_normal member_guest_loud]
    outsider_roles = %i[alien guest_normal non_guest_loud former_member_loud former_member_guest]

    %w[open closed parent_members secret].each do |privacy|
      subgroup.update!(group_privacy: privacy)
      (parent_roles + outsider_roles).each do |role|
        ids = users(role).browseable_group_ids
        expected = parent_roles.include?(role) && privacy != 'secret'
        assert_equal expected, ids.include?(subgroup.id), "#{role}, #{privacy}"
        assert_not_includes ids, groups(:public_group).id
      end
      assert_empty LoggedOutUser.new.browseable_group_ids
    end
  end

  setup do
    @user = users(:user)
    @admin = users(:admin)
    @discussion = discussions(:discussion)
    @group = groups(:group)
  end

  test "deleting a user removes the topics they started and their polls in other threads" do
    author = User.create!(name: 'Spammer', email: "spammer#{SecureRandom.hex(4)}@example.com", email_verified: true)
    @group.add_member!(author)
    poll_params = { poll_type: 'proposal', poll_option_names: %w[Agree Disagree], closing_at: 3.days.from_now, group_id: @group.id }
    thread = DiscussionService.create(params: { title: 'Their thread', group_id: @group.id, private: true }, actor: author)
    standalone = PollService.create(params: poll_params.merge(title: 'Their poll'), actor: author)
    in_other_thread = PollService.create(params: poll_params.merge(title: 'Their reply poll', topic_id: @discussion.topic_id), actor: author)

    DestroyUserWorker.perform_now(author.id)

    assert_not Topic.exists?(thread.topic_id)
    assert_not Discussion.exists?(thread.id)
    assert_not Topic.exists?(standalone.topic_id)
    assert_not Poll.exists?(standalone.id)
    assert_not Poll.exists?(in_other_thread.id)
    assert Topic.exists?(@discussion.topic_id)
  end

  test 'browseable group IDs are collections for members and signed-out users' do
    ids = users(:member_normal).browseable_group_ids
    assert_includes ids, groups(:group).id
    assert_not_includes ids, groups(:alien_group).id
    assert_empty LoggedOutUser.new.browseable_group_ids
  end

  test "active? matches the active scope and logged-out users are inactive" do
    assert @user.active?
    assert_not @user.deactivated?
    assert_includes User.active, @user

    @user.update!(deactivated_at: Time.current)

    assert_not @user.active?
    assert @user.deactivated?
    assert_not_includes User.active, @user
    assert_not LoggedOutUser.new.active?
    assert_not LoggedOutUser.new.deactivated?
  end

  test "terms acceptance is deferred for previously active accounts until enabled" do
    terms_url_before = ENV['TERMS_URL']
    enforce_before = ENV.delete('LOOMIO_ENFORCE_TERMS_FOR_EXISTING_USERS')
    ENV['TERMS_URL'] = 'https://example.com/terms'

    newcomer = User.new(email: 'new-terms-user@example.com')
    returning = User.new(email: 'returning-terms-user@example.com', current_sign_in_at: 1.week.ago)
    previously_seen = User.new(email: 'seen-terms-user@example.com', last_seen_at: 1.week.ago)

    assert_predicate newcomer, :legal_acceptance_required?
    assert_not_predicate returning, :legal_acceptance_required?
    assert_not_predicate previously_seen, :legal_acceptance_required?
    assert_not_predicate LoggedOutUser.new, :legal_acceptance_required?

    ENV['LOOMIO_ENFORCE_TERMS_FOR_EXISTING_USERS'] = '1'
    assert_predicate returning, :legal_acceptance_required?
    assert_predicate previously_seen, :legal_acceptance_required?

    ENV['LOOMIO_ENFORCE_TERMS_FOR_EXISTING_USERS'] = '0'
    assert_predicate returning, :legal_acceptance_required?

    returning.legal_accepted_at = Time.current
    assert_not_predicate returning, :legal_acceptance_required?
  ensure
    restore_env('TERMS_URL', terms_url_before)
    restore_env('LOOMIO_ENFORCE_TERMS_FOR_EXISTING_USERS', enforce_before)
  end

  # Password validations
  test "accepts a good password with confirmation" do
    user = User.new(
      name: "New User",
      email: "newuser_#{SecureRandom.hex(4)}@test.com",
      password: "a_good_password",
      password_confirmation: "a_good_password"
    )
    assert user.valid?
  end

  test "fails if password confirmation does not match" do
    user = User.new(
      name: "New User",
      email: "newuser_#{SecureRandom.hex(4)}@test.com",
      password: "a_good_password",
      password_confirmation: "not_the_same"
    )
    assert_not user.valid?
  end

  test "requires password to be at least 8 characters long" do
    user = User.new(
      name: "New User",
      email: "newuser_#{SecureRandom.hex(4)}@test.com",
      password: "PSWD",
      password_confirmation: "PSWD"
    )
    assert_not user.valid?
  end

  test "new users default to a daily digest and normal delivery volumes" do
    user = User.create!(
      name: "Default Notifications User",
      email: "default-notifications-#{SecureRandom.hex(4)}@test.com",
      email_verified: true,
      password: "a_good_password"
    )

    assert_equal 7, user.email_catch_up_day
    assert_predicate user, :email_default_normal?
    assert_predicate user, :push_default_normal?
  end

  test "new records are still assigned tokens on initialization" do
    user = User.new(name: "Token User", email: "token_#{SecureRandom.hex(4)}@test.com")
    assert user.new_record?
    assert_not_nil user.api_key
    assert_not_nil user.email_api_key
    assert_not_nil user.unsubscribe_token
  end

  test "invitation rate limiting is disabled when no limits are configured" do
    trial_limit = ENV.delete('TRIAL_INVITATIONS_RATE_LIMIT')
    paid_limit = ENV.delete('PAID_INVITATIONS_RATE_LIMIT')

    @user.stub(:is_paying?, -> { flunk('subscription state was checked') }) do
      assert_nil @user.invitations_rate_limit
    end
  ensure
    restore_env('TRIAL_INVITATIONS_RATE_LIMIT', trial_limit)
    restore_env('PAID_INVITATIONS_RATE_LIMIT', paid_limit)
  end

  test "invitation rate limits come from the environment" do
    trial_limit = ENV['TRIAL_INVITATIONS_RATE_LIMIT']
    paid_limit = ENV['PAID_INVITATIONS_RATE_LIMIT']
    ENV['TRIAL_INVITATIONS_RATE_LIMIT'] = '123'
    ENV['PAID_INVITATIONS_RATE_LIMIT'] = '456'

    @user.stub(:is_paying?, false) do
      assert_equal 123, @user.invitations_rate_limit
    end
    @user.stub(:is_paying?, true) do
      assert_equal 456, @user.invitations_rate_limit
    end
  ensure
    restore_env('TRIAL_INVITATIONS_RATE_LIMIT', trial_limit)
    restore_env('PAID_INVITATIONS_RATE_LIMIT', paid_limit)
  end

  test "disabled paid groups do not make a user paying" do
    @group.update!(subscription: Subscription.create!(plan: "standard", state: "active"))
    assert_predicate @user, :is_paying?

    @group.subscription.update!(state: "on_hold")

    assert_not_predicate @user.reload, :is_paying?
  end

  # Regression for the Sentry error from Api::V1::SessionsController#create:
  # loading a persisted user whose token columns are NULL used to dirty the
  # record via initialized_with_token, then increment_failed_attempts! /
  # with_lock raised "Locking a record with unpersisted changes is not
  # supported." The migration backfills NULLs and adds NOT NULL constraints,
  # so every persisted user now has a real token and loads clean.
  test "increment_failed_attempts! does not raise for a loaded user" do
    user = User.create!(
      name: "Failed Login User",
      email: "failedlogin_#{SecureRandom.hex(4)}@test.com",
      email_verified: true,
      password: "s3curepassword123"
    )
    reloaded = User.find(user.id)

    assert_nothing_raised { reloaded.increment_failed_attempts! }
    assert_equal 1, User.find(user.id).failed_attempts
  end

  test "no persisted users have null token columns" do
    User.find_each do |user|
      assert_not_nil user.api_key, "user #{user.id} has null api_key"
      assert_not_nil user.email_api_key, "user #{user.id} has null email_api_key"
      assert_not_nil user.unsubscribe_token, "user #{user.id} has null unsubscribe_token"
    end
  end

  test "only requires password to be valid when being updated" do
    @user.password = 'qwerty123'
    @user.save!(validate: false)
    reloaded = User.find(@user.id)
    reloaded.save!
    assert_equal 0, reloaded.errors[:password].size
  end

  test "accepts any valid password" do
    @user.password = 'hey_this_is_fairly_complex'
    @user.password_confirmation = 'hey_this_is_fairly_complex'
    assert @user.save!
  end

  # Username validations
  test "requires username contain no whitespace" do
    @user.username = 'user name'
    @user.valid?
    assert @user.errors[:username].any?
  end

  test "requires username not have special characters" do
    %w[username? username/ user.name].each do |bad_username|
      @user.username = bad_username
      @user.valid?
      assert @user.errors[:username].any?, "Expected errors for username '#{bad_username}'"
    end
  end

  test "allows underscores and internal hyphens in usernames" do
    %w[user_name user-name user_name-part].each do |username|
      @user.username = username
      assert @user.valid?, "Expected '#{username}' to be valid"
    end
  end

  test "does not allow leading, trailing, or repeated hyphens in usernames" do
    %w[-username username- user--name].each do |username|
      @user.username = username
      assert_not @user.valid?, "Expected '#{username}' to be invalid"
    end
  end

  test "requires username is lower case" do
    @user.username = 'USERNAME'
    @user.valid?
    assert @user.errors[:username].any?
  end

  # Gravatar/avatar
  test "new accounts default to initials without a Gravatar lookup in production" do
    user = User.new(
      name: "Gravatar User",
      email: "gravatar_#{SecureRandom.hex(4)}@test.com"
    )
    Rails.stub(:env, ActiveSupport::EnvironmentInquirer.new('production')) { user.save! }
    assert_equal "initials", user.avatar_kind
    assert_nil user.thumb_url
    assert_not_requested :any, /gravatar\.com/
  end

  test "missing uploaded avatars fall back to initials without a Gravatar lookup" do
    @user.update!(avatar_kind: 'uploaded')

    Rails.stub(:env, ActiveSupport::EnvironmentInquirer.new('production')) do
      assert_nil @user.avatar_url
    end

    assert_equal 'initials', @user.reload.avatar_kind
    assert_not_requested :any, /gravatar\.com/
  end

  test "existing Gravatar selections survive account updates" do
    @user.update!(avatar_kind: 'gravatar')
    @user.update!(name: 'Updated Name')

    assert_equal 'gravatar', @user.reload.avatar_kind
    assert_match %r{\Ahttps://secure\.gravatar\.com/avatar/}, @user.thumb_url
    assert_not_requested :any, /gravatar\.com/
  end

  test "email can have an apostrophe" do
    user = User.new(email: "mr.d'arcy@gumby.com")
    user.valid?
    assert_equal 0, user.errors[:email].size
  end

  # Associations
  test "has many groups" do
    assert_includes @user.groups, @group
  end

  test "has many adminable_groups" do
    assert_includes @admin.adminable_groups, @group
  end

  test "has many admin memberships" do
    assert_includes @admin.admin_memberships, memberships(:admin_membership)
  end

  test "has authored discussions" do
    assert_includes @admin.authored_discussions, @discussion
  end

  # Experiences
  test "can store user experiences" do
    @user.experienced!(:happiness)
    assert_equal true, @user.experiences['happiness']
  end

  test "does not store other experiences" do
    @user.experienced!(:frustration)
    assert_nil @user.experiences['happiness']
  end

  test "can forget experiences" do
    @user.update!(experiences: { happiness: true })
    @user.experienced!(:happiness, false)
    assert_equal false, @user.experiences['happiness']
  end

  # Secret token
  test "ensures new users have secret_token" do
    user = User.new(name: "User", email: "secrettoken_#{SecureRandom.hex(4)}@example.com", password: "sssYZ123")
    assert user.secret_token.present?
  end

  test "generates a token for a new user" do
    u = User.create!(name: "Token User", email: "tokenuser_#{SecureRandom.hex(4)}@example.com", password: "passwordXYZ123")
    assert u.secret_token.present?
  end

  # Usernames
  test "generates a unique username" do
    user1 = User.new(name: "Test User", email: "testuser1_#{SecureRandom.hex(4)}@example.com", password: "passwordXYZ123")
    user1.generate_username
    user1.save!
    user2 = User.new(name: "Test User", email: "testuser2_#{SecureRandom.hex(4)}@example.com", password: "passwordXYZ123")
    user2.generate_username
    user2.save!
    assert_not_equal user1.username, user2.username
  end

  test "does not change username if already correctly set" do
    user1 = User.new(name: "Test User", email: "testuser1_#{SecureRandom.hex(4)}@example.com", password: "passwordXYZ123")
    user1.generate_username
    user1.save!
    user2 = User.new(name: "Test User", email: "testuser2_#{SecureRandom.hex(4)}@example.com", password: "passwordXYZ123")
    user2.username = "testuser1#{SecureRandom.hex(2)}"
    user2.save!
    original_username = user2.username
    user2.generate_username
    assert_equal original_username, user2.username
  end

  test "ensures usernames are stripped from email addr names" do
    user = User.new(name: "james@example.com", email: "james_#{SecureRandom.hex(4)}@example.com", password: "passwordXYZ123")
    user.generate_username
    assert_not_equal "james@example.com", user.username
  end

  test "does not allow non-alphanumeric characters in usernames" do
    user = User.new(name: "R!chard D. Bar_tle*tt$", email: "richard_#{SecureRandom.hex(4)}@example.com")
    user.generate_username
    assert_equal "rcharddbartlett", user.username
  end

  test "changes non ASCII characters to their ASCII counterparts" do
    user = User.new(name: "Kæsper Nørdskov _^25*/\\!", email: "kaesper_#{SecureRandom.hex(4)}@example.com")
    user.generate_username
    assert_equal "kaespernordskov25", user.username
  end

  test "usernames radical should be 18 characters max" do
    user = User.new(name: "Wow this is quite long as a name", email: "longname_#{SecureRandom.hex(4)}@example.com")
    user.generate_username
    assert_equal 18, user.username.length
  end

  test "nameless accounts keep username nil until a name is set" do
    hex = SecureRandom.hex(4)
    first = User.create!(email: "secret.local.#{hex}@confidential.example.org", email_verified: false)
    second = User.create!(email: "another.local.#{hex}@confidential.example.org", email_verified: false)

    assert_nil first.username
    assert_nil second.username

    first.update!(name: "Alice Example")
    assert_match(/\Aaliceexample\d*\z/, first.username)

    second.update!(deactivated_at: Time.current)
    assert_nil second.reload.username
  end

  private

  def restore_env(key, value)
    value.nil? ? ENV.delete(key) : ENV[key] = value
  end

  test "email catch-up day must be a known schedule" do
    @user.email_catch_up_day = 9
    assert_not @user.valid?
    @user.email_catch_up_day = nil
    assert @user.valid?
  end
end
