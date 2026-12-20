import { reactive } from 'vue';
import { addDays, format } from 'date-fns';
import Records from '@/shared/services/records';

const countsByKey = reactive({});
const inflightByKey = new Map();

export function useCalendarSummary() {
  function keyFor(groupId) {
    return groupId ? String(groupId) : 'dashboard';
  }

  function setUpcomingCount(groupId, count) {
    if (typeof count === 'number') {
      countsByKey[keyFor(groupId)] = count;
    }
  }

  function getUpcomingCount(groupId) {
    const val = countsByKey[keyFor(groupId)];
    return typeof val === 'number' ? val : null;
  }

  function loadCalendarSummary(groupId = null) {
    const key = keyFor(groupId);
    if (typeof countsByKey[key] === 'number' || !Records.remote?.get) {
      return Promise.resolve(countsByKey[key]);
    }
    if (!inflightByKey.has(key)) {
      const isDirect = groupId === 'direct';
      const today = new Date();
      const params = {
        start: format(today, 'yyyy-MM-dd'),
        end: format(addDays(today, 90), 'yyyy-MM-dd')
      };
      if (isDirect) { params.direct = 1; }
      const path = (groupId && !isDirect) ? `groups/${groupId}/calendar` : 'groups/calendar';
      const promise = Records.remote.get(path, params).then(data => {
        const entries = Array.isArray(data?.entries) ? data.entries : [];
        const count = entries.filter(entry => !entry.cancelled).length;
        setUpcomingCount(groupId, count);
        return countsByKey[key];
      }).catch(() => {
        inflightByKey.delete(key);
      });
      inflightByKey.set(key, promise);
    }
    return inflightByKey.get(key);
  }

  return { loadCalendarSummary, getUpcomingCount, setUpcomingCount };
}
