# frozen_string_literal: true

class Api::V1::SubscriptionsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: :approve_email_invitations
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

  private

  def verify_crm_token
    expected = Crm::Config.api_token.to_s
    provided = request.authorization.to_s.delete_prefix("Bearer ")
    if expected.blank? || provided.blank? || !ActiveSupport::SecurityUtils.secure_compare(expected, provided)
      head :unauthorized
    end
  end
end
