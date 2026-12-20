import { ref } from 'vue';
import Records from '@/shared/services/records';

function createScopeState() {
  return {
    summaryPromise: null,
    recentlyOnlineCount: ref(null),
    cachedPeople: ref([]),
    cachedTotal: ref(0)
  };
}

const states = {
  all_groups: createScopeState(),
  direct: createScopeState()
};

export function usePeopleSummary(scope = 'all_groups') {
  const key = scope === 'direct' ? 'direct' : 'all_groups';
  const state = states[key];

  function setRecentlyOnlineCount(count) {
    if (typeof count === 'number') {
      state.recentlyOnlineCount.value = count;
    }
  }

  function setCachedPeople(users, total) {
    state.cachedPeople.value = users;
    state.cachedTotal.value = total;
  }

  function loadPeopleSummary() {
    if (!state.summaryPromise) {
      const params = key === 'direct' ? { limit: 1, direct: 1 } : { limit: 1 };
      state.summaryPromise = Records.remote.get('memberships/people', params).then(data => {
        setRecentlyOnlineCount(data?.recently_online_count);
        return data;
      }).catch(() => {
        state.summaryPromise = null;
      });
    }
    return state.summaryPromise;
  }

  return {
    loadPeopleSummary,
    recentlyOnlineCount: state.recentlyOnlineCount,
    setRecentlyOnlineCount,
    cachedPeople: state.cachedPeople,
    cachedTotal: state.cachedTotal,
    setCachedPeople
  };
}
