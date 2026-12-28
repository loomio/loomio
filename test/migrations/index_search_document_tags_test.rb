require 'test_helper'
require_relative '../../db/migrate/20261222190000_index_search_document_tags'

class IndexSearchDocumentTagsTest < ActiveSupport::TestCase
  self.use_transactional_tests = false

  test 'upgrades refresh existing search documents after the worker rollout' do
    freeze_time do
      assert_enqueued_with(job: BackfillItemTagsWorker, args: [ { phase: 'search' } ], queue: 'low', at: 10.minutes.from_now) do
        IndexSearchDocumentTags.new.migrate(:up)
      end
    end
  end

  test 'upgrading while a backfill is active skips scheduling a duplicate pass' do
    job = BackfillItemTagsWorker.new(phase: 'summaries')
    queued = SolidQueue::Job.enqueue(job)

    assert_no_enqueued_jobs(only: BackfillItemTagsWorker) do
      IndexSearchDocumentTags.new.migrate(:up)
    end
    assert SolidQueue::ReadyExecution.exists?(job_id: queued.id)
  end
end
