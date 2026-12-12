# frozen_string_literal: true

class CrmUserDeletionSyncJob < ApplicationJob
  # Commit the deletion and its delivery record together in the primary database.
  self.enqueue_after_transaction_commit = false

  retry_on Crm::HttpClient::Error, Timeout::Error, SocketError,
    EOFError, Errno::ECONNREFUSED, Errno::ECONNRESET, OpenSSL::SSL::SSLError,
    wait: :polynomially_longer, attempts: 10

  def perform(user_id)
    raise KeyError, "Loomio CRM relay is not configured" unless Crm::EventRelay.enabled?
    return if User.exists?(user_id)

    Crm::HttpClient.from_env.post_user_deletion!(
      source: Crm::Config.source, user_id: user_id, observed_at: Time.current.utc.iso8601(6)
    )
  end
end
