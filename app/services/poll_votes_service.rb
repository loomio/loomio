# Shared read-model and security boundary for poll voter lists, participation
# verification, and voter roll exports. Keeps API responses and CSV/XLSX
# exports aligned on role visibility, participation thresholds, and weight sums.
class PollVotesService
  def self.list(poll:, actor:, params: {}, paginate: nil)
    new(poll: poll, actor: actor).list(params: params, paginate: paginate)
  end

  def self.anonymous_roll(poll:, actor:)
    new(poll: poll, actor: actor).anonymous_roll
  end

  def self.preopen_roll(poll:, actor:)
    new(poll: poll, actor: actor).preopen_roll
  end

  def self.reconciliation_totals(poll:, include_none_of_the_above: true)
    data = {
      vote_count_eligible: poll.vote_count_eligible,
      vote_count_cast: poll.vote_count_cast,
      vote_count_uncast: poll.vote_count_uncast
    }
    if poll.weighted_voting?
      data[:vote_weight_eligible] = PollService.result_number(poll.vote_weight_eligible)
      data[:vote_weight_cast] = PollService.result_number(poll.vote_weight_cast)
      data[:vote_weight_uncast] = PollService.result_number(poll.vote_weight_uncast)
      if include_none_of_the_above && poll.show_none_of_the_above?
        data[:vote_weight_none_of_the_above] = PollService.result_number(poll.vote_weight_none_of_the_above)
      end
    end
    data
  end

  def initialize(poll:, actor:)
    @poll = poll
    @actor = actor || LoggedOutUser.new
    @show_voter_details = @poll.voter_details_visible_to?(@actor)
    @show_voter_email = @poll.voter_email_visible_to?(@actor)
    @show_voter_weights = @poll.voter_weights_visible_to?(@actor)
  end

  def list(params: {}, paginate: nil)
    return list_identified(params: params, paginate: paginate) unless @poll.anonymous?

    @actor.ability.authorize!(:view_anonymous_voters, @poll)
    participation_status_visible = @poll.participation_status_visible?

    scope = @poll.anonymous_poll_voters.active
    scope = scope.joins(:voter).merge(voters_matching_name(params[:name])) if params[:name].present?
    if participation_status_visible
      scope = scope.where(ballot_submitted: true) if params[:stance_filter] == 'cast'
      scope = scope.where(ballot_submitted: false) if params[:stance_filter] == 'uncast'
    end

    total = scope.count
    ordered = scope.order(id: :desc)
    records = (paginate ? paginate.call(ordered) : ordered).to_a

    meta = {
      total:,
      show_voter_details: @show_voter_details,
      show_voter_email: @show_voter_email,
      show_voter_weights: @show_voter_weights,
      participation_status_visible:,
      participation_status_votes_required: @poll.participation_status_votes_required,
      opened_at: @poll.opened_at&.iso8601,
      closed_at: @poll.closed_at&.iso8601
    }.merge(self.class.reconciliation_totals(poll: @poll))

    if @show_voter_details && @poll.late_voter_cutoff
      meta[:late_voters_count] = @poll.anonymous_poll_voters.active.where('invited_at > ?', @poll.late_voter_cutoff).count
    end

    {
      meta:,
      voters: project_anonymous_voters(
        records,
        include_avatars: true,
        include_status: participation_status_visible,
        include_weights: @show_voter_weights,
        include_own_weight: true
      )
    }
  end

  # Deterministic ID order ensures the exported roll never reflects submission
  # order, and rows carry only authorized participation metadata.
  def anonymous_roll
    raise CanCan::AccessDenied unless @poll.anonymous? && @poll.closed?

    participation_status_visible = @poll.participation_status_visible?
    records = @poll.anonymous_poll_voters.active.order(:id).to_a
    include_own_weight = @poll.weighted_voting? && @actor.is_logged_in? &&
      records.any? { |record| record.voter_id == @actor.id }

    {
      meta: {
        show_voter_details: @show_voter_details,
        show_voter_email: @show_voter_email,
        show_voter_weights: @show_voter_weights,
        show_own_weight: include_own_weight,
        participation_status_visible:
      },
      voters: project_anonymous_voters(
        records,
        include_avatars: false,
        include_status: participation_status_visible,
        include_weights: @show_voter_weights,
        include_own_weight: include_own_weight
      )
    }
  end

  # Pre-vote / admin electorate roll: includes eligible voters and configured
  # vote weights only, never voting status, cast counts, or ballot choices.
  def preopen_roll
    raise CanCan::AccessDenied unless @actor.can?(:export_voters, @poll)

    voters = if @poll.anonymous?
      records = @poll.anonymous_poll_voters.active.order(:id).to_a
      project_anonymous_voters(
        records,
        include_avatars: false,
        include_status: false,
        include_weights: @poll.weighted_voting?,
        include_own_weight: false
      )
    else
      records = @poll.stances.latest.order(:id).to_a
      project_preopen_stances(records)
    end

    {
      meta: {
        show_voter_details: @show_voter_details,
        show_voter_email: @show_voter_email,
        show_voter_weights: @poll.weighted_voting?
      },
      voters:
    }
  end

  private

  def list_identified(params:, paginate:)
    show_results = @poll.results_visible?(voted: @poll.stances.latest.cast.exists?(participant_id: @actor.id))
    stances = @poll.stances.latest
    stances = stances.joins(:participant).merge(voters_matching_name(params[:name])) if params[:name].present?
    stances = stances.cast if params[:stance_filter] == 'cast'
    stances = stances.uncast if params[:stance_filter] == 'uncast'
    if show_results
      stances = stances.joins(:poll_options).where(poll_options: { id: params[:poll_option_id] }) if params[:poll_option_id].present?
    elsif !@poll.results_available?
      stances = stances.where(participant_id: @actor.id)
    end

    total = stances.count
    ordered = stances.order('stances.cast_at DESC NULLS LAST, stances.created_at DESC, stances.id DESC')
    records = (paginate ? paginate.call(ordered) : ordered).to_a

    meta = {
      total:,
      show_voter_details: @show_voter_details,
      show_voter_email: @show_voter_email,
      show_voter_weights: @show_voter_weights
    }
    if @poll.results_available?
      meta[:opened_at] = @poll.opened_at&.iso8601
      meta[:closed_at] = @poll.closed_at&.iso8601
      meta.merge!(self.class.reconciliation_totals(poll: @poll, include_none_of_the_above: show_results))
    end

    context = load_context(
      voter_ids: records.map(&:participant_id),
      inviter_ids: records.map(&:inviter_id),
      include_avatars: true
    )

    voters = records.map do |stance|
      row = build_voter_row(
        voter: context[:users].fetch(stance.participant_id),
        inviter: context[:inviters][stance.inviter_id],
        membership: context[:memberships][stance.participant_id],
        invited_at: stance.created_at,
        include_avatars: true,
        include_added_after_open: false,
        email_visible: context[:email_visible_user_ids].include?(stance.participant_id)
      )
      row[:vote_cast] = stance.cast_at.present?
      row[:option_scores] = stance.option_scores if show_results && stance.cast_at.present?
      row[:weight] = VoteWeight.format(stance.weight) if @poll.weighted_voting?
      row
    end

    { meta:, voters: }
  end

  def project_anonymous_voters(records, include_avatars:, include_status:, include_weights:, include_own_weight:)
    context = load_context(
      voter_ids: records.map(&:voter_id),
      inviter_ids: records.map(&:inviter_id),
      include_avatars:
    )

    records.map do |record|
      row = build_voter_row(
        voter: context[:users].fetch(record.voter_id),
        inviter: context[:inviters][record.inviter_id],
        membership: context[:memberships][record.voter_id],
        invited_at: record.invited_at,
        include_avatars:,
        include_added_after_open: @poll.opened_at.present?,
        email_visible: context[:email_visible_user_ids].include?(record.voter_id)
      )
      row[:vote_cast] = record.ballot_submitted if include_status
      if @poll.weighted_voting? && (include_weights || (include_own_weight && record.voter_id == @actor.id))
        row[:weight] = VoteWeight.format(record.weight)
      end
      row
    end
  end

  def project_preopen_stances(records)
    context = load_context(
      voter_ids: records.map(&:participant_id),
      inviter_ids: records.map(&:inviter_id),
      include_avatars: false
    )

    records.map do |record|
      row = build_voter_row(
        voter: context[:users].fetch(record.participant_id),
        inviter: context[:inviters][record.inviter_id],
        membership: context[:memberships][record.participant_id],
        invited_at: record.created_at,
        include_avatars: false,
        include_added_after_open: @poll.opened_at.present?,
        email_visible: context[:email_visible_user_ids].include?(record.participant_id)
      )
      row[:weight] = VoteWeight.format(record.weight) if @poll.weighted_voting?
      row
    end
  end

  def load_context(voter_ids:, inviter_ids:, include_avatars:)
    users_scope = include_avatars ? User.with_attached_uploaded_avatar : User
    users = users_scope.where(id: voter_ids).index_by(&:id)
    {
      users: users,
      memberships: @show_voter_details ? @poll.group.memberships.where(user_id: voter_ids).index_by(&:user_id) : {},
      inviters: @show_voter_details ? User.where(id: inviter_ids.compact).index_by(&:id) : {},
      email_visible_user_ids: @show_voter_email ? UserEmailVisibility.visible_user_ids(actor: @actor, user_ids: voter_ids, users: users.values) : Set.new
    }
  end

  def build_voter_row(voter:, inviter:, membership:, invited_at:, include_avatars:, include_added_after_open:, email_visible:)
    row = {
      voter_id: voter.id,
      voter_name: voter.name
    }
    if include_avatars
      row[:voter_thumb_url] = voter.thumb_url
      row[:voter_avatar_initials] = voter.avatar_initials
    end
    if @show_voter_details
      row[:member_since] = membership&.accepted_at&.to_date&.iso8601
      row[:inviter_name] = inviter&.name
      row[:invited_on] = invited_at&.to_date&.iso8601
      row[:added_after_open] = @poll.added_after_open?(invited_at) if include_added_after_open
      row[:voter_email] = voter.email if @show_voter_email && email_visible
    end
    row
  end

  def voters_matching_name(query)
    if @show_voter_email
      UserEmailVisibility.search_users(query, actor: @actor)
    else
      User.search(query)
    end
  end
end
