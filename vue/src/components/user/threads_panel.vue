<script setup lang="js">
import { computed, onBeforeUnmount, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { pickBy, identity } from 'lodash-es';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import PageLoader from '@/shared/services/page_loader';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import TagsFilterMenu from '@/components/tags/filter_menu';
import UserGroupsFilterMenu from '@/components/user/groups_filter_menu.vue';
import ListPagination from '@/components/common/list_pagination.vue';
import InlineSearch from '@/components/common/inline_search.vue';
import SearchTypeFilterMenu from '@/components/search/type_filter_menu.vue';

const { user, groups = [], canContactUser = false } = defineProps({
  user: { type: Object, required: true },
  groups: { type: Array, default: () => [] },
  canContactUser: { type: Boolean, default: false }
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

const searchQuery = computed(() => (route.query.q || '').toString().trim());
const isSearching = computed(() => searchQuery.value.length > 0);
watch(isSearching, (val) => { if (val) { selecting.value = false; } });
const searchType = computed(() => (['Discussion', 'Comment', 'Poll', 'Stance', 'Outcome'].includes(route.query.type) ? route.query.type : null));
const page = computed({
  get: () => Math.max(1, parseInt(route.query.page, 10) || 1),
  set: (val) => routeQuery({ page: val > 1 ? String(val) : null })
});

const isLoggedIn = computed(() => Session.isSignedIn());
const isSelf = computed(() => isLoggedIn.value && Session.userId === user.id);
const selectedGroupId = computed(() => {
  const id = parseInt(route.query.group_id, 10);
  return id && groups.some(g => g.id === id) ? id : null;
});
const selectedGroup = computed(() => (selectedGroupId.value ? groups.find(g => g.id === selectedGroupId.value) : null));
const lockFilter = computed(() => (['all', 'locked'].includes(route.query.t) ? route.query.t : null));
const isUnreadFilter = computed(() => route.query.unread === '1' || route.query.t === 'unread');
const isDirectFilter = computed(() => !selectedGroupId.value && (route.query.direct === '1' || route.query.t === 'direct'));
const sortOrder = computed(() => (['newest', 'oldest'].includes(route.query.sort) ? route.query.sort : 'recent_activity'));
const pageSize = computed(() => {
  const n = parseInt(route.query.limit, 10);
  return [25, 50, 100].includes(n) ? n : 25;
});
const sortOptions = computed(() => [
  { value: 'recent_activity', label: t('pagination.sort.recent_activity') },
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'oldest', label: t('pagination.sort.oldest') }
]);
const searchOrder = computed(() => (['best_match', 'oldest'].includes(route.query.sort) ? route.query.sort : 'newest'));
const searchSortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'best_match', label: t('search_modal.best_match') },
  { value: 'oldest', label: t('pagination.sort.oldest') }
]);

const topics = computed(() => {
  const pageIds = loader.value?.pageIds?.[page.value];
  if (!Array.isArray(pageIds)) return [];
  return pageIds
    .map(id => Records.topics.findById(id))
    .filter(topic => topic && !topic.discardedAt);
});
const isLoading = computed(() => (loader.value ? loader.value.loading : true));
const totalPages = computed(() => (loader.value ? loader.value.totalPages() : 1));
const noThreads = computed(() => !isLoading.value && topics.value.length === 0);
const hasActiveFilters = computed(() => Boolean(selectedGroupId.value || lockFilter.value || isUnreadFilter.value || isDirectFilter.value || route.query.tag));
const canStartThread = computed(() => isSelf.value || canContactUser);
const newThreadRoute = computed(() => (isSelf.value ? '/d/new' : `/d/new?user_id=${user.id}`));

const batchFilterParams = computed(() => pickBy({
  participant_id: isSelf.value && isDirectFilter.value ? undefined : user.id,
  group_id: selectedGroupId.value || undefined,
  direct: isDirectFilter.value ? 1 : undefined,
  filter: lockFilter.value === 'all' ? undefined : (lockFilter.value || 'unlocked'),
  unread: isUnreadFilter.value ? 1 : undefined,
  last_activity_gte: isUnreadFilter.value ? unreadCutoffDate().toISOString() : undefined,
  tags: route.query.tag || undefined
}, v => v !== undefined));

