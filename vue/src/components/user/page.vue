<script setup lang="js">
import { ref, computed, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import LmoUrlService from '@/shared/services/lmo_url_service';
import { isEmpty } from 'lodash-es';
import { approximate } from '@/shared/helpers/format_time';
import UserThreadsPanel from '@/components/user/threads_panel.vue';
import UserPollsPanel from '@/components/user/polls_panel.vue';
import UserGroupsFilterMenu from '@/components/user/groups_filter_menu.vue';
import InlineSearch from '@/components/common/inline_search.vue';
import ListPagination from '@/components/common/list_pagination.vue';
import SearchTypeFilterMenu from '@/components/search/type_filter_menu.vue';

const route = useRoute();
const router = useRouter();
const { t } = useI18n();
const urlFor = (model, action, params) => LmoUrlService.route({ model, action, params });

const user = ref({});
const canContactUser = ref(false);
const loadingGroups = ref(false);
const activity = ref([]);
const loadingActivity = ref(true);
const activityCount = ref(null);
const threadsCount = ref(null);
const pollsCount = ref(null);

const isEmptyUser = computed(() => isEmpty(user.value));
const isSignedIn = computed(() => Session.isSignedIn());
const isSelf = computed(() => isSignedIn.value && !isEmptyUser.value && Session.userId === user.value.id);

const activeTab = computed(() => {
  const section = route.params.stub || route.query.tab;
  if (['threads', 'polls', 'groups'].includes(section)) return section;
  return 'activity';
});

const basePath = computed(() => `/u/${route.params.key}`);

function tabRoute(tab) {
  const path = tab === 'activity' ? basePath.value : `${basePath.value}/${tab}`;
  const query = {};
  if (route.query.group_id && tab !== 'groups') { query.group_id = route.query.group_id; }
  if (route.query.q && tab !== 'groups') { query.q = route.query.q; }
  return { path, query };
}

const groups = computed(() => {
  if (isEmptyUser.value) { return []; }
  return user.value.groups();
});

const filterableGroups = computed(() => {
  if (isEmptyUser.value) { return []; }
  const currentGroupIds = new Set(Session.isSignedIn() ? Session.user().groups().map(g => g.id) : []);
  return groups.value.filter(g => (
    !g.isDiscarded() && (currentGroupIds.has(g.id) || g.groupPrivacy === 'open')
  ));
});

const selectedGroupId = computed(() => {
  const id = parseInt(route.query.group_id, 10);
  if (!id) { return null; }
  return filterableGroups.value.some(g => g.id === id) ? id : null;
});

const activitySearch = computed(() => (route.query.q || '').toString());
const activitySearchType = computed(() => (['Discussion', 'Comment', 'Poll', 'Stance', 'Outcome'].includes(route.query.type) ? route.query.type : null));
const activitySearchOrder = computed(() => (['best_match', 'oldest'].includes(route.query.sort) ? route.query.sort : 'newest'));
const activitySearchSortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'best_match', label: t('search_modal.best_match') },
  { value: 'oldest', label: t('pagination.sort.oldest') }
]);

function selectGroupFilter(groupId) {
  const query = Object.assign({}, route.query);
  if (groupId) {
    query.group_id = String(groupId);
  } else {
    delete query.group_id;
  }
  delete query.page;
  router.replace({ query });
}

function setActivitySearch(q) {
  const query = Object.assign({}, route.query);
  if (q) {
    query.q = q;
  } else {
    delete query.q;
    delete query.type;
  }
  delete query.page;
  router.replace({ query });
}

function selectActivitySearchType(type) {
  const query = Object.assign({}, route.query);
  if (type) {
    query.type = type;
  } else {
    delete query.type;
  }
  router.replace({ query });
}

function selectActivitySearchOrder(val) {
  const query = Object.assign({}, route.query);
  if (val === 'newest') {
    delete query.sort;
  } else {
    query.sort = val;
  }
  router.replace({ query });
}

const activitySubtitle = computed(() => {
  if (typeof activityCount.value === 'number') {
    return t('user_page.activity_count', { count: activityCount.value }, activityCount.value);
  }
  return t('user_page.recent_activity');
});

const threadsSubtitle = computed(() => {
  if (typeof threadsCount.value === 'number') {
    return t('user_page.threads_count', { count: threadsCount.value }, threadsCount.value);
  }
  return t('user_page.threads_subtitle');
});

const pollsSubtitle = computed(() => {
  if (typeof pollsCount.value === 'number') {
    return t('user_page.polls_count', { count: pollsCount.value }, pollsCount.value);
  }
  return t('user_page.polls_subtitle');
});

const groupsSubtitle = computed(() => (
  t('user_page.groups_count', { count: groups.value.length }, groups.value.length)
));

let activityRequestId = 0;

