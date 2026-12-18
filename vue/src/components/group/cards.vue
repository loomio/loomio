<script setup lang="js">
import { computed, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import EventBus from '@/shared/services/event_bus';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import GroupAbility from '@/shared/abilities/group_ability';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import { useBookmarks } from '@/composables/useBookmarks';
import { usePendingPolls } from '@/composables/usePendingPolls';
import { useTasks } from '@/composables/useTasks';
import { useFilesSummary } from '@/composables/useFilesSummary';
import { useCalendarSummary } from '@/composables/useCalendarSummary';
import SectionCards from '@/components/common/section_cards.vue';
import SectionCard from '@/components/common/section_card.vue';

const { group } = defineProps({ group: Object });
const { t } = useI18n();
const route = useRoute();
const router = useRouter();
const isSignedIn = computed(() => Session.isSignedIn());
const isMember = computed(() => (
  isSignedIn.value && Boolean(group) && typeof group.membersInclude === 'function' && group.membersInclude(Session.user())
));

const { loadBookmarks } = useBookmarks();
const { loadPendingPolls, findPendingPolls } = usePendingPolls();
const { loadTasks, taskIds } = useTasks();
const { loadFilesSummary, getFilesCount } = useFilesSummary();
const { loadCalendarSummary, getUpcomingCount } = useCalendarSummary();

if (isSignedIn.value && Records.bookmarks?.fetch) { loadBookmarks(); }
if (isSignedIn.value && Records.polls?.fetch) { loadPendingPolls(); }
if (isSignedIn.value && Records.tasks?.remote?.fetch) { loadTasks(); }

watch(() => [group?.id, group?.calendarEnabled, isMember.value], ([id, calEnabled, member]) => {
  if (isSignedIn.value && id) { loadFilesSummary(id); }
  if (isSignedIn.value && id && calEnabled && member) { loadCalendarSummary(id); }
}, { immediate: true });

const filesCount = computed(() => getFilesCount(group?.id));
const upcomingEventsCount = computed(() => getUpcomingCount(group?.id));

const canAddMembers = computed(() => GroupAbility.canAddMembers(group));
const highlightInvite = computed(() => canAddMembers.value && (group.membershipsCount || 0) < 3);

const basePath = computed(() => (group.handle ? `/${group.handle}` : `/g/${group.key}`));
const threadsRoute = computed(() => basePath.value);
const membersRoute = computed(() => `${basePath.value}/members`);
const pollsRoute = computed(() => `${basePath.value}/polls`);
const tasksRoute = computed(() => `${basePath.value}/tasks`);
const calendarRoute = computed(() => `${basePath.value}/calendar`);
const filesRoute = computed(() => `${basePath.value}/files`);
const bookmarksRoute = computed(() => `${basePath.value}/bookmarks`);
const settingsRoute = computed(() => `${basePath.value}/settings`);

const hasSettingsActions = computed(() => (
  isSignedIn.value && Boolean(group) && (
    GroupAbility.canUpdate(group) ||
    (typeof group.membersInclude === 'function' && group.membersInclude(Session.user()))
  )
));

const activeSection = computed(() => {
  const segments = (route?.path || '').split('/').filter(Boolean);
  if (segments.includes('members')) { return 'members'; }
  if (segments.includes('polls')) { return 'polls'; }
  if (segments.includes('tasks')) { return 'tasks'; }
  if (segments.includes('calendar')) { return 'calendar'; }
  if (segments.includes('files')) { return 'files'; }
  if (segments.includes('bookmarks')) { return 'bookmarks'; }
  if (segments.includes('settings') || segments.includes('stats') || segments.includes('participation_report') ||
      segments.includes('membership_requests') || segments.includes('emails') || segments.includes('tags')) { return 'settings'; }
  return 'threads';
});

const recentTopics = computed(() => {
  if (!Records.topics?.collection) { return []; }
  const recentCutoff = unreadCutoffDate();
  return Records.topics.collection
    .chain()
    .find({ groupId: group.id, discardedAt: null, lastActivityAt: { $gt: recentCutoff } })
    .data();
});
const recentThreadsCount = computed(() => recentTopics.value.length);
const unreadThreadsCount = computed(() => recentTopics.value.filter(topic => topic.isUnread()).length);
const membersSubtitle = computed(() => {
  const membersCount = group.membershipsCount || 0;
  return t('group_cards.members_count', { count: membersCount }, membersCount);
});
const votesNeededCount = computed(() => (
  isSignedIn.value && Records.polls?.collection
    ? findPendingPolls().filter(poll => poll.groupId === group.id).length
    : 0
));
const openPollsCount = computed(() => Math.max(group.activePollsCount || 0, votesNeededCount.value));

function groupIdForTask(task) {
  const record = task?.record?.();
  if (!record) { return null; }
  if (record.isA?.('group')) { return record.id; }
  const topic = typeof record.topic === 'function' ? record.topic() : (record.topicId ? Records.topics?.find?.(record.topicId) : null);
  return topic?.groupId || record.groupId || null;
}

const incompleteTasksCount = computed(() => {
  if (!isSignedIn.value || !Records.tasks?.find || taskIds.value.length === 0) { return 0; }
  return Records.tasks.find(taskIds.value).filter(task => !task.doneAt && !task.dismissedAt && groupIdForTask(task) === group.id).length;
});

const bookmarksCount = computed(() => {
  if (!isSignedIn.value || !Records.bookmarks?.find) { return 0; }
  return Records.bookmarks.find({ userId: Session.userId, discardedAt: null })
    .filter(b => b.groupId === group.id).length;
});

function go(path) {
  router.push(path);
}

function invite() {
  const allowed = Session.user().emailInvitationsAllowed() || group.emailInvitationsAllowed();
  const component = allowed ? 'GroupInvitationForm' : 'GroupShareableLinkForm';
  EventBus.$emit('openModal', { component, props: { group } });
}
</script>

<template lang="pug">
section-cards.group-cards-wrap(list-class="group-cards")
  section-card.group-cards__card.group-cards__threads.group-page-discussions-tab(
    :class="{ 'group-cards__card--active': activeSection === 'threads' }"
    :title="t('group_cards.threads')"
    icon="mdi-forum"
    :to="threadsRoute"
    :active="activeSection === 'threads'"
    :badge="unreadThreadsCount"
  )
    template(#subtitle)
      a.group-cards__recent-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        :href="threadsRoute"
        @click.prevent.stop="go(threadsRoute)"
      ) {{ t('group_cards.recent_count', { count: recentThreadsCount }) }}
      span.mx-1 ·
      a.group-cards__unread-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        :href="threadsRoute + '?unread=1'"
        @click.prevent.stop="go(threadsRoute + '?unread=1')"
      ) {{ t('dashboard_cards.unread_count', { count: unreadThreadsCount }) }}

  section-card.group-cards__card.group-cards__polls.group-page-polls-tab(
    :class="{ 'group-cards__card--active': activeSection === 'polls' }"
    :title="t('group_page.polls')"
    icon="mdi-poll"
    :to="pollsRoute"
    :active="activeSection === 'polls'"
    :badge="votesNeededCount"
    collapse="sm"
  )
    template(#subtitle)
      a.group-cards__need-vote-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        :href="pollsRoute + '?status=vote'"
        @click.prevent.stop="go(pollsRoute + '?status=vote')"
      ) {{ t('group_cards.need_vote_count', { count: votesNeededCount }, votesNeededCount) }}
      span.mx-1 ·
      a.group-cards__open-polls-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        :href="pollsRoute + '?status=active'"
        @click.prevent.stop="go(pollsRoute + '?status=active')"
      ) {{ t('group_cards.open_count', { count: openPollsCount }) }}

  section-card.group-cards__card.group-cards__members.group-page-members-tab(
    :class="{ 'group-cards__card--active': activeSection === 'members' }"
    :title="t('group_page.members')"
    icon="mdi-account-group"
    :to="membersRoute"
    :active="activeSection === 'members'"
    collapse="md"
  )
    template(#subtitle)
      span(v-if="membersSubtitle") {{ membersSubtitle }}
      template(v-if="canAddMembers")
        span.mx-1(v-if="membersSubtitle") ·
        a.group-cards__invite.text-decoration-none.underline-on-hover(
          href="#"
          :class="highlightInvite ? 'text-primary font-weight-medium' : 'text-medium-emphasis'"
          @click.prevent.stop="invite"
        ) {{ t('common.action.invite') }}

  section-card.group-cards__card.group-cards__calendar.group-page-calendar-tab(
    v-if="isMember && group.calendarEnabled"
    :class="{ 'group-cards__card--active': activeSection === 'calendar' }"
    :title="t('calendar.calendar')"
    icon="mdi-calendar"
    :to="calendarRoute"
    :active="activeSection === 'calendar'"
    :badge="upcomingEventsCount || 0"
    collapse="lg"
  )
    template(#subtitle)
      template(v-if="upcomingEventsCount !== null") {{ t('calendar.upcoming_events_count', { count: upcomingEventsCount }, upcomingEventsCount) }}
      template(v-else) {{ t('calendar.events_and_deadlines') }}

  section-card.group-cards__card.group-cards__files.group-page-files-tab(
    :class="{ 'group-cards__card--active': activeSection === 'files' }"
    :title="t('group_page.files')"
    icon="mdi-file"
    :to="filesRoute"
    :active="activeSection === 'files'"
    collapse="always"
  )
    template(#subtitle v-if="filesCount !== null") {{ t('group_cards.files_count', { count: filesCount }, filesCount) }}

  section-card.group-cards__card.group-cards__tasks(
    v-if="isSignedIn && group.tasksEnabled !== false"
    :class="{ 'group-cards__card--active': activeSection === 'tasks' }"
    :title="t('tasks.tasks')"
    icon="mdi-checkbox-marked-outline"
    :to="tasksRoute"
    :active="activeSection === 'tasks'"
    :badge="incompleteTasksCount"
    collapse="always"
  )
    template(#subtitle)
      a.group-cards__todo-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
        :href="tasksRoute + '?status=todo'"
        @click.prevent.stop="go(tasksRoute + '?status=todo')"
      ) {{ t('dashboard_cards.tasks_todo_count', { count: incompleteTasksCount }, incompleteTasksCount) }}

  section-card.group-cards__card.group-cards__bookmarks(
    v-if="isMember"
    :class="{ 'group-cards__card--active': activeSection === 'bookmarks' }"
    :title="t('bookmarks.bookmarks')"
    icon="mdi-bookmark-outline"
    :to="bookmarksRoute"
    :active="activeSection === 'bookmarks'"
    :badge="bookmarksCount"
    collapse="always"
  )
    template(#subtitle) {{ t('dashboard_cards.bookmarks_saved_count', { count: bookmarksCount }, bookmarksCount) }}

  section-card.group-cards__card.group-cards__settings(
    v-if="hasSettingsActions"
    :class="{ 'group-cards__card--active': activeSection === 'settings' }"
    :title="t('common.settings')"
    icon="mdi-cog"
    :to="settingsRoute"
    :active="activeSection === 'settings'"
    collapse="always"
  )
    template(#subtitle) {{ t('group_settings_panel.subtitle') }}
</template>
