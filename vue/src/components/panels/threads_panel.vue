<script setup lang="js">
import { computed, onBeforeUnmount, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import { identity, intersection, pickBy, uniq } from 'lodash-es';
import Records from '@/shared/services/records';
import GroupAbility from '@/shared/abilities/group_ability';
import DiscussionAbility from '@/shared/abilities/discussion_ability';
import EventBus from '@/shared/services/event_bus';
import PageLoader from '@/shared/services/page_loader';
import Session from '@/shared/services/session';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import TagsFilterMenu from '@/components/tags/filter_menu';
import SubgroupsFilterMenu from '@/components/group/subgroups_filter_menu.vue';
import ListPagination from '@/components/common/list_pagination.vue';
import InlineSearch from '@/components/common/inline_search.vue';
import SearchTypeFilterMenu from '@/components/search/type_filter_menu.vue';

const { scope = 'group' } = defineProps({
  scope: {
    type: String,
    default: 'group',
    validator: value => ['group', 'all_groups', 'direct'].includes(value)
  }
});

const { t } = useI18n();
const route = useRoute();
const router = useRouter();

const group = ref(null);
const loader = ref(null);
const isMember = ref(false);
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
const searchOrder = computed(() => (['best_match', 'oldest'].includes(route.query.sort) ? route.query.sort : 'newest'));
const searchSortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'best_match', label: t('search_modal.best_match') },
  { value: 'oldest', label: t('pagination.sort.oldest') }
]);

const pageSize = computed(() => {
  const n = parseInt(route.query.limit, 10);
  return [25, 50, 100].includes(n) ? n : 25;
});

const lockFilter = computed(() => (
  ['all', 'locked'].includes(route.query.t) ? route.query.t : null
));

const sortOrder = computed(() => (
  ['newest', 'oldest'].includes(route.query.sort) ? route.query.sort : 'recent_activity'
));

const sortOptions = computed(() => [
  { value: 'recent_activity', label: t('pagination.sort.recent_activity') },
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'oldest', label: t('pagination.sort.oldest') }
]);

const isUnreadFilter = computed(() => (
  Boolean(route.query.unread) || route.query.t === 'unread'
));

const isAllGroups = computed(() => scope === 'all_groups');
const isDirect = computed(() => scope === 'direct');
const isAggregate = computed(() => scope !== 'group');

const subgroupsFilter = computed(() => {
  if (!group.value || !(group.value.subgroupsCount > 0)) { return null; }
  return ['mine', 'all'].includes(route.query.subgroups) ? route.query.subgroups : null;
});

const includeSubgroups = computed(() => Boolean(subgroupsFilter.value));

const groupFilter = computed(() => {
  if (!group.value) { return null; }
  if (subgroupsFilter.value === 'all') { return { $in: group.value.organisationIds() }; }
  if (subgroupsFilter.value === 'mine') {
    return { $in: uniq([group.value.id].concat(intersection(group.value.organisationIds(), Session.user().groupIds()))) };
  }
  return group.value.id;
});

const noGroups = computed(() => isAllGroups.value && Session.user().groups().length === 0);

const page = computed({
  get: () => parseInt(route.query.page) || 1,
  set: (val) => router.replace({ query: Object.assign({}, route.query, { page: val }) })
});

const totalPages = computed(() => Math.max(1, Math.ceil((loader.value?.total || 0) / pageSize.value)));
const isLoading = computed(() => Boolean(loader.value?.loading));

