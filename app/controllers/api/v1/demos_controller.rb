class Api::V1::DemosController < Api::V1::RestfulController
  before_action :require_current_user, only: [ :clone ]
  before_action :require_demo_groups_enabled, only: [ :clone ]

  def clone
    unless current_user.is_admin? || ThrottleService.can?(key: 'DemoClones', id: current_user.id, max: 3, per: 'day')
      render json: { error: 'Rate limit exceeded' }, status: 429
      return
    end

    template_key = DemoService.normalize_template_key(params[:template])
    group = DemoService.take_demo(current_user, template_key: template_key)
    RefillDemoQueueWorker.perform_later(template_key)
    self.collection = [ group ]
    respond_with_collection
  rescue ArgumentError => error
    render json: { error: error.message }, status: :unprocessable_entity
  end

  private

  def require_demo_groups_enabled
    head :not_found unless AppConfig.demo_groups_enabled?
  end
end
