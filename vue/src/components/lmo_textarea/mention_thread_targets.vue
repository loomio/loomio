<script setup lang="js">
import { computed, nextTick, onMounted, ref, watch } from 'vue';
import { debounce } from 'lodash-es';
import { useI18n } from 'vue-i18n';
import { fetchMentionGroupTargets, fetchMentionThreadTargets } from './composables/useMentioning';
import {
  filterThreadTargets,
  formatThreadTargetLinkLabel,
  threadTargetKey
} from '@/shared/helpers/mention_suggestions.mjs';

const { thread } = defineProps({
  thread: {
    type: Object,
    required: true
  }
});

const emit = defineEmits(['select', 'back']);
const { t } = useI18n();

const filterQuery = ref('');
const initialTargets = ref([]);
const remoteTargets = ref(null);
const loading = ref(false);
const selectedIndex = ref(0);
const filterInputRef = ref(null);
const listRef = ref(null);
let requestId = 0;

const isGroup = computed(() => thread.type === 'group_link');

const topOption = computed(() => ({
  type: 'top',
  id: 'top',
  name: isGroup.value ? t('mention_suggestions.top_of_group') : t('mention_suggestions.top_of_thread'),
  url: thread.url
}));

const activeTargets = computed(() => {
  const trimmed = filterQuery.value.trim();
  if (!trimmed) { return initialTargets.value; }
  if (remoteTargets.value !== null) { return remoteTargets.value; }
  return filterThreadTargets(initialTargets.value, trimmed);
});

const showTopOption = computed(() => {
  const trimmed = filterQuery.value.trim().toLowerCase();
  if (!trimmed) { return true; }
  return topOption.value.name.toLowerCase().includes(trimmed);
});

const visibleOptions = computed(() => {
  const options = [];
  if (showTopOption.value) { options.push(topOption.value); }
  return options.concat(activeTargets.value);
});

const indexedOptions = computed(() =>
  visibleOptions.value.map((row, index) => ({ row, index }))
);

const topEntries = computed(() => indexedOptions.value.filter(({ row }) => row.type === 'top'));
const headingEntries = computed(() => indexedOptions.value.filter(({ row }) => row.type === 'heading'));
const itemEntries = computed(() => indexedOptions.value.filter(({ row }) => row.type === 'poll' || row.type === 'pinned'));
const commentEntries = computed(() => indexedOptions.value.filter(({ row }) => row.type === 'comment'));

const loadTargets = async query => {
  const currentRequest = ++requestId;
  loading.value = true;
  try {
    const rows = isGroup.value
      ? await fetchMentionGroupTargets(thread.id, query)
      : await fetchMentionThreadTargets(thread.id, query);
    if (currentRequest !== requestId) { return; }
    if (!query) {
      initialTargets.value = rows;
      remoteTargets.value = null;
    } else {
      remoteTargets.value = rows;
    }
  } finally {
    if (currentRequest === requestId) {
      loading.value = false;
    }
  }
};

const debouncedSearch = debounce(query => {
  loadTargets(query);
}, 250);

watch(() => [thread.type, thread.id], () => {
  filterQuery.value = '';
  initialTargets.value = [];
  remoteTargets.value = null;
  selectedIndex.value = 0;
  debouncedSearch.cancel();
  loadTargets('');
  nextTick(() => filterInputRef.value?.focus());
});

watch(filterQuery, value => {
  selectedIndex.value = 0;
  const trimmed = value.trim();
  remoteTargets.value = null;
  if (!trimmed) {
    debouncedSearch.cancel();
  } else {
    debouncedSearch(trimmed);
  }
});

watch(() => visibleOptions.value.length, length => {
  if (selectedIndex.value >= length) {
    selectedIndex.value = Math.max(0, length - 1);
  }
});

watch(selectedIndex, () => {
  nextTick(() => {
    const activeItem = listRef.value?.$el?.querySelector('.v-list-item--active');
    activeItem?.scrollIntoView?.({ block: 'nearest' });
  });
});

onMounted(() => {
  loadTargets('');
  nextTick(() => filterInputRef.value?.focus());
});

const selectOption = option => {
  emit('select', {
    label: formatThreadTargetLinkLabel(thread, option),
    url: option.url,
    targetType: option.type
  });
};

const onKeyDown = event => {
  if (event.isComposing || event.keyCode === 229) {
    return false;
  }

  if (event.key === 'Escape') {
    event.preventDefault?.();
    emit('back');
    return true;
  }

  if (event.key === 'Backspace' && filterQuery.value === '') {
    event.preventDefault?.();
    emit('back');
    return true;
  }

  if (event.key === 'ArrowUp') {
    event.preventDefault?.();
    if (visibleOptions.value.length) {
      selectedIndex.value = (selectedIndex.value + visibleOptions.value.length - 1) % visibleOptions.value.length;
    }
    return true;
  }

  if (event.key === 'ArrowDown') {
    event.preventDefault?.();
    if (visibleOptions.value.length) {
      selectedIndex.value = (selectedIndex.value + 1) % visibleOptions.value.length;
    }
    return true;
  }

  if (event.key === 'Enter' || event.key === 'Tab') {
    const option = visibleOptions.value[selectedIndex.value];
    if (option) {
      event.preventDefault?.();
      selectOption(option);
      return true;
    }
    return false;
  }

  return false;
};

