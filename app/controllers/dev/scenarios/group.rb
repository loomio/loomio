module Dev::Scenarios::Group
  def setup_subgroup_privacy_parent_switching
    public_parent = create_group
    secret_parent = Group.new(name: 'Secret planning group', handle: 'secret-planning', group_privacy: 'secret')
    GroupService.create(group: secret_parent, actor: patrick)
    sign_in patrick
    redirect_to group_path(public_parent)
  end

  def setup_subgroup_parent_member_joining
    parent = create_group
    parent.update!(group_privacy: 'closed')
    subgroup = Group.create!(name: 'Volunteer subgroup', parent: parent, group_privacy: 'parent_members', membership_granted_upon: 'request')
    subgroup.add_admin! patrick
    sign_in jennifer
    redirect_to group_path(subgroup)
  end

  def setup_subgroup_parent_member_joining_as_outsider
    setup_subgroup_parent_member_joining
    sign_in max
  end

  def setup_public_subgroup_immediate_joining_as_outsider
    setup_subgroup_parent_member_joining_as_outsider
    Group.find_by!(name: 'Volunteer subgroup').update!(group_privacy: 'closed')
  end

  def setup_subgroup_parent_member_joining_with_pending_request
    setup_subgroup_parent_member_joining
    subgroup = Group.find_by!(name: 'Volunteer subgroup')
    MembershipRequest.create!(group: subgroup, requestor: jennifer, introduction: 'I would like to volunteer')
  end

  def setup_secret_group_with_access
    sign_in patrick
    group = Group.create!(name: 'Secret Dirty Dancing Shoes', group_privacy: 'secret')
    group.add_member! patrick
    redirect_to group_path(group)
  end

  # Leave the browser's group record untouched while access changes on the
  # server, reproducing a stale client cache after membership revocation.
  def revoke_secret_group_access
    group = Group.find_by!(name: 'Secret Dirty Dancing Shoes')
    group.membership_for(current_user).update!(revoked_at: Time.current)
    head :ok
  end

  def setup_group_super_admin
    patrick.update(is_admin: true)
    sign_in patrick
    create_group.add_member! emilio
    redirect_to group_path(create_group)
  end

  def setup_group
    sign_in patrick
    create_group.add_member! emilio
    redirect_to group_path(create_group)
  end

  def setup_trial_group
    sign_in patrick
    group = create_group
    group.memberships.where.not(user: patrick).destroy_all
    group.update!(group_privacy: 'secret', memberships_count: 1)
    group.subscription.update!(plan: 'trial', expires_at: 7.days.from_now, max_members: 10, max_subgroups: 0, allow_guests: false)
    redirect_to group_path(group)
  end

  def setup_group_with_vote_weights
    group = create_group
    group.membership_for(emilio).update!(weight: 2, title: 'Treasurer', delegate: true)
    sign_in patrick
    redirect_to group_path(group)
  end

  def setup_nonmember_nomination
    create_nomination_template
    sign_in max
    redirect_to group_path(create_group)
  end

  # Load the new discussion form directly, so the current user's memberships
  # arrive after the form mounts.
  def setup_nonmember_nomination_form
    template = create_nomination_template
    sign_in max
    redirect_to "/d/new?template_id=#{template.id}&group_id=#{create_group.id}"
  end

  def setup_member_nomination_form
    template = create_nomination_template
    sign_in patrick
    redirect_to "/d/new?template_id=#{template.id}&group_id=#{create_group.id}"
  end

  def setup_group_route_transitions
    create_group.add_member! jennifer
    create_another_group.add_member! jennifer
    sign_in jennifer
    redirect_to group_path(create_group)
  end

  def setup_group_poll_filters
    group = create_group
    group.tags.create!(name: 'Important', color: '#1565c0')
    group.tags.create!(name: 'Other', color: '#2e7d32')

    pending_poll = PollService.create(
      params: {
        group_id: group.id,
        poll_type: 'proposal',
        poll_option_names: %w[agree abstain disagree block],
        title: 'Open important proposal needing a vote',
        tags: ['Important'],
        opening_at: Time.current,
        closing_at: 3.days.from_now
      },
      actor: patrick
    )
    StanceService.update(
      stance: pending_poll.stances.latest.find_by!(participant: emilio),
      actor: emilio,
      params: {choice: {'agree' => 1}}
    )

    voted_poll = PollService.create(
      params: {
        group_id: group.id,
        poll_type: 'poll',
        poll_option_names: %w[Red Blue],
        title: 'Open other poll already voted on',
        tags: ['Other'],
        opening_at: Time.current,
        closing_at: 3.days.from_now
      },
      actor: patrick
    )
    StanceService.update(
      stance: voted_poll.stances.latest.find_by!(participant: patrick),
      actor: patrick,
      params: {choice: {'Red' => 1}}
    )

    closed_poll = PollService.create(
      params: {
        group_id: group.id,
        poll_type: 'poll',
        poll_option_names: %w[Yes No],
        title: 'Closed untagged poll',
        opening_at: Time.current,
        closing_at: 3.days.from_now
      },
      actor: patrick
    )
    PollService.close(poll: closed_poll, actor: patrick)

    sign_in patrick
    redirect_to group_path(group)
  end

  def setup_group_with_photos
    sign_in patrick
    group = create_group
    group.cover_photo.attach(io: File.open(Rails.root.join('public', 'brand', 'logo-yellow-96h.png')), filename: 'cover.png')
    group.add_member! emilio
    redirect_to group_path(group)
  end

  def setup_group_with_received_email
    sign_in patrick
    create_group.add_member! emilio
    5.times do
      name = Faker::Name.name
      create_pending_email(
        group: create_group,
        body_html: "<html><body>hello everyone.</body></html>",
        headers: {
          from: "\"#{name}\" <#{Faker::Internet.email(name: name)}>",
          to: create_group.handle + "@#{ENV['REPLY_HOSTNAME']}",
          subject: Faker::TvShows::TheFreshPrinceOfBelAir.quote
        }
      )
    end
    redirect_to group_emails_path(create_group)
  end

  def setup_group_with_max_members
    sign_in patrick
    create_group.subscription.update(max_members: 4)
    redirect_to group_memberships_path(create_group)
  end

  def setup_trial_group_with_received_email
    sign_in patrick
    create_group.subscription.update(plan: 'trial')
    create_group.add_member! emilio
    5.times do
      name = Faker::Name.name
      create_pending_email(
        group: create_group,
        body_html: "<html><body>hello everyone.</body></html>",
        headers: {
          from: "\"#{name}\" <#{Faker::Internet.email(name: name)}>",
          to: create_group.handle + "@#{ENV['REPLY_HOSTNAME']}",
          subject: Faker::TvShows::TheFreshPrinceOfBelAir.quote
        }
      )
    end
    redirect_to group_emails_path(create_group)
  end

  def setup_group_mailer_expired_trial_deletion_warning
    group = create_group
    create_discussion
    group.subscription.update!(plan: "trial", expires_at: 60.days.ago)
    GroupMailer.expired_trial_deletion_warning(group.id, patrick.id).deliver_now
    last_email(to: patrick)
  end

  def setup_group_mailer_deletion_warning
    group = create_group
    create_discussion
    GroupMailer.admin_deletion_warning(group.id, patrick.id, jennifer.id).deliver_now
    last_email(to: patrick)
  end

  def setup_user_no_group
    sign_in patrick
    redirect_to dashboard_path
  end

  def setup_group_with_discussion
    sign_in patrick
    create_group.add_member! emilio
    create_discussion
    redirect_to group_path(create_group)
  end

  def setup_group_with_handle
    sign_in patrick
    group = create_group
    group.update(name: 'Ghostbusters', handle: 'ghostbusters')
    redirect_to group_path(group)
  end

  def setup_group_with_pending_invitations
    sign_in patrick
    create_group
    other_invite = User.create!(email: "hidden@test.com", email_verified: true)
    my_invite    = User.create!(email: "shown@test.com", email_verified: true)
    Membership.create!(group: create_group, accepted_at: nil, inviter: jennifer, user: other_invite)
    Membership.create!(group: create_group, accepted_at: nil, inviter: patrick, user: my_invite)
    redirect_to group_path(create_group)
  end

  def visit_group_as_subgroup_member
    sign_in jennifer
    create_subgroup.add_member! jennifer
    another_create_subgroup.add_member! jennifer
    redirect_to group_path(create_another_group)
  end

  def visit_subgroup_with_inaccessible_parent
    parent = Group.create!(name: 'Private Parent', group_privacy: 'secret')
    subgroup = Group.create!(name: 'Accessible Subgroup', parent: parent, group_privacy: 'secret')
    subgroup.add_member! jennifer
    sign_in jennifer
    redirect_to group_path(subgroup)
  end

  def setup_group_with_subgroups
    sign_in jennifer
    create_another_group.add_member! jennifer
    create_subgroup.add_member! jennifer
    another_create_subgroup
    redirect_to group_path(create_another_group)
  end

  def setup_group_with_subgroups_as_admin
    sign_in jennifer
    create_another_group.add_admin! jennifer
    create_subgroup.add_member! jennifer
    create_subgroup.add_member! fake_user name: 'only in subgroup'
    another_create_subgroup
    redirect_to group_path(create_subgroup)
  end

  def setup_subgroup_invitation_audiences
    sign_in jennifer
    create_another_group.add_admin! jennifer
    create_subgroup.add_admin! jennifer
    another_create_subgroup
    redirect_to group_path(create_subgroup)
  end

  def setup_subgroup_with_parent_member_visibility
    sign_in patrick
    @group = Group.new(name: 'Closed Dirty Dancing Shoes',
                       group_privacy: 'closed',
                       creator: jennifer)
    GroupService.create(group: @group, actor: jennifer)
    @group.add_admin!  jennifer
    @group.add_member! patrick
    @subgroup = Group.new(name: 'Johnny Utah',
                          parent: @group,
                          discussion_privacy_options: 'public_or_private',
                          parent_members_can_see_discussions: true,
                          group_privacy: 'closed',
                          creator: jennifer)
    GroupService.create(group: @subgroup, actor: jennifer)
    DiscussionService.create(params: {group_id: @subgroup.id, title: "Vaya con dios", private: true}, actor: jennifer)
    redirect_to group_path(@subgroup)
  end

  def setup_group_with_subgroups_as_admin_landing_in_other_subgroup
    sign_in jennifer
    create_another_group.add_admin! jennifer
    create_subgroup.add_member! jennifer
    another_create_subgroup
    redirect_to group_path(another_create_subgroup)
  end

  def setup_open_group
    @group = Group.create!(name: 'Open Dirty Dancing Shoes',
                                group_privacy: 'open')
    @group.add_admin!  patrick
    @group.add_member! jennifer
    membership = Membership.find_by(user: patrick, group: @group)
    sign_in patrick
    redirect_to group_path(create_group)
  end

  def setup_closed_group
    @group = Group.create!(name: 'Closed Dirty Dancing Shoes', group_privacy: 'closed')
    @group.add_admin!  patrick
    @group.add_member! jennifer
    membership = Membership.find_by(user: patrick, group: @group)
    sign_in patrick
    redirect_to group_path(create_group)
  end

  def setup_secret_group
    @group = Group.create!(name: 'Secret Dirty Dancing Shoes', handle: 'secret-shoes', group_privacy: 'secret')
    @group.add_admin!  patrick
    @group.add_member! jennifer
    membership = Membership.find_by(user: patrick, group: @group)
    sign_in patrick
    redirect_to group_path(create_group)
  end

  def setup_group_with_multiple_coordinators
    create_group.add_admin! emilio
    sign_in patrick
    redirect_to group_path(create_group)
  end

  def setup_group_with_authored_stv_poll
    group = create_group
    group.add_admin! emilio
    create_another_group
    PollService.create(params: {
      title: 'Working group election', poll_type: 'stv', group_id: group.id,
      poll_option_names: %w[Alex Blair Casey], stv_seats: 1,
      opening_at: Time.current,
      closing_at: 3.days.from_now
    }, actor: patrick)
    sign_in patrick
    redirect_to group_path(group)
  end

  def revoke_authored_poll_membership
    poll = Poll.find_by!(title: 'Working group election')
    actor = params[:by_admin].present? ? emilio : current_user
    MembershipService.revoke(membership: poll.group.membership_for(poll.author), actor: actor)
    head :ok
  end

  def restore_authored_poll_membership
    poll = Poll.find_by!(title: 'Working group election')
    MembershipService.add_users_to_group(users: [poll.author], group: poll.group, inviter: emilio)
    head :ok
  end

  def publish_private_poll_update_after_removal
    poll = Poll.find_by!(title: 'Working group election')
    PollService.update(poll: poll, actor: emilio, params: {title: 'Private update after removal'})
    MessageChannelService.publish_models([poll], group_id: poll.group_id)
    head :ok
  end

  def setup_group_with_no_coordinators
    create_group
    @group.admin_memberships.each{|m| m.update(admin: false)}
    sign_in patrick
    redirect_to group_path(create_group)
  end

  def setup_group_with_restrictive_settings
    sign_in max
    create_stance
    create_discussion
    create_group.update(
      members_can_add_members:       false,
      members_can_edit_discussions:  false,
      members_can_edit_comments:     false,
      members_can_raise_motions:     false,
      members_can_start_discussions: false,
      members_can_create_subgroups:  false
    )
    create_group.add_member! max
    redirect_to group_path create_group
  end

  def view_open_group_as_non_member
    sign_in patrick
    @group = Group.create!(name: 'Open Dirty Dancing Shoes', membership_granted_upon: 'request', group_privacy: 'open')
    @group.add_admin! jennifer
    @discussion = DiscussionService.create(params: {group_id: @group.id, title: "I carried a watermelon", private: false}, actor: jennifer)
    CommentService.create(comment: Comment.new(body: "It was real seedy", parent: @discussion), actor: jennifer)
    redirect_to group_path(create_group)
  end

  def view_open_group_as_visitor
    @group = Group.create!(name: 'Open Dirty Dancing Shoes',
                                membership_granted_upon: 'request',
                                group_privacy: 'open')
    @group.add_admin! jennifer
    @discussion = DiscussionService.create(params: {group_id: @group.id, title: 'I carried a watermelon', private: false}, actor: jennifer)
    redirect_to group_path(@group)
  end

  def setup_start_thread_form_from_url
    sign_in patrick
    redirect_to "/d/new/?group_id=#{create_group.id}&title=testing title&type=thread"
  end

  def setup_start_poll_form_from_url
    sign_in patrick
    redirect_to "/p/new/count?group_id=#{create_group.id}&title=testing title"
  end

  private

  def create_nomination_template
    create_group.update!(
      discussion_privacy_options: 'private_only',
      membership_granted_upon: 'invitation',
      non_members_can_start_discussions: true
    )
    DiscussionTemplate.create!(
      group: create_group,
      author: patrick,
      position: -1,
      process_name: 'Nominate a candidate',
      process_subtitle: 'Nominate yourself or someone else for a position',
      process_introduction: 'Provide the information the selection group needs to understand and compare this nomination.',
      process_introduction_format: 'html',
      title_placeholder: 'Candidate name and position',
      recipient_audience: 'group',
      description: <<~HTML,
        <p><strong>Who are you nominating, and for which position?</strong></p>
        <p>State whether you are nominating yourself or someone else.</p>
        <p><strong>Why is this person suitable?</strong></p>
        <p>Describe their relevant experience and the reasons for the nomination.</p>
      HTML
      description_format: 'html'
    )
  end
end
