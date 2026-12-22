class RecordCache
  require_relative 'record_cache/loader'
  require_relative 'record_cache/loaders'

  KNOWN_MISSING_KEYS = %i[
    memberships_by_group_id
    outcomes_by_poll_id
    topic_readers_by_topic_id
    voter_ids_uncast_by_poll_id
    voter_ids_none_of_the_above_by_poll_id
    change_notes_by_topic_item_id
  ].freeze

  LOADERS = {
    'Translation' => Loaders::Translation,
    'Topic' => Loaders::Topic,
    'Discussion' => Loaders::Discussion,
    'Reaction' => Loaders::Reaction,
    'Notification' => Loaders::Notification,
    'Group' => Loaders::Group,
    'Membership' => Loaders::Membership,
    'Poll' => Loaders::Poll,
    'Outcome' => Loaders::Outcome,
    'Stance' => Loaders::Stance,
    'User' => Loaders::User,
    'TopicReader' => Loaders::Reader,
    'DiscussionReader' => Loaders::Reader,
    'Comment' => Loaders::Comment,
    'MembershipRequest' => Loaders::MembershipRequest,
    'SearchResult' => Loaders::SearchResult,
    'TopicItem' => Loaders::TopicItem,
    'Task' => Loaders::Task
  }.freeze

  attr_accessor :scope
  attr_accessor :exclude_types
  attr_accessor :user_ids
  attr_accessor :current_user_id

  def initialize
    @scope = {}.with_indifferent_access
    @user_ids = []
    @exclude_types = []
    @current_user_id = nil
  end

  # if we've already queried for a record and it does not exist, then we stil add a key into the hash, with nil
  # so you can safely provide a query to check, without it being run redundandly.
  # this is most important for discussion_readers
  # so it's used in two ways:
  # fetch(keys, id) { query if record maybe not cached }
  # or
  # fetch(keys, id) || query/action if result is nil
  def fetch(key_or_keys, id)
    keys = Array(key_or_keys)
    cache = scope.dig(*keys) || {}

    return cache[id] if cache.has_key?(id)
    return nil unless block_given?

    ActiveSupport::Notifications.instrument('record_cache.fallback', keys: keys, id: id) do
      yield
    end
  end

  def self.for_collection(collection, user_id, exclude_types = [])
    obj = self.new
    obj.exclude_types = exclude_types
    obj.current_user_id = user_id

    records = collection.to_a
    return obj if records.empty?

    loader = loader_for(records.first)
    loader.new(cache: obj, records: records).load

    obj.add_users User.with_attached_uploaded_avatar.where(id: obj.user_ids.compact.uniq)
    obj.add_tags_complete
    obj.add_inline_translations
    obj
  end

  def self.loader_for(record)
    record.class.ancestors.filter_map { |ancestor| LOADERS[ancestor.to_s] }.first || Loaders::Noop
  end

  def merge_index(key, collection)
    scope[key] ||= {}
    scope[key].merge!(collection.index_by(&:id))
  end

  # Personal voting state needs membership even when a compact response omits
  # groups. Load the user's group IDs once per response, rather than per poll.
  def member_group_ids
    @member_group_ids ||= Membership.active.where(user_id: current_user_id).pluck(:group_id).to_set
  end

  def member_of_group?(group_id)
    # Full responses already cache membership presence or absence. Compact
    # responses fall back to one membership query shared by every poll.
    memberships = scope.fetch(:memberships_by_group_id, {})
    return memberships[group_id].present? if memberships.key?(group_id)

    member_group_ids.include?(group_id)
  end

  def add_known_missing(key, ids)
    unless KNOWN_MISSING_KEYS.include?(key.to_sym)
      raise ArgumentError, "#{key} is not a known-missing cache key"
    end

    scope[key] ||= {}
    ids.compact.each { |id| scope[key][id] = nil }
  end

  def add_topic_items_complete(collection)
    topic_items = topic_items_with_parents(collection)
    topics = topic_items.map(&:topic).compact.uniq
    itemables = topic_items.map(&:itemable).compact.uniq

    unless exclude_types.include?('reaction')
      reactions = itemables.select { |e| e.is_a?(Reaction) }
      if reactions.any?
        ActiveRecord::Associations::Preloader.new(records: reactions, associations: :reactable).call
        add_itemables(reactions.map(&:reactable).compact)
      end
    end

    topic_readers = TopicReader.where(topic_id: topics.map(&:id), user_id: current_user_id)
    poll_ids = poll_ids_from_itemables(itemables)
    group_ids = topics.map(&:group_id).compact.uniq

    user_ids.concat topic_items.map(&:user_id).compact
    add_topic_items(topic_items)
    add_itemables(itemables)
    add_topics(topics)
    add_topic_readers(topic_readers, topic_ids: topics.map(&:id))
    add_polls_options_stances_outcomes(Poll.where(id: poll_ids)) if poll_ids.any?
    add_reactions_for_itemables(itemables)
    load_groups(group_ids)
  end

  # Include one actual reply parent per requested item, plus the capped display
  # ancestry needed to render those records. Resolve their IDs in the existing
  # bulk query so database round trips do not grow with actual reply depth.
  def topic_items_with_parents(collection)
    requested_ids = collection.map(&:id).to_set
    requested = TopicItem.where(id: requested_ids.to_a)
    # Restrict actual parents to the same topic, including after a branch moves.
    reply_parent_ids = requested.where(kind: 'new_comment', itemable_type: 'Comment')
      .joins('INNER JOIN comments replies ON replies.id = topic_items.itemable_id')
      .joins(<<~SQL.squish)
        INNER JOIN topic_items reply_parents ON replies.parent_type = 'Comment'
          AND reply_parents.topic_id = topic_items.topic_id
          AND reply_parents.kind = 'new_comment'
          AND reply_parents.itemable_type = 'Comment'
          AND reply_parents.itemable_id = replies.parent_id
      SQL
      .group('topic_items.id').select('MIN(reply_parents.id)')
    # Union IDs before fetching rows so the seed lookup can use the primary key.
    context_ids = requested.select(:id).arel.union(reply_parent_ids.arel)
    context = TopicItem.where(TopicItem.arel_table[:id].in(context_ids)).select(:id, :parent_id)
    display_parents = TopicItem.joins('INNER JOIN topic_item_context ON topic_items.id = topic_item_context.parent_id')
                              .select(:id, :parent_id)
    items = TopicItem.with_recursive(topic_item_context: [context, display_parents])
                    .where('topic_items.id IN (SELECT id FROM topic_item_context)')
                    .includes(:itemable, :topic).order(:id).to_a
    parents_by_comment = items.select { |item| item.kind == 'new_comment' }
                              .group_by { |item| [item.topic_id, item.itemable_id] }

    scope[:reply_parents_by_topic_item_id] ||= {}
    items.select { |item| requested_ids.include?(item.id) }.each do |item|
      reply_parent = if item.kind == 'new_comment' && item.itemable.parent_type == 'Comment'
        parents_by_comment[[item.topic_id, item.itemable.parent_id]]&.first
      end
      reply_parent = nil if reply_parent&.id == item.parent_id
      scope[:reply_parents_by_topic_item_id][item.id] = reply_parent
    end

    items
  end
  private :topic_items_with_parents

  def add_topic_items(collection)
    return [] if exclude_types.include?('topic_item')
    scope[:topic_items_by_id] ||= {}
    scope[:topic_items_by_kind_and_itemable_id] ||= {}

    edited_items = {}
    cached_notes = scope[:change_notes_by_topic_item_id]
    collection.each do |topic_item|
      @user_ids.push topic_item.user_id if topic_item.user_id
      scope[:topic_items_by_id][topic_item.id] = topic_item
      scope[:topic_items_by_kind_and_itemable_id][topic_item.kind] ||= {}
      scope[:topic_items_by_kind_and_itemable_id][topic_item.kind][topic_item.itemable_id] = topic_item

      if TopicItem::CHANGE_NOTE_KINDS.include?(topic_item.kind) && !cached_notes&.key?(topic_item.id)
        edited_items[topic_item.id] = topic_item
      end
    end

    if edited_items.any?
      # Batch only uncached edit notes, including known missing notes. Ordinary
      # timeline items need neither this query nor a note cache allocation.
      # Store only the note, never the notification or its private recipients.
      add_known_missing(:change_notes_by_topic_item_id, edited_items.keys)
      Notification.where(subject_type: 'TopicItem', subject_id: edited_items.keys,
                         kind: TopicItem::CHANGE_NOTE_KINDS)
                  .order(:id).pluck(:subject_id, :kind, :actor_id, :recipient_message).each do |id, kind, actor_id, note|
        item = edited_items.fetch(id)
        next unless item.kind == kind && item.user_id == actor_id

        scope[:change_notes_by_topic_item_id][id] ||= note
      end
    end
    collection
  end

  def add_itemables(collection)
    collection.each do |itemable|
      @user_ids.push itemable.user_id if itemable.respond_to?(:user_id)
      scope["#{itemable.class.to_s.underscore.pluralize}_by_id"] ||= {}
      scope["#{itemable.class.to_s.underscore.pluralize}_by_id"][itemable.id] = itemable
    end
  end

  def poll_ids_from_itemables(collection)
    collection.filter_map { |itemable| poll_id_for_itemable(itemable) }.uniq
  end

  def poll_id_for_itemable(itemable)
    case itemable
    when Poll
      itemable.id
    when Stance, Outcome, PollOption
      itemable.poll_id
    when Reaction
      poll_id_for_itemable(itemable.reactable)
    end
  end

  def self.ids_and_parent_ids(klass, ids)
    [ids, all_parent_ids_for(klass, ids)].flatten.compact.uniq
  end

  def self.all_parent_ids_for(klass, ids)
    ids = Array(ids).compact.uniq
    return [] if ids.empty?

    parent_ids = klass.where(id: ids).pluck(:parent_id).compact.uniq
    [parent_ids, all_parent_ids_for(klass, parent_ids)].flatten.compact.uniq
  end

  # Hydrate one set of groups and ancestors, reusing primary group records.
  # Connect parents to these same instances so serializers never reload them.
  def load_groups(ids, memberships: true, records: nil)
    ids = ids.compact.uniq
    if exclude_types.include?('group')
      # Reader defaults and voting access still need fresh viewer memberships.
      add_memberships(Membership.active.where(group_id: ids, user_id: current_user_id), group_ids: ids) if memberships
      return
    end

    groups = records || Group.where(id: ids).to_a
    parents = groups.filter_map(&:parent_id).uniq
    while (missing = parents - groups.map(&:id)).any?
      ancestors = Group.where(id: missing).to_a
      groups = groups + ancestors
      parents = ancestors.filter_map(&:parent_id).uniq
    end
    associations = Group.with_attached_logo.with_attached_cover_photo.includes(:subscription).includes_values
    ActiveRecord::Associations::Preloader.new(records: groups, associations: associations).call
    by_id = groups.index_by(&:id)
    groups.each { |group| group.association(:parent).target = by_id[group.parent_id] }

    if memberships
      add_groups_subscriptions_memberships(groups)
    else
      add_groups(groups)
    end
  end

  def add_groups_subscriptions_memberships(collection)
    return [] if exclude_types.include?('group')
    add_groups collection
    add_memberships Membership.active.where(group_id: group_ids, user_id: current_user_id)
    add_subscriptions collection
  end

  def add_groups(collection)
    return [] if exclude_types.include?('group')
    @user_ids.concat collection.map(&:creator_id)
    merge_index(:groups_by_id, collection)
    scope[:subgroups_counts_by_group_id] ||= {}
    ids = collection.map(&:id).compact.uniq - scope[:subgroups_counts_by_group_id].keys
    unless ids.empty?
      counts = Group.kept.where(parent_id: ids).group(:parent_id).count
      scope[:subgroups_counts_by_group_id].merge!(ids.index_with { |id| counts.fetch(id, 0) })
    end
    scope[:active_polls_counts_by_group_id] ||= {}
    poll_group_ids = collection.map(&:id).compact.uniq - scope[:active_polls_counts_by_group_id].keys
    unless poll_group_ids.empty?
      active_counts = Poll.active.joins(:topic).where(topics: { group_id: poll_group_ids }).group('topics.group_id').count
      scope[:active_polls_counts_by_group_id].merge!(poll_group_ids.index_with { |id| active_counts.fetch(id, 0) })
    end
  end

  # this is a colleciton of groups joined to subscription.. crazy I know
  def add_subscriptions(collection)
    return [] if exclude_types.include?('subscription')
    scope[:subscriptions_by_group_id] ||=  {}
    collection.each do |group|
      scope[:subscriptions_by_group_id][group.id] = group.subscription || Subscription.new
    end
  end

  def add_memberships(collection, group_ids: self.group_ids)
    return if exclude_types.include?('membership')
    scope[:memberships_by_group_id] ||= {}
    scope[:memberships_by_id] ||= {}

    add_known_missing(:memberships_by_group_id, group_ids)

    collection.each do |m|
      @user_ids.push m.user_id
      @user_ids.push m.inviter_id if m.inviter_id
      scope[:memberships_by_group_id][m.group_id] = m
      scope[:memberships_by_id][m.id] = m
    end
  end

  def add_polls_options_stances_outcomes(collection)
    return if exclude_types.include?('poll')
    collection = collection.to_a
    collection_ids = collection.map(&:id)
    add_polls collection
    add_poll_options PollOption.where(poll_id: collection_ids)
    add_stances Stance.latest.where(poll_id: collection_ids, participant_id: current_user_id)
    add_outcomes(Outcome.latest.where(poll_id: collection_ids), poll_ids: collection_ids)
    add_voter_ids_uncast(collection)
    add_voter_ids_none_of_the_above(collection)
  end

  def add_voter_ids_uncast(polls)
    poll_ids = polls.reject(&:anonymous?).select(&:results_include_uncast_row?).map(&:id)
    add_result_voter_ids(:voter_ids_uncast_by_poll_id, polls, poll_ids) { |ids| Stance.latest.uncast.where(poll_id: ids) }
  end

  def add_voter_ids_none_of_the_above(polls)
    poll_ids = polls.reject(&:anonymous?).select(&:show_none_of_the_above).map(&:id)
    add_result_voter_ids(:voter_ids_none_of_the_above_by_poll_id, polls, poll_ids) { |ids| Stance.latest.none_of_the_above.where(poll_id: ids) }
  end

  # Results show at most RESULT_VOTER_IDS_MAX voters per row, so load only that
  # many participant ids per poll in one query instead of every matching voter.
  # Skip the query entirely when no listed poll shows these voters.
  def add_result_voter_ids(key, polls, poll_ids)
    add_known_missing(key, polls.map(&:id))
    return if poll_ids.empty?

    ranked = yield(poll_ids).select(
      'stances.poll_id, stances.participant_id',
      'ROW_NUMBER() OVER (PARTITION BY stances.poll_id ORDER BY stances.id) AS voter_rank'
    )
    Stance.unscoped.from(ranked, :stances)
      .where('stances.voter_rank <= ?', Poll::RESULT_VOTER_IDS_MAX)
      .pluck('stances.poll_id', 'stances.participant_id').each do |poll_id, participant_id|
        scope[key][poll_id] ||= []
        scope[key][poll_id] << participant_id
      end
  end

  def add_polls(collection)
    return if exclude_types.include?('poll')
    collection = collection.to_a
    add_poll_vote_weights_eligible(collection)
    scope[:polls_by_topic_id] ||= {}
    scope[:polls_by_id] ||= {}
    collection.each do |poll|
      @user_ids.push poll.author_id
      scope[:polls_by_id][poll.id] = poll
      scope[:polls_by_topic_id][poll.topic_id] ||= []
      scope[:polls_by_topic_id][poll.topic_id].push poll
    end
  end

  # One grouped query per storage format supplies all weighted
  # participation/result totals for a batch. Retain zero totals for empty
  # electorates and reuse earlier batches.
  def add_poll_vote_weights_eligible(polls)
    weighted_polls = polls.select(&:weighted_voting?)
    return if weighted_polls.empty?

    scope[:vote_weight_eligible_by_poll_id] ||= {}
    scope[:vote_weight_cast_by_poll_id] ||= {}
    scope[:vote_weight_uncast_by_poll_id] ||= {}
    scope[:vote_weight_none_of_the_above_by_poll_id] ||= {}
    uncached = weighted_polls.reject { |poll| scope[:vote_weight_eligible_by_poll_id].key?(poll.id) }.uniq(&:id)
    return if uncached.empty?

    uncached.each do |poll|
      scope[:vote_weight_eligible_by_poll_id][poll.id] = 0
      scope[:vote_weight_cast_by_poll_id][poll.id] = 0
      scope[:vote_weight_uncast_by_poll_id][poll.id] = 0
      scope[:vote_weight_none_of_the_above_by_poll_id][poll.id] = poll.anonymous? ? poll.vote_weight_none_of_the_above : 0
    end

    anonymous_polls, named_polls = uncached.partition(&:anonymous?)
    if named_polls.any?
      Stance.latest.where(poll_id: named_polls.map(&:id)).group(:poll_id).pluck(
        :poll_id,
        Arel.sql('SUM(weight)'),
        Arel.sql('COALESCE(SUM(weight) FILTER (WHERE cast_at IS NOT NULL), 0)'),
        Arel.sql('COALESCE(SUM(weight) FILTER (WHERE cast_at IS NULL), 0)'),
        Arel.sql('COALESCE(SUM(weight) FILTER (WHERE cast_at IS NOT NULL AND none_of_the_above), 0)')
      ).each do |id, total, cast, uncast, none_of_the_above|
        scope[:vote_weight_eligible_by_poll_id][id] = total
        scope[:vote_weight_cast_by_poll_id][id] = cast
        scope[:vote_weight_uncast_by_poll_id][id] = uncast
        scope[:vote_weight_none_of_the_above_by_poll_id][id] = none_of_the_above
      end
    end

    if anonymous_polls.any?
      AnonymousPollVoter.active.where(poll_id: anonymous_polls.map(&:id)).group(:poll_id).pluck(
        :poll_id,
        Arel.sql('SUM(weight)'),
        Arel.sql('COALESCE(SUM(weight) FILTER (WHERE ballot_submitted), 0)'),
        Arel.sql('COALESCE(SUM(weight) FILTER (WHERE NOT ballot_submitted), 0)')
      ).each do |id, total, cast, uncast|
        scope[:vote_weight_eligible_by_poll_id][id] = total
        scope[:vote_weight_cast_by_poll_id][id] = cast
        scope[:vote_weight_uncast_by_poll_id][id] = uncast
      end
    end
  end

  def add_comments(collection)
    return [] if exclude_types.include?('comment')
    @user_ids.concat collection.map(&:user_id)
    merge_index(:comments_by_id, collection)
  end

  def add_tags_complete
    scope[:tags_by_type_and_id] ||= {}

    scope.fetch(:topics_by_id, {}).each_value do |topic|
      scope[:tags_by_type_and_id]['Topic'] ||= {}
      scope[:tags_by_type_and_id]['Topic'][topic.id] = topic.tags || []
    end

    group_ids.each do |group_id|
      scope[:tags_by_type_and_id]['Group'] ||= {}
      scope[:tags_by_type_and_id]['Group'][group_id] = []
    end

    Tag.where(group_id: group_ids).each do |tag|
      scope[:tags_by_type_and_id]['Group'][tag.group_id] ||= []
      scope[:tags_by_type_and_id]['Group'][tag.group_id].push tag
    end
  end

  def add_outcomes(collection, options = {})
    return [] if exclude_types.include?('outcome')
    @user_ids.concat collection.map(&:author_id)
    merge_index(:outcomes_by_id, collection)
    scope[:outcomes_by_poll_id] ||= {}
    add_known_missing(:outcomes_by_poll_id, options.fetch(:poll_ids, []))
    scope[:outcomes_by_poll_id].merge!(collection.select(&:latest).index_by(&:poll_id))
    add_reactions_for_itemables(collection)
  end

  def add_reactions_for_itemables(collection)
    return [] if exclude_types.include?('reaction')

    reactables = collection.flat_map do |itemable|
      itemable.is_a?(Reaction) ? itemable.reactable : itemable
    end.compact.select { |itemable| itemable.respond_to?(:reactions) }.uniq

    scope[:reactions_by_reactable_type_and_id] ||= {}
    reactables.each do |reactable|
      scope[:reactions_by_reactable_type_and_id][reactable.class.to_s] ||= {}
      scope[:reactions_by_reactable_type_and_id][reactable.class.to_s][reactable.id] = []
    end

    reaction_query_for_itemables(reactables).includes(:user).each do |reaction|
      add_reaction(reaction)
    end
  end

  def reaction_query_for_itemables(collection)
    relations = collection.group_by { |itemable| itemable.class.to_s }.map do |reactable_type, itemables|
      Reaction.where(reactable_type: reactable_type, reactable_id: itemables.map(&:id))
    end

    relations.reduce { |relation, next_relation| relation.or(next_relation) } || Reaction.none
  end

  def add_reactions(collection)
    return [] if collection.empty?
    return [] if exclude_types.include?('reaction')

    collection.each { |reaction| add_reaction(reaction) }
  end

  def add_reaction(reaction)
    @user_ids.push reaction.user_id
    scope[:reactions_by_id] ||= {}
    scope[:reactions_by_id][reaction.id] = reaction
    scope[:reactions_by_reactable_type_and_id] ||= {}
    scope[:reactions_by_reactable_type_and_id][reaction.reactable_type] ||= {}
    scope[:reactions_by_reactable_type_and_id][reaction.reactable_type][reaction.reactable_id] ||= []
    reactions = scope[:reactions_by_reactable_type_and_id][reaction.reactable_type][reaction.reactable_id]
    reactions.push(reaction) unless reactions.any? { |cached| cached.id == reaction.id }
  end

  def add_poll_options(collection)
    return [] if exclude_types.include?('poll_option')
    scope[:poll_options_by_id] ||= {}
    scope[:poll_options_by_poll_id] ||= {}
    collection.each do |poll_option|
      scope[:poll_options_by_id][poll_option.id] = poll_option
      scope[:poll_options_by_poll_id][poll_option.poll_id] ||= []
      scope[:poll_options_by_poll_id][poll_option.poll_id].push(poll_option)
    end
  end

  def add_stances(collection)
    return [] if exclude_types.include?('stance')
    scope[:stances_by_id] ||= {}
    scope[:my_stances_by_poll_id] ||= {}
    collection.each do |stance|
      @user_ids.push stance.participant_id
      scope[:stances_by_id][stance.id] = stance
      if stance.participant_id == current_user_id && stance.revoked_at.nil?
        scope[:my_stances_by_poll_id][stance.poll_id] = stance
      end
    end
    add_reactions_for_itemables(collection)
  end


  def add_inline_translations
    return if exclude_types.include?('translation')

    add_public_demo_translations

    return unless TranslationService.available?
    user = scope.dig(:users_by_id, current_user_id) || User.find_by(id: current_user_id)
    return unless user && user.auto_translate

    locale = TranslationService.locale_for_google(user.locale)
    return if locale.blank?

    {
      'Group' =>  scope.fetch(:groups_by_id, {}).keys,
      'Discussion' =>  scope.fetch(:discussions_by_id, {}).keys,
      'Poll' => scope.fetch(:polls_by_id, {}).keys
    }.each_pair do |type, ids|
      Translation.where(language: locale,
                        translatable_type: type,
                        translatable_id: ids).each do |tr|
        scope[:translations_by_type_and_id] ||= {}
        scope[:translations_by_type_and_id][type] ||= {}
        scope[:translations_by_type_and_id][type][tr.translatable_id] = tr
      end
    end
  end

  # Serve pre-cached source translations strictly for public demo showcase
  # groups (demo_group_public: true) when the request locale is non-English.
  # Never triggers live translation API calls and never affects non-demo groups.
  def add_public_demo_translations
    public_demo_groups = scope.fetch(:groups_by_id, {}).values.select do |group|
      group.info.is_a?(Hash) && group.info['demo_group_public'] == true && group.info['source_record_ids'].is_a?(Hash)
    end
    return if public_demo_groups.empty?

    locale = TranslationService.locale_for_google(I18n.locale)
    return if locale.blank? || locale == 'en'

    source_maps = public_demo_groups.map { |group| group.info['source_record_ids'] }

    {
      'Group' => scope.fetch(:groups_by_id, {}).keys,
      'Discussion' => scope.fetch(:discussions_by_id, {}).keys,
      'Poll' => scope.fetch(:polls_by_id, {}).keys,
      'PollOption' => scope.fetch(:poll_options_by_id, {}).keys,
      'Comment' => scope.fetch(:comments_by_id, {}).keys,
      'Stance' => scope.fetch(:stances_by_id, {}).keys,
      'Outcome' => scope.fetch(:outcomes_by_id, {}).keys
    }.each_pair do |type, ids|
      next if ids.empty?

      source_to_clones = {}
      ids.each do |clone_id|
        key = "#{type}-#{clone_id}"
        source_id = source_maps.lazy.map { |map| map[key] }.find(&:present?)
        next unless source_id

        (source_to_clones[source_id.to_i] ||= []) << clone_id
      end
      next if source_to_clones.empty?

      Translation.where(language: locale,
                        translatable_type: type,
                        translatable_id: source_to_clones.keys).each do |source_tr|
        source_to_clones.fetch(source_tr.translatable_id, []).each do |clone_id|
          tr = source_tr.dup
          tr.id = source_tr.id
          tr.translatable_id = clone_id
          scope[:translations_by_type_and_id] ||= {}
          scope[:translations_by_type_and_id][type] ||= {}
          scope[:translations_by_type_and_id][type][clone_id] = tr
        end
      end
    end
  end

  def add_topics(collection)
    return if exclude_types.include?('topic')
    merge_index(:topics_by_id, collection)
    topic_ids = collection.map(&:id)
    add_anonymous_poll_flags(topic_ids)
    add_active_polls_counts(topic_ids)
    add_tasks_counts(topic_ids)
    add_direct_members(collection)
  end

  def add_anonymous_poll_flags(topic_ids)
    scope[:anonymous_polls_by_topic_id] ||= {}
    ids = topic_ids.compact.uniq - scope[:anonymous_polls_by_topic_id].keys
    return if ids.empty?

    anonymous_ids = Topic.where(id: ids).with_anonymous_polls.pluck(:id).to_set
    scope[:anonymous_polls_by_topic_id].merge!(ids.index_with { |id| anonymous_ids.include?(id) })
  end

  def add_active_polls_counts(topic_ids)
    scope[:active_polls_counts_by_topic_id] ||= {}
    ids = topic_ids.compact.uniq - scope[:active_polls_counts_by_topic_id].keys
    return if ids.empty?

    counts = Poll.active.where(topic_id: ids).group(:topic_id).count
    scope[:active_polls_counts_by_topic_id].merge!(ids.index_with { |id| counts.fetch(id, 0) })
  end

  def add_recent_participants(topic_ids, limit: 4)
    return if exclude_types.include?('user')

    scope[:recent_participant_ids_by_topic_id] ||= {}
    ids = topic_ids.compact.uniq - scope[:recent_participant_ids_by_topic_id].keys
    return if ids.empty?

    # Exclude Stance items so anonymous or secret-ballot voters are never exposed in previews.
    rows = ActiveRecord::Base.connection.select_rows(
      ActiveRecord::Base.sanitize_sql_array([<<~SQL, ids, limit])
        SELECT topic_id, user_id
        FROM (
          SELECT topic_id, user_id,
                 ROW_NUMBER() OVER (PARTITION BY topic_id ORDER BY last_seq DESC) AS rn
          FROM (
            SELECT topic_id, user_id, MAX(sequence_id) AS last_seq
            FROM topic_items
            WHERE topic_id IN (?)
              AND user_id IS NOT NULL
              AND itemable_type IN ('Discussion', 'Comment', 'Poll', 'Outcome')
            GROUP BY topic_id, user_id
          ) per_user
        ) ranked
        WHERE rn <= ?
        ORDER BY topic_id, rn
      SQL
    )

    by_topic = ids.index_with { [] }
    rows.each do |topic_id, user_id|
      by_topic[topic_id.to_i] << user_id.to_i
      @user_ids << user_id.to_i
    end
    scope[:recent_participant_ids_by_topic_id].merge!(by_topic)
  end

  # Load up to 5 active guest members and the total active member count for
  # direct topics (group_id IS NULL). Sending 5 raw user IDs (rather than
  # filtering out the viewer on the server) keeps payloads user-agnostic while
  # guaranteeing at least 4 other members after the client excludes itself.
  def add_direct_members(collection, limit: 5)
    return if exclude_types.include?('user')

    scope[:direct_member_ids_by_topic_id] ||= {}
    scope[:direct_members_count_by_topic_id] ||= {}
    ids = collection.select { |topic| topic.group_id.nil? }.map(&:id).compact.uniq -
          scope[:direct_member_ids_by_topic_id].keys
    return if ids.empty?

    rows = ActiveRecord::Base.connection.select_rows(
      ActiveRecord::Base.sanitize_sql_array([<<~SQL, ids, limit])
        SELECT topic_id, user_id, total_count
        FROM (
          SELECT tr.topic_id, tr.user_id,
                 COUNT(*) OVER (PARTITION BY tr.topic_id) AS total_count,
                 ROW_NUMBER() OVER (PARTITION BY tr.topic_id ORDER BY tr.id ASC) AS rn
          FROM topic_readers tr
          INNER JOIN users u ON u.id = tr.user_id AND u.deactivated_at IS NULL
          WHERE tr.topic_id IN (?)
            AND tr.guest = TRUE
            AND tr.revoked_at IS NULL
        ) ranked
        WHERE rn <= ?
        ORDER BY topic_id, rn
      SQL
    )

    by_topic = ids.index_with { [] }
    counts = ids.index_with { 0 }
    rows.each do |topic_id, user_id, total_count|
      tid = topic_id.to_i
      uid = user_id.to_i
      by_topic[tid] << uid
      counts[tid] = total_count.to_i
      @user_ids << uid
    end
    scope[:direct_member_ids_by_topic_id].merge!(by_topic)
    scope[:direct_members_count_by_topic_id].merge!(counts)
  end

  def add_tasks_counts(topic_ids)
    scope[:tasks_counts_by_topic_id] ||= {}
    ids = topic_ids.compact.uniq - scope[:tasks_counts_by_topic_id].keys
    return if ids.empty?

    rows = Task.where(topic_id: ids, discarded_at: nil, dismissed_at: nil)
               .group(:topic_id)
               .pluck(
                 :topic_id,
                 Arel.sql("COUNT(*) FILTER (WHERE done_at IS NOT NULL)"),
                 Arel.sql("COUNT(*)")
               )
    counts = rows.each_with_object({}) do |(topic_id, done_count, total_count), hash|
      hash[topic_id] = { done: done_count.to_i, total: total_count.to_i }
    end
    scope[:tasks_counts_by_topic_id].merge!(ids.index_with { |id| counts.fetch(id, { done: 0, total: 0 }) })
  end
  def add_discussions(collection)
    return if exclude_types.include?('discussion')
    @user_ids.concat collection.map(&:author_id)
    merge_index(:discussions_by_id, collection)
    add_reactions_for_itemables(collection)
  end

  def add_topic_readers(collection, options = {})
    return if exclude_types.include?('topic_reader')
    scope[:topic_readers_by_topic_id] ||= {}
    add_known_missing(:topic_readers_by_topic_id, options.fetch(:topic_ids, []))
    scope[:topic_readers_by_topic_id].merge!(collection.index_by(&:topic_id))
  end

  def add_users(collection)
    return if exclude_types.include?('user')
    merge_index(:users_by_id, collection)
  end

  def group_ids
    scope.fetch(:groups_by_id, {}).keys
  end

  def discussion_ids
    scope.fetch(:discussions_by_id, {}).keys
  end

  def poll_ids
    scope.fetch(:polls_by_id, {}).keys
  end
end
