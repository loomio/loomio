<script setup lang="js">
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import PollAbility from '@/shared/abilities/poll_ability';
import LmoUrlService from '@/shared/services/lmo_url_service';
import CommonIcon from '@/components/common/icon.vue';
import { debounce } from 'lodash-es';
import { computed, onMounted, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute, useRouter } from 'vue-router';

const { poll } = defineProps({ poll: Object });
const { t } = useI18n();
const route = useRoute();
const router = useRouter();
const limit = 25;
const page = ref(Math.max(1, parseInt(route.query.page, 10) || 1));
const name = ref(route.query.name || '');
const voteFilter = ref(route.query.poll_option_id ? Number(route.query.poll_option_id) : (route.query.stance_filter || 'all'));
const voters = ref([]);
const meta = ref(null);
const loading = ref(false);
let fetchSequence = 0;
const canView = !poll.anonymous || PollAbility.canViewAnonymousVoters(poll);
const canExport = computed(() => Boolean(PollAbility.canExport?.(poll)));
const totalPages = computed(() => Math.max(1, Math.ceil((meta.value?.total || 0) / limit)));
const rangeFirst = computed(() => meta.value?.total ? (page.value - 1) * limit + 1 : 0);
const rangeLast = computed(() => Math.min(page.value * limit, meta.value?.total || 0));
const canFilterVotes = computed(() => !poll.anonymous || Boolean(meta.value?.participation_status_visible));
const showWeightColumn = computed(() => {
  if (!poll.weightedVoting) { return false; }
  if (!poll.anonymous) { return true; }
  return Boolean(meta.value?.show_voter_weights) || voters.value.some(voter => voter.weight != null);
});
const hasSummary = computed(() => meta.value?.vote_count_eligible != null);
const hasWeightedSummary = computed(() => poll.weightedVoting && meta.value?.vote_weight_eligible != null);

const pollOptionItems = computed(() => {
  const items = [
    { title: t('poll_common_votes_panel.all_voters'), value: 'all' },
    { title: t('poll_receipts_page.voted'), value: 'cast' },
    { title: t('poll_receipts_page.not_voted'), value: 'uncast' }
  ];
  return !poll.anonymous && poll.showResults()
    ? items.concat(poll.pollOptions().map(option => ({ title: option.optionName(), value: option.id })))
    : items;
});

function exportUrl(ext) {
  return LmoUrlService.poll(poll, { export: 1 }, { action: 'export', ext, absolute: true });
}

function shownChoices(voter) {
  const choices = Object.entries(voter.option_scores || {}).map(([id, score]) => ({
    option: poll.pollOptions().find(option => option.id === Number(id)),
    score,
    rank: poll.pollType === 'ranked_choice' ? poll.choiceCountMin - score + 1 : null
  })).filter(choice => choice.option && (choice.score > 0 || poll.pollType === 'score'));
  return poll.pollType === 'ranked_choice'
    ? choices.sort((a, b) => a.rank - b.rank)
    : choices.sort((a, b) => b.score - a.score);
}

function voteLabel(voter) {
  if (!voter.vote_cast) { return t('poll_receipts_page.not_voted'); }
  if (!poll.showResults() || !poll.config().has_options) { return t('poll_receipts_page.voted'); }
  const choices = shownChoices(voter);
  if (!choices.length) { return t('poll_common_form.none_of_the_above'); }
  return choices.map(choice => {
    const name = choice.rank ? `${choice.rank}. ${choice.option.optionName()}` : choice.option.optionName();
    // Meeting scores are 2 for yes and 1 for "if need be", not point values.
    if (poll.pollType === 'meeting') { return choice.score === 1 ? `${name} (${t('poll_meeting_vote_form.if_need_be')})` : name; }
    return poll.hasVariableScore() && poll.pollType !== 'ranked_choice' ? `${name} (${choice.score})` : name;
  }).join(', ');
}

