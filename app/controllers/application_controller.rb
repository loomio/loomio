class ApplicationController < ActionController::Base
  layout false

  include LocalesHelper
  include ProtectedFromForgery
  include CurrentUserHelper
  include RequestIp
  include SentryHelper
  include PrettyUrlHelper
  include LoadAndAuthorize
  include EmailHelper
  include ApplicationHelper
  helper :email
  helper :formatted_date

  around_action :process_time_zone          # LocalesHelper
  around_action :use_preferred_locale       # LocalesHelper
  around_action :track_request_metrics
  before_action :deny_spam_users            # CurrentUserHelper
  before_action :set_last_seen_at           # CurrentUserHelper
  before_action :handle_pending_actions     # PendingActionsHelper
  before_action :set_sentry_context
  before_action :set_noindex_header, unless: -> { ENV.key?('ALLOW_ROBOTS') }

  helper_method :current_user
  helper_method :current_version
  helper_method :bundle_asset_path
  helper_method :supported_locales

  rescue_from(CurrentUserHelper::InactiveUserError) { respond_with_error(401) }
  rescue_from(SpamRules::Denied) { respond_with_error(403) }

  rescue_from(ActionController::UnknownFormat) do
    respond_with_error 404
  end

  rescue_from(ActionView::MissingTemplate) do |exception|
    raise exception unless %w[txt text gif png].include?(params[:format])
  end

  rescue_from(ActiveRecord::RecordNotFound) do
    respond_with_error 404
  end

  rescue_from(Membership::InvitationAlreadyUsed) do |exception|
    session.delete(:pending_membership_token)
    if current_user.ability.can?(:show, exception.membership.group)
      redirect_to polymorphic_path(exception.membership.group) || dashboard_path
    else
      respond_with_error 400, t("invitation.invitation_already_used")
    end
  end

  rescue_from(CanCan::AccessDenied) do |exception|
    if current_user.is_logged_in?
      flash[:error] = t("error.access_denied")
      redirect_to dashboard_path
    else
      authenticate_user!
    end
  end

  def home
    if current_user.is_logged_in? && current_user.groups.kept.exists?
      redirect_to dashboard_path
    else
      boot_app
    end
  end

  def index
    page = if request.path == '/direct' || request.path == '/direct/'
      'direct'
    elsif request.path == '/' || request.path == '/groups' || (request.path.start_with?('/groups/') && params[:filter] != 'polls_to_vote_on')
      'dashboard'
    end
    boot_app(page: page)
  end

  def show
    resource = ModelLocator.new(resource_name, params).locate!
    @recipient = current_user
    if current_user.can? :show, resource
      assign_resource
      respond_to do |format|
        format.html { boot_app(resource: resource) }
      end
    else
      respond_with_error 403
    end
  end

  def crowdfunding
    render Views::Application::Crowdfunding.new
  end

  def about_loomio
    render Views::Application::AboutLoomio.new(
      canonical_url: about_loomio_url,
      independently_operated: !ENV['LOOMIO_MANAGED_SERVER']
    )
  end

  def ok
    head :ok
  end

  protected

  def respond_with_error(status, message = nil)
    @title = t("errors.#{status}.title")
    @body = message || t("errors.#{status}.body")
    @metadata = {title: @title, description: @body }
    respond_to do |format|
      format.html { boot_app(status: status) }
      format.json { render json: { error: message || @title }, root: false, status: status }
      format.xml { render xml: { error: message || @title }, status: status }
      format.any { head status }
    end
  end

  BOT_PAGE_SIZE = 50

  def pagination_params
    default_limit = params[:export] ? 2000 : BOT_PAGE_SIZE
    limit = params.fetch(:limit, default_limit).to_i.clamp(1, default_limit)
    offset = [params.fetch(:offset, 0).to_i, 0].max
    { limit: limit, offset: offset }
  end

  # Crawlers and exports get the topic as server-rendered HTML; people get the app.
  # Later pages of a topic are their own canonical URL, so crawlers index every item.
  def render_topic(topic, canonical:)
    @pagination = pagination_params
    page_params = @pagination[:offset] > 0 ? { offset: @pagination[:offset] } : {}
    render Views::Topics::Show.new(
      topic: topic, recipient: current_user, pagination: @pagination,
      metadata: application_metadata, export: !!params[:export], bot: browser.bot?,
      canonical_url: canonical_url_for(canonical, page_params), robots: robots_directive_for(topic)
    )
  end

  def set_noindex_header
    response.headers['X-Robots-Tag'] = 'noindex'
  end

  def canonical_url_for(resource, url_params = {})
    case resource
    when Discussion
      discussion_url(resource, url_params)
    when Group
      group_url(resource, url_params)
    when Poll
      poll_url(resource, url_params)
    end
  end

  def robots_directive_for(resource)
    return 'noindex,follow' if params[:export].present?
    return 'noindex,follow' if resource.respond_to?(:private) && resource.private
    return 'noindex,follow' if resource.is_a?(Group) && resource.group_privacy == 'secret'
  end

  # Set through Rails rather than the raw header: Rails rebuilds Cache-Control
  # from its own directives and drops no-store when another one, such as
  # expires_now, is set.
  def prevent_caching
    response.cache_control.replace(no_store: true) # HTTP 1.1.
    response.headers['Pragma'] = 'no-cache' # HTTP 1.0.
    response.headers['Expires'] = '0' # Proxies.
  end

  private

  def track_request_metrics
    start = Time.now
    yield
  ensure
    attrs = { controller: controller_name, action: action_name, status: response.status.to_s }
    Sentry.metrics.distribution("http.response_time", (Time.now - start) * 1000, unit: "millisecond", attributes: attrs)
    Sentry.metrics.count("http.request", attributes: attrs)
  end

  def initial_page_data(page:, resource:)
    context_group = case resource
    when Group then resource
    when Discussion, Poll then resource.group.presence
    end
    user_boot = Boot::User.new(current_user, root_url: URI(root_url).origin,
      identity: serialized_pending_identity, flash: flash, context_group: context_group)
    Boot::Page.new(user: current_user, page: page, resource: resource, params: params.to_unsafe_h,
      groups: user_boot.groups).payload.merge(
      boot: Boot::Site.new.payload.merge(user_boot.payload)
    )
  end

  def boot_app(status: 200, page: nil, resource: nil)
    prevent_caching
    if status == 200 && !params[:export] && !browser.bot?
      initial_data = initial_page_data(page: page, resource: resource)
    end
    render Views::Application::Boot.new(
      metadata: application_metadata,
      export: !!params[:export],
      bot: browser.bot?,
      initial_data: initial_data,
      canonical_url: canonical_url_for(resource),
      robots: robots_directive_for(resource),
      theme_name: current_user.experiences['theme']
    ), status: status
  end
end
