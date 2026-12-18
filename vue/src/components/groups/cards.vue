<script setup lang="js">
import { computed, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import { usePendingPolls } from '@/composables/usePendingPolls';
import { useBookmarks } from '@/composables/useBookmarks';
import { useTasks } from '@/composables/useTasks';
import { usePeopleSummary } from '@/composables/usePeopleSummary';
import { useFilesSummary } from '@/composables/useFilesSummary';
import { useCalendarSummary } from '@/composables/useCalendarSummary';
import SectionCards from '@/components/common/section_cards.vue';
import SectionCard from '@/components/common/section_card.vue';

const { t } = useI18n();
const route = useRoute();
const router = useRouter();
const { loadPendingPolls, findPendingPolls } = usePendingPolls();
const { loadBookmarks } = useBookmarks();
const { loadTasks, taskIds } = useTasks();
const { loadPeopleSummary, recentlyOnlineCount } = usePeopleSummary();
const { loadFilesSummary, getFilesCount } = useFilesSummary();
const { loadCalendarSummary, getUpcomingCount } = useCalendarSummary();

const userGroups = computed(() => Session.user().groups());
const hasCalendarEnabled = computed(() => userGroups.value.some(g => Boolean(g.calendarEnabled)));
const hasTasksEnabled = computed(() => userGroups.value.some(g => g.tasksEnabled !== false));

loadPendingPolls();
loadBookmarks();
watch(hasTasksEnabled, enabled => { if (enabled) { loadTasks(); } }, { immediate: true });
watch(hasCalendarEnabled, enabled => { if (enabled) { loadCalendarSummary(); } }, { immediate: true });
loadPeopleSummary();
loadFilesSummary();

const filesCount = computed(() => getFilesCount(null));
const upcomingEventsCount = computed(() => getUpcomingCount(null));

const activeSection = computed(() => {
  const path = route?.path || '';
  if (path.startsWith('/groups/polls')) { return 'polls'; }
  if (path.startsWith('/groups/members') || path.startsWith('/groups/people')) { return 'people'; }
  if (path.startsWith('/groups/tasks') || path.startsWith('/tasks')) { return 'tasks'; }
  if (path.startsWith('/groups/calendar')) { return 'calendar'; }
  if (path.startsWith('/groups/files')) { return 'files'; }
  if (path.startsWith('/groups/bookmarks') || path.startsWith('/bookmarks')) { return 'bookmarks'; }
  return 'threads';
});

function go(path) {
  router.push(path);
}

const unreadCounts = computed(() => {
  const counts = { total: 0 };
  const recentCutoff = unreadCutoffDate();
  Records.topics.collection
    .chain()
    .find({ groupId: { $ne: null }, discardedAt: null, lastActivityAt: { $gt: recentCutoff } })
    .where(topic => topic.isUnread())
    .data()
    .forEach(() => {
      counts.total += 1;
    });
  return counts;
});

const pendingPollsCount = computed(() => findPendingPolls().filter(poll => poll.groupId).length);
const openPollsCount = computed(() => {
  const fromGroups = Session.user().groups().reduce((sum, g) => sum + (g.activePollsCount || 0), 0);
  return Math.max(fromGroups, pendingPollsCount.value);
});
const incompleteTasksCount = computed(() => (
  taskIds.value.length > 0 ? Records.tasks.find(taskIds.value).filter(t => !t.doneAt && !t.dismissedAt).length : 0
));
const bookmarksCount = computed(() => Records.bookmarks.find({ userId: Session.userId, discardedAt: null }).length);
</script>

<template lang="pug">
section-cards.dashboard-cards-wrap(list-class="dashboard-cards")
  section-card.dashboard-cards__card.dashboard-cards__threads(
    :class="{ 'dashboard-cards__card--active': activeSection === 'threads' }"
    :title="t('group_cards.threads')"
    icon="mdi-forum"
    to="/groups"
    :active="activeSection === 'threads'"
    :badge="unreadCounts.total"
  )
    template(#subtitle)
      a.dashboard-cards__unread-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/groups?unread=1"
        @click.prevent.stop="go('/groups?unread=1')"
      ) {{ t('dashboard_cards.unread_count', { count: unreadCounts.total }, unreadCounts.total) }}

  section-card.dashboard-cards__card.dashboard-cards__polls(
    :class="{ 'dashboard-cards__card--active': activeSection === 'polls' }"
    :title="t('group_page.polls')"
    icon="mdi-poll"
    to="/groups/polls"
    :active="activeSection === 'polls'"
    :badge="pendingPollsCount"
    collapse="sm"
  )
    template(#subtitle)
      a.dashboard-cards__need-vote-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/groups/polls?status=vote"
        @click.prevent.stop="go('/groups/polls?status=vote')"
      ) {{ t('group_cards.need_vote_count', { count: pendingPollsCount }, pendingPollsCount) }}
      span.mx-1 ·
      a.dashboard-cards__open-polls-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/groups/polls?status=active"
        @click.prevent.stop="go('/groups/polls?status=active')"
      ) {{ t('group_cards.open_count', { count: openPollsCount }) }}

  section-card.dashboard-cards__card.dashboard-cards__people(
    :class="{ 'dashboard-cards__card--active': activeSection === 'people' }"
    :title="t('dashboard_cards.people')"
    icon="mdi-account-group"
    to="/groups/members"
    :active="activeSection === 'people'"
    :badge="recentlyOnlineCount || 0"
    collapse="md"
  )
    template(#subtitle)
      template(v-if="recentlyOnlineCount !== null") {{ t('dashboard_cards.recently_online_count', { count: recentlyOnlineCount }, recentlyOnlineCount) }}
      template(v-else) {{ t('dashboard_cards.recently_online') }}

  section-card.dashboard-cards__card.dashboard-cards__calendar(
    v-if="hasCalendarEnabled"
    :class="{ 'dashboard-cards__card--active': activeSection === 'calendar' }"
    :title="t('calendar.calendar')"
    icon="mdi-calendar"
    to="/groups/calendar"
    :active="activeSection === 'calendar'"
    :badge="upcomingEventsCount || 0"
    collapse="lg"
  )
    template(#subtitle)
      template(v-if="upcomingEventsCount !== null") {{ t('calendar.upcoming_events_count', { count: upcomingEventsCount }, upcomingEventsCount) }}
      template(v-else) {{ t('calendar.events_and_deadlines') }}

  section-card.dashboard-cards__card.dashboard-cards__files(
    :class="{ 'dashboard-cards__card--active': activeSection === 'files' }"
    :title="t('group_page.files')"
    icon="mdi-file"
    to="/groups/files"
    :active="activeSection === 'files'"
    collapse="always"
  )
    template(#subtitle v-if="filesCount !== null") {{ t('group_cards.files_count', { count: filesCount }, filesCount) }}

  section-card.dashboard-cards__card.dashboard-cards__tasks(
    v-if="hasTasksEnabled"
    :class="{ 'dashboard-cards__card--active': activeSection === 'tasks' }"
    :title="t('tasks.tasks')"
    icon="mdi-checkbox-marked-outline"
    to="/groups/tasks"
    :active="activeSection === 'tasks'"
    :badge="incompleteTasksCount"
    collapse="always"
  )
    template(#subtitle)
      a.dashboard-cards__todo-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/groups/tasks?status=todo"
        @click.prevent.stop="go('/groups/tasks?status=todo')"
      ) {{ t('dashboard_cards.tasks_todo_count', { count: incompleteTasksCount }, incompleteTasksCount) }}

  section-card.dashboard-cards__card.dashboard-cards__bookmarks(
    :class="{ 'dashboard-cards__card--active': activeSection === 'bookmarks' }"
    :title="t('bookmarks.bookmarks')"
    icon="mdi-bookmark-outline"
    to="/groups/bookmarks"
    :active="activeSection === 'bookmarks'"
    :badge="bookmarksCount"
    collapse="always"
  )
    template(#subtitle) {{ t('dashboard_cards.bookmarks_saved_count', { count: bookmarksCount }, bookmarksCount) }}
</template>
