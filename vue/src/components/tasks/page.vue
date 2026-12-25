<script setup lang="js">
import { ref, computed, watch, onMounted, onUnmounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { debounce, groupBy } from 'lodash-es';
import { mdiMagnify } from '@mdi/js';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import LmoUrlService from '@/shared/services/lmo_url_service';
import TaskAbility from '@/shared/abilities/task_ability';
import { taskRecordTitle } from '@/shared/helpers/task_record_title.mjs';
import { useTasks } from '@/composables/useTasks';
import TagsFilterMenu from '@/components/tags/filter_menu.vue';
import SubgroupsFilterMenu from '@/components/group/subgroups_filter_menu.vue';
import GroupsCards from '@/components/groups/cards.vue';

const { embedded = false, scope = 'all_groups' } = defineProps({
  embedded: { type: Boolean, default: false },
  scope: {
    type: String,
    default: 'all_groups',
    validator: value => ['group', 'all_groups', 'direct'].includes(value)
  }
});

const route = useRoute();
const router = useRouter();
const { t } = useI18n();
const { loadTasks, taskIds, loadDirectTasks, directTaskIds } = useTasks();

const isDirect = computed(() => scope === 'direct');
const group = computed(() => (
  route.params.key ? Records.groups.fuzzyFind(route.params.key) : null
));

const isLoading = ref(true);
const groupTaskIds = ref([]);
const scopedTaskIds = ref([]);
let fetchSeq = 0;
const memberMenuOpen = ref(false);
const memberSearch = ref('');
const memberOptions = ref([]);
const loadingMembers = ref(false);
const selectedAssignee = ref(null);

const statusFilter = computed({
  get: () => (['todo', 'done', 'dismissed', 'all'].includes(route.query?.status) ? route.query.status : 'todo'),
  set: (val) => {
    const query = { ...route.query };
    if (val === 'todo') { delete query.status; } else { query.status = val; }
    router.replace({ query });
  }
});
const personalScope = computed({
  get: () => (!group.value && !isDirect.value && ['authored', 'all'].includes(route.query?.scope) ? route.query.scope : 'assigned'),
  set: (val) => {
    const query = { ...route.query };
    if (val === 'assigned') { delete query.scope; } else { query.scope = val; }
    router.replace({ query });
  }
});
const assigneeId = computed({
  get: () => {
    if (!group.value) { return null; }
    const raw = route.query?.user_id;
    if (!raw) { return null; }
    if (raw === 'me') { return Session.userId; }
    const num = parseInt(raw, 10);
    return Number.isFinite(num) ? num : null;
  },
  set: (val) => {
    const query = { ...route.query };
    if (!val) { delete query.user_id; } else { query.user_id = String(val); }
    router.replace({ query });
  }
});
const subgroupsFilter = computed({
  get: () => (group.value && group.value.subgroupsCount > 0 && ['mine', 'all'].includes(route.query?.subgroups) ? route.query.subgroups : null),
  set: (val) => {
    const query = { ...route.query };
    if (!val) { delete query.subgroups; } else { query.subgroups = val; }
    router.replace({ query });
  }
});
const selectedTag = ref(null);
const searchQuery = ref('');
const recentlyToggledIds = ref(new Set());
const fadingOutIds = ref(new Set());
const removalTimers = new Map();

function clearRemovalTimer(taskId) {
  const timers = removalTimers.get(taskId);
  if (!timers) { return; }
  clearTimeout(timers.fade);
  clearTimeout(timers.remove);
  removalTimers.delete(taskId);
}

function clearAllRemovalTimers() {
  for (const taskId of [...removalTimers.keys()]) {
    clearRemovalTimer(taskId);
  }
  recentlyToggledIds.value = new Set();
  fadingOutIds.value = new Set();
}

function matchesStatusFilter(task) {
  if (statusFilter.value === 'todo') { return !task.doneAt && !task.dismissedAt; }
  if (statusFilter.value === 'done') { return Boolean(task.doneAt); }
  if (statusFilter.value === 'dismissed') { return Boolean(task.dismissedAt); }
  return true;
}

function scheduleRemovalIfFilteredOut(task) {
  clearRemovalTimer(task.id);

  if (matchesStatusFilter(task)) {
    const nextRecent = new Set(recentlyToggledIds.value);
    nextRecent.delete(task.id);
    recentlyToggledIds.value = nextRecent;
    const nextFading = new Set(fadingOutIds.value);
    nextFading.delete(task.id);
    fadingOutIds.value = nextFading;
    return;
  }

  const nextRecent = new Set(recentlyToggledIds.value);
  nextRecent.add(task.id);
  recentlyToggledIds.value = nextRecent;

  const fade = setTimeout(() => {
    const nextFading = new Set(fadingOutIds.value);
    nextFading.add(task.id);
    fadingOutIds.value = nextFading;
  }, 700);

  const remove = setTimeout(() => {
    removalTimers.delete(task.id);
    const nextFading = new Set(fadingOutIds.value);
    nextFading.delete(task.id);
    fadingOutIds.value = nextFading;
    const nextRecentAfter = new Set(recentlyToggledIds.value);
    nextRecentAfter.delete(task.id);
    recentlyToggledIds.value = nextRecentAfter;
  }, 1050);

  removalTimers.set(task.id, { fade, remove });
}

watch([statusFilter, personalScope, assigneeId, subgroupsFilter, selectedTag, searchQuery, () => group.value?.id], clearAllRemovalTimers);

onUnmounted(clearAllRemovalTimers);

function fetchCurrentTasks() {
  const seq = ++fetchSeq;
  if (group.value) {
    const params = { group_id: group.value.id };
    if (assigneeId.value) { params.user_id = assigneeId.value; }
    if (subgroupsFilter.value) { params.subgroups = subgroupsFilter.value; }
    isLoading.value = groupTaskIds.value.length === 0;
    Records.tasks.fetch({ params }).then(data => {
      if (seq !== fetchSeq) { return; }
      groupTaskIds.value = (data?.tasks || []).map(t => t.id);
    }).finally(() => {
      if (seq === fetchSeq) { isLoading.value = false; }
    });
  } else if (isDirect.value) {
    isLoading.value = directTaskIds.value.length === 0;
    loadDirectTasks({ force: true }).finally(() => {
      if (seq === fetchSeq) { isLoading.value = false; }
    });
  } else if (personalScope.value === 'assigned') {
    isLoading.value = taskIds.value.length === 0;
    loadTasks().finally(() => {
      if (seq === fetchSeq) { isLoading.value = false; }
    });
  } else {
    scopedTaskIds.value = [];
    isLoading.value = true;
    Records.tasks.fetch({ params: { scope: personalScope.value } }).then(data => {
      if (seq !== fetchSeq) { return; }
      scopedTaskIds.value = (data?.tasks || []).map(t => t.id);
    }).finally(() => {
      if (seq === fetchSeq) { isLoading.value = false; }
    });
  }
}

const fetchGroupMembers = debounce((q = '') => {
  if (!group.value) { return; }
  loadingMembers.value = true;
  Records.memberships.fetch({
    params: {
      group_id: group.value.id,
      q: q.trim() || undefined,
      per: 15
    }
  }).then(data => {
    memberOptions.value = (data?.users || [])
      .filter(u => u.id !== Session.userId)
      .map(u => Records.users.find(u.id))
      .filter(Boolean);
  }).finally(() => {
    loadingMembers.value = false;
  });
}, 250);

watch(memberMenuOpen, isOpen => {
  if (isOpen && group.value) {
    fetchGroupMembers(memberSearch.value || '');
  } else if (!isOpen) {
    memberSearch.value = '';
  }
});

watch(memberSearch, val => {
  if (memberMenuOpen.value) { fetchGroupMembers(val || ''); }
});

watch([() => group.value?.id, () => scope, personalScope, assigneeId, subgroupsFilter], fetchCurrentTasks);

onMounted(() => {
  EventBus.$emit('content-title-visible', false);
  fetchCurrentTasks();
});

function selectAssignee(user) {
  selectedAssignee.value = user || null;
  assigneeId.value = user ? user.id : null;
  memberMenuOpen.value = false;
}

const assigneeLabel = computed(() => {
  if (!assigneeId.value) { return t('tasks.assigned_anyone'); }
  if (assigneeId.value === Session.userId) { return t('tasks.assigned_me'); }
  if (selectedAssignee.value?.id === assigneeId.value) { return selectedAssignee.value.name; }
  const cached = Records.users.find(assigneeId.value);
  return cached?.name || t('tasks.assigned_me');
});

function topicForRecord(record) {
  if (!record) { return null; }
  if (typeof record.topic === 'function') { return record.topic(); }
  if (record.topicId) { return Records.topics.find(record.topicId); }
  return null;
}

function groupForRecord(record) {
  if (!record) { return null; }
  if (record.isA?.('group')) { return record; }
  const topic = topicForRecord(record);
  if (topic && typeof topic.group === 'function') { return topic.group(); }
  if (typeof record.group === 'function') { return record.group(); }
  return null;
}

function tagsForRecord(record) {
  const topic = topicForRecord(record);
  return topic?.tags || [];
}

function taskUrlFor(record) {
  if (!record) { return '/groups'; }
  const base = LmoUrlService.route({ model: record });
  return record.isA?.('discussion') ? `${base}/0` : base;
}

const allTasks = computed(() => {
  const ids = group.value
    ? groupTaskIds.value
    : (isDirect.value
      ? directTaskIds.value
      : (personalScope.value === 'assigned' ? taskIds.value : scopedTaskIds.value));
  if (ids.length === 0) { return []; }
  return Records.tasks.find(ids).filter(task => task.record() != null);
});

const filteredTasks = computed(() => {
  const q = (searchQuery.value || '').trim().toLowerCase();

  return allTasks.value.filter(task => {
    const keepVisible = recentlyToggledIds.value.has(task.id);
    if (!keepVisible && statusFilter.value === 'todo' && (task.doneAt || task.dismissedAt)) { return false; }
    if (!keepVisible && statusFilter.value === 'done' && !task.doneAt) { return false; }
    if (!keepVisible && statusFilter.value === 'dismissed' && !task.dismissedAt) { return false; }

    const record = task.record();
    if (selectedTag.value && !tagsForRecord(record).includes(selectedTag.value)) {
      return false;
    }

    if (q) {
      const title = (taskRecordTitle(record) || '').toLowerCase();
      const groupName = (groupForRecord(record)?.name || '').toLowerCase();
      const name = (task.name || '').toLowerCase();
      if (!name.includes(q) && !title.includes(q) && !groupName.includes(q)) {
        return false;
      }
    }

    return true;
  });
});

const progressByRecord = computed(() => {
  const counts = new Map();
  for (const task of allTasks.value) {
    const key = `${task.recordType}:${task.recordId}`;
    const entry = counts.get(key) || { done: 0, total: 0 };
    if (!task.dismissedAt) {
      entry.total += 1;
      if (task.doneAt) { entry.done += 1; }
    }
    counts.set(key, entry);
  }
  return counts;
});

const groupedEntries = computed(() => {
  const grouped = groupBy(filteredTasks.value, task => `${task.recordType}:${task.recordId}`);
  return Object.entries(grouped).map(([key, tasks]) => {
    const record = tasks[0].record();
    const progress = progressByRecord.value.get(key) || { done: 0, total: 0 };
    return {
      key,
      record,
      title: taskRecordTitle(record),
      url: taskUrlFor(record),
      group: groupForRecord(record),
      doneCount: progress.done,
      totalCount: progress.total,
      tasks
    };
  });
});

const statusLabel = computed(() => {
  if (statusFilter.value === 'done') { return t('tasks.status_done'); }
  if (statusFilter.value === 'dismissed') { return t('tasks.status_dismissed'); }
  if (statusFilter.value === 'all') { return t('discussions_panel.all'); }
  return t('tasks.status_todo');
});

const personalScopeLabel = computed(() => {
  if (personalScope.value === 'authored') { return t('tasks.from_my_posts'); }
  if (personalScope.value === 'all') { return t('tasks.assigned_or_from_my_posts'); }
  return t('tasks.assigned_me');
});

const personalScopeHint = computed(() => {
  if (personalScope.value === 'authored') { return t('tasks.scope_hint_from_my_posts'); }
  if (personalScope.value === 'all') { return t('tasks.scope_hint_all'); }
  return t('tasks.scope_hint_assigned');
});

const emptyTasksMessage = computed(() => {
  if (!group.value && !isDirect.value) {
    if (personalScope.value === 'authored') { return t('tasks.no_tasks_from_my_posts'); }
    if (personalScope.value === 'all') { return t('tasks.no_tasks_assigned_or_from_my_posts'); }
  }
  return t('tasks.no_tasks_assigned');
});

const hasActiveFilters = computed(() => (
  statusFilter.value !== 'todo' ||
  personalScope.value !== 'assigned' ||
  Boolean(assigneeId.value) ||
  Boolean(selectedTag.value) ||
  Boolean((searchQuery.value || '').trim())
));

function canUpdateTask(task) {
  const user = Session.user();
  if (!user?.id) { return false; }
  const mentioned = Array.isArray(task.assigneeIds) && task.assigneeIds.includes(user.id);
  return TaskAbility.canUpdate(task.record(), { mentioned });
}

function canEditRecord(record) {
  return Boolean(record && TaskAbility.canUpdateRecord(record));
}

function editRecord(record, fallbackUrl) {
  if (!record) { return; }
  if (record.isA?.('discussion')) {
    router.push(`/d/${record.key}/edit`);
  } else if (record.isA?.('poll')) {
    router.push(`/p/${record.key}/edit`);
  } else if (record.isA?.('comment')) {
    EventBus.$emit('openModal', {
      component: 'EditCommentForm',
      maxWidth: 800,
      props: { comment: record.clone() }
    });
  } else if (record.isA?.('group')) {
    const base = record.handle ? `/${record.handle}` : `/g/${record.key}`;
    router.push(`${base}/settings/profile`);
  } else {
    router.push(fallbackUrl);
  }
}

function toggleDone(task) {
  const promise = task.toggleDone();
  scheduleRemovalIfFilteredOut(task);
  return promise.catch(error => {
    scheduleRemovalIfFilteredOut(task);
    Flash.serverError(error);
  });
}

function dismissTask(task) {
  const promise = task.dismiss();
  scheduleRemovalIfFilteredOut(task);
  return promise.catch(error => {
    scheduleRemovalIfFilteredOut(task);
    Flash.serverError(error);
  });
}

function reopenTask(task) {
  return toggleDone(task);
}
</script>

<template lang="pug">
component(:is="embedded ? 'div' : 'v-main'")
  component(:is="embedded ? 'div' : 'v-container'" :class="embedded ? 'tasks-page pt-2' : 'dashboard-page max-width-1024 px-2 px-sm-4'")
    template(v-if="!embedded")
      h1.text-headline-large.my-4(tabindex="-1") {{ t('dashboard_cards.all_groups') }}
      groups-cards

    .d-flex.align-center.flex-wrap.ga-2.pt-4.pb-3
      subgroups-filter-menu(v-if="group" :group="group" :selected="subgroupsFilter" @select="subgroupsFilter = $event")
      v-menu
        template(#activator="{ props }")
          v-btn.tasks-page__status-filter.text-medium-emphasis(v-bind="props" variant="tonal")
            span {{ statusLabel }}
            common-icon(name="mdi-menu-down")
        v-list(density="compact")
          v-list-item(:active="statusFilter === 'todo'" @click="statusFilter = 'todo'")
            v-list-item-title {{ t('tasks.status_todo') }}
          v-list-item(:active="statusFilter === 'done'" @click="statusFilter = 'done'")
            v-list-item-title {{ t('tasks.status_done') }}
          v-list-item(:active="statusFilter === 'dismissed'" @click="statusFilter = 'dismissed'")
            v-list-item-title {{ t('tasks.status_dismissed') }}
          v-list-item(:active="statusFilter === 'all'" @click="statusFilter = 'all'")
            v-list-item-title {{ t('discussions_panel.all') }}

      v-menu(v-if="!group && !isDirect")
        template(#activator="{ props }")
          v-btn.tasks-page__scope-filter(
            v-bind="props"
            variant="tonal"
            :color="personalScope !== 'assigned' ? 'primary' : undefined"
            :class="{ 'text-medium-emphasis': personalScope === 'assigned' }"
          )
            span {{ personalScopeLabel }}
            common-icon(name="mdi-menu-down" color="currentColor")
        v-list(density="compact")
          v-list-item(:active="personalScope === 'assigned'" @click="personalScope = 'assigned'")
            v-list-item-title {{ t('tasks.assigned_me') }}
          v-list-item(:active="personalScope === 'authored'" @click="personalScope = 'authored'")
            v-list-item-title {{ t('tasks.from_my_posts') }}
          v-list-item(:active="personalScope === 'all'" @click="personalScope = 'all'")
            v-list-item-title {{ t('tasks.assigned_or_from_my_posts') }}

      v-menu(v-if="group" v-model="memberMenuOpen" :close-on-content-click="false")
        template(#activator="{ props }")
          v-btn.tasks-page__assignee-filter(
            v-bind="props"
            variant="tonal"
            :color="assigneeId ? 'primary' : undefined"
            :class="{ 'text-medium-emphasis': !assigneeId }"
          )
            span {{ assigneeLabel }}
            common-icon(name="mdi-menu-down" color="currentColor")
        v-card(min-width="240" max-width="320")
          .pa-2
            v-text-field(
              v-model="memberSearch"
              :placeholder="t('tasks.search_members')"
              :prepend-inner-icon="mdiMagnify"
              :loading="loadingMembers"
              density="compact"
              variant="outlined"
              hide-details
              clearable
            )
          v-list(density="compact" max-height="50vh")
            v-list-item(:active="!assigneeId" @click="selectAssignee(null)")
              v-list-item-title {{ t('tasks.assigned_anyone') }}
            v-list-item(:active="assigneeId === Session.userId" @click="selectAssignee({ id: Session.userId, name: t('tasks.assigned_me') })")
              v-list-item-title {{ t('tasks.assigned_me') }}
            template(v-if="memberOptions.length > 0")
              v-divider.my-1
              v-list-item(
                v-for="member in memberOptions"
                :key="member.id"
                slim
                :active="assigneeId === member.id"
                @click="selectAssignee(member)"
              )
                template(#prepend)
                  user-avatar.mr-2(:user="member" :size="24" no-link)
                v-list-item-title {{ member.name }}

      tags-filter-menu(:group="group" :selected-tag="selectedTag" @select="selectedTag = $event")

      v-spacer
      v-text-field.tasks-page__search(
        v-model="searchQuery"
        :prepend-inner-icon="mdiMagnify"
        :placeholder="t('tasks.search_tasks')"
        variant="outlined"
        density="compact"
        clearable
        hide-details
        style="max-width: 260px; min-width: 180px"
      )

    p.tasks-page__scope-hint.text-caption.text-medium-emphasis.pb-3.mb-0(v-if="!group && !isDirect") {{ personalScopeHint }}

    v-card(v-if="isLoading && allTasks.length === 0" variant="flat")
      loading

    .tasks-page__list(v-else-if="groupedEntries.length > 0")
      v-card.tasks-page__group.mb-4(
        v-for="entry in groupedEntries"
        :key="entry.key"
        variant="flat"
      )
        .d-flex.align-start.justify-space-between.ga-2.px-5.pt-4.pb-2
          div
            .text-caption.text-medium-emphasis.mb-1(v-if="(!group || subgroupsFilter) && entry.group && entry.group.name") {{ entry.group.name }}
            router-link.text-title-medium.text-high-emphasis.text-decoration-none.underline-on-hover(:to="entry.url") {{ entry.title }}
          .d-flex.align-center.ga-1.flex-shrink-0
            span.tasks-page__card-progress.text-caption.text-medium-emphasis(
              v-if="entry.totalCount > 0"
              :class="{ 'tasks-page__card-progress--complete': entry.doneCount === entry.totalCount }"
              :title="t('tasks.progress_label', { done: entry.doneCount, total: entry.totalCount })"
            )
              common-icon.mr-1(name="mdi-checkbox-marked-outline" size="14" color="currentColor")
              | {{ entry.doneCount }}/{{ entry.totalCount }}
            v-btn.tasks-page__edit-source(
              v-if="canEditRecord(entry.record)"
              icon
              size="small"
              variant="text"
              :title="t('common.action.edit')"
              :aria-label="t('common.action.edit')"
              @click="editRecord(entry.record, entry.url)"
            )
              common-icon(name="mdi-pencil" size="small")
        v-list.px-2.pb-2(density="comfortable")
          v-list-item.tasks-page__item(
            v-for="task in entry.tasks"
            :key="task.id"
            :class="{ 'tasks-page__item--fading': fadingOutIds.has(task.id) }"
          )
            template(#prepend)
              .tasks-page__dismissed-icon.mr-2(v-if="task.dismissedAt" :title="t('tasks.status_dismissed')")
                common-icon(name="mdi-minus-box-outline")
              v-checkbox-btn.mr-2(
                v-else
                :model-value="Boolean(task.doneAt)"
                :disabled="Boolean(task.processing) || !canUpdateTask(task)"
                @update:model-value="toggleDone(task)"
              )
            v-list-item-title.text-body-medium.text-wrap
              router-link.text-decoration-none.underline-on-hover(
                :to="entry.url"
                :class="(task.doneAt || task.dismissedAt) ? 'text-decoration-line-through text-medium-emphasis' : 'text-high-emphasis'"
              ) {{ task.name }}
            template(#append v-if="canUpdateTask(task) && (!task.doneAt || task.dismissedAt)")
              v-btn.tasks-page__restore(
                v-if="task.dismissedAt"
                icon
                size="small"
                variant="text"
                :disabled="Boolean(task.processing)"
                :title="t('common.action.restore')"
                :aria-label="t('common.action.restore')"
                @click="reopenTask(task)"
              )
                common-icon(name="mdi-restore" size="small")
              v-btn.tasks-page__dismiss(
                v-else
                icon
                size="small"
                variant="text"
                :disabled="Boolean(task.processing)"
                :title="t('common.action.dismiss')"
                :aria-label="t('common.action.dismiss')"
                @click="dismissTask(task)"
              )
                common-icon(name="mdi-close" size="small")

    v-card(v-else variant="flat")
      v-card-text.text-center.text-medium-emphasis.pa-6
        template(v-if="allTasks.length === 0") {{ emptyTasksMessage }}
        template(v-else-if="hasActiveFilters") {{ t('tasks.no_matching_tasks') }}
        template(v-else) {{ t('tasks.no_open_tasks') }}
</template>

<style>
.tasks-page__card-progress {
  display: inline-flex;
  align-items: center;
  padding: 2px 6px;
}

.tasks-page__card-progress--complete {
  color: rgb(var(--v-theme-success)) !important;
}

.tasks-page__dismissed-icon {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
}

.tasks-page__item {
  transition: opacity 0.35s ease;
}

.tasks-page__item--fading {
  opacity: 0;
  pointer-events: none;
}
</style>