async function fetchVotes() {
  const sequence = ++fetchSequence;
  const params = { limit, offset: (page.value - 1) * limit };
  if (name.value) { params.name = name.value; }
  if (!poll.anonymous && typeof voteFilter.value === 'number') {
    params.poll_option_id = voteFilter.value;
  }
  if ((voteFilter.value === 'cast' || voteFilter.value === 'uncast') && (!poll.anonymous || meta.value?.participation_status_visible || route.query.stance_filter)) {
    params.stance_filter = voteFilter.value;
  }
  loading.value = true;
  try {
    const data = await Records.fetch({ path: `polls/${poll.id}/votes`, params });
    if (sequence !== fetchSequence) { return; }
    if (page.value > Math.max(1, Math.ceil(data.meta.total / limit))) {
      page.value = Math.max(1, Math.ceil(data.meta.total / limit));
      return;
    }
    voters.value = data.voters;
    meta.value = data.meta;
  } catch (error) {
    if (sequence === fetchSequence) { EventBus.$emit('pageError', error); }
  } finally {
    if (sequence === fetchSequence) { loading.value = false; }
  }
}

const fetchDebounced = debounce(fetchVotes, 100);
onMounted(() => { if (canView) { fetchVotes(); } });

// Build the whole query from current state. Both watchers can run in one flush
// before the router updates route.query, so neither may copy our keys from it.
function replaceQuery() {
  router.replace({ query: {
    ...route.query,
    page: page.value === 1 ? undefined : page.value,
    name: name.value || undefined,
    stance_filter: canFilterVotes.value && typeof voteFilter.value === 'string' && voteFilter.value !== 'all' ? voteFilter.value : undefined,
    poll_option_id: !poll.anonymous && typeof voteFilter.value === 'number' ? voteFilter.value : undefined
  } });
}

watch(page, () => {
  replaceQuery();
  if (canView) { fetchVotes(); }
});

watch([name, voteFilter], () => {
  if (page.value !== 1) {
    page.value = 1;
    return;
  }
  replaceQuery();
  if (canView) { fetchDebounced(); }
});
</script>

