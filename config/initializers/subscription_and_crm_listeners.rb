# frozen_string_literal: true

Rails.application.config.to_prepare do
  Group.include Crm::GroupStateNotifications unless Group < Crm::GroupStateNotifications
  User.include Crm::UserDeletionNotifications unless User < Crm::UserDeletionNotifications
  unless SpamRules.singleton_class < DisposableEmailSignupGuard
    SpamRules.singleton_class.prepend(DisposableEmailSignupGuard)
  end
end

Rails.application.config.after_initialize do
  EventBus.listen("group_create") do |group, _actor|
    TrialService.start_trial!(group)
  end

  EventBus.listen("member_joined") do |group, _membership = nil|
    TrialExtensionService.check!(group)
  end

  EventBus.listen("group_onboarding_completed") do |group, actor = nil|
    CrmGroupOnboardingSyncJob.perform_later(group.id, actor&.id) if Crm::EventRelay.enabled?
  end

  EventBus.listen("loomio_hourly_tick") do |hour|
    CrmEventSyncJob.perform_later if Crm::EventRelay.enabled?
    DiscardExpiredTrialsWorker.perform_later if hour == 0
    RefreshDisposableEmailDomainsJob.perform_later if hour == 3 && AppConfig.disposable_email_guard_enabled?
  end
end
