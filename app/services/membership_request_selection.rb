# Resolves a membership-request selection from explicit IDs or a group-scoped
# "select all" of pending requests, and enforces all-or-nothing authorization
# before any batch mutation begins.
class MembershipRequestSelection
  FILTER_KEYS = %w[group_id].freeze

  attr_reader :actor

  def self.from_params(params, actor:, pending_only: true)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    select_all = ActiveModel::Type::Boolean.new.cast(raw[:select_all])

    if select_all
      filter_params = normalize_filter_params(raw[:filter_params] || raw.slice(*FILTER_KEYS))
      excluded_ids = normalize_ids(raw[:excluded_membership_request_ids])
      new(
        actor: actor,
        mode: :filter,
        filter_params: filter_params,
        excluded_ids: excluded_ids,
        pending_only: pending_only
      )
    else
      requested_ids = normalize_ids(raw[:membership_request_ids])
      new(
        actor: actor,
        mode: :ids,
        requested_ids: requested_ids,
        pending_only: pending_only
      )
    end
  end

  def self.normalize_ids(raw)
    Array(raw).filter_map { |value| Integer(value, exception: false) }.select(&:positive?).uniq.sort
  end

  def self.normalize_filter_params(raw)
    hash = raw.respond_to?(:to_unsafe_h) ? raw.to_unsafe_h : raw.to_h
    hash = hash.with_indifferent_access.slice(*FILTER_KEYS)
    hash.each_with_object({}.with_indifferent_access) do |(key, value), out|
      next if value.nil? || value == "" || value == []
      out[key] = value
    end
  end

  def initialize(actor:, mode:, requested_ids: [], filter_params: {}, excluded_ids: [], pending_only: true)
    @actor = actor
    @mode = mode
    @requested_ids = requested_ids
    @filter_params = filter_params
    @excluded_ids = excluded_ids
    @pending_only = pending_only
  end

  def select_all?
    @mode == :filter
  end

  def resolve_ids!
    return @resolved_ids if defined?(@resolved_ids)

    @resolved_ids = case @mode
    when :filter
      group_id = Integer(@filter_params[:group_id], exception: false)
      group = group_id ? Group.find_by(id: group_id) : nil
      raise CanCan::AccessDenied unless group
      actor.ability.authorize!(:manage_membership_requests, group)

      scope = group.membership_requests
      scope = scope.pending if @pending_only
      scope = scope.where.not(id: @excluded_ids) if @excluded_ids.any?
      scope.unscope(:order).order(:id).pluck(:id)
    when :ids
      return [] if @requested_ids.empty?

      found_ids = MembershipRequest.where(id: @requested_ids).order(:id).pluck(:id)
      raise CanCan::AccessDenied unless found_ids.size == @requested_ids.size
      found_ids
    end
  end

  def load_requests!
    raise CanCan::AccessDenied unless actor&.is_logged_in? && actor.active?

    ids = resolve_ids!
    return [] if ids.empty?

    MembershipRequest.where(id: ids).includes(:group, :requestor, :responder).order(:id).to_a
  end

  def authorize!(action)
    requests = load_requests!
    requests.each { |request| actor.ability.authorize!(action, request) }
    requests
  end
end
