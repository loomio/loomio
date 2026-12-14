# frozen_string_literal: true

class CrmGroupStateSyncJob < ApplicationJob
  # The existing primary-database queue is our durable delivery record. Deferring
  # enqueue until after commit would leave a crash window after hard deletion.
  self.enqueue_after_transaction_commit = false

  retry_on Crm::HttpClient::Error, Timeout::Error, SocketError,
    EOFError, Errno::ECONNREFUSED, Errno::ECONNRESET, OpenSSL::SSL::SSLError,
    wait: :polynomially_longer, attempts: 10

  def perform(group_id)
    raise KeyError, "Loomio CRM relay is not configured" unless Crm::EventRelay.enabled?

    observed_at = Time.current.utc.iso8601(6)
    group = Group.find_by(id: group_id)
    Crm::HttpClient.from_env.post_group_state!(
      source: Crm::Config.source, group_id: group_id,
      discarded_at: group&.discarded_at&.utc&.iso8601(6), deleted: group.nil?, observed_at: observed_at
    )
  end
end
