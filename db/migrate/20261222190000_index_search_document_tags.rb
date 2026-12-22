class IndexSearchDocumentTags < ActiveRecord::Migration[8.2]
  def up
    # Allow workers to upgrade before refreshing existing search vectors in batches.
    BackfillItemTagsWorker.set(wait: 10.minutes).perform_later(phase: 'search')
  end

  def down
    # Search vectors are derived data.
  end
end
