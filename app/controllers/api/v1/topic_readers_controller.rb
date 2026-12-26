class Api::V1::TopicReadersController < Api::V1::RestfulController
  def index
    @topic = load_and_authorize(:topic)
    query = params[:query].presence
    instantiate_collection do |collection|
      collection = collection.where(topic_id: @topic.id)
      collection = collection.where(revoked_at: nil) if params[:active_only].present?
      if query
        collection = collection.joins(:user).merge(UserEmailVisibility.search_users(query, actor: current_user))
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

  def default_scope(records = records_to_serialize)
    with_visible_emails(super(records), records)
  end

  def accessible_records
    TopicReader.includes(:user, :topic).where(topic_id: @topic.id)
  end
end
