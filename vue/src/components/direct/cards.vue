<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import Records from '@/shared/services/records';
import { usePendingPolls } from '@/composables/usePendingPolls';
import SectionCards from '@/components/common/section_cards.vue';
import SectionCard from '@/components/common/section_card.vue';

const { t } = useI18n();
const route = useRoute();
const router = useRouter();
const { loadPendingPolls, findPendingPolls } = usePendingPolls();

loadPendingPolls();

const activeSection = computed(() => {
  const path = route?.path || '';
  if (path.startsWith('/direct/polls')) { return 'polls'; }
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
</script>

<template lang="pug">
section-cards.direct-cards-wrap(list-class="direct-cards" :responsive="false")
  section-card.direct-cards__card.direct-cards__threads(
    :class="{ 'direct-cards__card--active': activeSection === 'threads' }"
    :title="t('group_cards.threads')"
    icon="mdi-forum"
    to="/direct"
    :active="activeSection === 'threads'"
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
</template>
