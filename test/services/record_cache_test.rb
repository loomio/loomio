require 'test_helper'

class RecordCacheTest < ActiveSupport::TestCase
  EXPECTED_LOADERS = {
    'Translation' => RecordCache::Loaders::Translation,
    'Topic' => RecordCache::Loaders::Topic,
    'Discussion' => RecordCache::Loaders::Discussion,
    'Reaction' => RecordCache::Loaders::Reaction,
    'Notification' => RecordCache::Loaders::Notification,
    'Group' => RecordCache::Loaders::Group,
    'Membership' => RecordCache::Loaders::Membership,
    'Poll' => RecordCache::Loaders::Poll,
    'Outcome' => RecordCache::Loaders::Outcome,
    'Stance' => RecordCache::Loaders::Stance,
    'User' => RecordCache::Loaders::User,
    'TopicReader' => RecordCache::Loaders::Reader,
    'DiscussionReader' => RecordCache::Loaders::Reader,
    'Comment' => RecordCache::Loaders::Comment,
    'MembershipRequest' => RecordCache::Loaders::MembershipRequest,
    'SearchResult' => RecordCache::Loaders::SearchResult,
    'TopicItem' => RecordCache::Loaders::TopicItem,
    'Task' => RecordCache::Loaders::Task
  }.freeze

  def capture_sql
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe('sql.active_record') do |_name, _started, _finished, _id, payload|
      queries << payload[:sql] unless payload[:name] == 'SCHEMA' || payload[:cached]
    end
    yield
    queries
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  test 'for empty collection returns an empty cache without queries' do
    user_id = users(:admin).id
    queries = capture_sql do
      @cache = RecordCache.for_collection([], user_id)
    end

    assert_empty @cache.scope
    assert_empty queries
  end

  test 'every supported root record type has an explicit loader' do
    assert_equal EXPECTED_LOADERS, RecordCache::LOADERS

    EXPECTED_LOADERS.each do |class_name, loader|
      next unless Object.const_defined?(class_name)

      assert_equal loader, RecordCache.loader_for(class_name.constantize.allocate)
    end
  end

  test 'unknown record types retain no-op loading behavior' do
    record = Struct.new(:id).new(1)

    assert_equal RecordCache::Loaders::Noop, RecordCache.loader_for(record)
  end

  test 'simple loaders preserve their cache contracts' do
    cache = RecordCache.new
    translation = Translation.new(id: 10)
    notification = Notification.new(actor_id: 20)
    reader = TopicReader.new(user_id: 30)
    request = MembershipRequest.new(requestor_id: 40, responder_id: 41)

    RecordCache::Loaders::Translation.new(cache: cache, records: [translation]).load
    RecordCache::Loaders::Notification.new(cache: cache, records: [notification]).load
    RecordCache::Loaders::Reader.new(cache: cache, records: [reader]).load
    RecordCache::Loaders::MembershipRequest.new(cache: cache, records: [request]).load
    RecordCache::Loaders::User.new(cache: cache, records: [users(:admin)]).load

    assert_equal translation, cache.scope[:translations_by_id][translation.id]
    assert_equal [20, 30, 40, 41], cache.user_ids
  end

  test 'fetch returns cached nil without yielding' do
    cache = RecordCache.new
    cache.scope[:memberships_by_group_id] = { 1 => nil }

    yielded = false
    result = cache.fetch(:memberships_by_group_id, 1) do
      yielded = true
      :fallback
    end

    assert_nil result
    assert_not yielded
  end

  test 'fetch yields when id is not cached' do
    cache = RecordCache.new
    cache.scope[:users_by_id] = {}

    assert_equal :fallback, cache.fetch(:users_by_id, 1) { :fallback }
  end

  test 'fetch supports nested keys' do
    cache = RecordCache.new
    cache.scope[:tags_by_type_and_id] = {
      'Group' => {
        1 => [:tag]
      }
    }

    assert_equal [:tag], cache.fetch([:tags_by_type_and_id, 'Group'], 1)
  end

  test 'add users stores users by id' do
    cache = RecordCache.new
    user = users(:admin)

    cache.add_users([user])

    assert_equal user, cache.scope[:users_by_id][user.id]
  end

  test 'add topic readers stores readers by topic id' do
    cache = RecordCache.new
    topic = topics(:discussion_topic)
    reader = TopicReader.new(topic: topic, user: users(:admin), volume_email: 'normal')

    cache.add_topic_readers([reader])

    assert_equal reader, cache.scope[:topic_readers_by_topic_id][topic.id]
  end

  test 'indexed caches merge instead of replacing existing records' do
    cache = RecordCache.new
    first = discussions(:discussion)
    second = discussions(:alien_discussion)

    cache.add_discussions([first])
    cache.add_discussions([second])

    assert_equal first, cache.scope[:discussions_by_id][first.id]
    assert_equal second, cache.scope[:discussions_by_id][second.id]
  end

  test 'ids and parent ids compacts nil values' do
    group = groups(:group)

    assert_equal [group.id], RecordCache.ids_and_parent_ids(Group, [group.id, nil])
  end

  test 'known missing cache keys are explicitly limited' do
    cache = RecordCache.new

    assert_raises ArgumentError do
      cache.add_known_missing(:discussions_by_id, [1])
    end
  end

  test 'add topic readers records missing topics as cached nil' do
    cache = RecordCache.new
    topic_ids = [topics(:discussion_topic).id, topics(:public_discussion_topic).id]

    cache.add_topic_readers([], topic_ids: topic_ids)

    assert_nil cache.scope[:topic_readers_by_topic_id][topic_ids.first]
    assert_nil cache.scope[:topic_readers_by_topic_id][topic_ids.last]
    assert cache.scope[:topic_readers_by_topic_id].key?(topic_ids.first)
    assert cache.scope[:topic_readers_by_topic_id].key?(topic_ids.last)
  end

  test 'add outcomes indexes latest outcomes and records polls without outcomes' do
    poll_ids = [101, 102]
    outcome = Outcome.new(id: 201, poll_id: poll_ids.first, author_id: users(:admin).id, latest: true)
    cache = RecordCache.new

    cache.add_outcomes([outcome], poll_ids: poll_ids)

    assert_equal outcome, cache.scope[:outcomes_by_id][outcome.id]
    assert_equal outcome, cache.scope[:outcomes_by_poll_id][poll_ids.first]
    assert cache.scope[:outcomes_by_poll_id].key?(poll_ids.last)
    assert_nil cache.scope[:outcomes_by_poll_id][poll_ids.last]
  end

  test 'add polls options stances and outcomes builds serializer indexes' do
    poll = Poll.new(id: 301, topic_id: topics(:discussion_topic).id, author_id: users(:admin).id)
    option = PollOption.new(id: 302, poll_id: poll.id, name: 'Agree')
    stance = Stance.new(id: 303, poll_id: poll.id, participant_id: users(:user).id, latest: true)
    outcome = Outcome.new(id: 304, poll_id: poll.id, author_id: users(:admin).id, latest: true)
    cache = RecordCache.new
    cache.current_user_id = users(:user).id

    PollOption.stub(:where, [option]) do
      Stance.stub(:latest, Stance) do
        Stance.stub(:where, [stance]) do
          Outcome.stub(:latest, Outcome) do
            Outcome.stub(:where, [outcome]) do
              cache.add_polls_options_stances_outcomes([poll])
            end
          end
        end
      end
    end

    assert_equal poll, cache.scope[:polls_by_id][poll.id]
    assert_equal [poll], cache.scope[:polls_by_topic_id][poll.topic_id]
    assert_equal option, cache.scope[:poll_options_by_id][option.id]
    assert_equal [option], cache.scope[:poll_options_by_poll_id][poll.id]
    assert_equal stance, cache.scope[:my_stances_by_poll_id][poll.id]
    assert_equal outcome, cache.scope[:outcomes_by_poll_id][poll.id]
  end

  test 'result voter ids are capped per poll and polls without them are known missing' do
    admin = users(:admin)
    group = groups(:group)
    poll = PollService.create(params: {
      title: 'Many uncast', poll_type: 'proposal', group_id: group.id,
      poll_option_names: %w[agree disagree], opening_at: Time.current, closing_at: 3.days.from_now, specified_voters_only: true
    }, actor: admin)
    voters = Array.new(Poll::RESULT_VOTER_IDS_MAX + 5) do |i|
      User.create!(name: "Not voted #{i}", email: "uncast-cache-#{i}@example.com", email_verified: true).tap { |user| group.add_member!(user) }
    end
    PollService.invite(poll: poll, actor: admin, params: {recipient_user_ids: voters.map(&:id), notify_recipients: false})
    none_voter = voters.first
    poll.update_columns(show_none_of_the_above: true)
    poll.stances.latest.find_by!(participant: none_voter).update_columns(cast_at: Time.current, none_of_the_above: true)
    anonymous_poll = PollService.create(params: {
      title: 'Anonymous', poll_type: 'proposal', anonymous: true, group_id: group.id,
      poll_option_names: %w[agree disagree], opening_at: Time.current, closing_at: 3.days.from_now
    }, actor: admin)
    cache = RecordCache.new

    cache.add_voter_ids_uncast([poll.reload, anonymous_poll])
    cache.add_voter_ids_none_of_the_above([poll, anonymous_poll])

    voter_ids_uncast = cache.scope[:voter_ids_uncast_by_poll_id][poll.id]
    assert_equal Poll::RESULT_VOTER_IDS_MAX, voter_ids_uncast.length
    assert (voter_ids_uncast - poll.voters_uncast.ids).empty?
    assert cache.scope[:voter_ids_uncast_by_poll_id].key?(anonymous_poll.id)
    assert_nil cache.scope[:voter_ids_uncast_by_poll_id][anonymous_poll.id]
    assert_equal [none_voter.id], cache.scope[:voter_ids_none_of_the_above_by_poll_id][poll.id]
    assert_nil cache.scope[:voter_ids_none_of_the_above_by_poll_id][anonymous_poll.id]
  end

  test 'excluded types do not create their cache indexes' do
    cache = RecordCache.new
    cache.exclude_types = %w[poll poll_option stance outcome reaction]
    poll = Poll.new(id: 401, topic_id: topics(:discussion_topic).id, author_id: users(:admin).id)

    cache.add_polls_options_stances_outcomes([poll])
    cache.add_reactions_for_itemables([discussions(:discussion)])

    assert_empty cache.scope
  end

  test 'add reactions stores reactions by id and tracks reaction users' do
    discussion = discussions(:discussion)
    reaction = Reaction.create!(reactable: discussion, user: users(:alien), reaction: '❤️')
    cache = RecordCache.new

    cache.add_reactions([reaction])

    assert_equal reaction, cache.scope[:reactions_by_id][reaction.id]
    assert_includes cache.scope[:reactions_by_reactable_type_and_id]['Discussion'][discussion.id], reaction
    assert_equal users(:alien), cache.scope[:users_by_id][users(:alien).id] if cache.scope[:users_by_id]
  end

  test 'for topic_item collection caches itemables' do
    topic_item = topic_items(:discussion_created_topic_item)
    discussion = discussions(:discussion)

    cache = RecordCache.for_collection([topic_item], users(:admin).id)

    assert_equal topic_item, cache.scope[:topic_items_by_id][topic_item.id]
    assert_equal discussion, cache.scope[:discussions_by_id][discussion.id]
  end

  test 'topic item subclasses use the topic item loader' do
    item = TopicItems::PollClosedByUser.new

    assert_equal RecordCache::Loaders::TopicItem, RecordCache.loader_for(item)
  end

  test 'ordinary timeline items do not query notifications or allocate a note cache' do
    item = topic_items(:discussion_created_topic_item)
    cache = nil
    queries = capture_sql do
      cache = RecordCache.for_collection([item], users(:admin).id)
      MessageChannelService.serialize_models([item], scope: {cache: cache}).to_json
    end

    assert_empty queries.select { |sql| sql.include?('FROM "notifications"') }
    assert_not cache.scope.key?(:change_notes_by_topic_item_id)
  end

  test 'edit history batches notes once and serialization never queries each notification' do
    items = create_change_note_items(30)
    [items.take(1), items].each do |page|
      cache = nil
      queries = capture_sql do
        cache = RecordCache.for_collection(page, users(:admin).id)
      end
      assert_equal 1, queries.count { |sql| sql.include?('FROM "notifications"') }

      serialization_queries = capture_sql do
        @serialized_items = JSON.parse(MessageChannelService.serialize_models(page, scope: {cache: cache}).to_json).fetch('topic_items')
      end
      assert_empty serialization_queries.select { |sql| sql.include?('FROM "notifications"') }
      page.each_with_index do |item, index|
        record = @serialized_items.find { |candidate| candidate['id'] == item.id }
        assert_equal "Edit note #{index}", record.fetch('change_note')
      end
    end
  end

  test 'reloading overlapping edit batches does not refetch cached or missing notes' do
    items = create_change_note_items(3)
    items[1].notifications.destroy_all
    cache = RecordCache.new
    cache.add_topic_items(items.take(2))

    queries = capture_sql { cache.add_topic_items(items.take(2)) }
    assert_empty queries
    assert_equal 'Edit note 0', cache.scope[:change_notes_by_topic_item_id][items.first.id]
    assert cache.scope[:change_notes_by_topic_item_id].key?(items[1].id)
    assert_nil cache.scope[:change_notes_by_topic_item_id][items[1].id]

    queries = capture_sql { cache.add_topic_items(items) }
    assert_equal 1, queries.length
    assert_equal 'Edit note 0', cache.scope[:change_notes_by_topic_item_id][items.first.id]
    assert_equal 'Edit note 2', cache.scope[:change_notes_by_topic_item_id][items.last.id]
    assert_nil cache.scope[:change_notes_by_topic_item_id][items[1].id]
    assert_empty capture_sql { cache.add_topic_items(items) }
  end

  test 'excluding timeline items also excludes the edit note lookup' do
    items = create_change_note_items(1)
    cache = RecordCache.new
    cache.exclude_types = ['topic_item']
    assert_empty capture_sql { cache.add_topic_items(items) }
    assert_not cache.scope.key?(:change_notes_by_topic_item_id)
  end

  test 'tagged topic and item metadata needs no additional cache queries' do
    topic = topics(:discussion_topic)
    actor = users(:admin)
    comment = CommentService.create(comment: Comment.new(parent: topic.topicable, body: 'Tagged comment'), actor: actor)
    TopicItemService.update_tags(topic_item: topic.topicable.created_topic_item, tags: ['Opening'], actor: actor)
    TopicItemService.update_tags(topic_item: comment.created_topic_item, tags: ['Reply'], actor: actor)
    topic.reload
    items = TopicItem.where(topic_id: topic.id).order(:id).to_a
    cache = RecordCache.new
    cache.scope[:anonymous_polls_by_topic_id] = {topic.id => false}
    cache.scope[:active_polls_counts_by_topic_id] = {topic.id => 0}
    cache.scope[:tasks_counts_by_topic_id] = {topic.id => {done: 0, total: 0}}

    queries = capture_sql do
      cache.add_topics([topic])
      cache.add_topic_items(items)
    end
    assert_empty queries
    assert topic.has_tagged_replies
    assert_equal ['Opening', 'Reply'], topic.tags
    queries = capture_sql do
      items.each { |item| assert_equal item.tags, TopicItemSerializer.new(item).tags }
    end
    assert_empty queries
  end

  test 'loading tagged thread items uses the same query count as untagged items' do
    topic = topics(:discussion_topic)
    actor = users(:admin)
    comment = CommentService.create(comment: Comment.new(parent: topic.topicable, body: 'Reply'), actor: actor)
    root = topic.topicable.created_topic_item
    item = comment.created_topic_item
    ordinary = ActiveRecord::Base.uncached do
      capture_sql { RecordCache.for_collection([root, item], actor.id) }
    end

    TopicItemService.update_tags(topic_item: root, tags: ['Shared'], actor: actor)
    TopicItemService.update_tags(topic_item: item, tags: ['Shared'], actor: actor)
    tagged = ActiveRecord::Base.uncached do
      capture_sql { RecordCache.for_collection([root, item], actor.id) }
    end

    assert_equal ordinary.length, tagged.length
    assert_empty tagged.select { |sql| sql.include?('cardinality(tags)') || sql.include?('DISTINCT unnest') }
  end

  def create_change_note_items(count)
    discussion = topics(:discussion_topic).topicable
    actor = users(:admin)
    Array.new(count) do |index|
      item = TopicItems::DiscussionEdited.create!(itemable: discussion, user: actor)
      NotificationService.create!(kind: 'discussion_edited', subject: item, actor: actor,
                                  recipient_message: "Edit note #{index}")
      item
    end
  end

  test 'for topic collection caches polymorphic topicables without loading associations' do
    records = [topics(:discussion_topic), topics(:trial_cleanup_poll)]

    cache = RecordCache.for_collection(records, users(:admin).id)

    assert_equal discussions(:discussion), cache.scope[:discussions_by_id][discussions(:discussion).id]
    assert_equal polls(:trial_cleanup_poll), cache.scope[:polls_by_id][polls(:trial_cleanup_poll).id]
    assert records.none? { |topic| topic.association(:topicable).loaded? }
  end

  test 'for topic collection uses batched topicable queries' do
    records = [
      topics(:discussion_topic),
      topics(:public_discussion_topic),
      topics(:alien_discussion_topic),
      topics(:trial_cleanup_poll)
    ]

    queries = capture_sql do
      RecordCache.for_collection(records, users(:admin).id, ['reaction'])
    end

    point_topicable_queries = queries.select do |sql|
      sql.match?(/FROM "(?:discussions|polls)" WHERE .+"id" = \$1 LIMIT \$2/)
    end
    assert_empty point_topicable_queries
  end

  test 'for discussion collection loads reactions once' do
    queries = capture_sql do
      RecordCache.for_collection([discussions(:discussion)], users(:admin).id)
    end

    reaction_queries = queries.select { |sql| sql.include?('FROM "reactions"') }
    assert_equal 1, reaction_queries.length
  end

  test 'for topic collection loads discussion reactions once' do
    queries = capture_sql do
      RecordCache.for_collection([topics(:discussion_topic)], users(:admin).id)
    end

    reaction_queries = queries.select { |sql| sql.include?('FROM "reactions"') }
    assert_equal 1, reaction_queries.length
  end

  test 'for group collection caches parent groups memberships and subscriptions' do
    cache = RecordCache.for_collection([groups(:subgroup)], users(:user).id)

    assert_equal groups(:subgroup), cache.scope[:groups_by_id][groups(:subgroup).id]
    assert_equal groups(:group), cache.scope[:groups_by_id][groups(:group).id]
    assert_equal memberships(:user_subgroup_membership), cache.scope[:memberships_by_group_id][groups(:subgroup).id]
    assert cache.scope[:memberships_by_group_id].key?(groups(:group).id)
    assert cache.scope[:subscriptions_by_group_id].key?(groups(:subgroup).id)
  end

  test 'for poll collection caches topics without loading associations' do
    poll = polls(:trial_cleanup_poll)
    poll.update_column(:topic_id, topics(:trial_cleanup_poll).id)
    records = [poll]

    cache = RecordCache.for_collection(records, users(:admin).id)

    assert_equal topics(:trial_cleanup_poll), cache.scope[:topics_by_id][topics(:trial_cleanup_poll).id]
    assert_not poll.association(:topic).loaded?
  end

  test 'weighted poll totals are batched and serialize fractional results without per-poll queries' do
    poll, stances = build_weighted_cache_poll
    empty, = build_weighted_cache_poll(voters: false)
    zero, = build_weighted_cache_poll
    zero.stances.update_all(weight: 0)
    zero.update_counts!
    build_weighted_cache_poll # A separate poll must stay outside this response's batch.
    [{latest: false}, {revoked_at: Time.current}].each do |attributes|
      Stance.create!(poll: poll, participant: users(:alien), weight: 100,
                     cast_at: Time.current, none_of_the_above: true, **attributes)
      Stance.create!(poll: poll, participant: users(:subgroup_user), weight: 100, **attributes)
    end
    poll.update_counts!
    cache = RecordCache.new
    queries = capture_sql { cache.add_polls([poll, zero, empty]) }
    assert_equal 1, queries.length
    assert_equal [poll.id, zero.id, empty.id].sort, cache.scope[:vote_weight_eligible_by_poll_id].keys.sort

    serializer = PollSerializer.new(poll, scope: {cache: cache})
    queries = capture_sql do
      assert_equal 2, serializer.vote_weight_eligible
      assert_equal BigDecimal('0.75'), serializer.vote_weight_cast
      assert_equal BigDecimal('1.25'), serializer.vote_weight_uncast
      assert_equal BigDecimal('0.5'), serializer.vote_weight_none_of_the_above
      assert_equal 37, serializer.participation_pct
      assert_equal BigDecimal('1.2'), serializer.quorum_threshold
      assert_equal BigDecimal('0.45'), serializer.quorum_shortfall
      assert_equal false, serializer.quorum_reached
      [zero, empty].each do |other|
        other_serializer = PollSerializer.new(other, scope: {cache: cache})
        assert_equal 0, other_serializer.vote_weight_eligible
        assert_equal 0, other_serializer.vote_weight_cast
        assert_equal 0, other_serializer.vote_weight_uncast
        assert_equal 0, other_serializer.vote_weight_none_of_the_above
        assert_equal 0, other_serializer.participation_pct
        assert_equal false, other_serializer.quorum_reached
      end
    end
    assert_empty queries

    options = poll.poll_options.to_a
    results = nil
    queries = capture_sql do
      results = PollService.calculate_results(poll, options,
        voter_ids_uncast: [stances.last.participant_id], voter_ids_none_of_the_above: [stances[1].participant_id],
        vote_weight_eligible: serializer.vote_weight_eligible,
        vote_weight_uncast: serializer.vote_weight_uncast,
        vote_weight_none_of_the_above: serializer.vote_weight_none_of_the_above)
    end
    assert_empty queries
    rows = results.index_by { |row| row[:id] }
    assert_equal 12.5, rows.fetch(options.first.id)[:voter_percent]
    assert_equal true, rows.fetch(options.first.id)[:test_result]
    assert_equal 25, rows.fetch(0)[:voter_percent]
    assert_equal 62.5, rows.fetch(-1)[:voter_percent]
    assert_equal 1.25, rows.fetch(-1)[:score]
    assert_nil rows.fetch(-1)[:score_percent]

    duplicate = Poll.find(poll.id)
    assert_empty capture_sql { cache.add_polls([duplicate]) }
    assert_empty capture_sql { assert_equal 37, PollSerializer.new(duplicate, scope: {cache: cache}).participation_pct }
  end

  test 'response weight aggregates do not memoize live model calculations' do
    poll, stances = build_weighted_cache_poll
    RecordCache.new.add_polls([poll])
    stances.last.update!(weight: '2.25')
    assert_equal 3, poll.vote_weight_eligible
    assert_equal BigDecimal('2.25'), poll.vote_weight_uncast
    assert_equal BigDecimal('1.8'), poll.quorum_threshold

    stances[1].update!(weight: '1.5')
    assert_equal 4, poll.vote_weight_eligible
    assert_equal BigDecimal('1.75'), poll.vote_weight_cast
    assert_equal BigDecimal('1.5'), poll.vote_weight_none_of_the_above

    fresh_cache = RecordCache.new
    fresh_cache.add_polls([poll])
    serializer = PollSerializer.new(poll, scope: {cache: fresh_cache})
    assert_equal 43, serializer.participation_pct
    assert_equal BigDecimal('2.4'), serializer.quorum_threshold
    assert_equal BigDecimal('0.65'), serializer.quorum_shortfall
  end

  test 'discarded polls keep turnout hidden when serialization uses weight aggregates' do
    poll, = build_weighted_cache_poll
    cache = RecordCache.new
    cache.add_polls([poll])
    poll.update_columns(discarded_at: Time.current)

    assert_nil PollSerializer.new(poll, scope: {cache: cache}).participation_pct
  end

  test 'plain and anonymous polls do not load weighted electorate aggregates' do
    plain = polls(:trial_cleanup_poll)
    anonymous = PollService.create(params: {
      title: 'Anonymous cache', poll_type: 'proposal', anonymous: true,
      poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 1.day.from_now, notify_on_open: false
    }, actor: users(:admin))
    cache = RecordCache.new
    assert_empty capture_sql { cache.add_polls([plain, anonymous]) }
    refute cache.scope.key?(:vote_weight_eligible_by_poll_id)
  end

  test 'topic loader preloads recent participants ordered by latest non-stance activity' do
    admin = users(:admin)
    member = users(:member)
    user = users(:user)
    group = groups(:group)
    group.add_member!(member) unless group.members_include?(member)
    group.add_member!(user) unless group.members_include?(user)

    discussion = DiscussionService.create(
      params: { title: 'Recent participants test', group_id: group.id, description: 'Hello' },
      actor: admin
    )
    topic = discussion.topic
    CommentService.create(comment: Comment.new(body: 'First reply', parent: discussion), actor: member)
    CommentService.create(comment: Comment.new(body: 'Second reply', parent: discussion), actor: user)
    CommentService.create(comment: Comment.new(body: 'Admin follow-up', parent: discussion), actor: admin)

    # Create an anonymous poll + stance with a reason to verify Stance items are excluded
    anon_voter = User.create!(name: 'Secret Voter', email: 'secret-voter@example.com', email_verified: true)
    group.add_member!(anon_voter)
    anon_poll = PollService.create(
      params: {
        title: 'Secret vote', poll_type: 'proposal', anonymous: true, topic_id: topic.id,
        poll_option_names: %w[agree disagree], opening_at: Time.current, closing_at: 2.days.from_now, notify_on_open: false
      },
      actor: admin
    )
    StanceService.create(
      stance: Stance.new(poll: anon_poll, reason: 'Anonymous reason', stance_choices_attributes: [{ poll_option_id: anon_poll.poll_options.first.id, score: 1 }]),
      actor: anon_voter
    )

    cache = RecordCache.for_collection([topic.reload], admin.id)
    participant_ids = cache.scope[:recent_participant_ids_by_topic_id][topic.id]

    assert_equal [admin.id, user.id, member.id], participant_ids
    refute_includes participant_ids, anon_voter.id

    serialized = TopicSerializer.new(topic, scope: { current_user_id: admin.id, cache: cache }).as_json
    assert_equal [admin.id, user.id, member.id], serialized[:topic][:recent_participant_ids]
    refute serialized[:topic].key?(:direct_member_ids)
    refute serialized[:topic].key?(:direct_members_count)
  end

  test "direct topics batch-load up to 5 active guest members and total count in reader order" do
    creator = users(:admin)
    invited = 5.times.map do |i|
      User.create!(name: "Direct Member #{i}", email: "direct-member-#{i}@example.com", email_verified: true)
    end
    revoked_user = User.create!(name: "Revoked Member", email: "revoked-direct@example.com", email_verified: true)
    deactivated_user = User.create!(
      name: "Deactivated Member",
      email: "deactivated-direct@example.com",
      email_verified: true,
      deactivated_at: 1.day.ago
    )

    discussion = DiscussionService.create(
      params: { title: "Direct thread", description: "Hello" },
      actor: creator
    )
    topic = discussion.topic
    (invited + [revoked_user, deactivated_user]).each { |u| topic.add_guest!(u, creator) }
    topic.topic_readers.find_by!(user: revoked_user).update!(revoked_at: Time.current)

    group_discussion = DiscussionService.create(
      params: { title: "Group thread", description: "Hi", group_id: groups(:group).id },
      actor: creator
    )

    cache = RecordCache.for_collection([topic.reload, group_discussion.topic.reload], creator.id)

    expected_ids = [creator.id] + invited.first(4).map(&:id)
    assert_equal expected_ids, cache.scope[:direct_member_ids_by_topic_id][topic.id]
    assert_equal 6, cache.scope[:direct_members_count_by_topic_id][topic.id]
    refute cache.scope[:direct_member_ids_by_topic_id].key?(group_discussion.topic.id)

    serialized = TopicSerializer.new(topic, scope: { current_user_id: creator.id, cache: cache }).as_json
    assert_equal expected_ids, serialized[:topic][:direct_member_ids]
    assert_equal 6, serialized[:topic][:direct_members_count]
    assert_equal expected_ids.sort, serialized[:users].map { |u| u[:id] }.intersection(expected_ids).sort
  end

  private

  def build_weighted_cache_poll(voters: true)
    poll = PollService.create(params: {
      title: 'Weighted cache', poll_type: 'proposal', weighted_voting: true,
      specified_voters_only: true, show_none_of_the_above: true, quorum_pct: 60,
      poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 1.day.from_now, notify_on_open: false
    }, actor: users(:admin))
    option = poll.poll_options.first
    option.update!(test_operator: 'gte', test_against: 'voter_percent', test_percent: 10)
    stances = if voters
      [users(:admin), users(:user), users(:member)].zip(%w[0.25 0.5 1.25]).map do |voter, weight|
        Stance.create!(poll: poll, participant: voter, weight: weight)
      end
    else
      []
    end
    if voters
      stances.first.update!(cast_at: Time.current, stance_choices_attributes: [{poll_option_id: option.id, score: 1}])
      stances[1].update!(cast_at: Time.current, none_of_the_above: true)
    end
    poll.update_counts!
    [poll, stances]
  end
end
