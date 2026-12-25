# Resolves a membership selection from explicit IDs, a filter-scoped
# "select all", or preloaded Membership records, and enforces all-or-nothing
# authorization before any batch membership mutation begins.
class MembershipSelection
  FILTER_KEYS = %w[
    group_id
    subgroups
    filter
    q
  ].freeze

  attr_reader :actor

  def self.from_params(params, actor:)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    select_all = ActiveModel::Type::Boolean.new.cast(raw[:select_all])

    if select_all
      filter_params = normalize_filter_params(raw[:filter_params] || raw.slice(*FILTER_KEYS))
      excluded_ids = normalize_ids(raw[:excluded_membership_ids])
      new(
        actor: actor,
        mode: :filter,
        filter_params: filter_params,
        excluded_ids: excluded_ids
      )
    else
      requested_ids = normalize_ids(raw[:membership_ids])
      new(
        actor: actor,
        mode: :ids,
        requested_ids: requested_ids
      )
    end
  end

  def self.from_records(memberships, actor:)
    new(
      actor: actor,
      mode: :records,
      records: Array(memberships).compact
    )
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

  def initialize(actor:, mode:, requested_ids: [], filter_params: {}, excluded_ids: [], records: [])
    @actor = actor
    @mode = mode
    @requested_ids = requested_ids
    @filter_params = filter_params
    @excluded_ids = excluded_ids
    @records = records
  end

  def select_all?
    @mode == :filter
  end

  def resolve_ids!
    return @resolved_ids if defined?(@resolved_ids)

    @resolved_ids = case @mode
    when :records
      @records.map(&:id).compact.uniq.sort
    when :filter
      if @filter_params[:group_id].present?
        group = Group.find_by(id: @filter_params[:group_id])
        raise CanCan::AccessDenied unless group
        actor.ability.authorize!(:see_private_content, group)
      end

      chain = MembershipQuery.visible_to(user: actor)
      scope = MembershipQuery.search(chain: chain, params: @filter_params, actor: actor)
      scope = scope.where.not(id: @excluded_ids) if @excluded_ids.any?
      scope.unscope(:order, :includes).distinct.order(:id).pluck(:id)
    when :ids
      return [] if @requested_ids.empty?

      visible_ids = MembershipQuery.visible_to(user: actor)
                                   .where(id: @requested_ids)
                                   .unscope(:includes)
                                   .order(:id)
                                   .pluck(:id)
      raise CanCan::AccessDenied unless visible_ids.size == @requested_ids.size
      visible_ids
    end
  end

  def load_memberships!
    raise CanCan::AccessDenied unless actor&.is_logged_in? && actor.active?

    if @mode == :records
      return @records
    end

    ids = resolve_ids!
    return [] if ids.empty?

    Membership.active.where(id: ids).includes(:group, :user).order(:id).to_a
  end

  def authorize!(action)
    memberships = load_memberships!
    memberships.each { |membership| actor.ability.authorize!(action, membership) }
    memberships
  end
end
