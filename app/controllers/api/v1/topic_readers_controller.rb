class Api::V1::TopicReadersController < Api::V1::RestfulController
  def index
    @topic = load_and_authorize(:topic)
    query = params[:query].presence
    instantiate_collection do |collection|
      collection = collection.where(topic_id: @topic.id)
      collection = collection.where(revoked_at: nil) if params[:active_only].present?
      if query
        email_mode = current_user_is_topic_admin? ? :prefix : :none
        collection = collection.joins(:user).merge(User.search(query, email: email_mode))
      end
      collection.order('topic_readers.id DESC')
    end
    respond_with_collection
  end

  def make_admin
    current_user.ability.authorize! :make_admin, topic_reader
    topic_reader.update(admin: true)
    respond_with_resource
  end

  def remove_admin
    current_user.ability.authorize! :remove_admin, topic_reader
    topic_reader.update(admin: false)
    respond_with_resource
  end

  def resend
    current_user.ability.authorize! :resend, topic_reader
    raise NotImplementedError.new
  end

  def revoke
    current_user.ability.authorize! :remove, topic_reader
    topic_reader.update(revoked_at: Time.zone.now, revoker_id: current_user.id)
    respond_with_resource
  end

  private

  def topic_reader
    @topic_reader = TopicReader.find(params[:id])
  end

  def current_user_is_topic_admin?
    topic = @topic || @topic_reader&.topic
    return false unless topic && current_user.is_logged_in?

    topic.admins.exists?(current_user.id)
  end

  def default_scope(records = records_to_serialize)
    super(records).merge(include_email: current_user_is_topic_admin?)
  end

  def accessible_records
    TopicReader.includes(:user, :topic).where(topic_id: @topic.id)
  end
end
