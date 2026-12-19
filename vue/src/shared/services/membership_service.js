import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import Records from '@/shared/services/records';

export default {
  performUndo(undo, onComplete) {
    if (!undo || !undo.endpoint) { return Promise.resolve(); }
    const method = (undo.method || 'patch').toLowerCase();
    const call = Records.remote[method]
      ? Records.remote[method](undo.endpoint, undo.params)
      : Records.remote.patch(undo.endpoint, undo.params);

    return call.then(data => {
      Flash.success('batch_topics.undone');
      if (onComplete) { onComplete(data); }
      EventBus.$emit('refreshMembersList');
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  resendBatch(payload, { onComplete } = {}) {
    return Records.remote.post('memberships/resend', payload).then(data => {
      const count = data?.meta?.updated_count ?? 0;
      Flash.success('batch_members.resent', { count });
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  setRoleBatch(payload, { onComplete } = {}) {
    return Records.remote.patch('memberships/set_role', payload).then(data => {
      const meta = data?.meta || {};
      const count = meta.updated_count ?? 0;
      if (meta.undo) {
        Flash.undo('batch_members.role_updated', { count }, 'common.action.undo', () => this.performUndo(meta.undo, onComplete));
      } else {
        Flash.success('batch_members.role_updated', { count });
      }
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  setTitleBatch(payload, { onComplete } = {}) {
    return Records.remote.patch('memberships/set_title', payload).then(data => {
      const meta = data?.meta || {};
      const count = meta.updated_count ?? 0;
      if (meta.undo) {
        Flash.undo('batch_members.title_updated', { count }, 'common.action.undo', () => this.performUndo(meta.undo, onComplete));
      } else {
        Flash.success('batch_members.title_updated', { count });
      }
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  setDelegateBatch(payload, { onComplete } = {}) {
    return Records.remote.patch('memberships/set_delegate', payload).then(data => {
      const meta = data?.meta || {};
      const count = meta.updated_count ?? 0;
      const key = payload.delegate ? 'batch_members.delegate_added' : 'batch_members.delegate_removed';
      if (meta.undo) {
        Flash.undo(key, { count }, 'common.action.undo', () => this.performUndo(meta.undo, onComplete));
      } else {
        Flash.success(key, { count });
      }
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  revokeBatch(payload, { onComplete } = {}) {
    return Records.remote.delete('memberships/revoke', payload).then(data => {
      const meta = data?.meta || {};
      const revokedIds = meta.revoked_membership_ids || [];
      revokedIds.forEach(id => {
        const record = Records.memberships.findById(id);
        if (record) { record.remove(); }
      });
      const count = meta.updated_count ?? revokedIds.length;
      Flash.success('batch_members.removed', { count });
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  },

  addToSubgroupBatch(payload, { onComplete } = {}) {
    return Records.remote.post('memberships/add_to_subgroup', payload).then(data => {
      const meta = data?.meta || {};
      const added = meta.added_count ?? 0;
      const existing = meta.already_member_count ?? 0;
      const subgroup = meta.subgroup_name || '';

      if (added === 0 && existing > 0) {
        Flash.info('batch_members.all_already_in_subgroup', { subgroup });
      } else if (existing > 0) {
        Flash.success('batch_members.added_to_subgroup_some_existing', { added, existing, subgroup });
      } else {
        Flash.success('batch_members.added_to_subgroup', { count: added, subgroup });
      }
      if (onComplete) { onComplete(data); }
      return data;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }
};
