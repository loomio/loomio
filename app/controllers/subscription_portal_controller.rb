class SubscriptionPortalController < ApplicationController
  before_action :require_subscriptions_enabled!
  before_action :authenticate_user!

  def index
    groups = manageable_groups.order(:full_name)
    return redirect_to subscription_portal_group_path(groups.first.id) if groups.one?

    render Views::Subscriptions::ChooseGroup.new(groups: groups)
  end

  # Native checkout is only offered to groups that Chargify does not bill.
  # Any member of a group without a paid subscription can start checkout.
  def show
    open_portal_for_group
  end

  def manage
    open_portal_for_group
  end

  private

  def require_subscriptions_enabled!
    head :not_found unless AppConfig.subscriptions_enabled?
  end

  def open_portal_for_group
    group = find_manageable_group(allow_member_for_new_purchase: true)
    return unless group

    subscription = group.subscription
    if subscription&.custom_managed_active?
      return render Views::Subscriptions::CustomPlan.new(group: group, subscription: subscription, allow_self_service: false)
    end
    if subscription&.free_or_lifetime_active? && params[:self_service] != "1"
      return render Views::Subscriptions::CustomPlan.new(group: group, subscription: subscription, allow_self_service: true)
    end

    redirect_to_service(group)
  rescue Subscriptions::Client::Error, Subscriptions::Registration::Error
    render Views::Subscriptions::Unavailable.new, status: :bad_gateway
  end

  def manageable_groups
    admin_ids = current_user.adminable_groups.kept.parents_only.select(:id)
    owner_ids = Group.kept.parents_only.joins(:subscription)
      .where(subscriptions: { owner_id: current_user.id }).select(:id)
    Group.where(id: admin_ids).or(Group.where(id: owner_ids))
  end

  def find_manageable_group(allow_member_for_new_purchase: false)
    group = manageable_groups.find_by(id: params[:group_id])
    return group if group

    member_group = current_user.groups.kept.find_by(id: params[:group_id])
    member_group = member_group.parent if member_group&.parent_id.present?
    if member_group
      if allow_member_for_new_purchase && member_group.billing_owner == "none" && !member_group.subscription&.custom_managed_active?
        return member_group
      end

      respond_to do |format|
        format.html { render Views::Subscriptions::AdminRequired.new(group: member_group, current_user: current_user), status: :forbidden }
        format.any { head :forbidden }
      end
    else
      head :not_found
    end
    nil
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
