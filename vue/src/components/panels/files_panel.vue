<script lang="js">
const cachedAttachmentIds = new Map();
</script>

<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { mdiMagnify } from '@mdi/js';
import { debounce, escapeRegExp, identity, orderBy, pickBy } from 'lodash-es';
import Records from '@/shared/services/records';
import PageLoader from '@/shared/services/page_loader';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';
import AttachmentService from '@/shared/services/attachment_service';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import SubgroupsFilterMenu from '@/components/group/subgroups_filter_menu.vue';
import ListPagination from '@/components/common/list_pagination.vue';
import BatchBar from '@/components/common/batch_bar.vue';
import BatchSelectButton from '@/components/common/batch_select_button.vue';
import { useFilesSummary } from '@/composables/useFilesSummary';

const { scope = 'group' } = defineProps({
  scope: {
    type: String,
    default: 'group',
    validator: value => ['group', 'all_groups'].includes(value)
  }
});

const isAllGroups = computed(() => scope === 'all_groups');

const route = useRoute();
const router = useRouter();
const { t } = useI18n();
const { setFilesCount } = useFilesSummary();

const group = computed(() => (isAllGroups.value ? null : Records.groups.fuzzyFind(route.params.key)));
const searchQuery = ref(route.query.q || '');
const batchBusy = ref(false);

const subgroupsFilter = computed(() => {
  if (!group.value || !(group.value.subgroupsCount > 0)) { return null; }
  return ['mine', 'all'].includes(route.query.subgroups) ? route.query.subgroups : null;
});

const sortOrder = computed(() => (
  ['oldest', 'name'].includes(route.query.sort) ? route.query.sort : 'newest'
));

const sortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'oldest', label: t('pagination.sort.oldest') },
  { value: 'name', label: t('pagination.sort.name') }
]);

const pageSize = computed(() => {
  const n = parseInt(route.query.limit, 10);
  return [25, 50, 100].includes(n) ? n : 25;
});

function mergeQuery(obj) {
  return { query: pickBy(Object.assign({}, route.query, obj), identity) };
}

const page = computed({
  get: () => parseInt(route.query.page) || 1,
  set: (val) => router.replace(mergeQuery({ page: val === 1 ? null : val }))
});

const cacheKey = computed(() => (
  `${group.value ? group.value.id : 'dashboard'}:${subgroupsFilter.value || 'none'}`
));

const attachmentLoader = ref(null);
const loaderTotal = computed(() => attachmentLoader.value?.total || 0);
const totalPages = computed(() => Math.max(1, Math.ceil(loaderTotal.value / pageSize.value)));

function createLoader() {
  const params = {
    limit: pageSize.value,
    q: searchQuery.value || undefined,
    sort: sortOrder.value === 'newest' ? undefined : sortOrder.value
  };
  if (group.value) {
    params.group_id = group.value.id;
    if (subgroupsFilter.value) { params.subgroups = subgroupsFilter.value; }
  }
  attachmentLoader.value = new PageLoader({
    path: 'attachments',
    order: 'createdAt',
    params
  });
}

function fetchPage() {
  return attachmentLoader.value.fetch(page.value).then(() => {
    if (attachmentLoader.value.err) { return; }
    const ids = attachmentLoader.value.pageIds[page.value] || [];
    if (!searchQuery.value && page.value === 1 && sortOrder.value === 'newest') {
      cachedAttachmentIds.set(cacheKey.value, ids);
      if (!subgroupsFilter.value && typeof attachmentLoader.value.total === 'number') {
        setFilesCount(group.value?.id || null, attachmentLoader.value.total);
      }
    }
  });
}

const onQueryInput = debounce(val => {
  return router.replace(mergeQuery({ q: val || null, page: null }));
}, 400);

function selectSubgroups(val) {
  router.replace(mergeQuery({ subgroups: val, page: null }));
}

function selectSort(val) {
  router.replace(mergeQuery({ sort: val === 'newest' ? null : val, page: null }));
}

function selectPageSize(val) {
  router.replace(mergeQuery({ limit: val === 25 ? null : val, page: null }));
}

