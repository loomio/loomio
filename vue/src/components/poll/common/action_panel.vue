<script lang="js">
import AppConfig      from '@/shared/services/app_config';
import Session        from '@/shared/services/session';
import Records        from '@/shared/services/records';
import EventBus       from '@/shared/services/event_bus';
import PollAbility    from '@/shared/abilities/poll_ability';
import { watchEffect } from 'vue';
import { marked }     from 'marked';
import { exact }      from '@/shared/helpers/format_time';

export default
{
  props: {
    poll: Object,
    editStanceAction: Object
  },

  data() {
    return {
      stance: null
    };
  },

  created() {
    if (parseInt(this.$route.query.set_outcome) === this.poll.id) {
      EventBus.$emit('openModal', {
        component: 'PollCommonOutcomeModal',
        props: {
          outcome: Records.outcomes.build({pollId: this.poll.id})
        }
      });
    }

    if (parseInt(this.$route.query.change_vote) === this.poll.id) {
      EventBus.$emit('openModal', {
        component: 'PollCommonEditVoteModal',
        props: {
          stance: this.poll.myStance()
        }
      }
      );
    }

    EventBus.$on('deleteMyStance', pollId => {
      if (pollId === this.poll.id) {
        return this.stance = null;
      }
    });
    EventBus.$on('stanceSaved', this.handleStanceSaved);

    // Keep a clone of the voter's stance for the form, so live updates don't clobber edits in progress.
    watchEffect(() => {
      if (this.poll.anonymous) {
        if (this.poll.anonymousVoterEligible && !this.poll.anonymousBallotSubmitted && !this.stance) {
          this.stance = Records.stances.build({pollId: this.poll.id});
        }
        if (this.poll.anonymousBallotSubmitted) {
          this.stance = null;
        }
        return;
      }
      if (this.poll.myStance()) {
        // we have been issued a vote for this poll
        if (!this.stance) {
          // we have not made a clone yet. clone the vote for use in the form
          this.makeCloneStance();
        } else {
          // we've already made a clone, which may need replacing in these cases:
          // clone is not cast, but real is cast
          // clone is cast but the real is not
          // both are cast, but real is newer
          if (
            (!this.stance.castAt && this.poll.myStance().castAt) ||
            (this.stance.castAt  && !this.poll.myStance().castAt) ||
            (this.stance.castAt  && this.poll.myStance().castAt && this.stance.updatedAt < this.poll.myStance().updatedAt)
          ) {
            this.makeCloneStance();
          }
        }
      } else if (this.isUnopened && !this.stance) {
        // build a temporary stance so the vote form preview can render
        this.stance = Records.stances.build({pollId: this.poll.id});
      } else if (this.isPublicDemoPreview && !this.stance) {
        // build a temporary interactive stance for public demo showcase visitors
        const preview = Records.stances.build({pollId: this.poll.id});
        preview.demoPreview = true;
        this.stance = preview;
      } else if (this.stance?.demoPreview && !this.isPublicDemoPreview) {
        this.stance = null;
      }
    });
  },

  beforeUnmount() {
    EventBus.$off('stanceSaved', this.handleStanceSaved);
  },

  computed: {
    isScheduled() {
      return this.poll.isScheduled();
    },

    isDraft() {
      if (typeof this.poll.isDraft === 'function') { return this.poll.isDraft(); }
      const opened = typeof this.poll.isOpened === 'function' ? this.poll.isOpened() : Boolean(this.poll.openedAt);
      return !opened && !this.isScheduled && !this.poll.closedAt;
    },

    isUnopened() {
      if (typeof this.poll.isUnopened === 'function') { return this.poll.isUnopened(); }
      const opened = typeof this.poll.isOpened === 'function' ? this.poll.isOpened() : Boolean(this.poll.openedAt);
      return !opened && !this.poll.closedAt;
    },

    canManageVoters() {
      return !this.poll.discardedAt && !this.poll.isClosed() && PollAbility.canAddVoters(this.poll);
    },

    needsVoters() {
      return this.poll.isVotable() &&
        this.poll.voteCountEligible === 0 &&
        PollAbility.canAddVoters(this.poll);
    },

    isPublicDemoPreview() {
      return Boolean(
        this.poll.group()?.demoGroupPublic &&
        this.poll.isVotable() &&
        !this.poll.myStance() &&
        !this.poll.anonymous
      );
    },

    strippedReason() {
      if (!this.stance || this.stance.reason.length === 0) { return null };
      let html = '';
      if (this.stance.reasonFormat == 'md') {
        html = marked(this.stance.reason);
      } else {
        html = this.stance.reason
      }
      let doc = new DOMParser().parseFromString(html, 'text/html');
      return doc.body.textContent || "";
    }
  },

  watch: {
    'poll.anonymousBallotSubmitted'(submitted) {
      if (submitted) {
        this.stance = null;
      }
    }
  },

  methods: {
    exact,
    handleStanceSaved(pollId) {
      if (pollId === this.poll.id && this.poll.myStance()?.castAt) {
        this.makeCloneStance();
      }
    },
    makeCloneStance() {
      this.stance = this.poll.myStance().clone();
      if (this.$route.params.poll_option_id) {
        this.stance.choose(this.$route.params.poll_option_id);
      }
    },
    openManageVoters() {
      EventBus.$emit('openModal', {
        component: 'PollMembers',
        persistent: false,
        props: { poll: this.poll }
      });
    },
    openScheduleModal() {
      EventBus.$emit('openModal', {
        component: 'PollScheduleModal',
        persistent: false,
        props: { poll: this.poll }
      });
    }
  }
};

