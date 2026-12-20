class Api::V1::BookmarksController < Api::V1::RestfulController
  BOOKMARKABLE_CLASSES = {
    'Comment' => Comment,
    'Discussion' => Discussion,
    'Outcome' => Outcome,
    'Poll' => Poll,
    'Stance' => Stance
  }.freeze

  alias :create :update

  def index
    self.collection = current_user.bookmarks.kept.order(created_at: :desc)
    respond_with_collection
  end

  def discard
    result = service.destroy_batch(
      selection: BookmarkSelection.from_params(params, actor: current_user, discarded: false),
      actor: current_user
    )
    respond_with_batch(result)
  end

  def undiscard
    result = service.undiscard_batch(
      selection: BookmarkSelection.from_params(params, actor: current_user, discarded: true),
      actor: current_user
    )
    respond_with_batch(result)
  end

  private

  def respond_with_batch(result)
    bookmarks = Array(result[:bookmarks])
    meta = result[:meta] || {}
    if bookmarks.any?
      meta.except(:root).each { |key, value| add_meta(key, value) }
      self.collection = bookmarks
      respond_with_collection
    else
      render json: { bookmarks: [], meta: meta }
    end
  end

  def accessible_records
    current_user.bookmarks
  end

  def load_resource
    self.resource = case action_name
    when 'create', 'update' then resource_class.find_or_initialize_by(user: current_user, bookmarkable: bookmarkable)
    else super
    end
  end

  def bookmarkable
    bookmarkable_type = resource_params[:bookmarkable_type].classify
    bookmarkable_class = BOOKMARKABLE_CLASSES[bookmarkable_type]
    raise ActiveRecord::RecordNotFound unless bookmarkable_class

    @bookmarkable ||= bookmarkable_class.find(resource_params[:bookmarkable_id])
  end
end
