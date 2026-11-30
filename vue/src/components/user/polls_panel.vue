<script setup lang="js">
import { computed, onBeforeUnmount, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { pickBy, identity } from 'lodash-es';
import AppConfig from '@/shared/services/app_config';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import PageLoader from '@/shared/services/page_loader';
import TagsFilterMenu from '@/components/tags/filter_menu';
import UserGroupsFilterMenu from '@/components/user/groups_filter_menu.vue';
import ListPagination from '@/components/common/list_pagination.vue';

const { user, groups = [] } = defineProps({
  user: { type: Object, required: true },
  groups: { type: Array, default: () => [] }
});

const emit = defineEmits(['loaded']);

const route = useRoute();
const router = useRouter();
const { t } = useI18n();

const loader = ref(null);
const pollTypes = AppConfig.pollTypes;

const page = computed({
  get: () => Math.max(1, parseInt(route.query.page, 10) || 1),
  set: (val) => routeQuery({ page: val > 1 ? String(val) : null })
});
const selectedGroupId = computed(() => {
  const id = parseInt(route.query.group_id, 10);
  return id && groups.some(g => g.id === id) ? id : null;
});
const selectedGroup = computed(() => (selectedGroupId.value ? groups.find(g => g.id === selectedGroupId.value) : null));
const effectiveStatus = computed(() => route.query.status || null);
const sortOrder = computed(() => (['closing_soon', 'oldest'].includes(route.query.sort) ? route.query.sort : 'newest'));
const pageSize = computed(() => {
  const n = parseInt(route.query.limit, 10);
  return [25, 50, 100].includes(n) ? n : 25;
});
const sortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'closing_soon', label: t('pagination.sort.closing_soon') },
  { value: 'oldest', label: t('pagination.sort.oldest') }
]);

const polls = computed(() => {
  const pageIds = loader.value?.pageIds?.[page.value];
  if (!Array.isArray(pageIds)) return [];
  return pageIds
    .map(id => Records.polls.findById(id))
    .filter(poll => poll && !poll.discardedAt);
});
const isLoading = computed(() => (loader.value ? loader.value.loading : true));
const totalPages = computed(() => (loader.value ? loader.value.totalPages() : 1));
const hasActiveFilters = computed(() => Boolean(selectedGroupId.value || effectiveStatus.value || route.query.poll_type || route.query.tag));

function selectGroup(groupId) {
  routeQuery({ group_id: groupId ? String(groupId) : null, page: null });
}

function mergeQuery(obj) {
  return { query: pickBy(Object.assign({}, route.query, obj), identity) };
}

function routeQuery(obj) {
  router.replace(mergeQuery(obj));
}

function selectTag(tag) {
  routeQuery({ tag, page: null });
}

function selectSort(val) {
  routeQuery({ sort: val === 'newest' ? null : val, page: null });
}

function selectPageSize(val) {
  routeQuery({ limit: val === 25 ? null : val, page: null });
}

function openSearchModal() {
  EventBus.$emit('openModal', {
    component: 'SearchModal',
    persistent: false,
    maxWidth: 900
  });
}

function refresh() {
  if (!user?.id) return;
  const sortParam = sortOrder.value === 'newest' ? undefined : sortOrder.value;
  loader.value = new PageLoader({
    path: 'polls',
    order: sortOrder.value === 'closing_soon' ? 'closingAt' : 'createdAt',
    params: {
      author_id: user.id,
      group_id: selectedGroupId.value || undefined,
      status: effectiveStatus.value || undefined,
      poll_type: route.query.poll_type || undefined,
      tags: route.query.tag || undefined,
      sort: sortParam,
      limit: pageSize.value
    }
  });
  const activeLoader = loader.value;
  activeLoader.fetch(page.value).then(() => {
    if (loader.value === activeLoader && !hasActiveFilters.value) {
      emit('loaded', activeLoader.total);
    }
  });
}

refresh();
EventBus.$on('signedIn', refresh);
onBeforeUnmount(() => EventBus.$off('signedIn', refresh));

watch(() => [user.id, route.query.group_id, route.query.status, route.query.poll_type, route.query.tag, route.query.sort, route.query.limit, route.query.page], refresh);
</script>

<template lang="pug">
.user-polls-panel
  .d-flex.align-center.flex-wrap.ga-2.pt-4.pb-2
    user-groups-filter-menu(:groups="groups" :selected="selectedGroupId" @select="selectGroup")
    v-menu
      template(v-slot:activator="{ props }")
        v-btn.polls-panel__status-filter.text-medium-emphasis(v-bind="props" variant="tonal")
          span(v-if="effectiveStatus === 'active'") {{ t('polls_panel.open') }}
          span(v-else-if="effectiveStatus === 'closed'") {{ t('polls_panel.closed') }}
          span(v-else-if="effectiveStatus === 'vote'") {{ t('polls_panel.need_vote') }}
          span(v-else) {{ t('polls_panel.any_status') }}
          common-icon(name="mdi-menu-down")
      v-list(density="compact")
        v-list-item.polls-panel__status-any(:active="!effectiveStatus" @click="routeQuery({ status: null, page: null })") {{ t('polls_panel.any_status') }}
        v-list-item.polls-panel__status-active(:active="effectiveStatus === 'active'" @click="routeQuery({ status: 'active', page: null })") {{ t('polls_panel.open') }}
        v-list-item.polls-panel__status-closed(:active="effectiveStatus === 'closed'" @click="routeQuery({ status: 'closed', page: null })") {{ t('polls_panel.closed') }}
        v-list-item.polls-panel__status-vote(:active="effectiveStatus === 'vote'" @click="routeQuery({ status: 'vote', page: null })") {{ t('polls_panel.need_vote') }}

    v-menu
      template(v-slot:activator="{ props }")
        v-btn.polls-panel__type-filter.text-medium-emphasis(v-bind="props" variant="tonal")
          span(v-if="route.query.poll_type") {{ t('poll_types.' + route.query.poll_type) }}
          span(v-else) {{ t('polls_panel.any_type') }}
          common-icon(name="mdi-menu-down")
      v-list(density="compact")
        v-list-item.polls-panel__type-any(:active="!route.query.poll_type" @click="routeQuery({ poll_type: null, page: null })")
          v-list-item-title {{ t('polls_panel.any_type') }}
        v-list-item.polls-panel__type-option(
          v-for="pollType in Object.keys(pollTypes)"
          :key="pollType"
          :active="route.query.poll_type === pollType"
          @click="routeQuery({ poll_type: pollType, page: null })"
        )
          v-list-item-title {{ t('poll_types.' + pollType) }}

    tags-filter-menu(:group="selectedGroup" :groups="groups" :selected-tag="route.query.tag" @select="selectTag")

    v-tooltip(location="bottom" :text="t('common.action.search')")
      template(#activator="{ props }")
        v-btn.text-medium-emphasis(
          v-bind="props"
          icon
          density="comfortable"
          variant="tonal"
          :aria-label="t('common.action.search')"
          @click="openSearchModal"
        )
          common-icon(name="mdi-magnify")

  v-card(variant="flat")
    v-list(lines="two" v-if="polls.length")
      poll-common-preview(
        v-for="poll in polls"
        :key="poll.id"
        :poll="poll"
        :display-group-name="true"
        :full-name="true"
      )
    p.pa-6.text-center.text-medium-emphasis.mb-0(v-if="polls.length === 0 && !isLoading") {{ t('polls_panel.no_polls') }}
    loading(v-if="isLoading && polls.length === 0")

  list-pagination(
    v-if="polls.length && loader"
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
