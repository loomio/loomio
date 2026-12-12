# frozen_string_literal: true

module Crm
  # Model hooks cover ordinary discards/restores and dependent destruction during
  # account cleanup. Queue the ID inside the transaction; never call CRM here.
  module GroupStateNotifications
    extend ActiveSupport::Concern

    included do
      after_update :enqueue_crm_group_state, if: :saved_change_to_discarded_at?
      after_destroy :enqueue_crm_group_state
    end

    private

    def enqueue_crm_group_state
      return unless Crm::EventRelay.enabled?

      if CrmGroupStateSyncJob.queue_adapter.is_a?(ActiveJob::QueueAdapters::SolidQueueAdapter) &&
          SolidQueue::Record.connection_pool != self.class.connection_pool
        raise "CRM group state notifications require Solid Queue in the application database"
      end

      raise ActiveJob::EnqueueError, "CRM group state job was not queued" unless CrmGroupStateSyncJob.perform_later(id)
    end
  end
end
