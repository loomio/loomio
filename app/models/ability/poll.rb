module Ability::Poll
  def initialize(user)
    super(user)

    can :vote_in, ::Poll do |poll|
      poll.active? && eligible_voter?(poll)
    end

    # Exports hold nothing the viewer cannot already see, so visitors to
    # public threads can export too, as with thread markdown.
    can [:export], ::Poll do |poll|
      next false unless user.can?(:show, poll)

      poll.results_available?
    end

    # Poll admins can export the electorate and configured vote weights on
    # anonymous or weighted polls before closing (without voting status or
    # ballot data) for pre-vote review.
    can :export_voters, ::Poll do |poll|
      next false unless user.is_logged_in? && user.can?(:show, poll)

      (poll.anonymous? || poll.weighted_voting?) && !poll.discarded? && !poll.closed? && poll.admins.exists?(user.id)
    end

    # The anonymous electorate is visible to everyone who can see the results.
    # Anonymous polls hide results until they close, so this is after
    # closing. Rows never include ballot choices or voting times.
    can :view_anonymous_voters, ::Poll do |poll|
      poll.anonymous? && user.can?(:show, poll) && poll.results_available?
    end

    can [:show], ::Poll do |poll|
      PollQuery.visible_to(user: user, topic_id: poll.topic_id).exists?(poll.id)
    end

    can [ :create ], ::Poll do |poll|
      topic = poll.topic
      group = topic.group
      (topic.topicable_type != 'Poll' || topic.topicable_id.nil?) &&
      group.enabled? &&
      !topic.locked_at &&
      (!topic.polls_one_at_a_time? || !topic.polls.active.exists?) &&
      (poll.poll_template_id.nil? || poll.poll_template.public? || user.group_ids.include?(poll.poll_template.group_id)) &&
      (group.admins_or_moderators_include?(user) ||
       topic.admins_include?(user) ||
       (group.present? ? (group.members_can_raise_motions && group.members_include?(user)) : topic.members_include?(user)))
    end

    can_manage_poll = ->(poll) do
      poll.admins.exists?(user.id) ||
        (user.is_logged_in? && poll.author_id == user.id && poll.members.exists?(user.id))
    end

    can [ :announce ], ::Poll do |poll|
      topic = poll.topic
      group = topic.group
      next false if topic.locked_at
      if topic.group_id
        group.admins_or_moderators_include?(user) || can_manage_poll.call(poll)
      else
        can_manage_poll.call(poll) || (!poll.specified_voters_only && topic.members.exists?(user.id))
      end
    end

    can [ :remind ], ::Poll do |poll|
      poll.opened? && !poll.topic.locked_at &&
      if poll.group_id
        poll.group.admins_or_moderators_include?(user) || can_manage_poll.call(poll)
      else
        can_manage_poll.call(poll) ||
        (!poll.specified_voters_only && poll.members.exists?(user.id))
      end
    end

    can [:add_voters], ::Poll do |poll|
      can_manage_poll.call(poll)
    end

    can [:update], ::Poll do |poll|
      !poll.topic.locked_at &&
      !poll.discarded? &&
      can_manage_poll.call(poll) && !poll.closed?
    end

    can [:destroy], ::Poll do |poll|
      !poll.topic.locked_at &&
      !poll.discarded? &&
      can_manage_poll.call(poll)
    end

    can :open, ::Poll do |poll|
      !poll.opened? &&
      !poll.closed? &&
      !poll.discarded? &&
      !poll.topic.locked_at &&
      can_manage_poll.call(poll)
    end

    can :manage_anonymous_voter_weights, ::Poll do |poll|
      poll.anonymous? &&
      poll.weighted_voting? &&
      !poll.opened? &&
      !poll.closed? &&
      !poll.discarded? &&
      !poll.topic.locked_at &&
      !poll.anonymous_votes_cast? &&
      poll.admins.exists?(user.id)
    end

    can :remove_anonymous_voter, ::Poll do |poll|
      poll.anonymous? &&
      !poll.opened? &&
      !poll.closed? &&
      !poll.discarded? &&
      !poll.topic.locked_at &&
      !poll.anonymous_votes_cast? &&
      poll.admins.exists?(user.id)
    end

    can :close, ::Poll do |poll|
      poll.active? &&
      can_manage_poll.call(poll)
    end

    can :reopen, ::Poll do |poll|
      poll.closed? &&
      (!poll.event? || !poll.event_cancelled?) &&
      poll.hide_results != 'until_closed' &&
      !poll.anonymous? &&
      !poll.topic.locked_at &&
      can_manage_poll.call(poll)
    end
  end

  # A form can outlive the voting period. Only explain the closure to someone
  # who could otherwise submit this vote.
  def unauthorized_message(action, subject)
    if action == :vote_in && subject.is_a?(::Poll)
      poll = subject
    elsif action == :update && subject.is_a?(::Stance) && subject.participant_id == @user.id && subject.latest?
      poll = subject.poll
    end

    return super unless poll && poll.kept? && poll.opened? && !poll.active?
    return super if group_disabled_or_discarded?(poll.group) || !eligible_voter?(poll)

    I18n.t('errors.voting_closed')
  end

  private

  def eligible_voter?(poll)
    return false unless @user.is_logged_in? && @user.deactivated_at.nil?
    return false unless @user.can?(:show, poll)
    # Public visibility does not preserve a departed group member's vote.
    return false if poll.group_id && !poll.topic.members_include?(@user)

    if poll.anonymous?
      poll.anonymous_poll_voters.active.where(ballot_submitted: false).exists?(voter_id: @user.id)
    else
      # Members of open polls get a stance when they join, fixing their vote weight.
      poll.voters_unmasked.exists?(@user.id)
    end
  end
end