<template lang="pug">
.poll-common-votes-panel#votes
  p.text-medium-emphasis.my-4(v-if="!canView") {{ t('poll_common_votes_panel.participation_records_restricted') }}
  .votes-content(v-else="")
    p.text-medium-emphasis.my-3(v-if="poll.anonymous && meta?.participation_status_visible") {{ t('poll_receipts_page.participation_records_explanation') }}
    p.text-medium-emphasis.my-3(v-else-if="poll.anonymous && meta") {{ t(poll.weightedVoting ? 'poll_receipts_page.participation_status_and_weights_require_min_votes' : 'poll_receipts_page.participation_status_requires_min_votes', { count: meta.participation_status_votes_required }) }}
    p.text-medium-emphasis.my-3(v-if="meta?.show_voter_email") {{ t('poll_receipts_page.email_addresses_only_for_group_admins') }}
    v-sheet.poll-common-votes-panel__summary.rounded.pa-3.my-3(v-if="hasSummary" border)
      .d-flex.flex-wrap.align-center.justify-space-between.ga-3
        .d-flex.flex-column.ga-1
          .poll-common-votes-panel__voter-totals.text-body-medium
            strong {{ t('poll_common_votes_panel.voters_summary_label') }}
            span.ml-2 {{ t('poll_common_votes_panel.issued_cast_uncast', { issued: meta.vote_count_eligible, cast: meta.vote_count_cast, uncast: meta.vote_count_uncast }) }}
          .poll-common-votes-panel__weight-totals.text-body-medium(v-if="hasWeightedSummary")
            strong {{ t('poll_common_votes_panel.vote_weight_summary_label') }}
            span.ml-2 {{ t('poll_common_votes_panel.issued_cast_uncast', { issued: meta.vote_weight_eligible, cast: meta.vote_weight_cast, uncast: meta.vote_weight_uncast }) }}
            span.text-medium-emphasis.ml-2(v-if="meta.vote_weight_none_of_the_above != null") {{ t('poll_common_votes_panel.none_of_the_above_weight', { weight: meta.vote_weight_none_of_the_above }) }}
          .poll-common-votes-panel__late-voters.text-body-small.text-medium-emphasis(v-if="meta.late_voters_count > 0")
            | {{ t('poll_common_votes_panel.added_after_open_count', { count: meta.late_voters_count }) }}
        .poll-common-votes-panel__exports.d-flex.flex-wrap.align-center.ga-2(v-if="canExport")
          v-btn.poll-common-votes-panel__export-xlsx(variant="tonal" size="small" :href="exportUrl('xlsx')") {{ t('poll_common.export_xlsx') }}
          v-btn.poll-common-votes-panel__export-csv(variant="tonal" size="small" :href="exportUrl('csv')") {{ t('poll_common.export_csv') }}
          v-btn.poll-common-votes-panel__export-blt(v-if="poll.pollType === 'stv'" variant="tonal" size="small" :href="exportUrl('blt')") {{ t('poll_common.export_blt') }}
          help-link.poll-common-votes-panel__audit-help(path="user_manual/polls/auditing_results") {{ t('poll_common_votes_panel.how_to_audit_results') }}
    .d-flex.flex-wrap.ga-2.my-3
      v-select.poll-common-votes-panel__filter(v-if="canFilterVotes" :items="pollOptionItems" :label="t(poll.anonymous ? 'poll_receipts_page.vote_cast' : 'common.option')" v-model="voteFilter" density="compact" hide-details)
      v-text-field.poll-common-votes-panel__search(v-model="name" :label="t('poll_common_votes_panel.name_or_username')" density="compact" hide-details clearable)
    .poll-common-votes-panel__table-wrap(v-if="meta")
      v-table(density="compact")
        thead
          tr
            th
            th {{ t('poll_receipts_page.voter_name') }}
            th(v-if="meta?.show_voter_email") {{ t('poll_receipts_page.voter_email') }}
            th(v-if="!poll.anonymous || meta?.participation_status_visible") {{ t(poll.anonymous ? 'poll_receipts_page.vote_cast' : 'poll_common_votes_panel.stance') }}
            th(v-if="showWeightColumn") {{ t('poll_common_votes_panel.vote_weight_column') }}
            th(v-if="meta?.show_voter_details") {{ t('poll_receipts_page.member_since') }}
            th(v-if="meta?.show_voter_details") {{ t('poll_receipts_page.invited_by') }}
            th(v-if="meta?.show_voter_details") {{ t('poll_receipts_page.invited_on') }}
        tbody
          tr(v-for="voter in voters" :key="voter.voter_id")
            td
              v-avatar(:image="voter.voter_thumb_url" :size="24")
                span(v-if="!voter.voter_thumb_url") {{ voter.voter_avatar_initials }}
            td {{ voter.voter_name }}
            td(v-if="meta?.show_voter_email") {{ voter.voter_email }}
            td(v-if="poll.anonymous && meta?.participation_status_visible")
              common-icon(:name="voter.vote_cast ? 'mdi-check' : 'mdi-close'" :color="voter.vote_cast ? 'success' : 'error'" size="small" :aria-label="t(voter.vote_cast ? 'poll_receipts_page.voted' : 'poll_receipts_page.not_voted')")
            td(v-if="!poll.anonymous") {{ voteLabel(voter) }}
            td(v-if="showWeightColumn") {{ voter.weight }}
            td(v-if="meta?.show_voter_details") {{ voter.member_since }}
            td(v-if="meta?.show_voter_details") {{ voter.inviter_name }}
            td(v-if="meta?.show_voter_details")
              span {{ voter.invited_on }}
              v-chip.poll-common-votes-panel__late-badge.ml-2(v-if="voter.added_after_open" size="x-small" variant="tonal" label) {{ t('poll_common_votes_panel.added_after_open') }}
    progress.poll-common-votes-panel__loading(v-if="loading" :aria-label="t('common.action.loading')")
    p.text-medium-emphasis.my-4(v-if="!loading && meta && meta.total === 0") {{ t('common.no_results_found') }}
    .d-flex.align-center.justify-space-between.flex-wrap.ga-2.mt-4(v-if="meta && meta.total > 0")
      span.text-medium-emphasis {{ t('poll_common_form.voter_page_count', { first: rangeFirst, last: rangeLast, total: meta.total }) }}
      v-pagination.poll-common-votes-panel__pagination(v-if="totalPages > 1" v-model="page" :length="totalPages")
</template>

<style scoped>
.poll-common-votes-panel__filter { max-width: 240px; }
.poll-common-votes-panel__search { max-width: 280px; }
.poll-common-votes-panel__table-wrap { overflow-x: auto; }
.poll-common-votes-panel__loading { width: 100%; }
.poll-common-votes-panel__pagination { width: auto; margin-left: auto; }
</style>
