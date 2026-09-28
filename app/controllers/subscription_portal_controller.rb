class SubscriptionPortalController < ApplicationController
  before_action :authenticate_user!

  def index
    groups = current_user.adminable_groups.enabled.parents_only.order(:full_name)
    return redirect_to subscription_portal_group_path(groups.first.id) if groups.one?

    render Views::Subscriptions::ChooseGroup.new(groups: groups)
  end

  # Native checkout is only offered to groups that Chargify does not bill.
  def show
    group = adminable_group
    return redirect_to "/upgrade/#{group.id}" if group.billing_owner == "chargify"

    redirect_to_service(group)
  rescue Subscriptions::Client::Error, Subscriptions::Registration::Error
    render Views::Subscriptions::Unavailable.new, status: :bad_gateway
  end

  def manage
    group = adminable_group
    return redirect_to "/upgrade/#{group.id}" unless group.billing_owner == "native"

    redirect_to_service(group)
  rescue Subscriptions::Client::Error, Subscriptions::Registration::Error
    render Views::Subscriptions::Unavailable.new, status: :bad_gateway
  end

  private

  def adminable_group
    current_user.adminable_groups.enabled.parents_only.find(params[:group_id])
  end

  # Registration is cached; a rejected session means the service no longer
  # recognises this installation, so register again and retry once.
  def redirect_to_service(group)
    registration = Subscriptions::Registration.new
    registration.register!
    url = begin
      create_session(group)
    rescue Subscriptions::Client::Unauthorized
      registration.register!(force: true)
      create_session(group)
    end
    redirect_to url, allow_other_host: true
  end

  def create_session(group)
    Subscriptions::Client.new.create_session(
      group: group,
      user: current_user,
      callback_url: api_s1_webhook_url,
      return_url: group_url(group)
    )
  end
end
