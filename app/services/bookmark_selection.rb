# Resolves a bookmark selection owned by the actor from explicit IDs or a
# filter-scoped "select all", and enforces all-or-nothing authorization.
class BookmarkSelection
  FILTER_KEYS = %w[group_id subgroups].freeze

  attr_reader :actor

  def self.from_params(params, actor:, discarded: false)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    select_all = ActiveModel::Type::Boolean.new.cast(raw[:select_all])

    if select_all
      filter_params = normalize_filter_params(raw[:filter_params] || raw.slice(*FILTER_KEYS))
      excluded_ids = normalize_ids(raw[:excluded_bookmark_ids])
      new(
        actor: actor,
        mode: :filter,
        filter_params: filter_params,
        excluded_ids: excluded_ids,
        discarded: discarded
      )
    else
      requested_ids = normalize_ids(raw[:bookmark_ids])
      new(
        actor: actor,
        mode: :ids,
        requested_ids: requested_ids,
        discarded: discarded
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

  def initialize(actor:, mode:, requested_ids: [], filter_params: {}, excluded_ids: [], discarded: false)
    @actor = actor
    @mode = mode
    @requested_ids = requested_ids
    @filter_params = filter_params
    @excluded_ids = excluded_ids
    @discarded = discarded
  end

  def select_all?
    @mode == :filter
  end

  def load_bookmarks!
    raise CanCan::AccessDenied unless actor&.is_logged_in? && actor.active?

    base = @discarded ? actor.bookmarks.discarded : actor.bookmarks.kept

    case @mode
    when :filter
      bookmarks = base.includes(:bookmarkable).order(:id).to_a
      allowed_group_ids = resolve_allowed_group_ids
      if allowed_group_ids
        bookmarks.select! { |bookmark| allowed_group_ids.include?(bookmark.group_id) }
      end
      bookmarks.reject! { |bookmark| @excluded_ids.include?(bookmark.id) } if @excluded_ids.any?
      bookmarks
    when :ids
      return [] if @requested_ids.empty?

      bookmarks = base.where(id: @requested_ids).includes(:bookmarkable).order(:id).to_a
      raise CanCan::AccessDenied unless bookmarks.size == @requested_ids.size
      bookmarks
    end
  end

  def authorize!(action)
    bookmarks = load_bookmarks!
    bookmarks.each { |bookmark| actor.ability.authorize!(action, bookmark) }
    bookmarks
  end

  private

  def resolve_allowed_group_ids
    return nil if @filter_params[:group_id].blank?

    group_id = Integer(@filter_params[:group_id], exception: false)
    group = group_id ? actor.groups.find_by(id: group_id) : nil
    raise CanCan::AccessDenied unless group

    case @filter_params[:subgroups]
    when 'all'
      group.id_and_subgroup_ids
    when 'mine'
      [ group.id ] | (actor.group_ids & group.id_and_subgroup_ids)
    else
      [ group.id ]
    end
  end
end
