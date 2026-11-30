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
  { value: 'recent_activity', title: t('pagination.sort.recent_activity') },
  { value: 'newest', title: t('pagination.sort.newest') },
  { value: 'oldest', title: t('pagination.sort.oldest') }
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

function openSearchModal() {
  EventBus.$emit('openModal', {
    component: 'SearchModal',
    persistent: false,
    maxWidth: 900,
    props: {
      initialOrgId: isDirectFilter.value ? 0 : null
    }
  });
}

function refresh() {
  if (!user?.id) return;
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

watch(() => [user.id, route.query.group_id, route.query.t, route.query.unread, route.query.direct, route.query.tag, route.query.sort, route.query.limit, route.query.page], refresh);
</script>

<template lang="pug">
.user-threads-panel
  .d-flex.align-center.flex-wrap.ga-2.pt-4.pb-2
    user-groups-filter-menu(
      :groups="groups"
      :selected="isDirectFilter ? 'direct' : selectedGroupId"
      :show-direct="isLoggedIn"
      @select="selectGroup"
    )
    v-menu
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
      v-if="isLoggedIn"
      variant="tonal"
      :color="isUnreadFilter ? 'primary' : undefined"
      :class="{ 'text-medium-emphasis': !isUnreadFilter }"
      :aria-pressed="isUnreadFilter"
      @click="toggleUnread"
    )
      common-icon.mr-1(v-if="isUnreadFilter" name="mdi-check" size="small" color="currentColor")
      span {{ t('common.unread') }}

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

    v-spacer

    v-btn.discussions-panel__new-topic-button(
      v-if="canStartThread"
      :to="newThreadRoute"
      variant="elevated"
      color="primary"
    )
      span {{ isSelf ? t('discussions_panel.new_thread') : t('user_page.message_user', { name: user.firstName() }) }}

  v-card.discussions-panel(variant="flat")
    .discussions-panel__content
      .discussions-panel__list--empty.pa-6.text-center(v-if="noThreads")
        p.text-medium-emphasis.mb-0(v-if="isDirectFilter && !isSelf") {{ t('user_page.no_direct_threads_with_user', { name: user.firstName() }) }}
        p.text-medium-emphasis.mb-0(v-else-if="hasActiveFilters") {{ t('user_page.no_matching_threads') }}
        p.text-medium-emphasis.mb-0(v-else) {{ t('user_page.no_threads') }}
      .discussions-panel__list.topic-preview-collection__container(v-if="topics.length")
        v-list.topic-previews(lines="two")
          topic-preview(
            v-for="topic in topics"
            :key="topic.id"
            :topic="topic"
            :show-group-name="true"
          )
      loading(v-if="isLoading && topics.length === 0")

  list-pagination(
    v-if="!noThreads && loader"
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
