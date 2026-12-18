<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';
import { unreadCutoffDate } from '@/shared/helpers/unread_cutoff.mjs';
import Records from '@/shared/services/records';
import { usePendingPolls } from '@/composables/usePendingPolls';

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
.direct-cards-wrap.my-4
  .direct-cards.d-flex.flex-nowrap.align-stretch.ga-2
    v-card.direct-cards__card.direct-cards__threads(
      variant="tonal"
      :color="activeSection === 'threads' ? 'primary' : undefined"
      :class="{ 'direct-cards__card--active': activeSection === 'threads' }"
      :active="false"
      to="/direct"
      :aria-label="t('group_cards.threads')"
    )
      .direct-cards__inner
        common-icon(name="mdi-forum")
        .direct-cards__label
          .text-title-small.text-truncate {{ t('group_cards.threads') }}
          .text-body-small.text-medium-emphasis.text-truncate
            a.direct-cards__unread-link.text-decoration-none.underline-on-hover.text-medium-emphasis(
              href="/direct?unread=1"
              @click.prevent.stop="go('/direct?unread=1')"
            ) {{ t('dashboard_cards.unread_count', { count: unreadCount }, unreadCount) }}

    v-card.direct-cards__card.direct-cards__polls(
      variant="tonal"
      :color="activeSection === 'polls' ? 'primary' : undefined"
      :class="{ 'direct-cards__card--active': activeSection === 'polls' }"
      :active="false"
      to="/direct/polls"
      :aria-label="t('group_page.polls')"
    )
      .direct-cards__inner
        common-icon(name="mdi-poll")
        .direct-cards__label
          .text-title-small.text-truncate {{ t('group_page.polls') }}
          .text-body-small.text-medium-emphasis.text-truncate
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

<style scoped>
.direct-cards__card {
  flex: 1 1 0;
  min-width: 0;
  min-height: 58px;
  display: flex;
  align-items: center;
}

.direct-cards__inner {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  width: 100%;
  min-width: 0;
}

.direct-cards__label {
  min-width: 0;
  flex: 1 1 auto;
}
</style>
