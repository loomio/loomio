# Resolves a poll selection from explicit IDs, a filter-scoped "select all",
# or preloaded Poll records, and enforces all-or-nothing authorization before
# any batch poll mutation or notification begins.
class PollSelection
  FILTER_KEYS = %w[
    group_id
    group_key
    subgroups
    discussion_id
    discussion_key
    tags
    status
    author_id
    poll_type
    query
    direct
    exclude_direct
  ].freeze

  attr_reader :actor

  def self.from_params(params, actor:, include_discarded: false)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    select_all = ActiveModel::Type::Boolean.new.cast(raw[:select_all])

    if select_all
      filter_params = normalize_filter_params(raw[:filter_params] || raw.slice(*FILTER_KEYS))
      excluded_ids = normalize_ids(raw[:excluded_poll_ids])
      new(
        actor: actor,
        mode: :filter,
        filter_params: filter_params,
        excluded_ids: excluded_ids,
        include_discarded: include_discarded
      )
    else
      requested_ids = normalize_ids(raw[:poll_ids])
      new(
        actor: actor,
        mode: :ids,
        requested_ids: requested_ids,
        include_discarded: include_discarded
      )
    end
  end

  def self.from_records(polls, actor:, include_discarded: false)
    new(
      actor: actor,
      mode: :records,
      records: Array(polls).compact,
      include_discarded: include_discarded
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

  def initialize(actor:, mode:, requested_ids: [], filter_params: {}, excluded_ids: [], records: [], include_discarded: false)
    @actor = actor
    @mode = mode
    @requested_ids = requested_ids
    @filter_params = filter_params
    @excluded_ids = excluded_ids
    @records = records
    @include_discarded = include_discarded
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
      raise CanCan::AccessDenied if @include_discarded

      chain = PollQuery.relevant_to(user: actor, group_ids: filter_group_ids)
      scope = PollQuery.filter(chain: chain, params: @filter_params, user: actor)
      scope = scope.where.not(id: @excluded_ids) if @excluded_ids.any?
      scope.unscope(:order, :includes).distinct.order(:id).pluck(:id)
    when :ids
      return [] if @requested_ids.empty?

      if @include_discarded
        found_ids = Poll.where(id: @requested_ids).order(:id).pluck(:id)
        raise CanCan::AccessDenied unless found_ids.size == @requested_ids.size
        found_ids
      else
        visible_ids = PollQuery.visible_to(user: actor, poll_ids: @requested_ids)
                               .unscope(:includes)
                               .order(:id)
                               .pluck(:id)
        raise CanCan::AccessDenied unless visible_ids.size == @requested_ids.size
        visible_ids
      end
    end
  end

  # Enforce all-or-nothing authorization across every poll in the selection.
  def authorize!(action)
    raise CanCan::AccessDenied unless actor&.is_logged_in? && actor.active?

    if @mode == :records
      @records.each { |poll| authorize_poll!(action, poll) }
      return resolve_ids!
    end

    ids = resolve_ids!
    return ids if ids.empty?

    Poll.where(id: ids).includes(:topic, topic: :group).find_each do |poll|
      authorize_poll!(action, poll)
    end

    ids
  end

  private

  def authorize_poll!(action, poll)
    if action.to_sym == :undiscard
      # Discarded polls fail Ability::Poll#destroy because of !poll.discarded?.
      # Mirror destroy's management + group-enabled rules for undiscard.
      raise CanCan::AccessDenied if poll.topic.locked_at.present?
      raise CanCan::AccessDenied unless poll.group.blank? || poll.group.enabled?
      can_manage = poll.admins.exists?(actor.id) ||
                   (poll.author_id == actor.id && poll.members.exists?(actor.id))
      raise CanCan::AccessDenied unless can_manage
    else
      actor.ability.authorize!(action, poll)
    end
  end

  def filter_group_ids
    if @filter_params[:group_id].present?
      group = Group.find_by(id: @filter_params[:group_id])
      return group ? [group.id] : [-1]
    end
    return [] if @filter_params[:group_key].blank?
    return [-1] unless (group = Group.find_by(key: @filter_params[:group_key]))

    @filter_params[:subgroups] == "none" ? [group.id] : group.id_and_subgroup_ids
  end
end
