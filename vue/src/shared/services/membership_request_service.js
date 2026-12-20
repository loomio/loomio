import Flash from '@/shared/services/flash';
import Records from '@/shared/services/records';

export default {
  performUndo(undo, onComplete) {
    if (!undo || !undo.endpoint) { return Promise.resolve(); }
    const method = (undo.method || 'post').toLowerCase();
    const call = Records.remote[method]
      ? Records.remote[method](undo.endpoint, undo.params)
      : Records.remote.post(undo.endpoint, undo.params);

    return call.then(data => {
      Flash.success('batch_topics.undone');
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  approveBatch(payload, { onComplete } = {}) {
    return Records.remote.post('membership_requests/approve', payload).then(data => {
      const count = data?.meta?.updated_count ?? 0;
      Flash.success('batch_requests.approved', { count });
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  declineBatch(payload, { onComplete } = {}) {
    return Records.remote.post('membership_requests/decline', payload).then(data => {
      const count = data?.meta?.updated_count ?? 0;
      Flash.success('batch_requests.declined', { count });
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  ignoreBatch(payload, { onComplete } = {}) {
    return Records.remote.post('membership_requests/ignore', payload).then(data => {
      const meta = data?.meta || {};
      const count = meta.updated_count ?? 0;
      if (meta.undo) {
        Flash.undo('batch_requests.ignored', { count }, 'common.action.undo', () => this.performUndo(meta.undo, onComplete));
      } else {
        Flash.success('batch_requests.ignored', { count });
      }
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }
};
