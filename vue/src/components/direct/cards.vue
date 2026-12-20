<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import Records from '@/shared/services/records';
import { usePendingPolls } from '@/composables/usePendingPolls';
import { usePeopleSummary } from '@/composables/usePeopleSummary';
import { useCalendarSummary } from '@/composables/useCalendarSummary';
import { useTasks } from '@/composables/useTasks';
import SectionCards from '@/components/common/section_cards.vue';
import SectionCard from '@/components/common/section_card.vue';

const { t } = useI18n();
const route = useRoute();
const router = useRouter();
const { loadPendingPolls, findPendingPolls } = usePendingPolls();
const { loadPeopleSummary, recentlyOnlineCount } = usePeopleSummary('direct');
const { loadCalendarSummary, getUpcomingCount } = useCalendarSummary();
const { loadDirectTasks, directTaskIds } = useTasks();

loadPendingPolls();
loadPeopleSummary();
loadCalendarSummary('direct');
loadDirectTasks();

const activeSection = computed(() => {
  const path = route?.path || '';
  if (path.startsWith('/direct/polls')) { return 'polls'; }
  if (path.startsWith('/direct/people')) { return 'people'; }
  if (path.startsWith('/direct/calendar')) { return 'calendar'; }
  if (path.startsWith('/direct/tasks')) { return 'tasks'; }
  return 'threads';
});

function go(path) {
  router.push(path);
}

const unreadCount = computed(() => {
  const recentCutoff = unreadCutoffDate();
  return Records.topics.collection
    .chain()
    .find({ groupId: null, discardedAt: null, lastActivityAt: { $gt: recentCutoff } })
    .where(topic => topic.isUnread())
    .data().length;
});

const pendingPollsCount = computed(() => findPendingPolls().filter(poll => !poll.groupId).length);
const openPollsCount = computed(() => {
  const cachedOpen = Records.polls.collection
    .chain()
    .find({ groupId: null, discardedAt: null, closedAt: null })
    .data().length;
  return Math.max(cachedOpen, pendingPollsCount.value);
});

const upcomingEventsCount = computed(() => getUpcomingCount('direct'));
const showCalendar = computed(() => (upcomingEventsCount.value || 0) > 0 || activeSection.value === 'calendar');

const incompleteTasksCount = computed(() => (
  directTaskIds.value.length > 0 ? Records.tasks.find(directTaskIds.value).filter(task => !task.doneAt && !task.dismissedAt).length : 0
));
const showTasks = computed(() => directTaskIds.value.length > 0 || activeSection.value === 'tasks');
</script>

<template lang="pug">
section-cards.direct-cards-wrap(list-class="direct-cards")
  section-card.direct-cards__card.direct-cards__threads(
    :class="{ 'direct-cards__card--active': activeSection === 'threads' }"
    :title="t('group_cards.threads')"
    icon="mdi-forum"
    to="/direct"
    :active="activeSection === 'threads'"
    :badge="unreadCount"
  )
    template(#subtitle)
      a.direct-cards__unread-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/direct?unread=1"
        @click.prevent.stop="go('/direct?unread=1')"
      ) {{ t('dashboard_cards.unread_count', { count: unreadCount }, unreadCount) }}

  section-card.direct-cards__card.direct-cards__polls(
    :class="{ 'direct-cards__card--active': activeSection === 'polls' }"
    :title="t('group_page.polls')"
    icon="mdi-poll"
    to="/direct/polls"
    :active="activeSection === 'polls'"
    :badge="pendingPollsCount"
    collapse="sm"
  )
    template(#subtitle)
      a.direct-cards__need-vote-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/direct/polls?status=vote"
        @click.prevent.stop="go('/direct/polls?status=vote')"
      ) {{ t('group_cards.need_vote_count', { count: pendingPollsCount }, pendingPollsCount) }}
      span.mx-1 ·
      a.direct-cards__open-polls-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/direct/polls?status=active"
        @click.prevent.stop="go('/direct/polls?status=active')"
      ) {{ t('group_cards.open_count', { count: openPollsCount }) }}

  section-card.direct-cards__card.direct-cards__people(
    :class="{ 'direct-cards__card--active': activeSection === 'people' }"
    :title="t('dashboard_cards.people')"
    icon="mdi-account-group"
    to="/direct/people"
    :active="activeSection === 'people'"
    :badge="recentlyOnlineCount || 0"
    collapse="md"
  )
    template(#subtitle)
      template(v-if="recentlyOnlineCount !== null") {{ t('dashboard_cards.recently_online_count', { count: recentlyOnlineCount }, recentlyOnlineCount) }}
      template(v-else) {{ t('dashboard_cards.recently_online') }}

  section-card.direct-cards__card.direct-cards__calendar(
    v-if="showCalendar"
    :class="{ 'direct-cards__card--active': activeSection === 'calendar' }"
    :title="t('calendar.calendar')"
    icon="mdi-calendar"
    to="/direct/calendar"
    :active="activeSection === 'calendar'"
    :badge="upcomingEventsCount || 0"
    collapse="lg"
  )
    template(#subtitle)
      template(v-if="upcomingEventsCount !== null") {{ t('calendar.upcoming_events_count', { count: upcomingEventsCount }, upcomingEventsCount) }}
      template(v-else) {{ t('calendar.events_and_deadlines') }}

  section-card.direct-cards__card.direct-cards__tasks(
    v-if="showTasks"
    :class="{ 'direct-cards__card--active': activeSection === 'tasks' }"
    :title="t('tasks.tasks')"
    icon="mdi-checkbox-marked-outline"
    to="/direct/tasks"
    :active="activeSection === 'tasks'"
    :badge="incompleteTasksCount"
    collapse="always"
  )
    template(#subtitle)
      a.direct-cards__todo-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        href="/direct/tasks?status=todo"
        @click.prevent.stop="go('/direct/tasks?status=todo')"
      ) {{ t('dashboard_cards.tasks_todo_count', { count: incompleteTasksCount }, incompleteTasksCount) }}
</template>
