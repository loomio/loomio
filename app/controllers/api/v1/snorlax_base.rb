class Api::V1::SnorlaxBase < ActionController::Base
  include RequestIp

  rescue_from(SpamRules::Denied) { respond_with_error(403, I18n.t('errors.403.title')) }
  rescue_from(CanCan::AccessDenied)                    { |e| respond_with_access_denied e }
  rescue_from(Subscription::MaxMembersExceeded)        { |e| respond_with_standard_error e, 403 }
  rescue_from(Subscription::MaxThreadsExceeded)        { respond_with_thread_limit_reached }
  rescue_from(ActionController::UnpermittedParameters) { |e| respond_with_standard_error e, 400 }
  rescue_from(ActionController::ParameterMissing)      { |e| respond_with_standard_error e, 400 }
  rescue_from(ActiveRecord::RecordNotFound)            { |e| respond_with_standard_error e, 404 }
  rescue_from(ActiveRecord::RecordInvalid)             { |e| respond_with_errors(e.record) }
  rescue_from(VoteWeight::Invalid)                     { render json: {errors: {weight: [I18n.t('errors.messages.invalid')]}}, root: false, status: 422 }
  rescue_from(ThrottleService::LimitReached)            { respond_with_invitation_limit_reached }
  attr_accessor :collection_count

  def show
    respond_with_resource
  end

  def index
    instantiate_collection
    respond_with_collection
  end

  def create
    instantiate_resource
    create_action
    create_response
  end

  def update
    load_resource
    update_action
    update_response
  end

  def destroy
    load_resource
    destroy_action
    destroy_response
  end

  private

  def load_resource
    self.resource = resource_class.find(params[:id])
  end

  # Mutation services return their domain model, including an invalid model on
  # validation failure. Authorization and persistence failures still raise.
  # Operations that add a timeline entry may also yield the persisted topic item
  # after their transaction commits.
  def create_action
    model = service.create(**{resource_symbol => resource, actor: current_user}) { |topic_item| @topic_item = topic_item }
    self.resource = model
  end

  def update_action
    model = service.update(**{resource_symbol => resource, params: resource_params, actor: current_user}) { |topic_item| @topic_item = topic_item }
    self.resource = model
  end

  def destroy_action
    service.destroy(**{resource_symbol => resource, actor: current_user})
  end

  def permitted_params
    @permitted_params ||= PermittedParams.new(params)
  end

  def service
    "#{resource_name}_service".camelize.constantize
  end

  def public_records
    resource_class.visible_to_public.order(created_at: :desc)
  end

  def respond_with_resource(scope: default_scope, serializer: serializer_class, root: serializer_root)
    if resource.errors.empty?
      respond_with_collection scope: scope, serializer: serializer, root: root
    else
      respond_with_errors
    end
  end

  def respond_ok
    render json: {}, status: 200
  end

  def respond_with_collection(records: records_to_serialize, scope: nil, serializer: serializer_class, root: serializer_root)
    render json: ActiveModel::ArraySerializer.new(
      records,
      scope: scope || default_scope(records),
      each_serializer: serializer,
      root: root,
      meta: response_meta(root)
    ).as_json
  end

  def response_meta(root)
    meta.merge({ root: root, total: collection_count })
  end

  def meta
    @meta || {}
  end

  def add_meta(key, value)
    @meta ||= {}
    @meta[key] = value
  end

  # prefer this
  def records_to_serialize
    if @topic_item
      Array(@topic_item)
    else
      collection || Array(resource)
    end
  end

  def serializer_class
    # Serialize the entire filtered collection. A separate first-row probe adds
    # an unnecessary ORDER BY id LIMIT 1 that can make PostgreSQL scan the primary
    # key instead of using the participant/filter indexes on large collections.
    record = records_to_serialize.to_a.first
    if record.nil?
      TopicItemSerializer
    elsif record.is_a? TopicItem
      TopicItemSerializer
    else
      "#{record.class}Serializer".constantize
    end
  end

  def serializer_root
    record = records_to_serialize.to_a.first
    if record.nil?
      controller_name.to_sym
    elsif record.is_a? TopicItem
      :topic_items
    else
      record.class.to_s.underscore.pluralize.to_sym
    end
  end

  def default_scope(records = records_to_serialize)
    {
      cache: RecordCache.for_collection(records, current_user.id, exclude_types),
      current_user_id: current_user.id,
      exclude_types: exclude_types
    }
  end

  def with_visible_emails(scope, records = records_to_serialize)
    loaded_users = scope[:cache].scope.fetch(:users_by_id, {}).values +
                   Array(records).select { |record| record.is_a?(User) }
    user_ids = scope[:cache].user_ids + loaded_users.map(&:id)
    scope.merge(
      email_visible_user_ids: UserEmailVisibility.lazy_visible_user_ids(
        actor: current_user,
        user_ids: user_ids,
        users: loaded_users
      )
    )
  end

  def exclude_types
    params[:exclude_types].to_s.split(' ')
  end

  # phase this out
  def resources_to_serialize
    collection || Array(resource)
  end

  def collection
    instance_variable_get :"@#{resource_name.pluralize}"
  end

  def resource
    instance_variable_get :"@#{resource_name}"
  end

  def resource=(value)
    instance_variable_set :"@#{resource_name}", value
  end

  def collection=(value)
    instance_variable_set :"@#{resource_name.pluralize}", value
  end

  def instantiate_resource
    self.resource = resource_class.new(self.class.filter_params(resource_class, resource_params))
  end

  def self.filter_params(resource_class, resource_params)
    newbie = resource_class.new
    out = {}.with_indifferent_access
    resource_params.each_pair do |k, v|
      out[k.to_sym] = v if newbie.respond_to?("#{k}=")
    end
    out
  end

  def instantiate_collection
    self.collection = accessible_records
    self.collection = yield collection if block_given?
    self.collection = timeframe_collection collection
    self.collection_count = collection.count if count_collection
    self.collection = page_collection collection
    self.collection = order_collection collection
  end

  def count_collection
    true
  end

  def timeframe_collection(collection)
    if resource_class.try(:has_timeframe?) && (params[:since] || params[:until])
      parse_date_parameters # I feel like Rails should do this for me..
      collection.within(params[:since], params[:until], params[:timeframe_for])
    else
      collection
    end
  end

  def parse_date_parameters
    %w(since until).each { |field| params[field] = DateTime.parse(params[field].to_s) if params[field] }
  end

  def page_collection(collection)
    offset = (params[:offset] || params[:from]).to_i
    limit  = (params[:limit] || params[:per] || default_page_size).to_i
    collection.offset(offset).limit(limit)
  end

  # New endpoints page with offset and limit only, and cap the page size.
  def page_collection_bounded(collection, limit_max: 50, limit_default: limit_max)
    offset = [params[:offset].to_i, 0].max
    limit  = (params[:limit] || limit_default).to_i.clamp(1, limit_max)
    collection.offset(offset).limit(limit)
  end

  def order_collection(collection)
    if valid_orders.include?(params[:order])
      collection.order(params[:order])
    else
      collection
    end
  end

  def accessible_records
    if current_user.is_logged_in?
      visible_records
    else
      public_records
    end
  end

  def visible_records
    raise NotImplementedError.new
  end

  def valid_orders
    []
  end

  def default_page_size
    50
  end

  def update_response
    respond_with_resource
  end

  def create_response
    respond_with_resource
  end

  def destroy_response
    success_response
  end

  def success_response
    render json: { success: 'success' }
  end

  def error_response(status = 500)
    render json: { error: status }, root: false, status: status
  end

  def resource_params
    permitted_params.send resource_name
  end

  def resource_symbol
    resource_name.to_sym
  end

  def resource_name
    controller_name.singularize
  end

  def resource_class
    resource_name.camelize.constantize
  end

  def respond_with_standard_error(error, status)
    Rails.logger.error("API Error: #{error.class} - #{error.message}")
    track_forbidden(error) if status == 403
    render json: { error: status }, root: false, status: status
  end

  def respond_with_invitation_limit_reached
    render json: {
      flash: { error: I18n.t('errors.invitation_rate_limit_reached_contact_support') }
    }, root: false, status: :too_many_requests
  end

  def respond_with_thread_limit_reached
    render json: {
      error: I18n.t('errors.subscription_thread_limit_reached'),
      action: 'upgrade'
    }, root: false, status: :forbidden
  end

  def respond_with_access_denied(error)
    Rails.logger.error("API Error: #{error.class} - #{error.message}")
    track_forbidden(error)
    payload = { error: error.message }
    if (email = mismatched_invitation_email(error))
      payload[:invited_email] = email
    end
    render json: payload, root: false, status: :forbidden
  end

  def mismatched_invitation_email(error)
    return unless respond_to?(:current_user, true) && current_user&.is_logged_in?
    return unless params[:topic_reader_token].present?

    reader = TopicReader.redeemable.includes(:user).find_by(token: params[:topic_reader_token])
    return unless reader && reader.user_id != current_user.id && reader.user&.email_verified?

    subject = error.respond_to?(:subject) ? error.subject : nil
    subject_topic_id = subject.is_a?(Topic) ? subject.id : (subject.respond_to?(:topic_id) ? subject.topic_id : nil)
    return if subject_topic_id && reader.topic_id != subject_topic_id

    reader.user.email
  end

  def track_forbidden(error)
    Sentry.metrics.count(
      "http.forbidden",
      attributes: {
        controller: controller_name,
        action: action_name,
        reason: error.class.name,
        permission: error.respond_to?(:action) ? error.action.to_s : "unknown"
      }
    )
  end

  def respond_with_error(status, message = "error")
    render json: { error: message }, root: false, status: status
  end

  def respond_with_errors(record = resource)
    render json: { errors: record.errors.as_json }, root: false, status: 422
  end
end
