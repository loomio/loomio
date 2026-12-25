<script lang="js">
import Session  from '@/shared/services/session';
import Records  from '@/shared/services/records';
import PollCommonChartMeeting from '@/components/poll/common/chart/meeting';
import PollCommonChartTable from '@/components/poll/common/chart/table';
import PollStvChartPanel from '@/components/poll/stv/chart_panel';
import PollEventAttendance from '@/components/poll/event/attendance.vue';
import { useI18n } from 'vue-i18n';

export default {
  setup() {
    const { t } = useI18n();
    return { t };
  },
  components: {
    PollEventAttendance,
    PollCommonChartTable,
    PollCommonChartMeeting,
    PollStvChartPanel,
  },

  props: {
    poll: Object,
    hideVoters: Boolean
  },

  data() {
    return { votersByOptionId: {}, chartMetric: null };
  },

  computed: {
    participationWeighted() {
      return this.poll.weightedVoting && !['votes', 'vote_count', 'unweighted_score'].includes(this.chartMetric);
    },
    participationPct() {
      if (!this.poll.weightedVoting || this.participationWeighted) return this.poll.participationPct;
      return this.poll.voteCountEligible > 0 ? Math.floor(this.poll.voteCountCast / this.poll.voteCountEligible * 100) : 0;
    },
    participationKey() {
      if (!this.participationWeighted) return 'poll_common_percent_voted.pct_participation';
      if (this.poll.voteWeightCast != null && this.poll.voteWeightEligible != null) {
        return 'poll_common_percent_voted.pct_vote_weight_participation_totals';
      }
      return 'poll_common_percent_voted.pct_vote_weight_participation';
    },
    participationArgs() {
      return {
        num: this.poll.voteCountCast,
        total: this.poll.voteCountEligible,
        pct: this.participationPct,
        weight_cast: this.poll.voteWeightCast,
        weight_eligible: this.poll.voteWeightEligible
      };
    },
    quorumRequirementKey() {
      const prefix = this.poll.quorumOperator === 'gt' ? 'more_than_pct' : 'pct';
      return this.poll.weightedVoting
        ? `poll_common_percent_voted.${prefix}_of_eligible_vote_weight_must_participate`
        : `poll_common_percent_voted.${prefix}_of_eligible_voters_must_participate`;
    }
  },

  methods: {
    voteShareRequirementText(option) {
      const requirement = this.t(option.test_requirement_key, {percent: option.test_percent, name: option.name});
      const excluded = option.test_excluded_names || [];
      return excluded.length
        ? this.t('poll_option_form.requirement_excluding', {requirement, excluded: excluded.join(', ')})
        : requirement;
    }
  },

  created() {
    if (this.poll.pollType !== 'event' && Session.isSignedIn() && (!this.hideVoters || this.poll.chartType == 'grid')) {
      Records.fetch({path: "polls/"+this.poll.id+"/voters"})
    }
  }
};

</script>

<template lang="pug">
.poll-common-chart-panel.mt-8
  template(v-if="!poll.showResults()")
    v-alert.poll-common-action-panel__results-hidden-until-closed.my-2(
      v-if='!!poll.closingAt && poll.hideResults == "until_closed" && !poll.anonymous'
      density="compact"
      variant="tonal"
      type="info"
    )
      span(v-t="{path: 'poll_common_action_panel.results_hidden_until_closed', args: {poll_type: poll.pollType}}" )
    v-alert.poll-common-action-panel__results-hidden-until-vote.my-2(
      v-if='!!poll.closingAt && !poll.iHaveVoted() && poll.hideResults == "until_vote"'
      density="compact"
      variant="tonal"
      type="info"
    )
      span(v-t="'poll_common_action_panel.results_hidden_until_vote'")
  template(v-else)
    v-alert.poll-common-chart-panel__requirements.mb-4(v-if="poll.quorumPct || poll.results.some(r => r.test_operator)" color="info" variant="tonal")
      p(v-if="poll.pollType == 'proposal'" v-t="'poll_common_action_panel.for_this_proposal_to_pass'")
      p(v-else v-t="{path: 'poll_common_action_panel.for_this_poll_type_to_be_valid', args: {poll_type: poll.translatedPollType()}}")
      ul(style="list-style-type: none; padding-left: 0;")
        li.text-medium-emphasis.d-flex.align-center(v-if="poll.quorumPct")
          common-icon.mr-1(
            :name="poll.quorumReached ? 'mdiCheckboxMarkedOutline' : 'mdiCheckboxBlankOutline'"
            :color="poll.quorumReached ? 'success' : (poll.isClosed() ? 'error' : undefined)"
          )
          span {{ t(quorumRequirementKey, {pct: poll.quorumPct}) }}
        li.text-medium-emphasis.d-flex.align-center(v-for="option in poll.results.filter(option => option.test_operator)")
          common-icon.mr-1(
            :name="option.test_result ? 'mdiCheckboxMarkedOutline' : 'mdiCheckboxBlankOutline'"
            :color="option.test_result ? 'success' : (poll.isClosed() ? 'error' : undefined)"
          )
          span {{ voteShareRequirementText(option) }}
    template(v-if="poll.config().has_options")
      poll-event-attendance(v-if="poll.pollType === 'event'" :poll="poll" :hide-voters="hideVoters")
      poll-stv-chart-panel(v-else-if="poll.pollType == 'stv'" :poll="poll")
      template(v-else-if="poll.chartType != 'grid'")
        v-alert.poll-common-chart-panel__variable-vote-weights.mb-4(
          v-if="poll.weightedVoting"
          density="compact"
          variant="tonal"
          type="info"
        )
          span {{ $t('poll_common_action_panel.votes_have_different_weights') }}
          help-link.ml-1(path="user_manual/polls/weighted_voting")
        poll-common-chart-table(:poll="poll" :hide-voters="hideVoters" @metric-change="chartMetric = $event")
      poll-common-chart-meeting(v-else :poll="poll")

  p.text-medium-emphasis.my-2(v-if="poll.closingAt && !['count', 'event'].includes(poll.pollType) && participationPct != null")
    span {{ t(participationKey, participationArgs) }}
</template>