const batchScopeLabel = computed(() => (
  selectedGroup.value
    ? t('batch_topics.matching_threads_in_group', { name: selectedGroup.value.name })
    : t('batch_topics.matching_threads')
));

function mergeQuery(obj) {
  return { query: pickBy(Object.assign({}, route.query, obj), identity) };
}

function routeQuery(obj) {
  router.replace(mergeQuery(obj));
}

function filterName(filter) {
  switch (filter) {
    case 'locked': return 'discussions_panel.locked';
    case 'all': return 'discussions_panel.all';
    default: return 'discussions_panel.unlocked';
  }
}

function toggleUnread() {
  routeQuery({
    unread: isUnreadFilter.value ? null : '1',
    t: route.query.t === 'unread' ? null : route.query.t,
    page: null
  });
}

function selectGroup(val) {
  if (val === 'direct') {
    routeQuery({ direct: '1', group_id: null, t: route.query.t === 'direct' ? null : route.query.t, page: null });
  } else {
    routeQuery({
      group_id: val ? String(val) : null,
      direct: null,
      t: route.query.t === 'direct' ? null : route.query.t,
      page: null
    });
  }
}

function selectTag(tag) {
  routeQuery({ tag, page: null });
}

function selectSort(val) {
  routeQuery({ sort: val === 'recent_activity' ? null : val, page: null });
}

function selectPageSize(val) {
  routeQuery({ limit: val === 25 ? null : val, page: null });
}

function selectSearchOrder(val) {
  routeQuery({ sort: val === 'newest' ? null : val, page: null });
}

function selectSearchType(type) {
  routeQuery({ type: type || null, page: null });
}

function setSearchQuery(q) {
  routeQuery({ q: q || null, type: q ? route.query.type : null, page: null });
}