function loadActivityFor(u) {
  const reqId = ++activityRequestId;
  loadingActivity.value = true;
  const params = {
    author_id: u.id
  };
  if (activitySearch.value && activitySearchType.value) {
    params.type = activitySearchType.value;
  } else {
    params.types = activitySearch.value ? 'Discussion,Comment,Poll,Stance,Outcome' : 'Discussion,Comment,Poll';
  }
  if (route.query.group_id) { params.group_id = route.query.group_id; }
  if (activitySearch.value) {
    params.query = activitySearch.value;
    const orderMap = { newest: 'authored_at_desc', oldest: 'authored_at_asc', best_match: null };
    if (orderMap[activitySearchOrder.value]) {
      params.order = orderMap[activitySearchOrder.value];
    }
  }
  return Records.remote.get('search', params).then(data => {
    if (reqId !== activityRequestId) return;
    activity.value = data.search_results;
    if (!route.query.group_id && !activitySearch.value) {
      activityCount.value = data.search_results.length;
    }
  }).finally(() => {
    if (reqId === activityRequestId) {
      loadingActivity.value = false;
    }
  });
}

function loadGroupsFor(u) {
  loadingGroups.value = true;
  Records.memberships.fetchByUser(u).finally(() => {
    loadingGroups.value = false;
  });
}

function loadSummaryCountsFor(u) {
  Records.remote.get('topics', { participant_id: u.id, limit: 1, filter: 'unlocked' }).then(data => {
    const total = data?.meta?.total;
    if (typeof total === 'number') { threadsCount.value = total; }
  }).catch(() => {});

  Records.remote.get('polls', { author_id: u.id, limit: 1 }).then(data => {
    const total = data?.meta?.total;
    if (typeof total === 'number') { pollsCount.value = total; }
  }).catch(() => {});
}

function populateFromCache() {
  const found = (Records.users.find(route.params.key) || Records.users.find({ username: route.params.key }))[0];
  user.value = found || {};
  if (!isEmptyUser.value) {
    EventBus.$emit('currentComponent', { title: user.value.name, page: 'userPage' });
    if (isSignedIn.value && Session.userId !== user.value.id) {
      Records.remote.get('profile/contactable', { user_id: user.value.id }).then(data => {
        canContactUser.value = data.contactable;
      });
    } else {
      canContactUser.value = false;
    }
    loadGroupsFor(user.value);
    loadSummaryCountsFor(user.value);
  }
}

function loadUser() {
  activity.value = [];
  activityCount.value = null;
  threadsCount.value = null;
  pollsCount.value = null;
  canContactUser.value = false;
  populateFromCache();
  Records.users.findOrFetchById(route.params.key).then(() => {
    populateFromCache();
    if (!isEmptyUser.value) {
      return loadActivityFor(user.value);
    }
  }).catch(error => EventBus.$emit('pageError', error));
}

onMounted(loadUser);
watch(() => route.params.key, loadUser);
watch(() => [route.query.group_id, route.query.q, route.query.type, route.query.sort], () => {
  if (!isEmptyUser.value && activeTab.value === 'activity') { loadActivityFor(user.value); }
});
watch(() => activeTab.value, (tab) => {
  if (tab === 'activity' && !isEmptyUser.value) { loadActivityFor(user.value); }
});
</script>

