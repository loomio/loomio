# Resolves an attachment selection from explicit IDs or a filter-scoped
# "select all" matching AttachmentQuery, and enforces all-or-nothing
# authorization before any batch deletion begins.
class AttachmentSelection
  FILTER_KEYS = %w[group_id subgroups q].freeze

  attr_reader :actor

  def self.from_params(params, actor:)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    select_all = ActiveModel::Type::Boolean.new.cast(raw[:select_all])

    if select_all
      filter_params = normalize_filter_params(raw[:filter_params] || raw.slice(*FILTER_KEYS))
      excluded_ids = normalize_ids(raw[:excluded_attachment_ids])
      new(
        actor: actor,
        mode: :filter,
        filter_params: filter_params,
        excluded_ids: excluded_ids
      )
    else
      requested_ids = normalize_ids(raw[:attachment_ids])
      new(
        actor: actor,
        mode: :ids,
        requested_ids: requested_ids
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

  def initialize(actor:, mode:, requested_ids: [], filter_params: {}, excluded_ids: [])
    @actor = actor
    @mode = mode
    @requested_ids = requested_ids
    @filter_params = filter_params
    @excluded_ids = excluded_ids
  end

  def select_all?
    @mode == :filter
  end

  def resolve_ids!
    return @resolved_ids if defined?(@resolved_ids)

    @resolved_ids = case @mode
    when :filter
      group_ids = AttachmentQuery.group_ids_for(
        user: actor,
        group_id: @filter_params[:group_id],
        subgroups: @filter_params[:subgroups]
      )
      ids = AttachmentQuery.ids_for(group_ids, @filter_params[:q], user: actor)
      ids -= @excluded_ids if @excluded_ids.any?
      ids
    when :ids
      return [] if @requested_ids.empty?

      visible_ids = AttachmentQuery.visible_ids(@requested_ids, user: actor)
      raise CanCan::AccessDenied unless visible_ids.size == @requested_ids.size
      visible_ids
    end
  end

  def load_attachments!
    raise CanCan::AccessDenied unless actor&.is_logged_in? && actor.active?

    ids = resolve_ids!
    return [] if ids.empty?

    # Load via ::Attachment so CanCan's Ability::Attachment and GroupState rules match.
    Attachment.where(id: ids).includes(:blob, :record).order(:id).to_a
  end

  def authorize!(action)
    attachments = load_attachments!
    attachments.each { |attachment| actor.ability.authorize!(action, attachment) }
    attachments
  end
end