</script>

<template lang="pug">
.poll-common-action-panel(style="position: relative")
  v-alert.poll-common-action-panel__draft.my-4(
    v-if="isDraft"
    density="compact"
    variant="tonal"
    type="info"
  )
    .d-flex.flex-wrap.align-center.ga-2
      span {{ $t('poll_common_action_panel.voting_not_open_yet') }}
      v-spacer
      v-btn.poll-common-action-panel__add-voters(v-if="canManageVoters && poll.voteCountEligible === 0" variant="elevated" color="primary" size="small" @click="openManageVoters()")
        span {{ $t('poll_common_form.add_voters') }}
      v-btn.poll-common-action-panel__open-voting(v-else-if="canManageVoters" variant="elevated" color="primary" size="small" @click="openScheduleModal()")
        span {{ $t('poll_common_form.open_voting') }}
  v-alert.poll-common-action-panel__scheduled.my-4(
    v-if="isScheduled"
    density="compact"
    variant="tonal"
    type="info"
  )
    .d-flex.flex-wrap.align-center.ga-2
      span {{ $t('poll_common_action_panel.voting_opens_at', {poll_type: poll.translatedPollType(), time: exact(poll.openingAt)}) }}
      v-spacer
      v-btn.poll-common-action-panel__schedule(v-if="canManageVoters" variant="tonal" color="primary" size="small" @click="openScheduleModal()")
        span {{ $t('poll_common_form.open_and_close') }}
  v-alert.poll-common-action-panel__anonymous-closed-message.my-4(
    v-if="poll.anonymous && poll.isClosed()"
    density="compact"
    variant="tonal"
    type="info"
  )
    span(v-t="'poll_common_action_panel.anonymous'")
  template(v-if="poll.isVotable() || isUnopened")
    v-alert.poll-common-action-panel__anonymous-message.my-4(
      v-if='poll.anonymous && (stance || poll.anonymousBallotSubmitted) && !isUnopened'
      density="compact"
      variant="tonal"
      type="warning"
    )
      span(v-t="'poll_common_action_panel.anonymous_voting_participant_notice'")
    v-alert.poll-common-action-panel__anonymous-message.my-4(
      v-else-if='poll.anonymous && !isUnopened'
      density="compact"
      variant="tonal"
      type="info"
    )
      span(v-t="'poll_common_action_panel.anonymous_votes_are_stored_separately_from_voter_identities'")
    .poll-common-vote-form(
      v-if="stance && !stance.castAt && !poll.anonymousBallotSubmitted"
      :class="{'poll-common-vote-form--preview': isUnopened}"
      :style="isUnopened ? 'position: relative' : ''"
    )
      h3.text-title-large.py-3.text-high-emphasis(v-if="!isUnopened" v-t="'poll_common.have_your_say'")
      poll-common-directive(:stance='stance' name='vote-form' :key="poll.id")
      v-overlay(v-if="isUnopened" contained model-value persistent opacity="0.25")

    v-alert.poll-common-action-panel__no-voters.my-4(
      v-if="needsVoters"
      color="warning"
      variant="tonal"
    )
      .d-flex.flex-wrap.align-center.ga-3
        span(v-t="{path: 'poll_common_action_panel.no_voters_yet', args: {poll_type: poll.translatedPollType()}}")
        v-spacer
        v-btn.poll-common-action-panel__manage-voters(variant="tonal" color="primary" size="small" @click="openManageVoters")
          span(v-t="'poll_common_form.manage_voters'")

    .poll-common-unable-to-vote(v-if='!stance && !isUnopened && !poll.anonymousBallotSubmitted && !needsVoters')
      v-alert.my-4(
        color="warning"
        variant="tonal"
      )
        span(v-t="{path: 'poll_common_action_panel.unable_to_vote', args: {poll_type: poll.translatedPollType()}}")

  v-alert.poll-common-action-panel__recorded.my-4(
    v-if="poll.anonymous && poll.anonymousBallotSubmitted"
    density="compact"
    variant="tonal"
    type="success"
  )
    span(v-t="'poll_common_action_panel.anonymous_vote_recorded'")

  template(v-if="stance && stance.castAt && poll.pollType != 'meeting'")
    v-alert.poll-common-current-vote.my-4(variant="tonal" color="info" border :title="$t('poll_common.you_voted')")
      .mt-2
        poll-common-stance-choice(
          v-if="poll.singleChoice() && stance.stanceChoice()"
          :size="28"
          :poll="poll"
          :stance-choice="stance.stanceChoice()"
          verbose
        )
        poll-common-stance-choices(v-else :stance='stance')
      .d-flex.align-center
        span.text-truncate.text-medium-emphasis {{strippedReason}}
        v-spacer
        action-button.float-right(v-if="poll.isVotable()" :action="editStanceAction" variant="tonal")

</template>

<style>
.poll-common-vote-form--preview .v-overlay__scrim {
  cursor: not-allowed;
}
.poll-common-vote-form--preview .poll-common-vote-form__button.voting-disabled {
  opacity: 1 !important;
}
.poll-common-vote-form--preview .poll-common-form-actions,
.poll-common-vote-form--preview .poll-common-stance-reason,
.poll-common-vote-form--preview .none-of-the-above,
.poll-common-vote-form--preview .v-alert {
  display: none;
}
</style>
