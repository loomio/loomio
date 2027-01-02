# frozen_string_literal: true

module TrialService
  DEFAULT_TRIAL_DAYS = 7
  DEFAULT_MAX_MEMBERS = 500

  def self.start_trial!(group)
    days = AppConfig.trial_days
    return unless AppConfig.subscriptions_enabled? && group.is_parent? && days&.positive?
    return unless group.subscription.nil? || group.subscription.plan == "free"

    group.subscription = Subscription.new(
      plan: "trial",
      state: "active",
      payment_method: "none",
      expires_at: days.days.from_now,
      max_threads: nil,
      max_members: DEFAULT_MAX_MEMBERS,
      max_orgs: 1,
      max_subgroups: nil,
      allow_guests: false,
      allow_email_invitations: false
    )
    group.save!
  end
end
