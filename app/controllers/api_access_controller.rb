class ApiAccessController < ApplicationController
  before_action :authenticate_user!

  def show
    prevent_caching
    response.headers['Referrer-Policy'] = 'no-referrer'

    groups = current_user.memberships.accepted.includes(:group).filter_map do |membership|
      group = membership.group
      group if group&.enabled?
    end.sort_by { |group| [group.name.downcase, group.id] }

    render Views::Profile::ApiAccess.new(
      api_key: current_user.api_key,
      groups: groups,
      base_url: request.base_url
    )
  end
end