const isLoading = computed(() => Boolean(attachmentLoader.value?.loading));

const items = computed(() => {
  const pageIds = attachmentLoader.value?.pageIds?.[page.value];
  if (Array.isArray(pageIds)) {
    return pageIds
      .map(id => Records.attachments.findById(id))
      .filter(Boolean);
  }

  if (page.value !== 1 || !isLoading.value) {
    return [];
  }

  const cachedIds = cachedAttachmentIds.get(cacheKey.value) || [];
  if (!cachedIds.length) { return []; }

  const attachments = Records.attachments.collection.chain()
    .find({ id: { $in: cachedIds } })
    .find({ filename: { $regex: new RegExp(escapeRegExp(searchQuery.value), 'i') } })
    .data();

  if (sortOrder.value === 'oldest') { return orderBy(attachments, 'createdAt', 'asc').slice(0, pageSize.value); }
  if (sortOrder.value === 'name') { return orderBy(attachments, a => (a.filename || '').toLowerCase(), 'asc').slice(0, pageSize.value); }
  return orderBy(attachments, 'createdAt', 'desc').slice(0, pageSize.value);
});

const canAdminister = computed(() => Boolean(group.value) && GroupAbility.canUpdate(group.value));

const batchFilterParams = computed(() => {
  if (!group.value) { return null; }
  const params = { group_id: group.value.id };
  if (subgroupsFilter.value) { params.subgroups = subgroupsFilter.value; }
  if (searchQuery.value) { params.q = searchQuery.value; }
  return params;
});

const batchScopeLabel = computed(() => {
  const name = group.value?.name || '';
  return searchQuery.value
    ? t('batch_files.matching_files_in_group', { name })
    : t('batch_files.files_in_group', { name });
});

const scopeKey = computed(() => `${group.value?.id || ''}|${subgroupsFilter.value || ''}|${route.query.q || ''}`);

const {
  selectionMode,
  allPageSelected,
  somePageSelected,
  effectiveCount,
  canSelectAllMatching,
  selectAllMatching,
  isSelected,
  toggleSelecting,
  toggle,
  togglePage,
  confirmSelectAllMatching,
  clear,
  buildPayload
} = useBatchSelection({
  items,
  total: loaderTotal,
  filterParams: batchFilterParams,
  scopeKey,
  idParamKey: 'attachment_ids',
  excludedParamKey: 'excluded_attachment_ids'
});

const hasSelection = computed(() => effectiveCount.value > 0);

function onFileToggle(item, event) {
  if (!canAdminister.value) { return; }
  toggle(item, event);
}

function openBatchDelete() {
  if (!hasSelection.value || batchBusy.value) { return; }
  const payload = buildPayload();
  const count = effectiveCount.value;
  EventBus.$emit('openModal', {
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => {
          batchBusy.value = true;
          return AttachmentService.destroyBatch(payload, {
            onComplete: () => {
              clear();
              fetchPage();
            }
          }).finally(() => { batchBusy.value = false; });
        },
        text: {
          title: t('batch_files.delete_title', { count }, count),
          helptext: t('batch_files.delete_confirm', { count }, count),
          submit: 'common.action.delete',
          translated: true
        }
      }
    }
  });
}

function emitCurrentComponent() {
  if (group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value,
      search: {
        placeholder: t('navbar.search_files', { name: group.value.parentOrSelf().name })
      }
    });
  }
}

emitCurrentComponent();
createLoader();
fetchPage();

watch(
  () => [group.value?.id, route.query.q, route.query.subgroups, route.query.sort, route.query.limit],
  ([nextGroupId], [prevGroupId]) => {
    searchQuery.value = route.query.q || '';
    if (nextGroupId !== prevGroupId) { emitCurrentComponent(); }
    createLoader();
    fetchPage();
  }
);

watch(() => route.query.page, fetchPage);
</script>

