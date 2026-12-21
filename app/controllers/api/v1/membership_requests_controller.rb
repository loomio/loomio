class Api::V1::MembershipRequestsController < Api::V1::RestfulController
  before_action :require_current_user, only: :mine
  before_action :authorize, only: [ :pending, :previous ]

  def pending
    scope = @group.membership_requests.pending
    self.collection_count = scope.count
    @membership_requests = page_collection(scope)
    respond_with_collection
  end

  def mine
    load_and_authorize :group
    @membership_requests = @group.membership_requests.where(requestor_id: current_user.id).order(created_at: :desc, id: :desc).limit(1)
    respond_with_collection
  end

  def previous
    @membership_requests = page_collection(@group.membership_requests.responded_to)
    respond_with_collection
  end

  def approve
    if batch_request?
      result = service.approve_batch(selection: membership_request_selection, actor: current_user)
      respond_with_batch(result)
    else
      service.approve(membership_request: load_resource, actor: current_user)
      respond_with_resource
    end
  end

  def decline
    if batch_request?
      result = service.decline_batch(selection: membership_request_selection, actor: current_user, decline_reason: decline_reason)
      respond_with_batch(result)
    else
      service.decline(membership_request: load_resource, actor: current_user, decline_reason: decline_reason)
      respond_with_resource
    end
  end

  def ignore
    if batch_request?
      result = service.ignore_batch(selection: membership_request_selection, actor: current_user)
      respond_with_batch(result)
    else
      service.ignore(membership_request: load_resource, actor: current_user)
      respond_with_resource
    end
  end

  def unignore
    result = service.unignore_batch(selection: membership_request_selection(pending_only: false), actor: current_user)
    respond_with_batch(result)
  end

  private

  def batch_request?
    params[:id].blank?
  end

  def membership_request_selection(pending_only: true)
    MembershipRequestSelection.from_params(params, actor: current_user, pending_only: pending_only)
  end

  def respond_with_batch(result)
    requests = Array(result[:membership_requests])
    meta = result[:meta] || {}
    if requests.any?
      meta.except(:root).each { |key, value| add_meta(key, value) }
      self.collection = requests
      respond_with_collection
    else
      render json: { membership_requests: [], meta: meta }
    end
  end

  def decline_reason
    if params[:membership_request]
      permitted_params.membership_request[:decline_reason].presence
    elsif params[:decline_reason].is_a?(String)
      params[:decline_reason].presence
    end
  end

  def authorize
    load_and_authorize :group
    current_user.ability.authorize! :manage_membership_requests, @group
  end
end