function runSearch() {
  if (!user?.id || !searchQuery.value) return;
  const reqId = ++searchRequestId;
  searching.value = true;
  const orderMap = { newest: 'authored_at_desc', oldest: 'authored_at_asc', best_match: null };
  const params = {
    query: searchQuery.value,
    author_id: user.id
  };
  if (searchType.value) {
    params.type = searchType.value;
  } else {
    params.types = 'Discussion,Comment,Poll,Stance,Outcome';
  }
  if (orderMap[searchOrder.value]) {
    params.order = orderMap[searchOrder.value];
  }
  if (selectedGroupId.value) {
    params.group_id = selectedGroupId.value;
  } else if (isDirectFilter.value) {
    params.org_id = 0;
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
  const sortParam = sortOrder.value === 'recent_activity' ? undefined : sortOrder.value;
  const orderField = sortOrder.value === 'recent_activity' ? 'lastActivityAt' : 'createdAt';

  loader.value = new PageLoader({
    path: 'topics',
    order: orderField,
    params: {
      participant_id: isSelf.value && isDirectFilter.value ? undefined : user.id,
      group_id: selectedGroupId.value || undefined,
      direct: isDirectFilter.value ? 1 : undefined,
      filter: lockFilter.value === 'all' ? undefined : (lockFilter.value || 'unlocked'),
      unread: isUnreadFilter.value ? 1 : undefined,
      last_activity_gte: isUnreadFilter.value ? unreadCutoffDate().toISOString() : undefined,
      tags: route.query.tag,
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

watch(() => [user.id, route.query.q, route.query.type, route.query.group_id, route.query.t, route.query.unread, route.query.direct, route.query.tag, route.query.sort, route.query.limit, route.query.page], refresh);
</script>

<template lang="pug">
.user-threads-panel
  .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pt-4.pb-2(
    :class="{ 'list-toolbar--selecting': selecting, 'list-toolbar--aligned': !selecting && isLoggedIn && !isSearching && !searchOpen && topics.length }"
  )
    .list-toolbar__batch(v-show="selecting" ref="batchBarTarget")
    template(v-if="!selecting")
      batch-select-button.discussions-panel__select-toggle(
        v-if="isLoggedIn && !isSearching && !searchOpen && topics.length"
        @click="selecting = true"
      )
      .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2.flex-grow-1
        user-groups-filter-menu(
          :groups="groups"
          :selected="isDirectFilter ? 'direct' : selectedGroupId"
          :show-direct="isLoggedIn"
          @select="selectGroup"
        )
        v-menu(v-if="!isSearching")
          template(v-slot:activator="{ props }")
            v-btn.discussions-panel__filters.text-medium-emphasis(v-bind="props" variant="tonal")
              span {{ t(filterName(lockFilter)) }}
              common-icon(name="mdi-menu-down")
          v-list(density="compact")
            v-list-item.discussions-panel__filters-all(:active="lockFilter === 'all'" @click="routeQuery({t: 'all', page: null})")
              v-list-item-title {{ t('discussions_panel.all') }}
            v-list-item.discussions-panel__filters-locked(:active="lockFilter === 'locked'" @click="routeQuery({t: 'locked', page: null})")
              v-list-item-title {{ t('discussions_panel.locked') }}
            v-list-item.discussions-panel__filters-unlocked(:active="!lockFilter" @click="routeQuery({t: null, page: null})")
              v-list-item-title {{ t('discussions_panel.unlocked') }}

        v-btn.discussions-panel__unread-toggle(
          v-if="isLoggedIn && !isSearching"
          variant="tonal"
          :color="isUnreadFilter ? 'primary' : undefined"
          :class="{ 'text-medium-emphasis': !isUnreadFilter }"
          :aria-pressed="isUnreadFilter"
          @click="toggleUnread"
        )
          common-icon.mr-1(v-if="isUnreadFilter" name="mdi-check" size="small" color="currentColor")
          span {{ t('common.unread') }}

        tags-filter-menu(:group="selectedGroup" :groups="groups" :selected-tag="route.query.tag" @select="selectTag")

        search-type-filter-menu(v-if="isSearching" :model-value="searchType" @update:model-value="selectSearchType")

        inline-search(v-model:open="searchOpen" :model-value="searchQuery" @update:model-value="setSearchQuery")

        v-spacer(v-if="!searchOpen")

        v-btn.discussions-panel__new-topic-button(
          v-if="canStartThread && !searchOpen"
          :to="newThreadRoute"
          variant="elevated"
          color="primary"
        )
          span {{ isSelf ? t('discussions_panel.new_thread') : t('user_page.message_user', { name: user.firstName() }) }}

  v-card.discussions-panel(variant="flat")
    .discussions-panel__content
      template(v-if="isSearching")
        loading(v-if="searching")
        search-results-list(
          v-else
          :results="searchResults"
          :empty-text="t('discussions_panel.no_results_found', { search: searchQuery })"
          :show-author="false"
        )
      template(v-else)
        .discussions-panel__list--empty.pa-6.text-center(v-if="noThreads")
          p.text-medium-emphasis.mb-0(v-if="isDirectFilter && !isSelf") {{ t('user_page.no_direct_threads_with_user', { name: user.firstName() }) }}
          p.text-medium-emphasis.mb-0(v-else-if="hasActiveFilters") {{ t('user_page.no_matching_threads') }}
          p.text-medium-emphasis.mb-0(v-else) {{ t('user_page.no_threads') }}
        .discussions-panel__list.topic-preview-collection__container(v-if="topics.length")
          topic-preview-list(
            v-model:selecting="selecting"
            :toolbar-target="batchBarTarget"
            :topics="topics"
            :total="loader?.total || topics.length"
            :show-group-name="true"
            :group="selectedGroup"
            :filter-params="batchFilterParams"
            :scope-label="batchScopeLabel"
            @refresh="refresh"
          )
        loading(v-if="isLoading && topics.length === 0")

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
    v-else-if="!isSearching && !noThreads && loader"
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