<template lang="pug">
v-main.user-page__profile
  v-container.user-page.max-width-1024.px-2.px-sm-4
    loading(v-if="isEmptyUser")
    .user-page__content(v-else)
      .d-flex.align-start.justify-space-between.flex-wrap.ga-4.my-4
        .d-flex.align-start.ga-4.flex-grow-1.min-width-0
          user-avatar(:user="user" :size="72" :no-link="true")
          .min-width-0
            h1.text-headline-large {{ user.name }}
            .text-body-medium.text-medium-emphasis(v-if="user.username") @{{ user.username }}
            formatted-text.mt-2(v-if="user.shortBio" :model="user" field="shortBio")
            .d-flex.flex-wrap.ga-3.mt-2.text-body-small.text-medium-emphasis
              span(v-if="user.location") {{ t('user_page.location_field', { value: user.location }) }}
              span(v-if="user.timeZone") {{ t('common.time_zone') }}: {{ user.timeZone }}
              span(v-if="user.localeName()") {{ t('user_page.locale_field', { value: user.localeName() }) }}
              span(v-if="user.lastSeenAt") {{ t('user_page.online_field', { value: approximate(user.lastSeenAt) }) }}
        .d-flex.align-center.ga-2
          v-btn.user-page__edit-profile(
            v-if="isSelf"
            variant="tonal"
            to="/settings/profile"
          ) {{ t('user_dropdown.edit_profile') }}
          v-btn.user-page__contact-user(
            v-else-if="canContactUser"
            color="primary"
            variant="elevated"
            :to="'/d/new?user_id=' + user.id"
          ) {{ t('user_page.message_user', { name: user.firstName() }) }}

      .user-cards.d-flex.ga-2.ga-sm-3.mt-4
        v-card.user-cards__card.user-cards__activity(
          variant="tonal"
          :color="activeTab === 'activity' ? 'primary' : undefined"
          :class="{ 'user-cards__card--active': activeTab === 'activity' }"
          :active="false"
          :to="tabRoute('activity')"
        )
          .user-cards__inner
            common-icon(name="mdi-history")
            .user-cards__label
              .text-title-small.text-truncate {{ t('user_page.activity') }}
              .text-body-small.text-medium-emphasis.text-truncate {{ activitySubtitle }}

        v-card.user-cards__card.user-cards__threads(
          variant="tonal"
          :color="activeTab === 'threads' ? 'primary' : undefined"
          :class="{ 'user-cards__card--active': activeTab === 'threads' }"
          :active="false"
          :to="tabRoute('threads')"
        )
          .user-cards__inner
            common-icon(name="mdi-forum")
            .user-cards__label
              .text-title-small.text-truncate {{ t('group_cards.threads') }}
              .text-body-small.text-medium-emphasis.text-truncate {{ threadsSubtitle }}

        v-card.user-cards__card.user-cards__polls(
          variant="tonal"
          :color="activeTab === 'polls' ? 'primary' : undefined"
          :class="{ 'user-cards__card--active': activeTab === 'polls' }"
          :active="false"
          :to="tabRoute('polls')"
        )
          .user-cards__inner
            common-icon(name="mdi-poll")
            .user-cards__label
              .text-title-small.text-truncate {{ t('group_page.polls') }}
              .text-body-small.text-medium-emphasis.text-truncate {{ pollsSubtitle }}

        v-card.user-cards__card.user-cards__groups(
          variant="tonal"
          :color="activeTab === 'groups' ? 'primary' : undefined"
          :class="{ 'user-cards__card--active': activeTab === 'groups' }"
          :active="false"
          :to="tabRoute('groups')"
        )
          .user-cards__inner
            common-icon(name="mdi-account-group")
            .user-cards__label
              .text-title-small.text-truncate {{ t('common.groups') }}
              .text-body-small.text-medium-emphasis.text-truncate {{ groupsSubtitle }}

      .user-page__panel
        template(v-if="activeTab === 'activity'")
          .d-flex.align-center.flex-wrap.ga-2.pt-4.pb-2
            user-groups-filter-menu(
              v-if="filterableGroups.length > 0"
              :groups="filterableGroups"
              :selected="selectedGroupId"
              @select="selectGroupFilter"
            )
            search-type-filter-menu(
              v-if="activitySearch"
              :model-value="activitySearchType"
              @update:model-value="selectActivitySearchType"
            )
            inline-search(:model-value="activitySearch" @update:model-value="setActivitySearch")
          v-card.user-page__activity(variant="flat")
            v-card-text.pa-0
              loading(v-if="loadingActivity")
              search-results-list(
                v-else
                :results="activity"
                :empty-text="activitySearch ? t('discussions_panel.no_results_found', { search: activitySearch }) : t('user_page.no_recent_activity')"
                :show-author="false"
              )
          list-pagination(
            v-if="activitySearch && activity.length"
            :page="1"
            :total-pages="1"
            :page-size-options="[]"
            :sort="activitySearchOrder"
            :sort-options="activitySearchSortOptions"
            :disabled="loadingActivity"
            @update:sort="selectActivitySearchOrder"
          )

        user-threads-panel(
          v-else-if="activeTab === 'threads'"
          :user="user"
          :groups="filterableGroups"
          :can-contact-user="canContactUser"
          @loaded="threadsCount = $event"
        )

        user-polls-panel(
          v-else-if="activeTab === 'polls'"
          :user="user"
          :groups="filterableGroups"
          @loaded="pollsCount = $event"
        )

        v-card.mt-4.user-page__groups(v-else-if="activeTab === 'groups'" variant="flat")
          v-card-text
            v-list(v-if="groups.length")
              v-list-item.user-page__group(v-for="group in groups" :key="group.id" :to="urlFor(group)")
                template(v-slot:prepend)
                  group-avatar(:group="group")
                v-list-item-title {{ group.fullName }}
            p.text-medium-emphasis.text-center.pa-4.mb-0(v-else-if="!loadingGroups") {{ t('user_page.no_groups') }}
            loading(v-if="loadingGroups")
</template>

<style scoped>
.user-cards__card {
  flex: 1 1 0;
  min-width: 0;
  min-height: 58px;
  display: flex;
  align-items: center;
  cursor: pointer;
}

.user-cards__inner {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  width: 100%;
  min-width: 0;
}

.user-cards__label {
  min-width: 0;
  flex: 1 1 auto;
}

.min-width-0 {
  min-width: 0;
}

.user-page__panel {
  min-height: calc(100vh - 220px);
}
</style>
