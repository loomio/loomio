class Api::V1::TopicsController < Api::V1::RestfulController
  before_action :require_current_user, except: :index

  def index
    @topics = TopicListQuery.new(user: current_user, params: params.to_unsafe_h).records

    self.collection_count = @topics.count
    @topics = page_collection(@topics)

    respond_with_collection
  end

  def update
    load_resource
    TopicService.update(topic: resource, params: permitted_params.topic, actor: current_user)
    respond_with_resource
  end

  def markdown
    self.resource = load_and_authorize(:topic, :export)
    render json: {markdown: ThreadMarkdownService.render(topic: resource, user: current_user)}
  end

  def mark_as_read
    load_resource
    TopicService.mark_as_read(topic: resource, params: params, actor: current_user)
    respond_with_resource
  end

  def mark_as_seen
    load_resource
    TopicService.mark_as_seen(topic: resource, actor: current_user)
    respond_with_resource
  end

  def dismiss
    if batch_request?
      result = TopicService.dismiss_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.dismiss(topic: resource, actor: current_user)
      respond_ok
    end
  end

  def recall
    if batch_request?
      result = TopicService.recall_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.recall(topic: resource, actor: current_user)
      respond_with_resource
    end
  end

  def set_volume
    if batch_request?
      result = TopicService.set_volume_batch(
        selection: topic_selection,
        params: params.slice(:volume_email, :volume_push, :volumes),
        actor: current_user
      )
      respond_with_batch(result)
    else
      load_resource
      TopicService.update_reader(
        topic: resource,
        params: params.slice(:volume_email, :volume_push),
        actor: current_user
      )
      respond_with_resource
    end
  end

  def tags
    if batch_request?
      result = TopicService.update_tags_batch(selection: topic_selection, params: params, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.update_tags(topic: resource, tags: params[:tags], actor: current_user)
      respond_with_resource
    end
  end

  def pin
    if batch_request?
      result = TopicService.pin_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.pin(topic: resource, actor: current_user)
      respond_with_resource
    end
  end

  def unpin
    if batch_request?
      result = TopicService.unpin_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.unpin(topic: resource, actor: current_user)
      respond_with_resource
    end
  end

  def lock
    if batch_request?
      result = TopicService.lock_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.lock(topic: resource, actor: current_user)
      respond_with_resource
    end
  end

  def unlock
    if batch_request?
      result = TopicService.unlock_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.unlock(topic: resource, actor: current_user)
      respond_with_resource
    end
  end

  def move
    if batch_request?
      result = TopicService.move_batch(selection: topic_selection, params: params, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.move(topic: resource, params: params, actor: current_user)
      respond_with_resource
    end
  end

  def move_access
    if batch_request?
      render root: false, json: TopicService.move_access_batch(selection: topic_selection, params: params, actor: current_user)
    else
      load_resource
      render root: false, json: TopicService.move_access(topic: resource, params: params, actor: current_user)
    end
  end

  def move_comments
    load_resource
    TopicItemService.move_comments(topic: resource, params: params, actor: current_user)
    respond_with_resource
  end

  def discard
    if batch_request?
      result = TopicService.discard_batch(selection: topic_selection, actor: current_user)
      respond_with_batch(result)
    else
      load_resource
      TopicService.discard(topic: resource, actor: current_user)
      respond_with_resource
    end
  end

  def undiscard
    result = TopicService.undiscard_batch(
      selection: topic_selection(include_discarded: true),
      params: params,
      actor: current_user
    )
    respond_with_batch(result)
  end

  def history
    topic = load_and_authorize(:topic)

    if topic.has_anonymous_polls?
      render root: false, json: {message: I18n.t("discussion_last_seen_by.disabled_anonymous_polls")}, status: 403
    else
      readers = TopicReader.joins(:user)
                           .preload(user: { uploaded_avatar_attachment: :blob })
                           .where(topic_id: topic.id)
                           .where.not(last_read_at: nil)
      data = readers.map do |reader|
        {last_read_at: reader.last_read_at,
         user_id: reader.user_id }
      end
      users = readers.map { |r| AuthorSerializer.new(r.user).as_json(root: false) }
      render root: false, json: {data: data, users: users}
    end
  end

  private

  def batch_request?
    params[:id].blank?
  end

  def topic_selection(include_discarded: false)
    TopicSelection.from_params(params, actor: current_user, include_discarded: include_discarded)
  end

  def respond_with_batch(result)
    if result.queued?
      render json: { meta: { root: :topics, queued: true, total: result.updated_count } }, status: :accepted
      return
    end

    if result.refresh?
      meta = { root: :topics, updated_count: result.updated_count, refresh: true }
      meta[:undo] = result.undo if result.undo
      render json: { topics: [], meta: meta }
      return
    end

    add_meta(:updated_count, result.updated_count)
    add_meta(:undo, result.undo) if result.undo
    self.collection = result.topics
    respond_with_collection
  end

  def accessible_records

  end

  def default_page_size
    25
  end
end