defineExpose({ onKeyDown });
</script>

<template lang="pug">
.mention-thread-targets
  .mention-thread-targets__header.d-flex.align-center.px-2.py-1
    v-btn.mr-1(
      data-mention-back
      icon
      size="x-small"
      variant="text"
      :aria-label="t('mention_suggestions.back')"
      @click="emit('back')"
      @mousedown.prevent
    )
      common-icon(name="mdi-arrow-left" size="small")
    span.text-subtitle-2.text-truncate {{ thread.name }}
  .px-2.pb-1
    input.suggestion-list__filter(
      ref="filterInputRef"
      v-model="filterQuery"
      type="text"
      :placeholder="isGroup ? t('mention_suggestions.filter_headings') : t('mention_suggestions.filter_places')"
      @keydown="onKeyDown"
    )
  v-divider
  v-list.suggestion-list__items(v-if="visibleOptions.length" ref="listRef" bg-color="surface" density="compact" role="listbox")
    v-list-item(
      v-for="{ row, index } in topEntries"
      :key="threadTargetKey(row)"
      data-mention-target-type="top"
      :class="{ 'v-list-item--active': selectedIndex === index }"
      :aria-selected="selectedIndex === index"
      role="option"
      @click="selectOption(row)"
      @mousedown.prevent
    )
      v-list-item-title.d-flex.align-center
        common-icon.mr-2.flex-shrink-0(name="mdi-arrow-up" size="small")
        span.text-truncate {{ row.name }}

    template(v-if="headingEntries.length")
      v-divider(v-if="topEntries.length")
      v-list-subheader.suggestion-list__subheader {{ t('mention_suggestions.headings') }}
      v-list-item(
        v-for="{ row, index } in headingEntries"
        :key="threadTargetKey(row)"
        data-mention-target-type="heading"
        :data-mention-target-id="row.id"
        :data-mention-target-sequence-id="row.sequence_id ?? 0"
        :class="{ 'v-list-item--active': selectedIndex === index }"
        :aria-selected="selectedIndex === index"
        role="option"
        @click="selectOption(row)"
        @mousedown.prevent
      )
        v-list-item-title.d-flex.align-center
          span.suggestion-list__heading-badge.mr-2.flex-shrink-0 {{ `H${row.level}` }}
          span.text-truncate {{ row.name }}
        v-list-item-subtitle(v-if="row.author_name") {{ row.author_name }}

    template(v-if="itemEntries.length")
      v-divider(v-if="topEntries.length || headingEntries.length")
      v-list-subheader.suggestion-list__subheader {{ t('mention_suggestions.polls_and_pinned') }}
      v-list-item(
        v-for="{ row, index } in itemEntries"
        :key="threadTargetKey(row)"
        :data-mention-target-type="row.type"
        :data-mention-target-id="row.sequence_id"
        :class="{ 'v-list-item--active': selectedIndex === index }"
        :aria-selected="selectedIndex === index"
        role="option"
        @click="selectOption(row)"
        @mousedown.prevent
      )
        v-list-item-title.d-flex.align-center
          common-icon.mr-2.flex-shrink-0(
            :name="row.type === 'poll' ? 'mdi-poll' : 'mdi-pin-outline'"
            size="small"
          )
          span.text-truncate {{ row.name }}

    template(v-if="commentEntries.length")
      v-divider(v-if="topEntries.length || headingEntries.length || itemEntries.length")
      v-list-subheader.suggestion-list__subheader {{ t('mention_suggestions.comments') }}
      v-list-item(
        v-for="{ row, index } in commentEntries"
        :key="threadTargetKey(row)"
        data-mention-target-type="comment"
        :data-mention-target-id="row.sequence_id"
        :class="{ 'v-list-item--active': selectedIndex === index }"
        :aria-selected="selectedIndex === index"
        role="option"
        @click="selectOption(row)"
        @mousedown.prevent
      )
        v-list-item-title.d-flex.align-center
          common-icon.mr-2.flex-shrink-0(name="mdi-comment-text-outline" size="small")
          span.text-truncate {{ row.name }}
        v-list-item-subtitle(v-if="row.author_name") {{ row.author_name }}

  v-list(v-else bg-color="surface" density="compact")
    v-list-item
      v-progress-circular(
        v-if="loading"
        indeterminate
        color="primary"
        size="24"
        width="2"
      )
      span(v-else) {{ t('common.no_results_found') }}

  .d-flex.justify-center
    v-progress-linear(v-if="loading" indeterminate color="primary" size="24" width="2")
</template>

<style scoped>
.suggestion-list__filter {
  width: 100%;
  padding: 4px 8px;
  font-size: 0.875rem;
  border: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
  border-radius: 4px;
  outline: none;
  background: transparent;
  color: inherit;
}

.suggestion-list__filter:focus {
  border-color: rgb(var(--v-theme-primary));
}

.suggestion-list__items {
  max-height: 280px;
  overflow-y: auto;
}

.suggestion-list__subheader {
  min-height: 28px;
  font-size: 0.75rem;
  font-weight: 500;
}

.suggestion-list__heading-badge {
  font-size: 0.7rem;
  font-weight: 600;
  font-family: monospace;
  opacity: 0.7;
  min-width: 1.4rem;
}
</style>
