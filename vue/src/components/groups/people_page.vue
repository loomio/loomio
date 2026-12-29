<script setup lang="js">
import { computed, ref, onMounted, onBeforeUnmount, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRouter } from 'vue-router';
import { debounce } from 'lodash-es';
import { mdiMagnify } from '@mdi/js';
import EventBus from '@/shared/services/event_bus';
import LmoUrlService from '@/shared/services/lmo_url_service';
import Records from '@/shared/services/records';
import UserModel from '@/shared/models/user_model';
import { usePeopleSummary } from '@/composables/usePeopleSummary';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import GroupsCards from '@/components/groups/cards.vue';
import BatchBar from '@/components/common/batch_bar.vue';
import BatchSelectButton from '@/components/common/batch_select_button.vue';

const { embedded = false, scope = 'all_groups' } = defineProps({
  embedded: { type: Boolean, default: false },
  scope: {
    type: String,
    default: 'all_groups',
    validator: value => ['all_groups', 'direct'].includes(value)
  }
});

const { t } = useI18n();
const router = useRouter();
const isDirect = computed(() => scope === 'direct');
const { setRecentlyOnlineCount, cachedPeople, cachedTotal, setCachedPeople } = usePeopleSummary(scope);
const people = ref(cachedPeople.value);
const total = ref(cachedTotal.value);
const isLoading = ref(cachedPeople.value.length === 0);
const loadingMore = ref(false);
const query = ref('');
const limit = 30;

const {
  selectionMode,
  effectiveCount,
  allPageSelected,
  somePageSelected,
  isSelected,
  toggle,
  togglePage,
  toggleSelecting,
  clear,
  selectedIds
} = useBatchSelection({
  items: people,
  total: computed(() => people.value.length),
  filterParams: computed(() => null),
  scopeKey: computed(() => scope),
  idParamKey: 'user_ids',
  excludedParamKey: 'excluded_user_ids'
});

async function fetchPeople({ reset = true } = {}) {
  if (reset) {
    isLoading.value = true;
  } else {
    loadingMore.value = true;
  }

  try {
    const offset = reset ? 0 : people.value.length;
    const response = await Records.remote.get('memberships/people', {
      q: (query.value || '').trim() || undefined,
      direct: isDirect.value ? 1 : undefined,
      offset,
      limit
    });
    const nextUsers = (response.users || []).map(attrs => new UserModel(attrs));
    people.value = reset ? nextUsers : people.value.concat(nextUsers);
    total.value = response.total || 0;
    if (reset && !(query.value || '').trim()) {
      setCachedPeople(nextUsers, total.value);
    }
    setRecentlyOnlineCount(response.recently_online_count);
  } finally {
    isLoading.value = false;
    loadingMore.value = false;
  }
}

const debouncedFetch = debounce(() => {
  clear();
  fetchPeople({ reset: true });
}, 250);
watch(query, () => debouncedFetch());

function profileUrl(user) {
  return LmoUrlService.route({ model: user });
}

function startDirectThread() {
  const ids = Array.from(selectedIds.value);
  if (ids.length === 0) { return; }
  const nextQuery = ids.length === 1
    ? { user_id: String(ids[0]) }
    : { user_ids: ids.join(',') };
  clear();
  router.push({ path: '/d/new', query: nextQuery });
}

function onKeydown(event) {
  if (event.key === 'Escape' && selectionMode.value) {
    clear();
  }
}

function titleVisible(visible) {
  EventBus.$emit('content-title-visible', visible);
}

onMounted(() => {
  window.addEventListener('keydown', onKeydown);
  if (!embedded) {
    EventBus.$emit('content-title-visible', false);
    EventBus.$emit('currentComponent', {
      titleKey: 'dashboard_cards.people',
      page: 'dashboardPeoplePage',
      group: null
    });
  }
  fetchPeople({ reset: true });
});

onBeforeUnmount(() => {
  window.removeEventListener('keydown', onKeydown);
});
</script>

