<script setup lang="js">
import { computed, onBeforeUnmount, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { pickBy, identity } from 'lodash-es';
import AppConfig from '@/shared/services/app_config';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import PageLoader from '@/shared/services/page_loader';
import TagsFilterMenu from '@/components/tags/filter_menu';
import UserGroupsFilterMenu from '@/components/user/groups_filter_menu.vue';
import ListPagination from '@/components/common/list_pagination.vue';
import InlineSearch from '@/components/common/inline_search.vue';

const { user, groups = [] } = defineProps({
  user: { type: Object, required: true },
  groups: { type: Array, default: () => [] }
});

const emit = defineEmits(['loaded']);

const route = useRoute();
const router = useRouter();
const { t } = useI18n();

const loader = ref(null);
const searchResults = ref([]);
const searching = ref(false);
const searchOpen = ref(Boolean(route.query.q));
const selecting = ref(false);
const batchBarTarget = ref(null);
let searchRequestId = 0;
const pollTypes = AppConfig.pollTypes;
const isLoggedIn = computed(() => Session.isSignedIn());

const searchQuery = computed(() => (route.query.q || '').toString().trim());
const isSearching = computed(() => searchQuery.value.length > 0);
watch(isSearching, (val) => { if (val) { selecting.value = false; } });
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
const searchOrder = computed(() => (['best_match', 'oldest'].includes(route.query.sort) ? route.query.sort : 'newest'));
const searchSortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'best_match', label: t('search_modal.best_match') },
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

const batchFilterParams = computed(() => pickBy({
  author_id: user.id,
  group_id: selectedGroupId.value || undefined,
  status: effectiveStatus.value || undefined,
  poll_type: route.query.poll_type || undefined,
  tags: route.query.tag || undefined
}, v => v !== undefined));

const batchScopeLabel = computed(() => (
  selectedGroup.value
    ? t('batch_polls.matching_polls_in_group', { name: selectedGroup.value.name })
    : t('batch_polls.matching_polls')
));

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

function selectSearchOrder(val) {
  routeQuery({ sort: val === 'newest' ? null : val, page: null });
}

function setSearchQuery(q) {
  routeQuery({ q: q || null, page: null });
}

function runSearch() {
  if (!user?.id || !searchQuery.value) return;
  const reqId = ++searchRequestId;
  searching.value = true;
  const orderMap = { newest: 'authored_at_desc', oldest: 'authored_at_asc', best_match: null };
  const params = {
    query: searchQuery.value,
    author_id: user.id,
    type: 'Poll'
  };
  if (orderMap[searchOrder.value]) {
    params.order = orderMap[searchOrder.value];
  }
  if (selectedGroupId.value) {
    params.group_id = selectedGroupId.value;
  }
  if (route.query.tag) {
    params.tag = route.query.tag;
  }
  Records.remote.get('search', params).then(data => {
    if (reqId !== searchRequestId) return;
    searchResults.value = data.search_results;
  }).finally(() => {
    if (reqId === searchRequestId) {
      searching.value = false;
    }
  });
}

function refresh() {
  if (!user?.id) return;
  if (isSearching.value) {
    runSearch();
    return;
  }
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

watch(() => [user.id, route.query.q, route.query.group_id, route.query.status, route.query.poll_type, route.query.tag, route.query.sort, route.query.limit, route.query.page], refresh);
</script>

<template lang="pug">
.user-polls-panel
  .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pt-4.pb-2(
    :class="{ 'list-toolbar--selecting': selecting, 'list-toolbar--aligned': !selecting && isLoggedIn && !isSearching && !searchOpen && polls.length }"
  )
    .list-toolbar__batch(v-show="selecting" ref="batchBarTarget")
    template(v-if="!selecting")
      batch-select-button.polls-panel__select-toggle(
        v-if="isLoggedIn && !isSearching && !searchOpen && polls.length"
        @click="selecting = true"
      )
      .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2.flex-grow-1
        user-groups-filter-menu(:groups="groups" :selected="selectedGroupId" @select="selectGroup")
        v-menu(v-if="!isSearching")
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

        v-menu(v-if="!isSearching")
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

        inline-search(v-model:open="searchOpen" :model-value="searchQuery" @update:model-value="setSearchQuery")

  v-card(variant="flat")
    template(v-if="isSearching")
      loading(v-if="searching")
      search-results-list(
        v-else
        :results="searchResults"
        :empty-text="t('discussions_panel.no_results_found', { search: searchQuery })"
        :show-author="false"
      )
    template(v-else)
      poll-preview-list(
        v-if="polls.length"
        v-model:selecting="selecting"
        :toolbar-target="batchBarTarget"
        :polls="polls"
        :total="loader?.total || polls.length"
        :display-group-name="true"
        :full-name="true"
        :filter-params="batchFilterParams"
        :scope-label="batchScopeLabel"
        @refresh="refresh"
      )
      p.pa-6.text-center.text-medium-emphasis.mb-0(v-if="polls.length === 0 && !isLoading") {{ t('polls_panel.no_polls') }}
      loading(v-if="isLoading && polls.length === 0")

  list-pagination(
    v-if="isSearching && searchResults.length"
    :page="1"
    :total-pages="1"
    :page-size-options="[]"
    :sort="searchOrder"
    :sort-options="searchSortOptions"
    :disabled="searching"
    @update:sort="selectSearchOrder"
  )
  list-pagination(
    v-else-if="!isSearching && polls.length && loader"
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