const topics = computed(() => {
  if (!isAggregate.value && !group.value) { return []; }

  const isDefaultSort = sortOrder.value === 'recent_activity';
  const sortField = isDefaultSort ? 'lastActivityAt' : 'createdAt';
  const sortDesc = sortOrder.value !== 'oldest';

  let pinnedTopics = [];
  if (!isAggregate.value && isDefaultSort && page.value == 1 && !route.query.tag && !isUnreadFilter.value && lockFilter.value !== 'locked') {
    pinnedTopics = Records.topics.collection.chain().find({
      groupId: groupFilter.value,
      discardedAt: null,
      pinnedAt: { $ne: null }
    }).simplesort('pinnedAt', true).data();
  }
  const pinnedIdSet = new Set(pinnedTopics.map(topic => topic.id));

  const pageIds = loader.value?.pageIds?.[page.value];
  if (Array.isArray(pageIds)) {
    const items = pageIds
      .filter(id => !pinnedIdSet.has(id))
      .map(id => Records.topics.findById(id))
      .filter(topic => topic && !topic.discardedAt);
    return pinnedTopics.concat(items);
  }

  if (page.value !== 1 || !isLoading.value) {
    return pinnedTopics;
  }

  let chain;
  if (isDirect.value) {
    chain = Records.topics.collection.chain().find({
      groupId: null,
      discardedAt: null
    });
  } else if (isAllGroups.value) {
    const groupIds = Session.user().groupIds();
    chain = Records.topics.collection.chain().find({
      groupId: { $ne: null },
      discardedAt: null,
      $or: [
        { groupId: { $in: groupIds } },
        { readerGuest: true }
      ]
    });
  } else {
    chain = Records.topics.collection.chain().find({
      groupId: groupFilter.value,
      discardedAt: null,
      id: { $nin: Array.from(pinnedIdSet) }
    });
  }

  switch (lockFilter.value) {
    case 'locked':
      chain = chain.find({ lockedAt: { $ne: null } });
      break;
    case 'all':
      break;
    default:
      chain = chain.find({ lockedAt: null });
      break;
  }

  if (isUnreadFilter.value) {
    chain = chain.find({ lastActivityAt: { $gt: unreadCutoffDate() } }).where(topic => topic.isUnread());
  }

  if (route.query.tag) {
    const tagName = route.query.tag;
    chain = chain.where(topic => topic.tags.includes(tagName));
  }

  return pinnedTopics.concat(chain.simplesort(sortField, sortDesc).limit(pageSize.value).data());
});

const noThreads = computed(() => !isLoading.value && topics.value.length === 0);

const hasActiveFilters = computed(() => (
  Boolean(isUnreadFilter.value || lockFilter.value || route.query.tag)
));

const emptyFilterMessage = computed(() => {
  const qualifiers = [];
  if (isUnreadFilter.value) { qualifiers.push(t('group_cards.filter_qualifier_unread')); }
  if (isDirect.value) { qualifiers.push(t('group_cards.filter_qualifier_direct')); }
  if (lockFilter.value === 'locked') {
    qualifiers.push(t('group_cards.filter_qualifier_locked'));
  } else if (lockFilter.value !== 'all') {
    qualifiers.push(t('group_cards.filter_qualifier_unlocked'));
  }
  const filters = qualifiers.join(', ');
  if (route.query.tag) {
    return filters
      ? t('group_cards.no_filtered_threads_with_tag', { filters, tag: route.query.tag })
      : t('group_cards.no_threads_with_tag', { tag: route.query.tag });
  }
  return filters
    ? t('group_cards.no_filtered_threads', { filters })
    : t('discussions_panel.no_threads_found_that_match_your_filters');
});

const noThreadsMatchingFilters = computed(() => (
  !isAggregate.value && noThreads.value && (hasActiveFilters.value || ((group.value.discussionsCount || 0) + (group.value.pollsCount || 0)) > 0)
));

const canViewPrivateContent = computed(() => isAggregate.value || GroupAbility.canSeePrivateContent(group.value));

const canStartThread = computed(() => {
  if (group.value) { return DiscussionAbility.canCreate(group.value); }
  return isDirect.value && Session.isSignedIn();
});

const newThreadRoute = computed(() => (
  group.value ? `/discussion_templates/?group_id=${group.value.id}` : '/discussion_templates/'
));

const isLoggedIn = computed(() => Session.isSignedIn());

const batchFilterParams = computed(() => {
  const params = {
    filter: lockFilter.value === 'all' ? undefined : (lockFilter.value || 'unlocked'),
    unread: isUnreadFilter.value ? 1 : undefined,
    last_activity_gte: isUnreadFilter.value ? unreadCutoffDate().toISOString() : undefined,
    tags: route.query.tag || undefined
  };
  if (isDirect.value) {
    params.direct = 1;
  } else if (isAllGroups.value) {
    params.exclude_direct = 1;
  } else if (group.value) {
    params.group_id = group.value.id;
    params.subgroups = subgroupsFilter.value || undefined;
  }
  return pickBy(params, v => v !== undefined);
});

const batchScopeLabel = computed(() => {
  if (group.value) {
    return hasActiveFilters.value || subgroupsFilter.value
      ? t('batch_topics.matching_threads_in_group', { name: group.value.name })
      : t('batch_topics.threads_in_group', { name: group.value.name });
  }
  if (isDirect.value) { return t('batch_topics.direct_threads'); }
  return t('batch_topics.matching_threads');
});

function mergeQuery(obj) {
  return { query: pickBy(Object.assign({}, route.query, obj), identity) };
}

function routeQuery(obj) {
  router.replace(mergeQuery(obj));
}

function selectTag(tag) {
  routeQuery({ tag, page: null });
}

function selectSubgroups(val) {
  routeQuery({ subgroups: val, page: null });
}

