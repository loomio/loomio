<script setup>
import { computed, onScopeDispose, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { debounce } from 'lodash-es';
import Records from '@/shared/services/records';

const { poll, hideVoters = false } = defineProps({ poll: Object, hideVoters: Boolean });
const { t } = useI18n();
const crowds = ref({});
const limit = 50;
let revision = 0;
const labels = { agree: 'calendar.going', abstain: 'calendar.maybe', disagree: 'calendar.not_attending' };

const currentPoll = computed(() => Records.polls?.find?.(poll.id) || poll);
const results = computed(() => currentPoll.value.results || []);
const rows = computed(() => Object.keys(labels).map(icon => results.value.find(row => row.icon === icon)).filter(Boolean));
const noResponse = computed(() => results.value.find(row => row.id === -1)?.vote_count || 0);
const showResults = computed(() => currentPoll.value.showResults());

const stanceSignature = computed(() => {
  if (!Records.stances?.collection) { return ''; }
  return Records.stances.collection
    .chain()
    .find({ pollId: poll.id })
    .data()
    .map(stance => `${stance.id}:${stance.updatedAt}:${stance.castAt}`)
    .join(',');
});

const crowdTrigger = computed(() => [
  poll.id,
  showResults.value,
  hideVoters,
  rows.value.map(row => `${row.id}:${row.vote_count}`).join(','),
  stanceSignature.value
].join('|'));

const visibleRows = computed(() => rows.value.map(row => ({
  ...row, crowd: crowds.value[row.id] || { voters: [], loading: false, error: false }
})));

async function loadMore(row, currentRevision = revision) {
  const crowd = crowds.value[row.id];
  if (!crowd || crowd.loading || hideVoters || !showResults.value) return;
  crowd.loading = true;
  crowd.error = false;
  try {
    const data = await Records.fetch({path: `polls/${poll.id}/votes`, params: {
      poll_option_id: row.id, limit, offset: crowd.voters.length
    }});
    if (currentRevision !== revision || !showResults.value) return;
    // The endpoint omits choices if results become hidden while loading.
    const voters = data.voters.filter(voter => voter.vote_cast && Number((voter.option_scores || {})[row.id]) > 0);
    const known = new Set(crowd.voters.map(voter => voter.voter_id));
    crowd.voters.push(...voters.filter(voter => !known.has(voter.voter_id)));
  } catch {
    if (currentRevision === revision) crowd.error = true;
  } finally {
    if (currentRevision === revision) crowd.loading = false;
  }
}

const loadCrowds = debounce(currentRevision => {
  rows.value.filter(row => row.vote_count > 0).forEach(row => loadMore(row, currentRevision));
}, 100);

watch(crowdTrigger, () => {
  revision += 1;
  crowds.value = Object.fromEntries(rows.value.map(row => [row.id, {voters: [], loading: false, error: false}]));
  if (!hideVoters && showResults.value) loadCrowds(revision);
}, { immediate: true });

onScopeDispose(() => { revision += 1; loadCrowds.cancel(); });
</script>

<template lang="pug">
section.poll-event-attendance(v-if="showResults" :aria-label="t('calendar.attendance')")
  .poll-event-attendance__crowds
    section.poll-event-attendance__group(
      v-for="row in visibleRows"
      :key="row.id"
      :class="`poll-event-attendance__group--${row.icon}`"
      :style="{ 'border-top-color': row.color }"
    )
      h3.text-title-medium.mb-3.d-flex.align-center.ga-2
        span {{ t(labels[row.icon]) }}
        span.poll-event-attendance__count.text-medium-emphasis {{ row.vote_count }}
      .poll-event-attendance__avatars(v-if="!hideVoters" :aria-busy="row.crowd.loading")
        v-tooltip(v-for="voter in row.crowd.voters" :key="voter.voter_id" :text="voter.voter_name")
          template(#activator="{ props }")
            v-avatar(
              v-bind="props"
              :image="voter.voter_thumb_url"
              :size="36"
              :aria-label="voter.voter_name"
              :title="voter.voter_name"
              role="img"
              tabindex="0"
              color="surface-variant"
            )
              span.text-label-small(v-if="!voter.voter_thumb_url") {{ voter.voter_avatar_initials }}
      p.text-body-small.mt-2(v-if="row.crowd.error" role="alert") {{ t('calendar.load_attendance_error') }}
      v-btn.poll-event-attendance__more.mt-2(
        v-if="!hideVoters && row.vote_count > row.crowd.voters.length"
        variant="text"
        size="small"
        :loading="row.crowd.loading"
        @click="loadMore(row)"
      ) {{ t('calendar.show_more') }} · {{ row.vote_count - row.crowd.voters.length }}
  p.poll-event-attendance__no-response.text-body-small.text-medium-emphasis.mt-4 {{ t('calendar.no_response') }}: {{ noResponse }}
</template>

<style scoped>
.poll-event-attendance__crowds {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 16px;
}
.poll-event-attendance__group {
  border-top: 3px solid;
  padding-top: 12px;
}
.poll-event-attendance__count {
  font-variant-numeric: tabular-nums;
}
.poll-event-attendance__avatars {
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
}
@media (max-width: 599px) {
  .poll-event-attendance__crowds { grid-template-columns: minmax(0, 1fr); }
}
</style>
