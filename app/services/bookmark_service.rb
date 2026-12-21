class BookmarkService
  def self.update(bookmark:, params:, actor:)
    actor.ability.authorize! :update, bookmark

    bookmark.user = actor
    bookmark.discarded_at = nil # re-bookmarking an item that was removed

    return bookmark unless bookmark.valid?
    bookmark.save!

    MessageChannelService.publish_models([bookmark], user_id: actor.id)

    bookmark
  end

  # Removing a bookmark soft-discards it and broadcasts the discarded record, so
  # the user's open sessions drop it from their bookmark list and count. A nightly
  # task hard-deletes records discarded more than 24 hours ago.
  def self.destroy(bookmark:, actor:)
    actor.ability.authorize! :destroy, bookmark

    bookmark.discard

    MessageChannelService.publish_models([bookmark], user_id: actor.id)
  end

  def self.destroy_batch(selection:, actor:)
    bookmarks = selection.authorize!(:destroy)
    return { bookmarks: [], meta: { updated_count: 0, deleted_bookmark_ids: [] } } if bookmarks.empty?

    Bookmark.transaction do
      bookmarks.each(&:discard)
    end
    MessageChannelService.publish_models(bookmarks, user_id: actor.id)

    ids = bookmarks.map(&:id)
    {
      bookmarks: bookmarks,
      meta: {
        updated_count: ids.size,
        deleted_bookmark_ids: ids,
        undo: {
          endpoint: "bookmarks/undiscard",
          method: "patch",
          params: { bookmark_ids: ids }
        }
      }
    }
  end

  def self.undiscard_batch(selection:, actor:)
    bookmarks = selection.authorize!(:update)
    return { bookmarks: [], meta: { updated_count: 0 } } if bookmarks.empty?

    Bookmark.transaction do
      bookmarks.each(&:undiscard)
    end
    MessageChannelService.publish_models(bookmarks, user_id: actor.id)

    {
      bookmarks: bookmarks,
      meta: { updated_count: bookmarks.size }
    }
  end
end
