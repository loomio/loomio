import { ref } from 'vue';
import Records from '@/shared/services/records';

let tasksPromise = null;
const taskIds = ref([]);
let directTasksPromise = null;
const directTaskIds = ref([]);

export function useTasks() {
  function loadTasks() {
    if (!tasksPromise) {
      tasksPromise = Records.tasks.fetch({}).then(data => {
        taskIds.value = (data?.tasks || []).map(t => t.id);
        return data;
      }).catch(() => {
        tasksPromise = null;
      });
    }
    return tasksPromise;
  }

  function loadDirectTasks({ force = false } = {}) {
    if (force || !directTasksPromise) {
      directTasksPromise = Records.tasks.fetch({ params: { direct: 1 } }).then(data => {
        directTaskIds.value = (data?.tasks || []).map(t => t.id);
        return data;
      }).catch(() => {
        directTasksPromise = null;
      });
    }
    return directTasksPromise;
  }

  return { loadTasks, taskIds, loadDirectTasks, directTaskIds };
}
