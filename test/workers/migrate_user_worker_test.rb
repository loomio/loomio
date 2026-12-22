require 'test_helper'

class MigrateUserWorkerTest < ActiveSupport::TestCase
  inline_jobs
  setup do
    hex = SecureRandom.hex(4)
    @patrick = User.create!(name: "Patrick#{hex}", email: "patrick#{hex}@example.com", username: "patrickswayze#{hex}", email_verified: true)
    @jennifer = User.create!(name: "Jennifer#{hex}", email: "jennifer#{hex}@example.com", username: "jennifergrey#{hex}", email_verified: true)

    @group = Group.new(name: "DirtyDancing#{hex}", group_privacy: 'secret', handle: "dirtydancing#{hex}")
    @group.creator = @patrick
    @group.save!

    @another_group = Group.new(name: "AnotherGroup#{hex}", group_privacy: 'secret', handle: "anothergroup#{hex}")
    @another_group.creator = @patrick
    @another_group.save!

    @group.add_admin!(@patrick)
    @group.add_admin!(@jennifer)
    @another_group.add_admin!(@patrick)

    @jennifer_membership = @group.memberships.find_by(user: @jennifer)
    @jennifer_membership.update!(accepted_at: 2.days.ago)

    @discussion = DiscussionService.create(params: { title: "MigrateTest#{hex}", group_id: @group.id }, actor: @patrick)
    DiscussionService.update(discussion: @discussion, params: {title: "new version #{hex}"}, actor: @patrick)

    version = @discussion.versions.last
    version.update!(whodunnit: @patrick.id) if version

    TopicReader.for(user: @patrick, topic: @discussion.topic)
    TopicReader.for(user: @jennifer, topic: @discussion.topic)

    @patrick_comment = Comment.new(parent: @discussion, body: "Patrick's comment #{hex}")
    CommentService.create(comment: @patrick_comment, actor: @patrick)

    @jennifer_comment = Comment.new(parent: @discussion, body: "Jennifer's comment #{hex}")
    CommentService.create(comment: @jennifer_comment, actor: @jennifer)

    @reaction = Reaction.create!(reactable: @patrick_comment, user: @patrick, reaction: "👍")

    @poll = PollService.create(params: {
      title: "MigratePoll#{hex}",
      poll_type: 'proposal',
      group_id: @group.id,
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: %w[Agree Disagree Abstain]
    }, actor: @patrick)

    jennifer_stance = Stance.find_by(poll: @poll, participant: @jennifer, latest: true)
    jennifer_stance.choice = @poll.poll_option_names.first
    StanceService.create(stance: jennifer_stance, actor: @jennifer)

    @poll.update!(closed_at: 1.day.ago)
    @outcome = Outcome.new(poll: @poll, statement: "We decided", author: @patrick)
    OutcomeService.create(outcome: @outcome, actor: @patrick)

    @pending_user = User.create!(email: "pending#{hex}@example.com", email_verified: false)
    @pending_membership = Membership.create!(group: @group, user: @pending_user, inviter: @patrick, accepted_at: nil)

    # MembershipRequest requires requestor NOT be a member of the group
    mr_owner = User.create!(name: "MROwner#{hex}", email: "mrowner#{hex}@example.com", username: "mrowner#{hex}", email_verified: true)
    @mr_group = Group.new(name: "MRGroup#{hex}", group_privacy: 'secret', handle: "mrgroup#{hex}")
    @mr_group.creator = mr_owner
    @mr_group.save!
    @mr_group.add_admin!(mr_owner)
    @membership_request = MembershipRequest.create!(requestor: @patrick, group: @mr_group)

    @identity = Identity.create!(user: @patrick, uid: "saml_#{hex}", access_token: SecureRandom.uuid, identity_type: :saml)

    [@patrick, @jennifer].each { |u| u.update_attribute(:sign_in_count, 1) }

    ActionMailer::Base.deliveries.clear
  end

  test "updates user_id references from old to new" do
    assert_difference 'ActionMailer::Base.deliveries.count', 1 do
      MigrateUserWorker.perform_later(@patrick.id, @jennifer.id)
    end

    @patrick.reload
    @jennifer.reload

    j_stance = Stance.find_by(poll: @poll, participant: @jennifer, latest: true)

    assert_equal @jennifer, @patrick_comment.reload.author
    assert_equal @jennifer, @pending_membership.reload.inviter
    assert_equal @jennifer, @group.reload.creator
    assert_equal @jennifer, @jennifer_membership.reload.user
    assert_equal @jennifer, @reaction.reload.author
    assert_equal @jennifer, @poll.reload.author
    assert_equal @jennifer, @outcome.reload.author
    assert_equal @jennifer, j_stance.reload.author
    assert_equal true, j_stance.reload.latest
    assert_equal @jennifer, @membership_request.reload.requestor
    assert_equal @jennifer, @identity.reload.user
    assert TopicReader.find_by(topic: @discussion.topic, user: @jennifer).present?
    assert @another_group.members.exists?(@jennifer.id)
    assert_equal 2, @jennifer.memberships_count

    assert_equal 1, @poll.reload.vote_count_eligible
    assert_equal 2, @group.reload.memberships_count
    assert_equal 1, @group.reload.pending_memberships_count
    assert_equal 1, @group.reload.admin_memberships_count

    version = @discussion.versions.last
    assert_equal @jennifer.id, version.whodunnit if version

    assert @patrick.reload.deactivated_at.present?
    assert_equal 2, @jennifer.reload.sign_in_count
  end

  test "merging people in different subgroups rebuilds the distinct organization total" do
    subgroup = Group.create!(name: 'Account merge subgroup', parent: @another_group, group_privacy: 'parent_members')
    subgroup.add_member!(@jennifer)
    assert_equal 2, @another_group.reload.org_members_count

    MigrateUserWorker.perform_now(@patrick.id, @jennifer.id)

    assert_equal 1, @another_group.reload.org_members_count
    assert_equal 1, @another_group.memberships_count
    assert_equal 1, subgroup.reload.memberships_count
    assert_equal 3, @jennifer.reload.memberships_count
    assert_equal 0, @patrick.reload.memberships_count
  end

  test "does not migrate source login tokens to destination; destroys them" do
    source_token = LoginToken.create!(user: @patrick)
    token_id = source_token.id
    source_code = source_token.code

    # (the merge legitimately mints a fresh login token for the destination's
    # own account via the accounts_merged email — that one is fine; what must
    # NOT happen is the SOURCE's token/code becoming valid for the destination)
    MigrateUserWorker.perform_later(@patrick.id, @jennifer.id)

    assert_not LoginToken.exists?(token_id), "source login token must be destroyed on merge, not reassigned"
    assert_not LoginToken.where(user_id: @jennifer.id, code: source_code).exists?,
               "the source account's login code must not become valid for the destination"
  end

  test "migrates source passkeys while preserving each credential user handle" do
    PasskeyService.ensure_webauthn_id!(@patrick)
    PasskeyService.ensure_webauthn_id!(@jennifer)
    source_handle = @patrick.webauthn_id
    destination_handle = @jennifer.webauthn_id
    source_passkey = @patrick.passkey_credentials.create!(
      external_id: "source-passkey-#{SecureRandom.hex(4)}",
      public_key: "source-public-key",
      user_handle: source_handle,
      sign_count: 0,
      name: "Source passkey"
    )
    destination_passkey = @jennifer.passkey_credentials.create!(
      external_id: "destination-passkey-#{SecureRandom.hex(4)}",
      public_key: "destination-public-key",
      user_handle: destination_handle,
      sign_count: 0,
      name: "Destination passkey"
    )

    MigrateUserWorker.perform_later(@patrick.id, @jennifer.id)

    assert_equal @jennifer, source_passkey.reload.user
    assert_equal source_handle, source_passkey.user_handle
    assert_equal @jennifer, destination_passkey.reload.user
    assert_equal destination_handle, destination_passkey.user_handle
  end
end
