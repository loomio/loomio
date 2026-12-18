import BaseModel from '@/shared/record_store/base_model';
import Records from '@/shared/services/records';

export default class TaskModel extends BaseModel {
  static singular = 'task';
  static plural = 'tasks';

  relationships() {
    this.belongsToPolymorphic('record');
  }

  toggleDone() {
    const previousDoneAt = this.doneAt;
    const previousDismissedAt = this.dismissedAt;
    const action = (previousDoneAt || previousDismissedAt) ? 'mark_as_not_done' : 'mark_as_done';
    this.doneAt = action === 'mark_as_done' ? new Date().toISOString() : null;
    this.dismissedAt = null;
    this.processing = true;
    return Records.tasks.remote.postMember(this.id, action)
      .catch(error => {
        this.doneAt = previousDoneAt;
        this.dismissedAt = previousDismissedAt;
        throw error;
      })
      .finally(() => { this.processing = false; });
  }

  dismiss() {
    const previousDoneAt = this.doneAt;
    const previousDismissedAt = this.dismissedAt;
    this.doneAt = null;
    this.dismissedAt = new Date().toISOString();
    this.processing = true;
    return Records.tasks.remote.postMember(this.id, 'dismiss')
      .catch(error => {
        this.doneAt = previousDoneAt;
        this.dismissedAt = previousDismissedAt;
        throw error;
      })
      .finally(() => { this.processing = false; });
  }
};
