import { computed, getCurrentInstance, onBeforeUnmount, onMounted, ref, watch } from 'vue';

// Manages Gmail-style selection over any paged record list (topics, polls, memberships, etc.):
// - Clicking any row avatar/icon enters selection mode with explicit record IDs.
// - Selecting the entire page when total > page length offers "select all matching".
// - Unchecking a row while in selectAllMatching mode adds it to excludedIds.
export function useBatchSelection({
  items,
  total,
  filterParams,
  scopeKey,
  idParamKey = 'topic_ids',
  excludedParamKey = 'excluded_topic_ids',
  escapeToClear = true,
  escapeWhen = null
}) {
  const selecting = ref(false);
  const selectedIds = ref(new Set());
  const selectAllMatching = ref(false);
  const excludedIds = ref(new Set());
  const lastToggledId = ref(null);

  const selectionMode = computed(() => selecting.value || selectedIds.value.size > 0 || selectAllMatching.value);

  function isSelected(item) {
    if (!item) { return false; }
    if (selectAllMatching.value) {
      return !excludedIds.value.has(item.id);
    }
    return selectedIds.value.has(item.id);
  }

  const selectedPageItems = computed(() => items.value.filter(isSelected));

  const allPageSelected = computed(() =>
    items.value.length > 0 && selectedPageItems.value.length === items.value.length
  );

  const somePageSelected = computed(() =>
    selectedPageItems.value.length > 0 && !allPageSelected.value
  );

  const effectiveCount = computed(() => {
    if (selectAllMatching.value) {
      return Math.max(0, (total.value || items.value.length) - excludedIds.value.size);
    }
    return selectedIds.value.size;
  });

  const canSelectAllMatching = computed(() =>
    allPageSelected.value &&
    !selectAllMatching.value &&
    Boolean(filterParams.value) &&
    (total.value || 0) > items.value.length
  );

  function clear() {
    selecting.value = false;
    selectedIds.value = new Set();
    selectAllMatching.value = false;
    excludedIds.value = new Set();
    lastToggledId.value = null;
  }

  function setSelecting(value) {
    if (value) {
      selecting.value = true;
    } else {
      clear();
    }
  }

  function toggleSelecting() {
    setSelecting(!selectionMode.value);
  }

  function applyRange(targetItem, selectState) {
    const list = items.value;
    const fromIndex = list.findIndex(item => item.id === lastToggledId.value);
    const toIndex = list.findIndex(item => item.id === targetItem.id);
    if (fromIndex === -1 || toIndex === -1) { return false; }

    const start = Math.min(fromIndex, toIndex);
    const end = Math.max(fromIndex, toIndex);
    if (selectAllMatching.value) {
      const nextExcluded = new Set(excludedIds.value);
      for (let i = start; i <= end; i += 1) {
        if (selectState) {
          nextExcluded.delete(list[i].id);
        } else {
          nextExcluded.add(list[i].id);
        }
      }
      excludedIds.value = nextExcluded;
    } else {
      const nextSelected = new Set(selectedIds.value);
      for (let i = start; i <= end; i += 1) {
        if (selectState) {
          nextSelected.add(list[i].id);
        } else {
          nextSelected.delete(list[i].id);
        }
      }
      selectedIds.value = nextSelected;
    }
    return true;
  }

  function toggle(item, event = null) {
    if (!item) { return; }
    const nextState = !isSelected(item);

    if (event?.shiftKey && lastToggledId.value != null && applyRange(item, nextState)) {
      lastToggledId.value = item.id;
      if (effectiveCount.value === 0) { clear(); }
      return;
    }

    if (selectAllMatching.value) {
      const nextExcluded = new Set(excludedIds.value);
      if (nextState) {
        nextExcluded.delete(item.id);
      } else {
        nextExcluded.add(item.id);
      }
      excludedIds.value = nextExcluded;
      if (effectiveCount.value === 0) { clear(); }
    } else {
      const nextSelected = new Set(selectedIds.value);
      if (nextState) {
        nextSelected.add(item.id);
      } else {
        nextSelected.delete(item.id);
      }
      selectedIds.value = nextSelected;
    }
    lastToggledId.value = item.id;
  }

  function togglePage() {
    if (allPageSelected.value || selectAllMatching.value) {
      clear();
      return;
    }
    selectedIds.value = new Set(items.value.map(item => item.id));
    selectAllMatching.value = false;
    excludedIds.value = new Set();
  }

  function confirmSelectAllMatching() {
    if (!filterParams.value) { return; }
    selectAllMatching.value = true;
    excludedIds.value = new Set();
  }

  function buildPayload() {
    if (selectAllMatching.value) {
      const payload = {
        select_all: true,
        filter_params: filterParams.value
      };
      if (excludedIds.value.size > 0) {
        payload[excludedParamKey] = Array.from(excludedIds.value);
      }
      return payload;
    }
    return {
      [idParamKey]: Array.from(selectedIds.value)
    };
  }

  if (scopeKey) {
    watch(scopeKey, clear);
  }

  if (escapeToClear && getCurrentInstance()) {
    const onKeydown = (event) => {
      if (event.key === 'Escape' && selectionMode.value && (!escapeWhen || escapeWhen())) {
        clear();
      }
    };
    onMounted(() => window.addEventListener('keydown', onKeydown));
    onBeforeUnmount(() => window.removeEventListener('keydown', onKeydown));
  }

  return {
    selecting,
    selectedIds,
    selectAllMatching,
    excludedIds,
    selectionMode,
    selectedPageItems,
    allPageSelected,
    somePageSelected,
    effectiveCount,
    canSelectAllMatching,
    isSelected,
    setSelecting,
    toggleSelecting,
    toggle,
    togglePage,
    confirmSelectAllMatching,
    clear,
    buildPayload
  };
}