<template lang="pug">
.files-panel
  .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pt-4.pb-3(
    :class="{ 'list-toolbar--selecting': canAdminister && selectionMode }"
  )
    batch-bar(
      v-if="canAdminister && selectionMode"
      prefix="file-batch-bar"
      :count="effectiveCount"
      :all-selected="allPageSelected || selectAllMatching"
      :indeterminate="somePageSelected && !selectAllMatching"
      @toggle-all="togglePage"
      @clear="clear"
    )
      v-btn.file-batch-bar__delete(
        variant="text"
        color="error"
        :disabled="batchBusy || !hasSelection"
        @click="openBatchDelete"
      )
        common-icon.mr-1(name="mdi-delete-outline" size="small" color="currentColor")
        span {{ t('common.action.delete') }}

    template(v-else)
      .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2.flex-grow-1
        batch-select-button(
          v-if="canAdminister && items.length"
          :aria-pressed="selectionMode"
          @click="toggleSelecting"
        )
        subgroups-filter-menu(v-if="group" :group="group" :selected="subgroupsFilter" @select="selectSubgroups")
        v-text-field.flex-grow-1(
          :model-value="searchQuery"
          clearable
          hide-details
          variant="solo"
          density="compact"
          @update:model-value="onQueryInput"
          :placeholder="t('navbar.search_files_short')"
          :prepend-inner-icon="mdiMagnify"
        )

  v-card.group-files-panel(variant="flat")
    batch-select-all-banner(
      v-if="canAdminister"
      prefix="file-batch-banner"
      :can-select-all-matching="canSelectAllMatching"
      :select-all-matching="selectAllMatching"
      :page-notice="t('batch_files.page_selected_notice', { page_count: items.length })"
      :select-all-label="t('batch_files.select_all_matching', { total: loaderTotal, scope: batchScopeLabel })"
      :all-selected-notice="t('batch_files.all_matching_selected_notice', { count: effectiveCount, scope: batchScopeLabel })"
      @select-all="confirmSelectAllMatching"
      @clear="clear"
    )

    loading(v-if="isLoading && !items.length")
    p.text-center.pa-4.mb-0(v-else-if="!isLoading && !items.length") {{ t('common.no_results_found') }}
    v-list.py-0(v-else lines="two")
      v-list-item.batch-row.files-panel__file(
        v-for="item in items"
        :key="item.id"
        :link="canAdminister && selectionMode ? true : undefined"
        :class="{ 'batch-row--selected': isSelected(item), 'batch-row--selecting': canAdminister && selectionMode }"
        @click="canAdminister && selectionMode && onFileToggle(item, $event)"
      )
        template(v-slot:prepend)
          batch-row-toggle(
            v-if="canAdminister"
            prefix="files-panel"
            :selected="isSelected(item)"
            :selection-mode="selectionMode"
            :label="t('batch_files.select_file')"
            @toggle="onFileToggle(item, $event)"
          )
            common-icon(:name="'mdi-' + item.icon")
          .files-panel__icon-static(v-else)
            common-icon(:name="'mdi-' + item.icon")

        v-list-item-title
          a.files-panel__link.text-high-emphasis.text-decoration-none(:href="item.downloadUrl") {{ item.filename }}

        v-list-item-subtitle.d-flex.align-center.ga-2.mt-1
          user-avatar(v-if="item.author()" :user="item.author()" :size="18" no-link)
          span(v-if="item.author()") {{ item.author().name }}

        template(v-slot:append)
          span.text-body-small.text-medium-emphasis.files-panel__date
            time-ago(:date="item.createdAt")

  list-pagination(
    v-if="items.length"
    :page="page"
    :total-pages="totalPages"
    :page-size="pageSize"
    :sort="sortOrder"
    :sort-options="sortOptions"
    :disabled="isLoading"
    @update:page="page = $event"
    @update:page-size="selectPageSize"
    @update:sort="selectSort"
  )
</template>

<style>
.files-panel__file .v-list-item__prepend {
  align-self: center;
  padding-top: 0;
}

.files-panel__link:hover {
  text-decoration: underline !important;
}

.files-panel__icon-static {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

.files-panel__date {
  white-space: nowrap;
}
</style>
