<script setup>
import { computed, onMounted, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import GroupsFilterMenu from '@/components/common/groups_filter_menu.vue';
import GroupsCards from '@/components/groups/cards.vue';

const route = useRoute();
const router = useRouter();
const { t } = useI18n();

watch(
  () => [route.path, route.query.direct, route.query.t],
  ([path, direct, tParam]) => {
    if ((path === '/groups' || path === '/groups/') && (direct || tParam === 'direct')) {
      const nextQuery = { ...route.query };
      delete nextQuery.direct;
      if (nextQuery.t === 'direct') { delete nextQuery.t; }
      router.replace({ path: '/direct', query: nextQuery });
    }
  },
  { immediate: true }
);

const hasNoGroups = computed(() => Session.isSignedIn() && Session.user().groups().length === 0);
const isDefaultThreadsRoute = computed(() => (
  (route.path === '/groups' || route.path === '/groups/') &&
  !route.query.t && !route.query.direct && !route.query.unread && !route.query.q && !route.query.tag
));
const hasCachedGuestTopics = computed(() => (
  Records.topics.collection.find({ groupId: { $ne: null }, discardedAt: null, readerGuest: true }).length > 0
));

const checkedServerTopics = ref(false);
const hasServerTopics = ref(false);
let topicCheckId = 0;

// Thread guests and direct-thread-only users have zero group memberships but
// still have threads to view on /dashboard. Only show the welcome screen when
// they also have no visible threads; matching Boot::Page's preload params
// avoids an extra round-trip on initial load.
watch(
  [hasNoGroups, isDefaultThreadsRoute, hasCachedGuestTopics],
  ([noGroups, defaultRoute, cachedGuest]) => {
    const reqId = ++topicCheckId;
    if (!noGroups || !defaultRoute) {
      checkedServerTopics.value = false;
      hasServerTopics.value = false;
      return;
    }
    if (cachedGuest) {
      hasServerTopics.value = true;
      checkedServerTopics.value = true;
      return;
    }
    checkedServerTopics.value = false;
    Records.remote.get('topics', { offset: 0, limit: 25, filter: 'unlocked', exclude_direct: 1 })
      .then(data => {
        if (reqId !== topicCheckId) { return; }
        const total = data?.meta?.total ?? (data?.topics?.length || 0);
        hasServerTopics.value = total > 0;
      })
      .catch(() => {
        if (reqId !== topicCheckId) { return; }
        hasServerTopics.value = false;
      })
      .finally(() => {
        if (reqId === topicCheckId) { checkedServerTopics.value = true; }
      });
  },
  { immediate: true }
);

const checkingWelcome = computed(() => (
  hasNoGroups.value && isDefaultThreadsRoute.value && !hasCachedGuestTopics.value && !checkedServerTopics.value
));
const showWelcome = computed(() => (
  hasNoGroups.value && isDefaultThreadsRoute.value && !hasCachedGuestTopics.value && checkedServerTopics.value && !hasServerTopics.value
));

watch(showWelcome, shouldRedirect => {
  if (shouldRedirect) { router.replace('/home'); }
}, { immediate: true });

function titleVisible(visible) {
  EventBus.$emit('content-title-visible', visible);
}

onMounted(() => {
  EventBus.$emit('content-title-visible', false);
  EventBus.$emit('currentComponent', {
    titleKey: 'dashboard_cards.all_groups',
    page: 'dashboardPage',
    group: null
  });
});
</script>

<template lang="pug">
v-main
  v-container.dashboard-page.max-width-1024.px-2.px-sm-4
    loading(v-if="checkingWelcome || showWelcome")
    template(v-else)
      .my-4
        groups-filter-menu
          h1.text-headline-large(tabindex="-1" v-intersect="{handler: titleVisible}") {{ t('dashboard_cards.all_groups') }}
      groups-cards

      .dashboard-page__panel
        router-view
</template>

<style scoped>
.dashboard-page__panel {
  min-height: calc(100vh - 160px);
}
</style>
