# frozen_string_literal: true

module CrmTokenAuthenticatable
  extend ActiveSupport::Concern

  private

  def verify_crm_token
    expected = Crm::Config.api_token.to_s
    provided = request.authorization.to_s.delete_prefix("Bearer ")
    if expected.blank? || provided.blank? || !ActiveSupport::SecurityUtils.secure_compare(expected, provided)
      head :unauthorized
    end
  end
end
