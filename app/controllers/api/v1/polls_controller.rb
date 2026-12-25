class Api::V1::PollsController < Api::V1::RestfulController
  before_action :require_current_user, only: [:create, :remind_preview, :undiscard]

  # The votes page has one row shape for both voting modes. Anonymous rows
  # come only from the electorate; ballot choices are never joined to voters.
  def votes
    @poll = load_and_authorize(:poll)
    render json: PollVotesService.list(
      poll: @poll,
      actor: current_user,
      params: params,
      paginate: ->(scope) { page_collection_bounded(scope) }
    ), root: false
  end

  def legacy_vote_reasons
    poll = load_and_authorize(:poll)
    raise ActiveRecord::RecordNotFound unless poll.closed? && poll.anonymous? && poll.legacy_anonymous_vote_reasons.exists?

    reasons = poll.legacy_anonymous_vote_reasons
                  .joins(:anonymous_ballot)
                  .includes(anonymous_ballot: :anonymous_ballot_choices)
                  .order("anonymous_ballots.id")

    render json: reasons.map { |reason|
      ballot = reason.anonymous_ballot
      {
        body: reason.body,
        none_of_the_above: ballot.none_of_the_above?,
        choices: ballot.anonymous_ballot_choices.sort_by(&:poll_option_id).map { |choice|
          {
            poll_option_id: choice.poll_option_id,
            score: choice.score
          }
        }
      }
    }, root: false
  end

  def show
    self.resource = load_and_authorize(:poll)
    accept_pending_membership
    respond_with_resource
  end

  def remind_preview
    render root: false, json: service.remind_preview_batch(selection: poll_selection, actor: current_user)
  end

  def remind
    if batch_request?
      require_current_user
      return if performed?
      result = service.remind_batch(selection: poll_selection, params: params, actor: current_user)
      respond_with_batch(result)
    else
      notification = service.remind(poll: load_and_authorize(:poll), actor: current_user, params: resource_params)
      render json: {count: notification.recipient_user_ids.count}
    end
  end

  def index
    instantiate_collection do |collection|
      filtered = PollQuery.filter(chain: collection, params: params, user: current_user)
      case params[:sort]
      when 'closing_soon'
        filtered.order(Arel.sql('polls.closing_at ASC NULLS LAST, polls.id ASC'))
      when 'oldest'
        filtered.order(created_at: :asc, id: :asc)
      else
        filtered.order(created_at: :desc, id: :desc)
      end
    end
    respond_with_collection
  end

  def close
    if batch_request?
      require_current_user
      return if performed?
      result = service.close_batch(selection: poll_selection, actor: current_user)
      respond_with_batch(result)
    else
      service.close(poll: load_resource, actor: current_user) { |topic_item| @topic_item = topic_item }
      respond_with_resource
    end
  end

  def cancel_event
    service.cancel_event(poll: load_resource, actor: current_user)
    respond_with_resource
  end

  def open
    self.resource = service.open(poll: load_resource, actor: current_user, params: open_params)
    if resource.errors.empty?
      respond_with_resource
    else
      respond_with_errors
    end
  end

  def set_voter_weight
    voter = service.set_anonymous_voter_weight(
      poll: load_resource,
      voter_id: params.require(:voter_id),
      weight: params.require(:weight),
      actor: current_user
    )
    render json: { voter_id: voter.voter_id, weight: VoteWeight.format(voter.weight) }
  end

  def reopen
    service.reopen(poll: load_resource, params: resource_params, actor: current_user) { |topic_item| @topic_item = topic_item }
    respond_with_resource
  end

  def discard
    if batch_request?
      require_current_user
      return if performed?
      result = service.discard_batch(selection: poll_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      service.discard(poll: resource, actor: current_user) { |topic_item| @topic_item = topic_item }
      respond_with_resource
    end
  end

  def undiscard
    result = service.undiscard_batch(
      selection: poll_selection(include_discarded: true),
      params: params,
      actor: current_user
    )
    respond_with_batch(result)
  end

  def voters
    load_and_authorize(:poll)
    if !@poll.anonymous
      self.collection = User.with_attached_uploaded_avatar.where(id: @poll.voter_ids)
    else
      self.collection = User.none
    end
      cache = RecordCache.for_collection(collection, current_user.id, exclude_types)
      respond_with_collection serializer: AuthorSerializer, root: :users, scope: {cache: cache, exclude_types: exclude_types}
  end

  def create
    self.resource = service.create(params: resource_params, actor: current_user) { |topic_item| @topic_item = topic_item }
    respond_with_resource
  end

  private

  def batch_request?
    params[:id].blank?
  end

  def poll_selection(include_discarded: false)
    PollSelection.from_params(params, actor: current_user, include_discarded: include_discarded)
  end

  def respond_with_batch(result)
    meta = { root: :polls, updated_count: result.updated_count }
    meta.merge!(result.extra_meta) if result.extra_meta.present?
    meta[:undo] = result.undo if result.undo

    if result.refresh?
      meta[:refresh] = true
      render json: { polls: [], meta: meta }
      return
    end

    if result.polls.empty?
      render json: { polls: [], meta: meta }
      return
    end

    meta.except(:root).each { |key, value| add_meta(key, value) }
    self.collection = result.polls
    respond_with_collection
  end

  def open_params
    source = params[:poll].is_a?(ActionController::Parameters) ? params[:poll] : params
    source.permit(
      :opening_at,
      :closing_at,
      :notify_recipients,
      :notify_on_open,
      :notify_on_closing_soon,
      :issue_votes_to_new_members,
      :include_actor,
      :recipient_audience,
      :recipient_message,
      recipient_user_ids: [],
      recipient_emails: [],
      recipient_chatbot_ids: []
    )
  end

  def accessible_records
    PollQuery.relevant_to(user: current_user, group_ids: poll_group_ids)
  end

  def poll_group_ids
    if params[:group_id].present?
      group = Group.find_by(id: params[:group_id])
      return group ? [group.id] : [-1]
    end
    return [] if params[:group_key].blank?
    return [] unless group = Group.find_by(key: params[:group_key])

    (params[:subgroups] == "none") ? [group.id] : group.id_and_subgroup_ids
  end
end
