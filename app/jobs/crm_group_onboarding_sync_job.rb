# frozen_string_literal: true

class CrmGroupOnboardingSyncJob < ApplicationJob
  retry_on Crm::HttpClient::Error, Timeout::Error, SocketError,
    EOFError, Errno::ECONNREFUSED, Errno::ECONNRESET, OpenSSL::SSL::SSLError,
    wait: :polynomially_longer, attempts: 10

  def perform(group_id, actor_id = nil)
    return unless Crm::EventRelay.enabled?

    group = Group.find_by(id: group_id)
    return unless group

    actor = User.find_by(id: actor_id) || group.creator
    info = group.info || {}
    observed_at = Time.current.utc.iso8601(6)

    Crm::HttpClient.from_env.post_group_onboarding!(
      source: Crm::Config.source,
      group_id: group.id,
      person_email: actor&.email,
      person_name: actor&.name,
      category: group.category,
      pain_points: info["pain_points"],
      trial_intent: info["trial_intent"],
      onboarding_completed_at: info["onboarding_completed_at"],
      observed_at: observed_at
    )
  end
end
