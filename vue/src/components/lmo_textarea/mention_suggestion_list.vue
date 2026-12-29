<script setup lang="js">
import { computed, nextTick, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import Session from '@/shared/services/session';
import { isLinkableMention } from '@/shared/helpers/mention_suggestions.mjs';
import MentionThreadTargets from './mention_thread_targets.vue';

const { command, editor, items, loading, query, canSearchAllGroups, onSearchAllGroups } = defineProps({
  command: {
    type: Function,
    required: true
  },
  editor: Object,
  items: {
    type: Array,
    required: true
  },
  loading: Boolean,
  query: String,
  canSearchAllGroups: {
    type: Boolean,
    default: false
  },
  onSearchAllGroups: Function
});

const { t } = useI18n();
const currentUser = Session.user();
const selectedIndex = ref(0);
const selectedThread = ref(null);
const listRef = ref(null);
const targetsRef = ref(null);

const notifyItems = computed(() =>
  items.map((row, index) => ({ row, index })).filter(({ row }) => !isLinkableMention(row))
);

const linkItems = computed(() =>
  items.map((row, index) => ({ row, index })).filter(({ row }) => isLinkableMention(row))
);

const linkMetaFor = row => {
  if (row.type === 'group_link') {
    return row.is_current ? t('mention_suggestions.this_group') : null;
  }
  if (row.is_current) { return t('mention_suggestions.this_thread'); }
  if (row.group_name && !row.is_current_group) { return row.group_name; }
  return null;
};

watch(() => query, () => {
  selectedIndex.value = 0;
  selectedThread.value = null;
});

watch(() => items.length, length => {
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

const avatarUserFor = row => ({
  id: row.id,
  name: row.name,
  thumbUrl: row.thumb_url,
  avatarKind: row.avatar_kind || 'initials',
  avatarInitials: row.avatar_initials || (row.name || '').slice(0, 2).toUpperCase()
});

const selectRow = row => {
  if (isLinkableMention(row)) {
    selectedThread.value = row;
  } else {
    command({
      type: row.type || 'user',
      id: row.handle,
      label: row.name
    });
  }
};

const onSelectTarget = ({ label, url }) => {
  const target = selectedThread.value;
  selectedThread.value = null;
  command({
    type: target.type,
    id: target.id,
    key: target.key,
    label,
    url
  });
};

const onBack = () => {
  selectedThread.value = null;
  editor?.commands?.focus();
};

const onKeyDown = ({ event }) => {
  if (event.isComposing || event.keyCode === 229) {
    return false;
  }

  if (selectedThread.value) {
    return targetsRef.value?.onKeyDown(event) || false;
  }

  if (event.key === 'ArrowUp') {
    if (items.length) {
      selectedIndex.value = (selectedIndex.value + items.length - 1) % items.length;
    }
    return true;
  }

  if (event.key === 'ArrowDown') {
    if (items.length) {
      selectedIndex.value = (selectedIndex.value + 1) % items.length;
    }
    return true;
  }

  if (event.key === 'Enter' || event.key === 'Tab') {
    const row = items[selectedIndex.value];
    if (row) {
      selectRow(row);
      return true;
    }
    if (!loading && canSearchAllGroups && onSearchAllGroups) {
      onSearchAllGroups();
      return true;
    }
    return false;
  }

  return false;
};

defineExpose({ onKeyDown });
</script>

<template lang="pug">
v-card.suggestion-list(elevation="8" color="surface" style="z-index: 2500")
  mention-thread-targets(
    v-if="selectedThread"
    ref="targetsRef"
    :thread="selectedThread"
    @select="onSelectTarget"
    @back="onBack"
  )
  template(v-else)
    v-list.suggestion-list__items(v-if="items.length" ref="listRef" bg-color="surface" density="compact" role="listbox")
      template(v-if="notifyItems.length")
        v-list-subheader.suggestion-list__subheader {{ t('mention_suggestions.notify') }}
        v-list-item(
          v-for="{ row, index } in notifyItems"
          :key="`handle:${row.handle}`"
          :data-mention-handle="row.handle"
          :class="{ 'v-list-item--active': selectedIndex === index }"
          :aria-selected="selectedIndex === index"
          role="option"
          @click="selectRow(row)"
          @mousedown.prevent
        )
          v-list-item-title.d-flex.align-center
            template(v-if="row.type === 'group'")
              v-avatar.mr-2.flex-shrink-0(v-if="row.logo_url" :image="row.logo_url" :size="22")
              v-avatar.mr-2.flex-shrink-0(v-else :size="22" color="surface-variant")
                common-icon(name="mdi-account-group" size="x-small")
            user-avatar.mr-2.flex-shrink-0(v-else :user="avatarUserFor(row)" :size="22" no-link)
            span.text-truncate.flex-grow-1
              | {{ row.name }}
              span.text-medium-emphasis(v-if="row.handle === currentUser.username") &nbsp; ({{ t('common.you') }})
            span.suggestion-list__meta.ml-2.flex-shrink-0.text-truncate(v-if="row.type === 'group'") @{{ row.handle }}
      v-divider(v-if="notifyItems.length && linkItems.length")
      template(v-if="linkItems.length")
        v-list-subheader.suggestion-list__subheader {{ t('mention_suggestions.link_to') }}
        v-list-item(
          v-for="{ row, index } in linkItems"
          :key="`${row.type}:${row.id}`"
          :data-mention-group-key="row.type === 'group_link' ? row.key : undefined"
          :data-mention-thread-key="row.type === 'thread' ? row.key : undefined"
          :class="{ 'v-list-item--active': selectedIndex === index }"
          :aria-selected="selectedIndex === index"
          role="option"
          @click="selectRow(row)"
          @mousedown.prevent
        )
          v-list-item-title.d-flex.align-center
            template(v-if="row.type === 'group_link'")
              v-avatar.mr-2.flex-shrink-0(v-if="row.logo_url" :image="row.logo_url" :size="22")
              v-avatar.mr-2.flex-shrink-0(v-else :size="22" color="surface-variant")
                common-icon(name="mdi-account-group" size="x-small")
            common-icon.mr-2.flex-shrink-0(
              v-else
              :name="row.topicable_type === 'Poll' ? 'mdi-poll' : 'mdi-forum-outline'"
              size="small"
            )
            span.text-truncate.flex-grow-1 {{ row.name }}
            span.suggestion-list__meta.ml-2.flex-shrink-0.text-truncate(v-if="linkMetaFor(row)") {{ linkMetaFor(row) }}
            common-icon.ml-1.flex-shrink-0.text-medium-emphasis(name="mdi-chevron-right" size="small")
    v-list(v-else bg-color="surface" density="compact")
      v-list-item(v-if="loading")
        v-progress-circular(
          indeterminate
          color="primary"
          size="24"
          width="2"
        )
      template(v-else)
        v-list-item
          span.text-medium-emphasis {{ t('common.no_results_found') }}
        v-list-item(
          v-if="canSearchAllGroups && onSearchAllGroups"
          data-mention-search-all-groups
          class="v-list-item--active"
          role="option"
          aria-selected="true"
          @click="onSearchAllGroups()"
          @mousedown.prevent
        )
          v-list-item-title.d-flex.align-center
            common-icon.mr-2.flex-shrink-0(name="mdi-magnify" size="small")
            span.text-truncate {{ t('mention_suggestions.show_all_groups_threads') }}

    .d-flex.justify-center
      v-progress-linear(v-if="loading" indeterminate color="primary" size="24" width="2")
</template>

<style scoped>
.suggestion-list,
.suggestion-list .v-list {
  background-color: rgb(var(--v-theme-surface)) !important;
  opacity: 1;
}

.suggestion-list {
  min-width: 280px;
  max-width: 400px;
}

.suggestion-list__items {
  max-height: 320px;
  overflow-y: auto;
}

.suggestion-list__meta {
  font-size: 0.75rem;
  color: rgba(var(--v-theme-on-surface), 0.6);
  max-width: 120px;
}

.suggestion-list__subheader {
  min-height: 28px;
  font-size: 0.75rem;
  font-weight: 500;
}
</style>
