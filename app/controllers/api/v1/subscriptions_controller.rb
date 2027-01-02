# frozen_string_literal: true

class Api::V1::SubscriptionsController < ApplicationController
  include CrmTokenAuthenticatable

  skip_forgery_protection only: :approve_email_invitations
  before_action :verify_crm_token, only: :approve_email_invitations

  def approve_email_invitations
    target_group = Group.kept.find(params.require(:group_id)).parent_or_self
    subscription = Subscription.for!(target_group)
    updates = {}
    updates[:allow_email_invitations] = true unless subscription.allow_email_invitations
    updates[:max_members] = TrialService::DEFAULT_MAX_MEMBERS if subscription.trial? && subscription.max_members.nil?
    if updates.any?
      subscription.update!(updates)
      MessageChannelService.publish_models([ target_group.reload ], group_id: target_group.id)
    end
    render json: {
      ok: true,
      group_id: target_group.id,
      allow_email_invitations: true,
      max_members: subscription.max_members
    }
  end
end
