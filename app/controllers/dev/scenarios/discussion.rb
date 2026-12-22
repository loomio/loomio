module Dev::Scenarios::Discussion
  def setup_direct_discussion_without_group
    sign_in saved(fake_user)
    redirect_to '/d/new'
  end

  def setup_direct_threads
    create_discussion
    extra_members = [
      ["Delia Morales", "delia@example.com"],
      ["Sam Chen", "sam@example.com"],
      ["Alex Rivera", "alex@example.com"],
      ["Pat Okafor", "pat@example.com"]
    ].map { |name, email| saved(fake_user(name: name, email: email)) }
    delia, sam, alex, pat = extra_members

    solo = DiscussionService.create(
      params: { title: "Draft notes for next week", description: "Only me in this thread so far." },
      actor: patrick
    )

    one_to_one = DiscussionService.create(
      params: { title: "Quick check-in about Thursday", description: "Hey Delia, are you free to chat before the meeting?" },
      actor: patrick
    )
    one_to_one.topic.add_guest!(delia, patrick)

    incoming = DiscussionService.create(
      params: { title: "Question on the budget sheet", description: "Could you take a look at row 14 when you have a moment?" },
      actor: emilio
    )
    incoming.topic.add_guest!(patrick, emilio)

    three_way = DiscussionService.create(
      params: { title: "Coordinating welcome emails", description: "Looping you both in so we don't double-message folks." },
      actor: patrick
    )
    [delia, sam].each { |u| three_way.topic.add_guest!(u, patrick) }

    larger = DiscussionService.create(
      params: { title: "Summer gathering planning", description: "Pulling everyone together to pick a weekend." },
      actor: patrick
    )
    [jennifer, emilio, delia, sam, alex, pat].each { |u| larger.topic.add_guest!(u, patrick) }

    sign_in patrick
    redirect_to '/direct'
  end

  def setup_discussion_template_browse
    sign_in patrick
    redirect_to '/discussion_templates/browse'
  end

  def setup_discussion
    create_discussion
    sign_in patrick
    redirect_to discussion_path(create_discussion)
  end

  # A saved HTML description opens in the collaborative rich-text editor.
  # Pass distinct text per test: the document name derives from the content.
  def setup_discussion_html_description_edit
    discussion = DiscussionService.create(params: {
      group_id: create_group.id,
      title: 'Collaborative description',
      description: "<p>#{ERB::Util.h(params.fetch(:text, 'Saved description'))}</p>",
      description_format: 'html',
      private: false
    }, actor: jennifer)
    sign_in patrick
    redirect_to Rails.application.routes.url_helpers.discussion_path(discussion.key, slug: 'edit')
  end

  # Someone else saves the description while this browser holds a draft.
  def update_html_description_elsewhere
    discussion = Discussion.where(title: 'Collaborative description').order(:id).last
    discussion.update!(description: '<p>Saved elsewhere</p>')
    redirect_to Rails.application.routes.url_helpers.discussion_path(discussion.key, slug: 'edit')
  end

  def setup_attachment_restricted_discussion
    discussion = create_discussion
    discussion.topic.update!(attachments_admin_only: true)
    sign_in emilio
    redirect_to discussion_path(discussion)
  end

  def setup_discussion_many_members
    discussion = create_discussion
    50.times do |index|
      member = saved(fake_user(name: "Thread member #{format('%02d', index + 1)}", email: "threadmember#{index + 1}@example.com"))
      discussion.topic.add_guest!(member, patrick)
    end
    sign_in patrick
    redirect_to discussion_path(discussion)
  end

  def setup_discussion_for_mention_ranking
    group = create_group
    [
      ["Jerry Scott", "jerryscott"],
      ["Scott Lemmon", "scottlemmon"]
    ].each do |name, username|
      user = User.find_or_create_by!(email: "#{username}@example.com") do |new_user|
        new_user.name = name
        new_user.username = username
        new_user.email_verified = true
        new_user.legal_accepted = true
      end
      group.add_member!(user)
    end

    create_discussion
    sign_in patrick
    redirect_to discussion_path(create_discussion)
  end

  def setup_multiple_discussions
    sign_in patrick
    create_discussion
    create_public_discussion
    redirect_to discussion_path(create_discussion)
  end

  def setup_discussion_as_guest
    group      = saved fake_group(group_privacy: 'secret', creator: patrick)
    GroupService.create(group: group, actor: group.creator)
    discussion = DiscussionService.create(params: {group_id: group.id, title: "Dirty Dancing Shoes", private: true}, actor: group.creator)
    discussion.add_guest!(jennifer, discussion.author)
    sign_in jennifer

    redirect_to discussion_path(discussion)
  end

  def setup_discussion_with_guest
    group      = saved fake_group(group_privacy: 'secret', creator: patrick)
    GroupService.create(group: group, actor: group.creator)
    group.add_member!(patrick)
    discussion = DiscussionService.create(params: {group_id: group.id, title: "Dirty Dancing Shoes", private: true}, actor: group.creator)
    discussion.add_guest!(jennifer, discussion.author)
    sign_in patrick

    redirect_to discussion_path(discussion)
  end

  def setup_forkable_discussion
    create_discussion
    create_another_discussion
    sign_in patrick
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "This is totally on topic!"), actor: jennifer)
    topic_item = nil
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "This is totally **off** topic!"), actor: jennifer) { |created_topic_item| topic_item = created_topic_item }
    CommentService.create(comment: Comment.new(parent: topic_item.itemable, body: "This is a reply to the off-topic thing!"), actor: emilio)
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "This is also off-topic"), actor: emilio)
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "This is totally back on topic!"), actor: patrick)

    redirect_to discussion_path(create_discussion)
  end

  def setup_topical_poll_to_add_to_discussion
    create_another_discussion
    poll = PollService.create(params: {
      title: 'Topical proposal to move',
      details: 'Poll details that should move with the proposal',
      poll_type: 'proposal',
      opening_at: Time.current,
      closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree', 'abstain'],
      group_id: create_group.id
    }, actor: patrick)
    CommentService.create(comment: Comment.new(parent: poll, body: 'A comment on the topical poll'), actor: jennifer)
    sign_in patrick

    redirect_to poll_path(poll)
  end

  def setup_thread_digest
    jennifer.update(email_catch_up_day: 7)
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "first comment"), actor: patrick)
    topic_item = nil
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "removed comment"), actor: patrick) { |created_topic_item| topic_item = created_topic_item }
    CommentService.discard(comment: topic_item.itemable, actor: topic_item.user)
    DiscussionService.update(discussion: create_discussion,
                             params: {recipient_message: 'this is an edit message'},
                             actor: patrick)
    poll = fake_poll(discussion: create_discussion, author: patrick)
    poll.save!
    poll.create_missing_created_topic_item!
    create_fake_stances(poll: poll)
    PollService.update(poll: poll, actor: patrick, params: {recipient_message: 'updated the poll here <br> newline'})
    PollService.close(poll: poll, actor: patrick)
    TopicService.lock(topic: create_discussion.topic, actor: patrick)
    DigestMailer.digest(jennifer.id, 1.hour.ago).deliver_now
    last_email
  end

  def setup_thread_digest_with_standalone_poll
    jennifer.update(email_catch_up_day: 7)

    # Discussion thread with a comment
    CommentService.create(comment: Comment.new(parent: create_discussion, body: "first comment"), actor: patrick)

    # Standalone poll (not inside a discussion)
    standalone = PollService.create(params: {
      title: 'Standalone proposal',
      poll_type: 'proposal',
      opening_at: Time.current,
      closing_at: 3.days.from_now,
      poll_option_names: ['agree', 'disagree', 'abstain'],
      group_id: create_group.id
    }, actor: patrick)

    DigestMailer.digest(jennifer.id, 1.hour.ago).deliver_now
    last_email
  end

  def setup_unread_discussion
    read = Comment.new(parent: create_discussion, body: "Here is some read content")
    unread = Comment.new(parent: create_discussion, body: "Here is some unread content")
    another_unread = Comment.new(parent: create_discussion, body: "Here is some more unread content")
    sign_in patrick

    CommentService.create(comment: read, actor: patrick)
    CommentService.create(comment: unread, actor: jennifer)
    CommentService.create(comment: another_unread, actor: jennifer)
    redirect_to discussion_path(create_discussion)
  end

  def setup_discussion_for_jennifer
    sign_in jennifer
    redirect_to discussion_path(create_discussion)
  end

  def setup_open_and_closed_discussions
    create_closed_discussion
    create_discussion
    sign_in patrick
    patrick.update(experiences: { closingThread: true })
    redirect_to group_path(create_group)
  end

  def setup_pages_of_closed_discussions
    @group = saved(fake_group)
    @group.add_admin!(patrick)
    sign_in patrick
    60.times do
      d = saved(fake_discussion(group: @group))
      d.topic.update!(locked_at: 5.days.ago)
    end
    redirect_to group_path(@group)
  end

  def setup_comment_with_versions
    comment = Comment.new(parent: create_discussion, body: "What star sign are you?")
    CommentService.create(comment: comment, actor: jennifer)
    comment.update(body: "What moon sign are you?")
    comment.update_versions_count
    sign_in patrick
    redirect_to discussion_path(create_discussion)
  end

  def setup_discussion_with_versions
    create_discussion
    create_discussion.update(title: "What moon sign are you?")
    create_discussion.update_versions_count
    sign_in patrick
    redirect_to discussion_path(create_discussion)
  end

  def setup_discussion_with_unsafe_title_version
    create_discussion
    create_discussion.update(title: '<img src=x onerror=alert(document.domain)>')
    create_discussion.update_versions_count
    sign_in patrick
    redirect_to discussion_path(create_discussion)
  end

  # discussion mailer emails

  def setup_discussion_mailer_discussion_created_email
    sign_in jennifer
    @group = Group.create!(name: "Girdy Dancing Shoes", creator: patrick)
    @group.add_admin! patrick
    @group.add_member! jennifer
    blob = ActiveStorage::Blob.create_and_upload!(
      io: File.open(Rails.root.join('spec', 'fixtures', 'images', 'strongbad.png')),
      filename: 'strongbad.png',
      content_type: 'image/jpeg'
    )

    discussion = DiscussionService.create(params: {group_id: @group.id, title: "Let's go to the moon!", description: "A description for this discussion. Should this be rich?", recipient_user_ids: [jennifer.id]}, actor: patrick)
    discussion.files.attach(blob)
    last_email
  end

  def setup_discussion_mailer_discussion_edited_email
    sign_in jennifer
    @group = Group.create!(name: "Girdy Dancing Shoes", creator: patrick)
    @group.add_admin! patrick
    @group.add_member! jennifer
    discussion = DiscussionService.create(params: {group_id: @group.id, title: "Let's go to the moon!", description: "A description for this discussion. Should this be rich?"}, actor: patrick)
    DiscussionService.update(discussion: discussion, actor: patrick, params: {recipient_user_ids: [jennifer.id], recipient_message: 'change message & ampersand <yo>! &nbsp;'})
    last_email
  end

  def setup_discussion_mailer_discussion_announced_email
    sign_in jennifer
    @group = Group.create!(name: "Girdy Dancing Shoes", creator: patrick)
    @group.add_admin! patrick
    @group.add_member! jennifer
    discussion = DiscussionService.create(params: {group_id: @group.id, title: "Let's go to the moon!", description: "A description for this discussion. Should this be rich?"}, actor: patrick)
    TopicService.add_users(topic: discussion.topic, actor: patrick, user_ids: [jennifer.id], emails: nil, audience: nil)
    NotificationService.create!(
      kind: "discussion_announced",
      subject: discussion.created_topic_item,
      actor: patrick,
      recipient_user_ids: [ jennifer.id ]
    )
    last_email
  end

  def setup_discussion_mailer_member_invitation_signed_out
    member = User.create!(
      email: "discussion-member@example.com",
      name: "Discussion Member",
      password: "password",
      email_verified: true,
      legal_accepted: true
    )
    group = Group.create!(name: "Member Invitation Group", creator: patrick)
    group.add_admin! patrick
    group.add_member! member
    discussion = DiscussionService.create(
      params: { group_id: group.id, title: "Member invitation discussion", description: "Private member discussion" },
      actor: patrick
    )
    TopicService.add_users(topic: discussion.topic, actor: patrick, user_ids: [member.id], emails: nil, audience: nil)
    NotificationService.create!(
      kind: "discussion_announced",
      subject: discussion.created_topic_item,
      actor: patrick,
      recipient_user_ids: [member.id]
    )
    last_email
  end

  def setup_discussion_mailer_invitation_created_email
    group = Group.create!(name: "Dirty Dancing Shoes", creator: patrick)
    group.add_admin! patrick
    discussion = DiscussionService.create(params: {group_id: group.id, title: "Let's go to the moon!", description: "A description for this discussion. Should this be rich?"}, actor: patrick)
    PollService.create(params: {
      poll_type: 'proposal',
      title: 'Should we go to the moon?',
      details: 'Poll details for the invitation email.',
      poll_option_names: %w[agree abstain disagree block],
      opening_at: Time.current,
      closing_at: 3.days.from_now,
      topic_id: discussion.topic_id
    }, actor: patrick)
    comment = Comment.new(parent: discussion, body: "body of the comment", author: patrick)
    CommentService.create(comment: comment, actor: patrick)
    users = TopicService.add_users(topic: discussion.topic, actor: patrick, user_ids: nil, emails: 'jen@example.com', audience: nil)
    NotificationService.create!(
      kind: "discussion_announced",
      subject: discussion.created_topic_item,
      actor: patrick,
      recipient_user_ids: users.pluck(:id)
    )
    last_email
  end

  def setup_discussion_mailer_new_comment_email
    @group = Group.create!(name: 'Dirty Dancing Shoes')
    @group.add_admin!(patrick).set_volume!(email: :loud, push: :quiet)
    @group.add_member! jennifer

    @discussion = DiscussionService.create(params: {group_id: @group.id, title: 'What star sign are you?', description: "Wow, what a __great__ day."}, actor: jennifer)
    @comment = Comment.new(author: jennifer, body: "hello _patrick_.", parent: @discussion)
    CommentService.create(comment: @comment, actor: jennifer)
    last_email
  end

  def setup_discussion_mailer_new_comment_thread_subscribed_email
      @group = Group.create!(name: 'Dirty Dancing Shoes')
      @group.add_admin!(patrick).set_volume!(email: :normal, push: :quiet)
      @group.add_member! jennifer

      @discussion = DiscussionService.create(params: {group_id: @group.id, title: 'What star sign are you?', description: "Wow, what a __great__ day."}, actor: jennifer)
      TopicReader.for(user: @patrick, topic: @discussion.topic).set_volume!(email: :loud, push: :quiet)
      @comment = Comment.new(author: jennifer, body: "hello _patrick_.", parent: @discussion)
      CommentService.create(comment: @comment, actor: jennifer)
      last_email
    end

  def setup_discussion_mailer_comment_replied_to_email
    @group = Group.create!(name: 'Dirty Dancing Shoes')
    @group.add_admin!(patrick)
    @group.add_member! jennifer


    @discussion = DiscussionService.create(params: {group_id: @group.id, title: 'What star sign are you?', description: "Wow, what a __great__ day."}, actor: jennifer)
    @comment = Comment.new(body: "hello _patrick.", parent: @discussion)
    CommentService.create(comment: @comment, actor: jennifer)
    @reply_comment = Comment.new(body: "why, hello there @#{jennifer.username}", parent: @comment)
    CommentService.create(comment: @reply_comment, actor: patrick)
    last_email
  end

  def setup_discussion_mailer_user_mentioned_email
    @group = saved fake_group
    GroupService.create(group: @group, actor: patrick)

    @group.add_member! jennifer
    @discussion = DiscussionService.create(params: {group_id: @group.id, description: "hey @#{patrick.username} wanna dance?", title: "Discussion", private: true}, actor: jennifer)
    last_email
  end
end
