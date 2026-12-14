# frozen_string_literal: true

module Crm
  module UserDeletionNotifications
    extend ActiveSupport::Concern

    included do
      after_destroy :enqueue_crm_user_deletion
    end

    private

    def enqueue_crm_user_deletion
      return unless Crm::EventRelay.enabled?

      if CrmUserDeletionSyncJob.queue_adapter.is_a?(ActiveJob::QueueAdapters::SolidQueueAdapter) &&
          SolidQueue::Record.connection_pool != self.class.connection_pool
        raise "CRM user deletion notifications require Solid Queue in the application database"
      end

      raise ActiveJob::EnqueueError, "CRM user deletion job was not queued" unless CrmUserDeletionSyncJob.perform_later(id)
    end
  end
end
