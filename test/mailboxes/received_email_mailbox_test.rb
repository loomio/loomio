require 'test_helper'

class ReceivedEmailMailboxTest < ActionMailbox::TestCase
  inline_jobs "duplicate Message-ID forwards one copy to a staff mailbox",
              "email from alias creates notification",
              "mailing list envelope recipient creates an unknown sender notification"
  setup do
    hex = SecureRandom.hex(4)
    @user = User.create!(name: "mboxuser#{hex}", email: "mboxuser#{hex}@example.com", username: "mboxuser#{hex}", email_verified: true)
    @alien = User.create!(name: "mboxother#{hex}", email: "mboxother#{hex}@example.com", username: "mboxother#{hex}", email_verified: true)
    @group = Group.new(name: "mboxgroup#{hex}", group_privacy: 'secret', handle: "mboxgroup#{hex}")
    @group.creator = @user
    @group.save!
    @group.add_admin!(@user)
    @group.add_member!(@alien)

    @discussion = DiscussionService.create(params: { title: "Mbox Discussion #{hex}", group_id: @group.id }, actor: @user)

    @poll = PollService.create(params: {
      title: "Mbox Poll #{hex}",
      poll_type: 'proposal',
      topic_id: @discussion.topic.id,
      closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree abstain]
    }, actor: @user)

    @comment = Comment.new(parent: @discussion, body: "parent comment")
    CommentService.create(comment: @comment, actor: @user)
    ActionMailer::Base.deliveries.clear
  end

  test "ignores emails from reply_hostname" do
    receive_inbound_email_from_mail(
      to: "homer@reply.loomio.test",
      from: "someone@reply.loomio.test",
      subject: "anything in the subject",
      body: "body example"
    )

    assert_empty ActionMailer::Base.deliveries
  end

  test "decodes RFC 2047 encoded subject headers" do
    to_address = "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}"

    raw_email = Mail.new do
      from    "mboxuser@example.com"
      to      to_address
      subject "=?UTF-8?Q?Caf=C3=A9_discussion_about_na=C3=AFve_approach?="
      body    "Test body with encoded subject"
    end
    # Set from to match the user's email for routing
    raw_email.from = @user.name_and_email

    assert_difference 'Discussion.count', 1 do
      receive_inbound_email_from_source(raw_email.to_s)
    end

    email = InboundEmailMessage.new(ActionMailbox::InboundEmail.order(:id).last)
    assert_equal 'Café discussion about naïve approach', email.subject
    assert_equal 'Café discussion about naïve approach', Discussion.last.title
  end

  test "decodes RFC 2047 encoded from headers" do
    to_address = "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}"

    raw_email = Mail.new do
      to      to_address
      subject "Test subject"
      body    "Test body"
    end
    raw_email.from = "=?UTF-8?Q?Bj=C3=B6rk?= <#{@user.email}>"

    assert_difference 'Discussion.count', 1 do
      receive_inbound_email_from_source(raw_email.to_s)
    end

    email = InboundEmailMessage.new(ActionMailbox::InboundEmail.order(:id).last)
    assert_equal 'Björk', email.sender_name
  end

  test "creates a reply to comment via email" do
    assert_difference 'Comment.count', 1 do
      receive_inbound_email_from_mail(
        to: "c=#{@comment.id}&d=#{@discussion.id}&u=#{@user.id}&k=#{@user.email_api_key}@#{ENV['REPLY_HOSTNAME']}",
        from: "someone@gmail.com",
        body: "reply to comment via email"
      )
    end
    c = Comment.last
    assert_equal @user, c.author
    assert_equal @comment, c.parent
    assert_equal @discussion, c.topic.discussion
    assert_equal 'reply to comment via email', c.body
  end

  test "creates a comment on a poll via email" do
    assert_difference 'Comment.count', 1 do
      receive_inbound_email_from_mail(
        from: "hello@example.com",
        to: "pt=p&pi=#{@poll.id}&d=#{@discussion.id}&u=#{@user.id}&k=#{@user.email_api_key}@#{ENV['REPLY_HOSTNAME']}",
        body: "comment on a poll via email"
      )
    end
    c = Comment.last
    assert_equal @user, c.author
    assert_equal @poll, c.parent
    assert_equal @discussion, c.topic.discussion
    assert_equal "comment on a poll via email", c.body
  end

  test "creates a comment on a standalone poll via email" do
    poll = create_standalone_poll

    assert_difference 'Comment.count', 1 do
      receive_inbound_email_from_mail(
        from: "hello@example.com",
        to: "pt=p&pi=#{poll.id}&u=#{@user.id}&k=#{@user.email_api_key}@#{ENV['REPLY_HOSTNAME']}",
        body: "comment on a standalone poll via email"
      )
    end
    c = Comment.last
    assert_equal @user, c.author
    assert_equal poll, c.parent
    assert_equal poll.topic, c.topic
    assert_equal "comment on a standalone poll via email", c.body
  end

  test "replies by email to the notification of a comment on a standalone poll" do
    poll = create_standalone_poll
    comment = CommentService.create(comment: Comment.new(parent: poll, body: "comment on the poll"), actor: @alien)
    mail = NotificationMailer.topic_item(@user.id, comment.created_topic_item.id).deliver_now

    assert_difference 'Comment.count', 1 do
      receive_inbound_email_from_mail(
        from: @user.name_and_email,
        to: mail.reply_to,
        subject: "Re: #{mail.subject}",
        body: "reply to a comment on a standalone poll"
      )
    end
    c = Comment.last
    assert_equal @user, c.author
    assert_equal comment, c.parent
    assert_equal poll.topic, c.topic
  end

  test "creates a comment via email without a parent" do
    assert_difference 'Comment.count', 1 do
      receive_inbound_email_from_mail(
        from: "hello@example.com",
        to: "d=#{@discussion.id}&u=#{@user.id}&k=#{@user.email_api_key}@#{ENV['REPLY_HOSTNAME']}",
        body: "comment via email without a parent"
      )
    end
    c = Comment.last
    assert_equal @user, c.author
    assert_equal @discussion, c.parent
    assert_equal @discussion, c.topic.discussion
    assert_equal 'comment via email without a parent', c.body
  end

  test "invalid group handle" do
    assert_no_difference 'Discussion.count' do
      receive_inbound_email_from_mail(
        from: @user.name_and_email,
        to: "invalid@#{ENV['REPLY_HOSTNAME']}",
        subject: "the topic at hand",
        body: "greetings earthlings"
      )
    end
  end

  test "member email starts a discussion" do
    assert_difference 'Discussion.count', 1 do
      receive_inbound_email_from_mail(
        from: @user.name_and_email,
        to: "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}",
        subject: "the topic at hand",
        body: "greetings earthlings"
      )
    end
    d = Discussion.last
    assert_equal @user, d.author
    assert_equal @group.handle, d.group.handle
    assert_equal "greetings earthlings", d.body
    assert ActionMailbox::InboundEmail.order(:id).last.processing_completed_at
    assert_empty PendingEmail.all
  end

  test "duplicate Message-ID creates one discussion" do
    message_id = "duplicate-#{SecureRandom.hex(4)}@example.com"
    sender = @user.name_and_email
    recipient = "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}"
    source = ->(uuid) do
      raw_email = Mail.new do
        from       sender
        to         recipient
        subject    'Retried inbound email'
        message_id message_id
        body       'This message must create one thread'
      end
      raw_email['harakadata'] = {
        rcpt_to: [recipient],
        uuid: uuid
      }.to_json
      raw_email.to_s
    end

    assert_difference 'Discussion.count', 1 do
      receive_inbound_email_from_source(source.call('first-delivery'))
      receive_inbound_email_from_source(source.call('retried-delivery'))
    end

    assert_equal 1, ActionMailbox::InboundEmail.where(message_id: message_id).where.not(processing_completed_at: nil).count
    assert_equal ['delivered', 'delivered'], ActionMailbox::InboundEmail.where(message_id: message_id).order(:id).map(&:status)
  end

  test "email from alias creates notification" do
    receive_inbound_email_from_mail(
      from: 'alias@gmail.com',
      to: "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}",
      subject: "the topic at hand",
      body: "greetings earthlings"
    )

    email = PendingEmail.last
    assert_equal false, email.released
    assert_equal @group.id, email.group_id
    notification = Notification.find_by!(kind: "unknown_sender", subject: email)
    assert_equal @group.admins.pluck(:id), notification.notification_deliveries.pluck(:recipient_id)
  end

  test "mailing list envelope recipient creates an unknown sender notification" do
    raw_email = Mail.new do
      from    'mailing-list-sender@example.com'
      to      'Mailing list <list@example.com>'
      subject 'Mailing list message'
      body    'Message delivered through a mailing list'
    end
    raw_email['harakadata'] = {
      mail_from: 'list-bounces@example.com',
      rcpt_to: ["#{@group.handle}@#{ENV['REPLY_HOSTNAME']}"]
    }.to_json

    assert_difference -> { Notification.where(kind: "unknown_sender").count }, 1 do
      receive_inbound_email_from_source(raw_email.to_s)
    end

    email = PendingEmail.last
    assert_equal false, email.released
    assert_equal @group.id, email.group_id
    assert_equal 'mailing-list-sender@example.com', email.sender_email
    notification = Notification.find_by!(kind: "unknown_sender", subject: email)
    assert_equal @group.admins.pluck(:id), notification.notification_deliveries.pluck(:recipient_id)
  end

  test "validated member alias starts a discussion" do
    MemberEmailAlias.create!(
      user_id: @user.id,
      email: 'memberalias@example.com',
      group_id: @group.id,
      author_id: @group.admins.first.id
    )

    assert_difference 'Discussion.count', 1 do
      receive_inbound_email_from_mail(
        from: 'memberalias@example.com',
        to: "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}",
        subject: "the topic at hand",
        body: "greetings earthlings"
      )
    end
    d = Discussion.last
    assert_equal @user, d.author
    assert_equal @group.handle, d.group.handle
    assert_equal "greetings earthlings", d.body
    assert ActionMailbox::InboundEmail.order(:id).last.processing_completed_at
    assert_empty PendingEmail.all
  end

  test "blocked member alias does not start discussion" do
    MemberEmailAlias.create!(
      user_id: nil,
      email: 'blockedalias@example.com',
      group_id: @group.id,
      author_id: @group.admins.first.id
    )

    assert_no_difference 'Discussion.count' do
      receive_inbound_email_from_mail(
        from: 'blockedalias@example.com',
        to: "#{@group.handle}@#{ENV['REPLY_HOSTNAME']}",
        subject: "the topic at hand",
        body: "greetings earthlings"
      )
    end
    e = PendingEmail.last
    assert e.blocked?
    assert_equal @group.id, e.group_id
  end
  test 'personal reply tokens do not bypass revoked membership or inactive account boundaries' do
    discussion = discussions(:discussion)
    %i[member_normal former_member_loud inactive_member_loud alien].each do |role|
      actor = users(role)
      token = role == :member_normal ? 'invalid-key' : actor.email_api_key
      assert_no_difference ['Comment.count', 'PendingEmail.count'] do
        receive_inbound_email_from_mail(from: actor.email,
          to: "d=#{discussion.id}&u=#{actor.id}&k=#{token}@#{ENV.fetch('REPLY_HOSTNAME')}",
          subject: 'Unauthorized reply', body: 'Must not publish')
      end
    end
  end

  private

  def create_standalone_poll
    PollService.create(params: {
      title: "Mbox Standalone Poll",
      poll_type: 'proposal',
      group_id: @group.id,
      closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree abstain]
    }, actor: @user)
  end
end
