# Resolves a topic selection from explicit IDs, a filter-scoped "select all",
# or preloaded Topic records, and enforces all-or-nothing authorization before
# any batch mutation begins.
class TopicSelection
  FILTER_KEYS = %w[
    group_id
    subgroups
    filter
    unread
    direct
    exclude_direct
    tags
    last_activity_gte
    participant_id
    topicable_type
    q
    sort
  ].freeze

  BOOLEAN_FILTER_KEYS = %w[unread direct exclude_direct].freeze

  attr_reader :actor

  def self.from_params(params, actor:, include_discarded: false)
    raw = params.respond_to?(:to_unsafe_h) ? params.to_unsafe_h : params.to_h
    raw = raw.with_indifferent_access
    select_all = ActiveModel::Type::Boolean.new.cast(raw[:select_all])

    if select_all
      filter_params = normalize_filter_params(raw[:filter_params] || raw.slice(*FILTER_KEYS))
      excluded_ids = normalize_ids(raw[:excluded_topic_ids])
      new(
        actor: actor,
        mode: :filter,
        filter_params: filter_params,
        excluded_ids: excluded_ids,
        include_discarded: include_discarded
      )
    else
      requested_ids = normalize_ids(raw[:topic_ids])
      new(
        actor: actor,
        mode: :ids,
        requested_ids: requested_ids,
        include_discarded: include_discarded
      )
    end
  end

  def self.from_records(topics, actor:, include_discarded: false)
    records = Array(topics).compact
    new(
      actor: actor,
      mode: :records,
      records: records,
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

      if BOOLEAN_FILTER_KEYS.include?(key)
        next unless ActiveModel::Type::Boolean.new.cast(value)
        out[key] = "1"
      else
        out[key] = value
      end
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

      scope = TopicListQuery.new(user: actor, params: @filter_params).records
      scope = scope.where.not(id: @excluded_ids) if @excluded_ids.any?
      scope.unscope(:order, :includes).distinct.order(:id).pluck(:id)
    when :ids
      return [] if @requested_ids.empty?

      if @include_discarded
        found_ids = Topic.where(id: @requested_ids).order(:id).pluck(:id)
        raise CanCan::AccessDenied unless found_ids.size == @requested_ids.size
        found_ids
      else
        visible_ids = TopicQuery.visible_to(user: actor, topic_ids: @requested_ids)
                                .with_topicable
                                .unscope(:includes)
                                .order(:id)
                                .pluck(:id)
        raise CanCan::AccessDenied unless visible_ids.size == @requested_ids.size
        visible_ids
      end
    end
  end

  # Enforce all-or-nothing authorization across every topic in the selection.
  # Uses set-based SQL checks for batch selections so large groups do not
  # incur per-topic N+1 queries.
  def authorize!(action)
    raise CanCan::AccessDenied unless actor&.is_logged_in? && actor.active?

    if @mode == :records
      @records.each { |topic| actor.ability.authorize!(action, topic) }
      return resolve_ids!
    end

    ids = resolve_ids!
    return ids if ids.empty?

    case action.to_sym
    when :show, :dismiss, :recall, :set_volume, :mark_as_read, :mark_as_seen
      # Already verified by TopicQuery.visible_to / TopicListQuery in resolve_ids!
      raise CanCan::AccessDenied if @include_discarded
    when :update, :pin, :unpin, :lock, :unlock, :move, :discard, :undiscard
      authorize_admin_scope!(ids)
    when :update_tags
      authorize_update_tags_scope!(ids)
    else
      Topic.where(id: ids).includes(:group, :topicable).find_each do |topic|
        actor.ability.authorize!(action, topic)
      end
    end

    ids
  end

  private

  def authorize_admin_scope!(ids)
    admin_group_ids = Membership.active
                                .where(user_id: actor.id)
                                .where("admin = TRUE OR moderator = TRUE")
                                .pluck(:group_id)

    authorized_scope = Topic.where(id: ids).left_joins(:group).group_enabled
    reader_admin_sql = <<~SQL.squish
      EXISTS (
        SELECT 1 FROM topic_readers
        WHERE topic_readers.topic_id = topics.id
          AND topic_readers.user_id = :user_id
          AND topic_readers.admin = TRUE
          AND topic_readers.revoked_at IS NULL
      )
    SQL

    authorized_scope = if admin_group_ids.any?
      authorized_scope.where(
        "topics.group_id IN (:admin_group_ids) OR #{reader_admin_sql}",
        admin_group_ids: admin_group_ids,
        user_id: actor.id
      )
    else
      authorized_scope.where(reader_admin_sql, user_id: actor.id)
    end

    raise CanCan::AccessDenied unless authorized_scope.count == ids.size
  end

  def authorize_update_tags_scope!(ids)
    member_group_ids = Membership.active.where(user_id: actor.id).pluck(:group_id)
    admin_group_ids = Membership.active
                                .where(user_id: actor.id)
                                .where("admin = TRUE OR moderator = TRUE")
                                .pluck(:group_id)

    member_clauses = [<<~SQL.squish]
      EXISTS (
        SELECT 1 FROM topic_readers
        WHERE topic_readers.topic_id = topics.id
          AND topic_readers.user_id = :user_id
          AND topic_readers.guest = TRUE
          AND topic_readers.revoked_at IS NULL
      )
    SQL
    member_clauses << "topics.group_id IN (:member_group_ids)" if member_group_ids.any?

    edit_clauses = [
      <<~SQL.squish,
        EXISTS (
          SELECT 1 FROM topic_readers
          WHERE topic_readers.topic_id = topics.id
            AND topic_readers.user_id = :user_id
            AND topic_readers.admin = TRUE
            AND topic_readers.revoked_at IS NULL
        )
      SQL
      "(topics.group_id IS NULL OR groups.members_can_edit_discussions = TRUE)",
      "(topics.topicable_type = 'Discussion' AND EXISTS (SELECT 1 FROM discussions WHERE discussions.id = topics.topicable_id AND discussions.discarded_at IS NULL AND discussions.author_id = :user_id))",
      "(topics.topicable_type = 'Poll' AND EXISTS (SELECT 1 FROM polls WHERE polls.id = topics.topicable_id AND polls.discarded_at IS NULL AND polls.author_id = :user_id))"
    ]
    edit_clauses << "topics.group_id IN (:admin_group_ids)" if admin_group_ids.any?

    visible_root_item_sql = <<~SQL.squish
      EXISTS (
        SELECT 1 FROM topic_items
        WHERE topic_items.topic_id = topics.id
          AND topic_items.itemable_type = topics.topicable_type
          AND topic_items.itemable_id = topics.topicable_id
          AND (
            (topic_items.kind = 'new_discussion' AND topic_items.itemable_type = 'Discussion' AND EXISTS (SELECT 1 FROM discussions WHERE discussions.id = topic_items.itemable_id AND discussions.discarded_at IS NULL))
            OR (topic_items.kind = 'poll_created' AND topic_items.itemable_type = 'Poll' AND EXISTS (SELECT 1 FROM polls WHERE polls.id = topic_items.itemable_id AND polls.discarded_at IS NULL))
          )
      )
    SQL

    params = {
      user_id: actor.id,
      member_group_ids: member_group_ids,
      admin_group_ids: admin_group_ids
    }

    authorized_count = Topic.where(id: ids)
                            .left_joins(:group)
                            .where(locked_at: nil, discarded_at: nil)
                            .group_enabled
                            .where("(#{member_clauses.join(' OR ')})", params)
                            .where("(#{edit_clauses.join(' OR ')})", params)
                            .where(visible_root_item_sql)
                            .count

    raise CanCan::AccessDenied unless authorized_count == ids.size
  end
end
