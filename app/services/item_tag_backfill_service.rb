class ItemTagBackfillService
  TABLES = { 'summaries' => 'topics', 'search' => 'pg_search_documents' }.freeze

  def initialize(phase: 'summaries', after_id: 0, through_id: nil, batch_size: 500, statement_timeout_ms: 1_000)
    raise ArgumentError, 'unknown tag backfill phase' unless TABLES.key?(phase)
    raise ArgumentError, 'after_id must be nonnegative' if after_id.negative?
    raise ArgumentError, 'through_id must be nonnegative' if through_id && through_id.negative?
    raise ArgumentError, 'batch_size must be between 1 and 1000' unless (1..1_000).cover?(batch_size)
    raise ArgumentError, 'statement_timeout_ms must be positive' unless statement_timeout_ms.positive?

    @phase, @after_id, @through_id = phase, after_id, through_id
    @batch_size, @statement_timeout_ms = batch_size, statement_timeout_ms
  end

  # Every call commits one bounded batch. Lock owners before reading their tag
  # assignments, matching live tag writers, so a stale snapshot cannot overwrite
  # an edit that committed while the backfill was waiting for a row lock.
  def run_batch
    connection = ActiveRecord::Base.connection
    raise ArgumentError, 'tag backfill must run outside a transaction' if connection.transaction_open?

    table = TABLES.fetch(@phase)
    through_id = @through_id || connection.select_value("SELECT MAX(id) FROM #{table}") || 0
    result = { phase: @phase, after_id: @after_id, through_id: through_id, checked: 0, updated: 0, finished: true }
    connection.transaction do
      connection.execute("SET LOCAL lock_timeout = '100ms'")
      timeout = ActiveRecord::Relation::QueryAttribute.new('statement_timeout', @statement_timeout_ms.to_s, ActiveRecord::Type::String.new)
      connection.exec_query("SELECT set_config('statement_timeout', $1, true)", 'Set tag backfill timeout', [timeout])
      # Keep GIN pending-list cleanup small enough for bounded search updates.
      # The default 4MB list can force a multi-second flush inside one UPDATE.
      connection.execute("SET LOCAL gin_pending_list_limit = '64kB'") if @phase == 'search'
      binds = [@after_id, through_id, @batch_size].map do |value|
        ActiveRecord::Relation::QueryAttribute.new('cursor', value, ActiveRecord::Type::Integer.new(limit: 8))
      end
      ids = connection.exec_query(<<~SQL, 'Lock tag backfill batch', binds).rows.map(&:first)
        SELECT id FROM #{table}
        WHERE id > $1 AND id <= $2
        ORDER BY id LIMIT $3
        FOR NO KEY UPDATE
      SQL
      unless ids.empty?
        updated = @phase == 'summaries' ? update_summaries(connection, ids) : update_search(connection, ids)
        result.merge!(after_id: ids.last, checked: ids.size, updated: updated, finished: ids.last >= through_id)
      end
    end
    result
  end

  private

  def update_summaries(connection, ids)
    rows = TopicItem.tags_visible.where(topic_id: ids).where('cardinality(tags) > 0')
      .pluck(:topic_id, :sequence_id, :tags).group_by(&:first)
    summaries = ids.map do |id|
      assignments = rows.fetch(id, [])
      { id: id, tags: TagService.clean_tag_names(assignments.flat_map(&:last)),
        has_tagged_replies: assignments.any? { |row| row[1] && row[1] > 0 } }
    end
    sql = Arel.sql(<<~SQL, summaries.to_json)
      WITH desired AS (
        SELECT id, ARRAY(SELECT jsonb_array_elements_text(tags))::varchar[] AS tags, has_tagged_replies
        FROM jsonb_to_recordset(?::jsonb) AS records(id bigint, tags jsonb, has_tagged_replies boolean)
      )
      UPDATE topics SET tags = desired.tags, has_tagged_replies = desired.has_tagged_replies
      FROM desired WHERE topics.id = desired.id
        AND ROW(topics.tags, topics.has_tagged_replies) IS DISTINCT FROM ROW(desired.tags, desired.has_tagged_replies)
    SQL
    connection.update(sql, 'Backfill topic tag summaries')
  end

  # Preserve searchable text and timestamps. Use the same kept-contribution
  # rules as live indexing; votes and orphaned/deleted contributions get no tags.
  def update_search(connection, ids)
    documents = PgSearch::Document.arel_table
    assignment = TopicItem.tags_visible
      .where('cardinality(topic_items.tags) > 0')
      .where(TopicItem.arel_table[:itemable_type].eq(documents[:searchable_type]))
      .where(TopicItem.arel_table[:itemable_id].eq(documents[:searchable_id]))
      .select(:tags).order(:id).limit(1).to_sql
    connection.update(<<~SQL, 'Backfill search document tags')
      WITH desired AS MATERIALIZED (
        SELECT id, content, tags AS current_tags, ts_content AS current_ts_content,
          COALESCE((#{assignment}), ARRAY[]::varchar[]) AS tags
        FROM pg_search_documents
        WHERE id IN (#{ids.join(',')})
      ),
      changed AS MATERIALIZED (
        SELECT id, tags,
          CASE WHEN current_ts_content IS NOT NULL OR cardinality(tags) > 0
            THEN #{Searchable.ts_content_sql('content', 'tags')} END AS ts_content
        FROM desired
        WHERE cardinality(tags) > 0 OR current_tags IS DISTINCT FROM tags
      )
      UPDATE pg_search_documents SET tags = changed.tags, ts_content = changed.ts_content
      FROM changed WHERE pg_search_documents.id = changed.id
        AND ROW(pg_search_documents.tags, pg_search_documents.ts_content) IS DISTINCT FROM ROW(changed.tags, changed.ts_content)
    SQL
  end
end
