<script setup lang="js">
import { ref, computed, onMounted } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import { intersection, orderBy, uniq } from 'lodash-es';

import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import BookmarkService from '@/shared/services/bookmark_service';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import { useBookmarks } from '@/composables/useBookmarks';
import SubgroupsFilterMenu from '@/components/group/subgroups_filter_menu.vue';
import GroupsCards from '@/components/groups/cards.vue';
import BatchBar from '@/components/common/batch_bar.vue';
import BatchSelectButton from '@/components/common/batch_select_button.vue';

const { embedded } = defineProps({
  embedded: { type: Boolean, default: false }
});

const { t } = useI18n();
const route = useRoute();
const router = useRouter();
const { loadBookmarks } = useBookmarks();
const isLoading = ref(true);
const batchBusy = ref(false);

const group = computed(() => (
  route.params.key ? Records.groups.fuzzyFind(route.params.key) : null
));

const subgroupsFilter = computed({
  get: () => (group.value && group.value.subgroupsCount > 0 && ['mine', 'all'].includes(route.query?.subgroups) ? route.query.subgroups : null),
  set: (val) => {
    const query = { ...route.query };
    if (!val) { delete query.subgroups; } else { query.subgroups = val; }
    router.replace({ query });
  }
});

const allowedGroupIds = computed(() => {
  if (!group.value) { return null; }
  if (subgroupsFilter.value === 'all') { return group.value.organisationIds(); }
  if (subgroupsFilter.value === 'mine') {
    return uniq([group.value.id].concat(intersection(group.value.organisationIds(), Session.user().groupIds())));
  }
  return [group.value.id];
});

const bookmarks = computed(() => {
  const all = Records.bookmarks.find({ userId: Session.userId, discardedAt: null });
  const filtered = allowedGroupIds.value
    ? all.filter(b => allowedGroupIds.value.includes(b.groupId))
    : all;
  return orderBy(filtered, ['createdAt'], ['desc']);
});

const total = computed(() => bookmarks.value.length);
const batchFilterParams = computed(() => {
  const params = {};
  if (group.value) { params.group_id = group.value.id; }
  if (subgroupsFilter.value) { params.subgroups = subgroupsFilter.value; }
  return params;
});
const scopeKey = computed(() => `${group.value?.id || ''}|${subgroupsFilter.value || ''}`);

const {
  selectionMode,
  allPageSelected,
  somePageSelected,
  effectiveCount,
  isSelected,
  toggleSelecting,
  toggle,
  togglePage,
  clear,
  buildPayload
} = useBatchSelection({
  items: bookmarks,
  total,
  filterParams: batchFilterParams,
  scopeKey,
  idParamKey: 'bookmark_ids',
  excludedParamKey: 'excluded_bookmark_ids'
});

const hasSelection = computed(() => effectiveCount.value > 0);

function onBookmarkToggle(bookmark, event) {
  toggle(bookmark, event);
}

function runBatchRemove() {
  if (!hasSelection.value || batchBusy.value) { return; }
  batchBusy.value = true;
  BookmarkService.destroyBatch(buildPayload(), {
    onComplete: () => { clear(); }
  }).catch(() => {}).finally(() => {
    batchBusy.value = false;
  });
}

onMounted(() => {
  if (!embedded && !group.value) {
    EventBus.$emit('currentComponent', {
      titleKey: 'bookmarks.bookmarks',
      page: 'bookmarksPage'
    });
  }

  loadBookmarks().finally(() => {
    isLoading.value = false;
  });
});

const titleVisible = (visible) => {
  EventBus.$emit('content-title-visible', visible);
};
</script>

<template lang="pug">
component(:is="embedded ? 'div' : 'v-main'")
  component(:is="embedded ? 'div' : 'v-container'" :class="embedded ? 'bookmarks-page pt-2' : 'bookmarks-page max-width-1024 px-2 px-sm-4'")
    template(v-if="!embedded")
      h1.text-headline-large.my-4(tabindex="-1" v-intersect="{handler: titleVisible}") {{ t('dashboard_page.dashboard') }}
      groups-cards

    .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pt-4.pb-3(
      v-if="bookmarks.length > 0 || group"
      :class="{ 'list-toolbar--selecting': selectionMode }"
    )
      batch-bar(
        v-if="selectionMode"
        prefix="bookmark-batch-bar"
        :count="effectiveCount"
        :all-selected="allPageSelected"
        :indeterminate="somePageSelected"
        @toggle-all="togglePage"
        @clear="clear"
      )
        v-btn.bookmark-batch-bar__remove(
          variant="text"
          color="error"
          :disabled="batchBusy || !hasSelection"
          @click="runBatchRemove"
        )
          common-icon.mr-1(name="mdi-bookmark-remove-outline" size="small" color="currentColor")
          span {{ t('batch_bookmarks.remove') }}

      template(v-else)
        .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2
          batch-select-button(
            v-if="bookmarks.length > 0"
            :aria-pressed="selectionMode"
            @click="toggleSelecting"
          )
          subgroups-filter-menu(v-if="group" :group="group" :selected="subgroupsFilter" @select="subgroupsFilter = $event")

    v-card.mb-2(v-if='isLoading && bookmarks.length == 0' variant="flat")
      loading

    template(v-else)
      v-card.mb-2(v-if='bookmarks.length > 0' variant="flat")
        v-list.py-0(lines="two")
          v-list-item.batch-row.bookmarks-page__bookmark(
            v-for="bookmark in bookmarks"
            :key="bookmark.id"
            :to="selectionMode ? undefined : bookmark.url"
            :link="true"
            :class="{ 'batch-row--selected': isSelected(bookmark), 'batch-row--selecting': selectionMode }"
            @click="selectionMode && onBookmarkToggle(bookmark, $event)"
          )
            template(v-slot:prepend)
              batch-row-toggle(
                prefix="bookmarks-page"
                :selected="isSelected(bookmark)"
                :selection-mode="selectionMode"
                :label="t('batch_bookmarks.select_bookmark')"
                @toggle="onBookmarkToggle(bookmark, $event)"
              )
                common-icon(:name="bookmark.icon()")
            v-list-item-title {{ bookmark.title }}
            v-list-item-subtitle {{ $t('bookmarks.subtitle', {type: bookmark.typeLabel(), name: bookmark.authorName}) }}

      v-alert.mb-2(v-else type="info" variant="tonal" :title="t('bookmarks.empty')")
        span {{ t('bookmarks.empty_help') }}
</template>

<style>
.bookmarks-page__bookmark .v-list-item__prepend {
  align-self: center;
  padding-top: 0;
}
</style>
