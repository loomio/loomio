# frozen_string_literal: true

class CrmEventSyncJob < ApplicationJob
  queue_as :default

  limits_concurrency to: 1, key: "crm_event_sync", on_conflict: :discard, duration: 24.hours

  def perform
    return unless Crm::EventRelay.enabled?

    Crm::EventRelay.from_env.call
  end
end
