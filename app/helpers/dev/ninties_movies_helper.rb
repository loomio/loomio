module Dev::NintiesMoviesHelper
  include Dev::FakeDataHelper

  private

  # try to just return objects here. Don't knit them together. Leave that for
  # the development controller action to do if possible
  def patrick
    @patrick ||= User.find_by(email: 'patrick@example.com') ||
                 User.create!(name: 'Patrick Swayze',
                              email: 'patrick@example.com',
                              is_admin: false,
                              username: 'patrickswayze',
                              password: 'gh0stmovie',
                              experiences: {changePicture: true, hideOnboarding: true},
                              detected_locale: 'en',
                              date_time_pref: 'day_abbr',
                              avatar_kind: 'uploaded',
                              email_verified: true,
                              legal_accepted: true)
    @patrick.uploaded_avatar.attach io: File.new(Rails.root.join("spec/fixtures/images/patrick.png")), filename: 'patrick.png'
    @patrick.update(avatar_kind: :uploaded)
    @patrick
  end

  def patricks_contact
    if patrick.contacts.empty?
      patrick.contacts.create(name: 'Keanu Reeves',
                              email: 'keanu@example.com',
                              date_time_pref: 'day_abbr',
                              source: 'gmail')
    end
  end

  def jennifer
    @jennifer ||= User.find_by(email: 'jennifer@example.com') ||
                  User.create!(name: 'Jennifer Grey',
                               email: 'jennifer@example.com',
                               date_time_pref: 'day_abbr',
                               username: 'jennifergrey',
                               experiences: {changePicture: true},
                               email_verified: true,
                               legal_accepted: true)
    @jennifer.uploaded_avatar.attach io: File.new("#{Rails.root}/spec/fixtures/images/jennifer.png"), filename: 'jen.jpg'
    @jennifer.update(avatar_kind: :uploaded)

    @jennifer
  end

  def max
    @max ||= User.find_by(email: 'max@example.com') ||
             User.create!(name: 'Max Von Sydow',
                          email: 'max@example.com',
                          password: 'gh0stmovie',
                          username: 'mingthemerciless',
                          date_time_pref: 'day_abbr',
                          email_verified: true,
                          legal_accepted: true)
    @max
  end

  def emilio
    @emilio ||= User.find_by(email: 'emilio@example.com') ||
                User.create!(name: 'Emilio Estevez',
                            email: 'emilio@example.com',
                            password: 'gh0stmovie',
                            date_time_pref: 'day_abbr',
                            email_verified: true,
                            legal_accepted: true)
  end

  def judd
    @judd ||= User.find_by(email: 'judd@example.com') ||
              User.create!(name: 'Judd Nelson',
                           email: 'judd@example.com',
                           password: 'gh0stmovie',
                           date_time_pref: 'day_abbr',
                           email_verified: true,
                           legal_accepted: true)
  end

  def rudd
    @rudd ||= User.find_by(email: 'rudd@example.com') ||
              User.create!(name: 'Paul Rudd',
                           email: 'rudd@example.com',
                           password: 'gh0stmovie',
                           date_time_pref: 'day_abbr',
                           email_verified: true,
                           legal_accepted: true)
  end

  def create_group
    unless @group
      @group = Group.new(name: 'Dirty Dancing Shoes',
                        description: 'The best place for dancing shoes. _every_ shoe is **dirty**!',
                        group_privacy: 'closed',
                        handle: 'shoes',
                        discussion_privacy_options: 'public_or_private', creator: patrick)
      file = open(Rails.root.join('public', 'brand', 'icon-yellow-on-white-192.png'))
      @group.logo.attach(io: file, filename: 'logo.png')
      GroupService.create(group: @group, actor: @group.creator)
      @group.add_admin!  patrick
      @group.add_member! jennifer
      @group.add_member! emilio
    end
    @group
  end

  def create_poll_group
    unless @poll_group
      @poll_group = Group.new(name: 'Dirty Dancing Shoes',
                             group_privacy: 'closed',
                             discussion_privacy_options: 'public_or_private',
                             creator: patrick)
      GroupService.create(group: @poll_group, actor: @poll_group.creator)
      @poll_group.add_admin!  patrick
      @poll_group.add_member! jennifer
      @poll_group.add_member! emilio
    end
    @poll_group
  end

  def multiple_groups
    @groups = []
    10.times do
      group = Group.new(name: Faker::Name.name,
                        group_privacy: 'closed',
                        discussion_privacy_options: 'public_or_private', creator: patrick)
      group.add_admin! patrick
      GroupService.create(group: group, actor: group.creator)
      @groups << group
    end
    @groups
  end

  def muted_create_group
    unless @muted_group
      @muted_group = Group.new(name: 'Muted Point Blank',
                                        group_privacy: 'closed',
                                        discussion_privacy_options: 'public_or_private', creator: patrick)
      GroupService.create(group: @muted_group, actor: @muted_group.creator)
      @muted_group.add_admin! patrick
      Membership.find_by(group: @muted_group, user: patrick).set_volume!(email: :quiet, push: :quiet)
    end
    @muted_group
  end

  def create_another_group
    unless @another_group
      @another_group = Group.new(name: 'Point Break',
                                          group_privacy: 'closed',
                                          discussion_privacy_options: 'public_or_private',
                                          description: 'An FBI agent goes undercover to catch a gang of bank robbers who may be surfers.', creator: patrick)
      GroupService.create(group: @another_group, actor: @another_group.creator)
      @another_group.add_admin! patrick
      @another_group.add_member! max
    end
    @another_group
  end

  def create_discussion
    @discussion ||= DiscussionService.create(params: {group_id: create_group.id, title: 'What star sign are you?', private: false}, actor: jennifer)
  end

  def create_another_discussion
    @another_discussion ||= DiscussionService.create(params: {group_id: create_group.id, title: 'Waking Up in Reno', private: false}, actor: jennifer)
  end

  def create_closed_discussion
    @closed_discussion ||= DiscussionService.create(params: {group_id: create_group.id, title: 'This thread is old and closed', private: false, locked_at: Time.now}, actor: jennifer)
  end

  def create_public_discussion
    @public_discussion ||= DiscussionService.create(params: {group_id: create_another_group.id, title: "The name's Johnny Utah!", private: false}, actor: patrick)
  end

  def private_create_discussion
    @create_public_discussion = DiscussionService.create(params: {group_id: create_another_group.id, title: 'But are you crazy enough?', private: true}, actor: patrick)
  end

  def create_subgroup
    unless @subgroup
      @subgroup = Group.new(name: 'Johnny Utah',
                                     parent: create_another_group,
                                     discussion_privacy_options: 'public_or_private',
                                     group_privacy: 'closed', creator: patrick)
      GroupService.create(group: @subgroup, actor: @subgroup.creator)
      DiscussionService.create(params: {group_id: @subgroup.id, title: "Vaya con dios", private: false}, actor: patrick)
      @subgroup.add_admin! patrick
    end
    @subgroup
  end

  def another_create_subgroup
    unless @another_subgroup
      @another_subgroup = Group.new(name: 'Bodhi',
                                             parent: create_another_group,
                                             group_privacy: 'closed',
                                             discussion_privacy_options: 'public_or_private',
                                             is_visible_to_parent_members: true, creator: patrick)
      GroupService.create(group: @another_subgroup, actor: @another_subgroup.creator)
      DiscussionService.create(params: {group_id: @another_subgroup.id, title: "Vaya con dios 2", private: false}, actor: patrick)
      @another_subgroup.add_admin! patrick
    end
    @another_subgroup
  end

  def pending_invitation
    @pending_membership ||= Membership.create(user: User.new(email: 'judd@example.com'),
                                              group: create_group, inviter: patrick)
  end

  def create_comment
    unless @create_comment
      @create_comment ||= Comment.new(
        parent: create_discussion,
        author: patrick,
        body: 'Hello world!'
      )
      CommentService.create(comment: @create_comment, actor: patrick)
    end
    @create_comment
  end

  def create_poll
    @create_poll ||= PollService.create(
      params: {
        poll_type: 'proposal',
        poll_option_names: %w[agree abstain disagree block],
        title: "Let's go to the moon!",
        opening_at: Time.current,
        closing_at: 10.days.from_now,
        group_id: create_discussion.group_id,
        topic_id: create_discussion.topic_id
      },
      actor: patrick
    )
  end

  def create_stance
    @create_stance ||= Stance.create(
      poll: create_poll,
      participant: patrick,
      choice: :agree,
      reason: "I have unreasonably high expectations for how this will go!"
    )
  end

  def create_outcome
    @create_outcome ||= Outcome.create!(
      poll: create_poll.tap { |p| p.update(closed_at: 1.day.ago) },
      author: patrick,
      statement: "Okay let's do it!"
    )
  end

  def create_all_activity_items
    # discussion_edited
    create_discussion
    create_discussion.update(title: "another discussion title")
    TopicItems::DiscussionEdited.create!(
      itemable: create_discussion,
      user: create_discussion.author
    )

    # discussion_moved
    TopicItems::DiscussionMoved.create!(
      itemable: create_discussion,
      user: patrick,
      created_at: Time.current
    )

    # new_comment
    TopicItems::NewComment.create!(itemable: create_comment, pinned: create_comment.should_pin)

    # poll_created
    TopicItems::PollCreated.create!(
      itemable: create_poll,
      pinned: true
    )

    # poll_edited
    create_poll.update(title: "Another poll title")
    TopicItems::PollEdited.create!(
      itemable: create_poll,
      user: patrick
    )

    # stance_created
    TopicItems::StanceCreated.create!(itemable: create_stance)

    # poll_closed_by_user
    TopicItems::PollClosedByUser.create!(
      itemable: create_poll,
      user: patrick,
      created_at: create_poll.closed_at
    )

    # outcome_created
    TopicItems::OutcomeCreated.create!(itemable: create_outcome)
  end


  def create_all_notifications
    create_discussion.topic.update!(polls_one_at_a_time: false)

    create_delivered_notification(
      kind: "group_announced",
      subject: create_another_group,
      actor: jennifer,
      recipient: patrick,
      translation_values: { name: jennifer.name }
    )

    #'reaction_created'
    patrick_comment = Comment.new(parent: create_discussion, body: 'I\'m rather likeable')
    reaction = Reaction.new(reactable: patrick_comment, reaction: "❤️")
    CommentService.create(comment: patrick_comment, actor: patrick)
    ReactionService.update(reaction: reaction, params: {reaction: '🙂'}, actor: jennifer)
    create_another_group.add_member! jennifer

    #'comment_replied_to'
    jennifer_comment = Comment.new(parent: patrick_comment,
                          body: 'hey @patrickswayze you look great in that tuxeido (jen reply to patrick)')
    CommentService.create(comment: jennifer_comment, actor: jennifer)

    #'user_mentioned'
    reply_comment = Comment.new(body: 'I agree with @patrickswayze (jen mention patrick)', parent: jennifer_comment)
    CommentService.create(comment: reply_comment, actor: jennifer)


    [max, emilio, judd].each {|u| patrick_comment.group.add_member! u}
    ReactionService.update(reaction: Reaction.new(reactable: patrick_comment), params: {reaction: '🙂'}, actor: jennifer)
    ReactionService.update(reaction: Reaction.new(reactable: patrick_comment), params: {reaction: '❤️'}, actor: patrick)
    ReactionService.update(reaction: Reaction.new(reactable: patrick_comment), params: {reaction: '😆'}, actor: max)
    ReactionService.update(reaction: Reaction.new(reactable: patrick_comment), params: {reaction: '😢'}, actor: emilio)
    ReactionService.update(reaction: Reaction.new(reactable: patrick_comment), params: {reaction: '👋'}, actor: judd)

    #'membership_requested',
    membership_request = MembershipRequest.new(group: create_group)
    MembershipRequestService.create(membership_request: membership_request, actor: rudd)

    #'membership_request_approved',
    another_group = Group.new(name: 'Stars of the 90\'s', group_privacy: 'closed')
    GroupService.create(group: another_group, actor: jennifer)
    membership_request = MembershipRequest.new(requestor: patrick, group: another_group)
    MembershipRequestService.create(membership_request: membership_request, actor: patrick)
    MembershipRequestService.approve(membership_request: membership_request, actor: jennifer)

    #'user_added_to_group',
    #notify patrick that he has been added to jens group
    another_group = Group.new(name: 'Planets of the 80\'s')
    GroupService.create(group: another_group, actor: jennifer)
    jennifer.reload
    GroupService.invite(group: another_group, params: { recipient_user_ids: [patrick.id] }, actor: jennifer)

    #'new_coordinator',
    #notify patrick that jennifer has made him a coordinator
    membership = Membership.find_by(user_id: patrick.id, group_id: another_group.id)
    MembershipService.make_admin(membership: membership, actor: jennifer)

    #'invitation_accepted',
    #notify patrick that his invitation to emilio has been accepted
    membership = Membership.create(user: emilio, group: another_group, inviter: patrick)
    MembershipService.redeem(membership: membership, actor: emilio)

    poll = PollService.create(
      params: {
        poll_type: 'poll',
        title: "Invitation poll",
        poll_option_names: %w[agree abstain disagree block],
        group_id: create_group.id,
        topic_id: create_discussion.topic_id,
        opening_at: Time.current,
        closing_at: 24.hours.from_now,
        notify_on_closing_soon: 'voters',
        specified_voters_only: true
      },
      actor: jennifer
    )
    PollService.invite(
      poll: poll,
      params: { recipient_user_ids: [patrick.id], notify_recipients: true },
      actor: jennifer
    )

    #'poll_closing_soon'
    PollService.publish_closing_soon

    #'outcome_created'
    poll = PollService.create(
      params: {
        poll_type: 'proposal',
        title: "Outcome poll",
        poll_option_names: %w[agree abstain disagree block],
        group_id: create_group.id,
        topic_id: create_discussion.topic_id,
        opening_at: Time.current,
        closing_at: 3.days.from_now
      },
      actor: jennifer
    )
    poll.update_columns(closed_at: 1.day.ago, closing_at: 1.day.ago)
    outcome = Outcome.new(poll: poll, author: jennifer, statement: "Let's do it!")
    OutcomeService.create(
      outcome: outcome,
      params: {recipient_user_ids: [patrick.id]},
      actor: jennifer
    )

    #'stance_created'
    # notify patrick that someone has voted on his proposal
    poll = PollService.create(
      params: {
        poll_type: 'proposal',
        title: "Stance poll",
        poll_option_names: %w[agree abstain disagree block],
        opening_at: Time.current,
        closing_at: 4.days.from_now,
        group_id: create_group.id,
        topic_id: create_discussion.topic_id
      },
      actor: patrick
    )
  end
end
