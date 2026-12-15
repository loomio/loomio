<script lang="js">
import EventBus from '@/shared/services/event_bus';
import Flash   from '@/shared/services/flash';
import { sortBy } from 'lodash-es';
import { watchEffect } from 'vue';
import { useI18n } from 'vue-i18n';

const DIVIDER = { id: 'divider', isDivider: true };

export default {
  setup() {
    const { t } = useI18n();
    return { t };
  },
  props: {
    stance: Object
  },

  data() {
    return {pollOptions: []};
  },

  created() {
    // Rebuild only when the poll's option set changes, so the voter's edits are kept.
    watchEffect(() => {
      const realOptions = this.pollOptions.filter(o => !o.isDivider);
      if (this.stance.poll().optionsDiffer(realOptions)) {
        this.pollOptions = this.sortPollOptions();
      }
    });
  },

  methods: {
    submit() {
      const dividerIndex = this.pollOptions.findIndex(o => o.isDivider);
      const ranked = this.pollOptions.slice(0, dividerIndex);
      this.stance.stanceChoicesAttributes = ranked.map((option, index) => ({
        poll_option_id: option.id,
        score: index + 1
      }));
      const actionName = !this.stance.castAt ? 'created' : 'updated';
      this.stance.save().then(() => {
        Flash.success(this.stance.poll().voteSuccessKey(actionName));
        EventBus.$emit("closeModal");
      }).catch((err) => {
        if (err?.demoPreview) { return; }
        Flash.custom(err.error || Object.values(err.errors).join(", "));
      });
    },

    sortPollOptions() {
      if (this.stance && this.stance.castAt) {
        const allOptions = this.stance.poll().pollOptions();
        const scores = this.stance.optionScores;
        const ranked = sortBy(allOptions.filter(o => scores[o.id] !== undefined), o => scores[o.id]);
        const unranked = allOptions.filter(o => scores[o.id] === undefined);
        return [...ranked, DIVIDER, ...unranked];
      } else {
        return [DIVIDER, ...this.stance.poll().pollOptionsForVoting()];
      }
    },

    isAboveDivider(index) {
      const dividerIndex = this.pollOptions.findIndex(o => o.isDivider);
      return index < dividerIndex;
    },

    rankFor(index) {
      return index + 1;
    }
  },

  computed: {
    poll() { return this.stance.poll(); },
    hasRanking() { return this.pollOptions.findIndex(o => o.isDivider) > 0; },
    numOptions() { return this.pollOptions.length; }
  }
};
</script>

<template lang='pug'>
.poll-stv-vote-form
  .position-relative
    p.text-medium-emphasis.py-4(v-t="'poll_stv_vote_form.helptext'")
    sortable-list.pb-2(v-model:list="pollOptions" lock-axis="y" axis="y" append-to=".app-is-booted")
      sortable-item(
        v-for="(option, index) in pollOptions"
        :index="index"
        :key="option.id"
        :item="option"
      )
        template(v-if="option.isDivider")
          .poll-stv-vote-form__divider.my-2
            v-divider
            .poll-stv-vote-form__divider-text.text-medium-emphasis
              common-icon.poll-stv-vote-form__drag-handle(name="mdi-drag" color="info")
              span(v-t="'poll_stv_vote_form.divider_text'")
            v-divider
        template(v-else)
          .mb-2.poll-stv-vote-form__option(:class="{'poll-stv-vote-form__option--unranked': !isAboveDivider(index)}")
            v-list-item.rounded(variant="tonal" border)
              template(v-slot:prepend)
                common-icon.poll-stv-vote-form__drag-handle(color="info" name="mdi-drag")
              v-list-item-title {{option.name}}
              v-list-item-subtitle(v-if="option.meaning") {{option.meaning}}
              template(v-slot:append)
                span.text-medium-emphasis(v-if="isAboveDivider(index)" style="font-size: 1.2rem") # {{rankFor(index)}}

  validation-errors(:subject='stance' field='stanceChoices')
  poll-common-stance-reason(:stance='stance', :poll='poll')
  v-card-actions.poll-common-form-actions
    poll-common-submit-button(
      :stance="stance"
      :guidance="hasRanking ? '' : t('poll_common.rank_at_least_one_candidate')"
      @click='submit()'
      :loading="stance.processing"
    )
</template>

<style>
.poll-stv-vote-form__option {
  user-select: none;
  cursor: grab;
}

.poll-stv-vote-form__option--unranked .v-list-item-title,
.poll-stv-vote-form__option--unranked .v-list-item-subtitle {
  opacity: 0.5;
}

.poll-stv-vote-form__divider {
  display: flex;
  align-items: center;
  gap: 8px;
  user-select: none;
  cursor: grab;
}

.poll-stv-vote-form__option:active,
.poll-stv-vote-form__divider-text:active {
  cursor: grabbing;
}

.poll-stv-vote-form__drag-handle {
  opacity: 1;
}
.poll-stv-vote-form__divider .v-divider {
  flex: 1;
}

.poll-stv-vote-form__divider-text {
  display: flex;
  align-items: center;
  gap: 4px;
  white-space: nowrap;
  font-size: 0.85rem;
}

.app-is-booted > .sortable-list-item {
  z-index: 10000;
}
</style>