function selectSort(val) {
  routeQuery({ sort: val === 'recent_activity' ? null : val, page: null });
}

function selectPageSize(val) {
  routeQuery({ limit: val === 25 ? null : val, page: null });
}

function toggleUnread() {
  routeQuery({
    unread: isUnreadFilter.value ? null : '1',
    t: route.query.t === 'unread' ? null : route.query.t,
    page: null
  });
}

function filterName(filter) {
  switch (filter) {
    case 'locked': return 'discussions_panel.locked';
    case 'all': return 'discussions_panel.all';
    default: return 'discussions_panel.unlocked';
  }
}

function fetch() {
  loader.value.fetch(page.value);
}

function setSearchQuery(q) {
  routeQuery({ q: q || null, type: q ? route.query.type : null, page: null });
}

function selectSearchType(type) {
  routeQuery({ type: type || null, page: null });
}

function selectSearchOrder(val) {
  routeQuery({ sort: val === 'newest' ? null : val, page: null });
}

function runSearch() {
  if (!searchQuery.value) return;
  const reqId = ++searchRequestId;
  searching.value = true;
  const orderMap = { newest: 'authored_at_desc', oldest: 'authored_at_asc', best_match: null };
  const params = {
    query: searchQuery.value
  };
  if (searchType.value) {
    params.type = searchType.value;
  } else {
    params.types = 'Discussion,Comment,Poll,Stance,Outcome';
  }
  if (orderMap[searchOrder.value]) {
    params.order = orderMap[searchOrder.value];
  }
  if (group.value) {
    if (group.value.isParent() && includeSubgroups.value) {
      params.org_id = group.value.id;
    } else {
      params.group_id = group.value.id;
    }
  } else if (isDirect.value) {
    params.org_id = 0;
  } else if (isAllGroups.value) {
    params.exclude_direct = 1;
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
  const sortParam = sortOrder.value === 'recent_activity' ? undefined : sortOrder.value;
  const orderField = sortOrder.value === 'recent_activity' ? 'lastActivityAt' : 'createdAt';

  if (isAggregate.value) {
    group.value = null;
    isMember.value = false;
    if (isSearching.value) {
      runSearch();
      return;
    }
    loader.value = new PageLoader({
      path: 'topics',
      order: orderField,
      params: {
        filter: lockFilter.value === 'all' ? undefined : (lockFilter.value || 'unlocked'),
        unread: isUnreadFilter.value ? 1 : undefined,
        last_activity_gte: isUnreadFilter.value ? unreadCutoffDate().toISOString() : undefined,
        direct: isDirect.value ? 1 : undefined,
        exclude_direct: isAllGroups.value ? 1 : undefined,
        tags: route.query.tag,
        sort: sortParam,
        limit: pageSize.value
      }
    });
    fetch();
    return;
  }

  // GroupPage loads the group before mounting this panel.
  const currentGroup = Records.groups.fuzzyFind(route.params.key);
  group.value = currentGroup;
  isMember.value = Boolean(Session.user().membershipFor(currentGroup));

  EventBus.$emit('currentComponent', {
    page: 'groupPage',
    title: currentGroup.name,
    group: currentGroup,
    search: {
      placeholder: t('navbar.search_discussions_in_group', { name: currentGroup.parentOrSelf().name })
    }
  });

  if (isSearching.value) {
    runSearch();
    return;
  }

  loader.value = new PageLoader({
    path: 'topics',
    order: orderField,
    params: {
      group_id: currentGroup.id,
      subgroups: subgroupsFilter.value || undefined,
      filter: lockFilter.value === 'all' ? undefined : (lockFilter.value || 'unlocked'),
      unread: isUnreadFilter.value ? 1 : undefined,
      last_activity_gte: isUnreadFilter.value ? unreadCutoffDate().toISOString() : undefined,
      tags: route.query.tag,
      sort: sortParam,
      limit: pageSize.value
    }
  });

  fetch();
}

function hardRefresh() {
  if (isAggregate.value) {
    refresh();
  } else {
    Records.groups.remote.fetchById(route.params.key).then(refresh);
  }
}

refresh();
EventBus.$on('signedIn', hardRefresh);
EventBus.$on('joinedGroup', hardRefresh);

onBeforeUnmount(() => {
  EventBus.$off('signedIn', hardRefresh);
  EventBus.$off('joinedGroup', hardRefresh);
});

watch(() => route.query, refresh);
watch(() => route.params.key, refresh);
</script>

<template lang="pug">
div.discussions-panel(v-if="isAggregate || group")
  .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pb-3(
    :class="{ 'list-toolbar--selecting': selecting, 'list-toolbar--aligned': !selecting && isLoggedIn && !isSearching && !searchOpen && topics.length }"
  )
    .list-toolbar__batch(v-show="selecting" ref="batchBarTarget")
    template(v-if="!selecting")
      batch-select-button.discussions-panel__select-toggle(
        v-if="isLoggedIn && !isSearching && !searchOpen && topics.length"
        @click="selecting = true"
      )
      .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2.flex-grow-1
        subgroups-filter-menu(v-if="group" :group="group" :selected="subgroupsFilter" @select="selectSubgroups")
        v-menu(v-if="!isSearching")
          template(v-slot:activator="{ props }")
            v-btn.discussions-panel__filters.text-medium-emphasis(v-bind="props" variant="tonal")
              span {{ t(filterName(lockFilter)) }}
              common-icon(name="mdi-menu-down")
          v-list(density="compact")
            v-list-item.discussions-panel__filters-all(:active="lockFilter === 'all'" @click="routeQuery({t: 'all'})")
              v-list-item-title {{ t('discussions_panel.all') }}
            v-list-item.discussions-panel__filters-locked(:active="lockFilter === 'locked'" @click="routeQuery({t: 'locked'})")
              v-list-item-title {{ t('discussions_panel.locked') }}
            v-list-item.discussions-panel__filters-unlocked(:active="!lockFilter" @click="routeQuery({t: null})")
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

        tags-filter-menu(:group="group" :direct="isDirect" :selected-tag="route.query.tag" @select="selectTag")
        search-type-filter-menu(v-if="isSearching" :model-value="searchType" @update:model-value="selectSearchType")
        inline-search(v-if="isLoggedIn" v-model:open="searchOpen" :model-value="searchQuery" @update:model-value="setSearchQuery")
        v-spacer(v-if="!searchOpen")
        v-btn.discussions-panel__new-topic-button(
          v-if="canStartThread && !searchOpen"
          :to="newThreadRoute"
          variant="elevated"
          color="primary"
        )
          span {{ isDirect ? t('discussions_panel.new_direct_thread') : t('discussions_panel.new_thread') }}

  v-card.discussions-panel(v-if="isSearching" variant="flat")
    .discussions-panel__content
      loading(v-if="searching")
      search-results-list(
        v-else
        :results="searchResults"
        :empty-text="t('discussions_panel.no_results_found', { search: searchQuery })"
      )

  v-alert(color="info" variant="tonal" v-else-if="noThreadsMatchingFilters")
    v-card-text
      p {{ emptyFilterMessage }}

  v-alert(color="info" variant="tonal" v-else-if="isMember && noThreads")
    v-card-title {{ t('discussions_panel.welcome_to_your_new_group') }}
    v-card-text
      p {{ t('discussions_panel.lets_start_a_discussion') }}

  v-card.discussions-panel(v-else variant="flat")
    div(v-if="loader.status == 403")
      p.pa-4.text-center {{ t('error_page.forbidden') }}
    div(v-else)
      .discussions-panel__content
        .discussions-panel__list--empty.pa-4(v-if="noThreads")
          template(v-if="isDirect")
            p.text-center(v-if="hasActiveFilters") {{ emptyFilterMessage }}
            template(v-else)
              p.text-center.font-weight-medium {{ t('threads_page.no_direct_discussions_title') }}
              p.text-center.text-medium-emphasis.mt-2 {{ t('threads_page.no_direct_discussions_helptext') }}
          template(v-else-if="isAllGroups")
            p.dashboard-page__empty.text-center(v-if="noGroups" v-html="t('dashboard_page.no_groups.show_all')")
            p.text-center(v-else-if="hasActiveFilters") {{ emptyFilterMessage }}
            p.text-center(v-else) {{ t('dashboard_page.no_threads.show_all') }}
          template(v-else)
            p.text-center(v-if="canViewPrivateContent") {{ t('group_page.no_discussions_here') }}
            p.text-center(v-if="!canViewPrivateContent") {{ t('group_page.private_discussions') }}
        .discussions-panel__list.topic-preview-collection__container(v-if="topics.length")
          topic-preview-list(
            v-model:selecting="selecting"
            :toolbar-target="batchBarTarget"
            :topics="topics"
            :total="loader?.total || topics.length"
            :show-group-name="isAllGroups || includeSubgroups"
            :group-page="Boolean(group)"
            :group="group"
            :filter-params="batchFilterParams"
            :scope-label="batchScopeLabel"
            @refresh="refresh"
          )

        loading(v-if="isLoading && topics.length == 0")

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
    v-else-if="!isSearching && !noThreads && loader && loader.status != 403"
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
.overflow-x-auto {
  overflow-x: auto;
}
</style>
