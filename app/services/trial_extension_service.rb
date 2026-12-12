# frozen_string_literal: true

# Extends a hosted free trial by 30 extra days and unlocks guest access
# once 3 distinct accepted organisation members (the creator plus 2 other people)
# have joined the group.
class TrialExtensionService
  REQUIRED_MEMBERS = 3
  EXTENDED_TRIAL_DAYS = 30

  def self.check!(group)
    return false unless AppConfig.subscriptions_enabled? && group.present?

    root = group.parent_or_self
    subscription = root.subscription
    return false unless eligible?(subscription)
    return false unless accepted_members_count(root) >= REQUIRED_MEMBERS

    extended = false
    subscription.with_lock do
      next unless eligible?(subscription)

      extended_until = [ subscription.expires_at, Time.current ].compact.max + EXTENDED_TRIAL_DAYS.days
      subscription.update!(
        expires_at: extended_until,
        allow_guests: true,
        trial_extended_at: Time.current
      )
      extended = true
    end

    return false unless extended

    MessageChannelService.publish_models([ root.reload ], group_id: root.id)
    Sentry.metrics.count("trial.extended")
    true
  end

  def self.accepted_members_count(group)
    return 0 unless group.present?

    root = group.parent_or_self
    group_ids = root.id_and_subgroup_ids
    return 0 if group_ids.empty?

    Membership.active.accepted.where(group_id: group_ids).distinct.count(:user_id)
  end

  def self.eligible?(subscription)
    subscription.present? && subscription.trial? && subscription.is_active? && subscription.trial_extended_at.nil?
  end
  private_class_method :eligible?
end
