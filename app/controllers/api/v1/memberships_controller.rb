class Api::V1::MembershipsController < Api::V1::RestfulController
  rescue_from(ActionController::BadRequest) { |e| respond_with_standard_error e, 400 }
  load_resource only: [:set_volume]
  before_action :require_current_user, only: [
    :notification_history, :people, :resend, :set_role, :set_title, :set_delegate, :revoke, :add_to_subgroup
  ]

  def index
    model
    instantiate_collection do |collection|
      %w[user_xids].each do |key|
        next unless params.has_key? key

        params[key.gsub("_xids", "_ids")] = params[key].split('x').map(&:to_i)
        params.delete(key)
      end
      filtered = MembershipQuery.search(chain: collection, params: params, actor: current_user)
      case params[:sort]
      when 'oldest'
        filtered.order(Arel.sql('COALESCE(memberships.accepted_at, memberships.created_at) ASC, memberships.id ASC'))
      when 'name'
        filtered.order(Arel.sql('LOWER(users.name) ASC, memberships.id ASC'))
      when 'last_seen'
        filtered.order(Arel.sql('users.last_seen_at DESC NULLS LAST, memberships.id DESC'))
      else
        filtered.order(Arel.sql('COALESCE(memberships.accepted_at, memberships.created_at) DESC, memberships.id DESC'))
      end
    end
    respond_with_collection(scope: index_scope)
  end

  def destroy_response
    render json: ActiveModel::ArraySerializer.new(
      Array(resource.group),
      each_serializer: GroupSerializer,
      root: :groups,
      scope: {}
    ).as_json
  end

  # move to profile controller later
  def for_user
    load_and_authorize :user
    same_group_ids   = current_user.group_ids & @user.group_ids
    public_group_ids = @user.groups.where(listed_in_explore: true).pluck(:id)
    instantiate_collection do |collection|
      Membership.joins(:group).where(group_id: same_group_ids + public_group_ids, user_id: @user.id).active.order('groups.full_name')
    end
    respond_with_collection serializer: MembershipSerializer
  end

  def join_group
    @membership = service.join_group group: load_and_authorize(:group), actor: current_user
    respond_with_resource
  end

  def my_memberships
    @memberships = current_user.memberships.includes(:user, :inviter)
    respond_with_collection
  end

  def people
    if ActiveModel::Type::Boolean.new.cast(params[:direct])
      direct_topic_ids = TopicReader.where(user_id: current_user.id)
                                    .joins(:topic)
                                    .where(topics: { group_id: nil, discarded_at: nil })
                                    .select(:topic_id)
      member_user_ids = TopicReader.where(topic_id: direct_topic_ids).select(:user_id)
    else
      group_ids = current_user.group_ids
      return render json: { users: [], total: 0, recently_online_count: 0 } if group_ids.empty?

      member_user_ids = Membership.active.accepted.where(group_id: group_ids).select(:user_id)
    end
    scope = User.active.where(bot: false).where.not(id: current_user.id).where(id: member_user_ids)
    recently_online_count = scope.where("users.last_seen_at > ?", 24.hours.ago).count

    query = params[:q].to_s.strip
    if query.present?
      scope = scope.search(query)
    end

    total = scope.count
    offset = [ (params[:offset] || params[:from]).to_i, 0 ].max
    limit = (params[:limit] || params[:per] || 30).to_i.clamp(1, 50)
    users = scope.order(Arel.sql("users.last_seen_at DESC NULLS LAST, users.id DESC")).offset(offset).limit(limit)

    render json: {
      users: ActiveModel::ArraySerializer.new(
        users,
        each_serializer: AuthorSerializer,
        scope: default_scope.merge(include_last_seen_at: true)
      ).as_json,
      total: total,
      recently_online_count: recently_online_count
    }
  end

  def resend
    if batch_request?
      result = service.resend_batch(selection: membership_selection, actor: current_user)
      respond_with_batch(result)
    else
      service.resend membership: load_resource, actor: current_user
      respond_with_resource
    end
  end

  def notification_history
    # Batch invitation records contain other recipients. Project only this
    # membership's deliveries and recorded feedback after coordinator checks.
    membership = load_resource
    current_user.ability.authorize! :notification_history, membership
    notifications = page_collection_bounded(MembershipNotificationHistory.for(membership)).to_a
    deliveries = NotificationDelivery.where(notification_id: notifications.map(&:id),
      recipient_type: 'User', recipient_id: membership.user_id).includes(:events).group_by(&:notification_id)
    actors = User.where(id: notifications.map(&:actor_id)).index_by(&:id)

    rows = notifications.map do |notification|
      email = Array(deliveries[notification.id]).find { |delivery| delivery.channel == 'email' }
      {
        id: notification.id,
        kind: notification.kind,
        created_at: notification.created_at,
        sender_name: actors[notification.actor_id]&.name_or_username,
        message: notification.recipient_message,
        email_sent_at: email&.delivered_at,
        email_status: email ? email.email_status :
          (notification.deliveries_generated_at ? 'not_sent' : 'pending'),
        email_events: email ? email.events.sort_by { |event| [ event.occurred_at, event.id ] }.map { |event|
          { id: event.id, kind: event.kind, occurred_at: event.occurred_at, detail: event.detail }
        } : []
      }
    end
    render json: { history: rows, email_delivery_blocked: membership.user.email_delivery_blocked? }
  end

  def set_role
    if batch_request?
      result = service.set_role_batch(
        selection: membership_selection,
        role: params[:role],
        roles: params[:roles],
        actor: current_user
      )
      respond_with_batch(result)
    else
      service.set_role(membership: load_resource, role: params.require(:role), actor: current_user)
      respond_with_resource
    end
  end

  def set_title
    result = service.set_title_batch(
      selection: membership_selection,
      title: params[:title],
      titles: params[:titles],
      actor: current_user
    )
    respond_with_batch(result)
  end

  def set_delegate
    result = service.set_delegate_batch(
      selection: membership_selection,
      delegate: params[:delegate],
      delegates: params[:delegates],
      actor: current_user
    )
    respond_with_batch(result)
  end

  def revoke
    result = service.revoke_batch(selection: membership_selection, actor: current_user)
    respond_with_batch(result)
  end

  def add_to_subgroup
    result = service.add_to_subgroup_batch(
      selection: membership_selection,
      subgroup_id: params.require(:subgroup_id),
      actor: current_user
    )
    respond_with_batch(result)
  end

  def make_admin
    service.make_admin(membership: load_resource, actor: current_user)
    respond_with_resource
  end

  def remove_admin
    service.remove_admin(membership: load_resource, actor: current_user)
    respond_with_resource
  end

  def make_moderator
    service.make_moderator(membership: load_resource, actor: current_user)
    respond_with_resource
  end

  def remove_moderator
    service.remove_moderator(membership: load_resource, actor: current_user)
    respond_with_resource
  end

  def make_delegate
    service.make_delegate(membership: load_resource, actor: current_user)
    respond_with_resource
  end

  def remove_delegate
    service.remove_delegate(membership: load_resource, actor: current_user)
    respond_with_resource
  end

  def set_volume
    service.set_volume(
      membership: resource,
      params: params.slice(:volume_email, :volume_push, :apply_to_all),
      actor: current_user
    )
    respond_with_resource
  end

  def set_weights
    service.set_weights(
      group: Group.find(params.require(:group_id)),
      weights_by_membership_id: params.require(:weights).to_unsafe_h,
      actor: current_user
    )
    render json: {updated: true}
  end

  # Large groups page and search the weight editor on the server. Order by name
  # with the membership id as a tiebreak so offsets stay stable.
  def weights
    group = Group.find(params.require(:group_id))
    current_user.ability.authorize! :set_weight, Membership.new(group: group)
    memberships = group.memberships.active.joins(:user)
    memberships = memberships.merge(UserEmailVisibility.search_users(params[:q], actor: current_user)) if params[:q].present?
    total = memberships.count
    rows = page_collection_bounded(memberships.includes(user: {uploaded_avatar_attachment: :blob})
      .order('users.name, memberships.id')).map do |membership|
        user = membership.user
        email = UserEmailVisibility.visible_for_membership?(
          membership: membership,
          user: user,
          actor_id: current_user.id,
          admin_group_ids: [ group.id ]
        ) ? user.email : nil
        {
          id: membership.id,
          user_id: user.id,
          name: user.name.presence || email || user.username,
          email: email,
          avatar_url: user.thumb_url,
          avatar_initials: user.avatar_initials,
          title: membership.title,
          delegate: membership.delegate,
          weight: VoteWeight.format(membership.weight)
        }
      end
    render json: {memberships: rows, total:}
  end

  def reset_weights
    service.reset_weights(group: Group.find(params.require(:group_id)), weight: params.require(:weight), actor: current_user)
    render json: {updated: true}
  end

  def save_experience
    raise ActionController::ParameterMissing.new(:experience) unless params[:experience]
    service.save_experience membership: load_resource, actor: current_user, params: { experience: params[:experience] }
    respond_with_resource
  end

  def user_name
    user = User.active.find(params[:id])
    if (user.name.blank? || !user.email_verified) &&
       (user.group_ids & current_user.adminable_group_ids).length > 0
      user.update(name: params[:name])
      self.resource = user
      respond_with_resource
    else
      error_response(403)
    end
  end

  private
  def destroy_action
    service.revoke(**{resource_symbol => resource, actor: current_user})
  end

  def valid_orders
    ['memberships.created_at', 'memberships.created_at desc', 'users.name', 'admin desc', 'accepted_at desc', 'accepted_at']
  end

  def index_scope
    default_scope.merge({
      membership_email_group_ids: current_user.adminable_group_ids,
      include_inviter: true
    })
  end

  def model
    load_and_authorize(:group, :see_private_content, optional: true) ||
    load_and_authorize(:discussion, optional: true) ||
    load_and_authorize(:poll, optional: true) ||
    NullGroup.new
  end

  def accessible_records
    MembershipQuery.visible_to(user: current_user)
  end

  def batch_request?
    params[:id].blank?
  end

  def membership_selection
    MembershipSelection.from_params(params, actor: current_user)
  end

  def respond_with_batch(result)
    memberships = Array(result[:memberships])
    meta = result[:meta] || {}
    if memberships.any?
      meta.except(:root).each { |key, value| add_meta(key, value) }
      self.collection = memberships
      respond_with_collection(scope: index_scope)
    else
      render json: { memberships: [], meta: meta }
    end
  end
end