<template lang="pug">
component(:is="embedded ? 'div' : 'v-main'")
  component(:is="embedded ? 'div' : 'v-container'" :class="embedded ? 'dashboard-people-page pt-2' : 'dashboard-people-page max-width-1024 px-2 px-sm-4'")
    template(v-if="!embedded")
      h1.text-headline-large.my-4(tabindex="-1" v-intersect="{handler: titleVisible}") {{ t('dashboard_page.dashboard') }}
      groups-cards

    .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pb-3(
      :class="{ 'list-toolbar--selecting': selectionMode }"
    )
      batch-bar(
        v-if="selectionMode"
        prefix="people-batch-bar"
        :count="effectiveCount"
        :all-selected="allPageSelected"
        :indeterminate="somePageSelected"
        @toggle-all="togglePage"
        @clear="clear"
      )
        v-btn.people-batch-bar__direct(
          size="small"
          variant="text"
          color="primary"
          :disabled="effectiveCount === 0"
          @click="startDirectThread"
        )
          common-icon.mr-1(name="mdi-forum-outline" size="small" color="currentColor")
          span {{ t('dashboard_cards.direct_thread') }}

      template(v-else)
        .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2.flex-grow-1
          batch-select-button.dashboard-people-page__select-toggle(
            v-if="people.length > 0"
            @click="toggleSelecting"
          )
          v-text-field.dashboard-people-page__search.flex-grow-1(
            v-model="query"
            :prepend-inner-icon="mdiMagnify"
            :placeholder="t('dashboard_cards.search_people')"
            variant="outlined"
            density="compact"
            clearable
            hide-details
          )

    v-card(v-if="isLoading && people.length === 0" variant="flat")
      loading

    v-card(v-else-if="people.length > 0" variant="flat")
      v-list.py-0(lines="two")
        v-list-item.dashboard-people-page__person(
          v-for="person in people"
          :key="person.id"
          :to="selectionMode ? undefined : profileUrl(person)"
          :link="true"
          :class="{ 'dashboard-people-page__person--selected': isSelected(person), 'dashboard-people-page__person--selecting': selectionMode }"
          @click="selectionMode && toggle(person, $event)"
        )
          template(#prepend)
            .dashboard-people-page__prepend(
              role="button"
              tabindex="0"
              :aria-label="t('batch_people.select_person')"
              :aria-pressed="isSelected(person)"
              @click.prevent.stop="toggle(person, $event)"
              @keydown.enter.prevent.stop="toggle(person, $event)"
              @keydown.space.prevent.stop="toggle(person, $event)"
            )
              v-checkbox-btn.dashboard-people-page__checkbox(
                v-if="selectionMode"
                inline
                density="comfortable"
                :model-value="isSelected(person)"
                readonly
                tabindex="-1"
              )
              template(v-else)
                .dashboard-people-page__avatar-wrap
                  user-avatar(:user="person" :size="36" no-link)
                .dashboard-people-page__hover-check(aria-hidden="true")
                  v-checkbox-btn(inline density="comfortable" :model-value="false" readonly tabindex="-1")
          v-list-item-title
            span.text-high-emphasis {{ person.name }}
          v-list-item-subtitle(v-if="person.lastSeenAt")
            span {{ t('common.action.last_seen') }}
            | &nbsp;
            time-ago(:date="person.lastSeenAt")

      .d-flex.justify-center.pa-3(v-if="people.length < total")
        v-btn(
          variant="tonal"
          color="primary"
          :loading="loadingMore"
          @click="fetchPeople({ reset: false })"
        ) {{ t('common.action.load_more') }}

    v-card(v-else variant="flat")
      v-card-text.text-center.text-medium-emphasis {{ t('dashboard_cards.no_people_found') }}
</template>

<style>
.dashboard-people-page__person {
  border-bottom: 1px solid rgba(var(--v-border-color), 0.08);
  padding-top: 10px !important;
  padding-bottom: 10px !important;
}

.dashboard-people-page__person:last-child {
  border-bottom: none;
}

.dashboard-people-page__person .v-list-item__prepend {
  align-self: flex-start;
  padding-top: 2px;
}

.dashboard-people-page__person .v-list-item__prepend > .v-list-item__spacer {
  width: 16px;
}

.dashboard-people-page__person--selected {
  background-color: rgba(var(--v-theme-primary), 0.08);
}

.dashboard-people-page__person--selecting a {
  pointer-events: none;
}

.dashboard-people-page__prepend {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  cursor: pointer;
}

.dashboard-people-page__hover-check {
  display: none;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

@media (hover: hover) {
  .dashboard-people-page__person:hover .dashboard-people-page__avatar-wrap,
  .dashboard-people-page__prepend:hover .dashboard-people-page__avatar-wrap,
  .dashboard-people-page__prepend:focus-visible .dashboard-people-page__avatar-wrap {
    display: none;
  }

  .dashboard-people-page__person:hover .dashboard-people-page__hover-check,
  .dashboard-people-page__prepend:hover .dashboard-people-page__hover-check,
  .dashboard-people-page__prepend:focus-visible .dashboard-people-page__hover-check {
    display: flex;
  }
}

@media (max-width: 599.98px) {
  .dashboard-people-page__person {
    padding-inline: 12px !important;
  }

  .dashboard-people-page__person .v-list-item__prepend > .v-list-item__spacer {
    width: 12px;
  }
}
</style>
