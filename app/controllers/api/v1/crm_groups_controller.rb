# frozen_string_literal: true

class Api::V1::CrmGroupsController < ApplicationController
  include CrmTokenAuthenticatable

  skip_forgery_protection only: :mark_spam
  before_action :verify_crm_token, only: :mark_spam

  def mark_spam
    target_group = Group.find(params.require(:group_id)).parent_or_self
    result = GroupService.mark_as_spam(group: target_group, actor: nil, instance_admin_access: true)
    render json: {
      ok: true,
      group_id: target_group.id,
      discarded_at: result[:discarded_at]&.utc&.iso8601(6),
      admin_tags: target_group.admin_tags,
      creator_deactivated: result[:creator_deactivated],
      creator_id: result[:creator_id]
    }
  rescue ActiveRecord::RecordNotFound
    render json: { error: "group not found" }, status: :not_found
  end
end
