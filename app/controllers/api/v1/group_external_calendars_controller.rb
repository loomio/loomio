class Api::V1::GroupExternalCalendarsController < Api::V1::RestfulController
  before_action :load_group
  before_action :authorize_member!, only: [:index]
  before_action :authorize_admin!, only: [:create, :update, :destroy, :sync]
  before_action :load_external_calendar, only: [:update, :destroy, :sync]

  def index
    can_manage = current_user.can?(:update, @group)
    calendars = @group.group_external_calendars.order(:id).map { |cal| serialize(cal, include_url: can_manage) }
    render json: { external_calendars: calendars }, root: false
  end

  def create
    calendar = @group.group_external_calendars.new(calendar_params.merge(creator: current_user))
    if calendar.save
      SyncExternalCalendarsWorker.perform_later(calendar.id)
      render json: { external_calendar: serialize(calendar, include_url: true), syncing: true }, status: :created, root: false
    else
      render json: { errors: calendar.errors.full_messages }, status: :unprocessable_entity, root: false
    end
  end

  def update
    url_changed = calendar_params[:url].present? &&
      GroupExternalCalendar.normalize_url(calendar_params[:url]) != @external_calendar.url
    if @external_calendar.update(calendar_params)
      if url_changed
        @external_calendar.update!(etag: nil, last_modified: nil)
        SyncExternalCalendarsWorker.perform_later(@external_calendar.id)
      end
      render json: { external_calendar: serialize(@external_calendar.reload, include_url: true), syncing: url_changed }, root: false
    else
      render json: { errors: @external_calendar.errors.full_messages }, status: :unprocessable_entity, root: false
    end
  end

  def sync
    SyncExternalCalendarsWorker.perform_later(@external_calendar.id)
    render json: { external_calendar: serialize(@external_calendar, include_url: true), syncing: true }, status: :accepted, root: false
  end

  def destroy
    @external_calendar.destroy!
    head :no_content
  end

  private

  def load_group
    raise CanCan::AccessDenied unless current_user.is_logged_in? && current_user.active?
    @group = load_and_authorize(:group)
    raise CanCan::AccessDenied unless @group.enabled? && @group.calendar_enabled?
  end

  def authorize_member!
    raise CanCan::AccessDenied unless Membership.active.exists?(user_id: current_user.id, group_id: @group.id)
  end

  def authorize_admin!
    current_user.ability.authorize!(:update, @group)
  end

  def load_external_calendar
    @external_calendar = @group.group_external_calendars.find(params[:id])
  end

  def calendar_params
    params.slice(:name, :url, :color).permit(:name, :url, :color)
  end

  def serialize(calendar, include_url:)
    data = {
      id: calendar.id,
      name: calendar.name,
      color: calendar.color,
      last_synced_at: calendar.last_synced_at&.iso8601,
      last_error: calendar.last_error,
      events_count: calendar.cached_events.length
    }
    data[:url] = calendar.url if include_url
    data
  end
end
