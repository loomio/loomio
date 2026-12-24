# frozen_string_literal: true

class Api::V1::SubscriptionsController < ApplicationController
  include CrmTokenAuthenticatable

  skip_forgery_protection only: :approve_email_invitations
  before_action :verify_crm_token, only: :approve_email_invitations

  def approve_email_invitations
    target_group = Group.kept.find(params.require(:group_id)).parent_or_self
    subscription = Subscription.for!(target_group)
    unless subscription.allow_email_invitations
      subscription.update!(allow_email_invitations: true)
      MessageChannelService.publish_models([ target_group.reload ], group_id: target_group.id)
    end
    render json: { ok: true, group_id: target_group.id, allow_email_invitations: true }
  end
end
