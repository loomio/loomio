import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import Flash   from '@/shared/services/flash';
import { useBookmarks } from '@/composables/useBookmarks';
import { capitalize } from 'lodash-es';

const { loadBookmarks } = useBookmarks();

export default new class BookmarkService {
  performUndo(undo, onComplete) {
    if (!undo || !undo.endpoint) { return Promise.resolve(); }
    const method = (undo.method || 'patch').toLowerCase();
    const call = Records.remote[method]
      ? Records.remote[method](undo.endpoint, undo.params)
      : Records.remote.patch(undo.endpoint, undo.params);

    return call.then(data => {
      Flash.success('batch_topics.undone');
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }

  destroyBatch(payload, { onComplete } = {}) {
    return Records.remote.delete('bookmarks/discard', payload).then(data => {
      const meta = data?.meta || {};
      const count = meta.updated_count ?? 0;
      if (meta.undo) {
        Flash.undo('batch_bookmarks.removed', { count }, 'common.action.undo', () => this.performUndo(meta.undo, onComplete));
      } else {
        Flash.success('batch_bookmarks.removed', { count });
      }
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }

  // The polymorphic type stored on the bookmark, e.g. 'Comment', 'Poll'.
  typeFor(model) {
    return capitalize(model.constructor.singular);
  }

  bookmarkFor(model) {
    if (!model || !model.id) { return null; }
    return Records.bookmarks.find({
      userId: Session.userId,
      bookmarkableType: this.typeFor(model),
      bookmarkableId: model.id,
      discardedAt: null
    })[0];
  }

  canSaveBookmark(model) {
    if (!Session.isSignedIn() || this.bookmarkFor(model)) { return false; }
    const group = typeof model?.group === 'function'
      ? model.group()
      : (typeof model?.topic === 'function' ? model.topic()?.group?.() : null);
    if (group && !group.isNullGroup && typeof group.membersInclude === 'function') {
      return group.membersInclude(Session.user());
    }
    return true;
  }

  // Returns the save/remove bookmark menu actions for a bookmarkable model.
  // Only one is performable at a time, depending on whether a bookmark exists.
  actions(model) {
    // Ensure the user's bookmarks are loaded once per session so the toggle
    // reflects the correct save/remove state.
    loadBookmarks();

    const service = this;
    return {
      save_bookmark: {
        icon: 'mdi-bookmark-outline',
        name: 'action_dock.save_bookmark',
        menu: true,
        canPerform() { return service.canSaveBookmark(model); },
        perform() {
          return Records.bookmarks.build({
            userId: Session.userId,
            bookmarkableType: service.typeFor(model),
            bookmarkableId: model.id
          }).save().then(() => Flash.success('bookmarks.saved'));
        }
      },

      remove_bookmark: {
        icon: 'mdi-bookmark',
        name: 'action_dock.remove_bookmark',
        menu: true,
        canPerform() { return Session.isSignedIn() && !!service.bookmarkFor(model); },
        perform() {
          const bookmark = service.bookmarkFor(model);
          if (bookmark) {
            return bookmark.destroy().then(() => Flash.success('bookmarks.removed'));
          }
        }
      }
    };
  }
};
