module Searchable
  extend ActiveSupport::Concern

  def self.ts_content_sql(content, tags)
    "to_tsvector('simple', concat_ws(' ', #{content}, array_to_string(#{tags}, ' ')))"
  end

  # Search explicit item tags alongside the text, but keep them out of snippets.
  # OFFSET 0 keeps PostgreSQL from repeating the visible-tag lookup for each field.
  def self.index_fields_sql(content, tags)
    <<~SQL.squish
      CROSS JOIN LATERAL (
        SELECT content, tags, #{ts_content_sql('content', 'tags')} AS ts_content
        FROM (SELECT #{content} AS content, #{tags} AS tags OFFSET 0) AS source
      ) AS search_data
    SQL
  end

  included do
    has_many :pg_search_documents, as: :searchable, class_name: "PgSearch::Document", dependent: :delete_all
    after_save_commit :enqueue_search_index_update, if: -> { PgSearch.multisearch_enabled? }
  end

  class_methods do
    def rebuild_pg_search_documents
      connection.execute pg_search_insert_statement
    end

    def pg_search_insert_statement(id: nil, author_id: nil)
      raise 'expected to be overwritten'
    end
  end

  def enqueue_search_index_update
    ReindexSearchDocumentWorker.perform_later(self.class.name, id)
  end

  def update_pg_search_document
    pg_search_documents.delete_all
    ActiveRecord::Base.connection.execute(self.class.pg_search_insert_statement(id: self.id))
  end
end
