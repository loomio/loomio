class Api::V1::PushSubscriptionsController < Api::V1::RestfulController
  before_action :require_current_user

  def index
    self.collection = current_user.push_subscriptions.active.order(created_at: :desc)
    render json: {
      push_subscriptions: collection.map { |subscription| PushSubscriptionSerializer.new(subscription, root: false).as_json },
      mobile_push_enabled: current_user.mobile_push_registrations.active.exists?
    }
  end

  def create
    self.resource = PushSubscriptionService.create_or_update!(
      session: Current.session,
      params: subscription_params,
      user_agent: request.user_agent
    )
    respond_with_resource
  end

  def reconcile
    self.resource = PushSubscriptionService.reconcile!(
      session: Current.session,
      params: subscription_params,
      user_agent: request.user_agent
    )
    resource ? respond_with_resource : render(json: { enabled: false })
  end

  def destroy
    PushSubscriptionService.revoke!(
      session: Current.session,
      endpoint: params[:endpoint],
      id: params[:id]
    )
    respond_ok
  end

  def send_test
    current_user.push_subscriptions.active.pluck(:id).each do |subscription_id|
      DeliverTestPushWorker.perform_later(subscription_id)
    end
    respond_ok
  end

  private

  def subscription_params
    params.require(:push_subscription).permit(
      :endpoint,
      :p256dh_key,
      :auth_key,
      :expires_at,
      :name
    ).to_h.symbolize_keys
  end
end
