<script lang="js">
import EventBus from '@/shared/services/event_bus';
import Flash   from '@/shared/services/flash';
import { compact } from 'lodash-es';
import { watchEffect } from 'vue';
import { useI18n } from 'vue-i18n';
import { responseText } from './vote_form_helpers';

export default {
  setup() {
    const { t } = useI18n();
    return { t };
  },

  props: {
    stance: Object
  },

  data() {
    const queryId = [parseInt(this.$route.query.poll_option_id)].filter(id => this.stance.poll().pollOptionIds.includes(id))[0]
    return {
      selectedOptionIds: compact((this.stance.pollOptionIds().length && this.stance.pollOptionIds()) || [queryId]),
      selectedOptionId: this.stance.pollOptionIds()[0] || queryId,
      loading: false,
      draftReasonText: null,
      options: []
    };
  },

  created() {
    // Rebuild only when the poll's option set changes, so the voter's edits are kept.
    watchEffect(() => {
      if (this.poll.optionsDiffer(this.options)) {
        this.options = this.poll.pollOptionsForVoting();
      }
    });
  },

  computed: {
    singleChoice() { return this.poll.singleChoice(); },
    hasOptionIcon() { return this.poll.config().has_option_icon; },
    poll() { return this.stance.poll(); },
    optionSelected() { return this.selectedOptionIds.length || this.selectedOptionId; },
    voteGuidance() {
      if (!this.poll.config().has_options) {
        // Rich text drafts are written to the model only immediately before
        // saving. Use editor feedback to validate without changing saved state.
        const text = this.stance.reasonFormat === 'html' && this.draftReasonText !== null
          ? this.draftReasonText : responseText(this.stance);
        if (this.poll.limitReasonLength && text.length > 500) return this.t('poll_common.too_long');
        return Array.from(text.trim()).length > 5 ? '' : this.t('poll_common.write_your_response');
      }
      if (this.optionCountValid) return '';
      if (this.singleChoice) return this.t('poll_proposal_options.select_an_option');
      if (this.poll.choiceCountMin === this.poll.choiceCountMax) {
        return this.t('poll_common.select_count_options', {count: this.poll.choiceCountMin});
      }
      return this.t('poll_common.select_minimum_to_maximum_options', {minimum: this.poll.choiceCountMin, maximum: this.poll.choiceCountMax});
    },
    optionCountValid() {
      return this.stance.noneOfTheAbove ||
             (this.singleChoice && this.selectedOptionId) ||
             ((this.selectedOptionIds.length >= this.poll.choiceCountMin) && (this.selectedOptionIds.length <= this.poll.choiceCountMax));
    }
  },

  watch: {
    'stance.noneOfTheAbove'(val) {
      if (val) {
        this.selectedOptionIds = []
        this.selectedOptionId = null
      }
    },
    selectedOptionId() {
      // if reason is not disabled, focus on the reson for this poll
      EventBus.$emit('focusEditor', 'poll-'+this.poll.id);
    }
  },

  methods: {
    submit() {
      this.loading = true;
      if (!this.stance.noneOfTheAbove && this.singleChoice) {
        this.stance.stanceChoicesAttributes = [{poll_option_id: this.selectedOptionId}];
      } else {
        this.stance.stanceChoicesAttributes = this.selectedOptionIds.
                                                   filter(id => this.stance.poll().pollOptionIds.includes(id) ).
                                                   map(id => { return {poll_option_id: id}; });
      }
      const actionName = !this.stance.castAt ? 'created' : 'updated';
      this.stance.save().then(() => {
        Flash.success(`poll_${this.stance.poll().pollType}_vote_form.stance_${actionName}`);
        EventBus.$emit('closeModal');
      }).catch((err) => {
        Flash.serverError(err);
      }).finally(() => this.loading = false);
    },

    isSelected(option) {
      if (this.singleChoice) {
        return this.selectedOptionId === option.id;
      } else {
        return this.selectedOptionIds.includes(option.id);
      }
    },

    selectedOptionColor(option) {
      if (!this.isSelected(option)) { return null; }
      return this.poll.pollType === 'proposal' ? option.color : null;
    },

    classes(option) {
      return [option.icon && 'poll-common-vote-form__button--' + option.icon, ...this.statusClasses(option)];
    },

    statusClasses(option) {
      let votingStatus;
      if (this.poll.isVotable() && !this.stance.noneOfTheAbove) {
        votingStatus = 'voting-enabled';
      } else {
        votingStatus = 'voting-disabled';
      }

      if (this.optionSelected && this.isSelected(option)) {
          return [
            'elevation-2',
            votingStatus,
            {'poll-common-vote-form__button--brand-selected': this.poll.pollType !== 'proposal'}
          ];
      } else {
        return ['poll-common-vote-form__button--none-selected', votingStatus];
      }
    }
  }
};


</script>

<template lang="pug">
form.poll-common-vote-form(@submit.prevent="submit()" v-submit-on-mod-enter="submit")
  v-card.poll-common-vote-form__button.mb-2.rounded(
    variant="tonal"
    border
    :color="selectedOptionColor(option)"
    v-for='option in options'
    :key='option.id'
    :class="classes(option)"
  )
    label.text-on-surface
      input(
        v-if="singleChoice"
        v-model="selectedOptionId"
        :value="option.id"
        :aria-label="option.optionName()"
        type="radio"
        :disabled="stance.noneOfTheAbove"
      )
      input(
        v-if="!singleChoice"
        v-model="selectedOptionIds"
        :value="option.id"
        :aria-label="option.optionName()"
        type="checkbox"
        :disabled="stance.noneOfTheAbove"
      )
      v-list-item(lines="two")
        template(v-slot:prepend)
          template(v-if="hasOptionIcon")
            v-avatar.poll-common-vote-form__option-icon(size="48")
              img(aria-hidden="true" width="48" height="48" :src="'/img/' + option.icon + '.svg?v=20260721'")
          template(v-else)
            common-icon.poll-common-vote-form__selection-icon(name="mdi-radiobox-blank" v-if="singleChoice && !isSelected(option)" color="on-surface")
            common-icon.poll-common-vote-form__selection-icon(name="mdi-radiobox-marked" v-if="singleChoice && isSelected(option)" color="primary")
            common-icon.poll-common-vote-form__selection-icon(name="mdi-checkbox-blank-outline" v-if="!singleChoice && !isSelected(option)" color="on-surface")
            common-icon.poll-common-vote-form__selection-icon(name="mdi-checkbox-marked" v-if="!singleChoice && isSelected(option)" color="primary")
        v-list-item-title.poll-common-vote-form__button-text {{option.optionName()}}
        v-list-item-subtitle
          plain-text.poll-common-vote-form__allow-wrap(:model="option" field="meaning")
  v-checkbox.ml-2.none-of-the-above(
    v-if="poll.showNoneOfTheAbove"
    v-model="stance.noneOfTheAbove"
    :label="$t('poll_common_form.none_of_the_above')"
  )

  poll-common-stance-reason(
    :stance='stance'
    :poll='poll'
    :selectedOptionId="selectedOptionId"
    @draft-text="draftReasonText = $event"
  )

  v-card-actions.poll-common-form-actions
    poll-common-submit-button(
      :stance="stance"
      :guidance="voteGuidance"
      :loading="loading"
    )
</template>

<style>
.none-of-the-above label {
  margin-left: 24px;
}

.poll-common-vote-form__allow-wrap {
  white-space: normal;
  -webkit-line-clamp: none !important;
}

.poll-common-vote-form__button--none-selected {
  opacity: 0.88 !important;
}

.poll-common-vote-form__button--none-selected:hover {
  opacity: 1 !important;
}

.poll-common-vote-form__button--brand-selected {
  background-color: rgba(var(--v-theme-primary), 0.12) !important;
  border-color: rgb(var(--v-theme-primary));
}

.poll-common-vote-form__selection-icon {
  opacity: 1;
}

.poll-common-vote-form__button--not-selected {
  opacity: 0.44 !important;
}

.poll-common-vote-form__button--not-selected:hover {
  opacity: 0.66 !important;
}

.poll-common-vote-form__button.voting-enabled label {
  cursor: pointer;
}

.poll-common-vote-form__option-icon {
  z-index: 1;
}

.poll-common-vote-form__option-icon img {
  display: block;
  width: 100%;
  height: 100%;
  object-fit: contain;
}

.poll-common-vote-form__button label input {
  position: absolute;
  opacity: 0;
  width: 0;
  height: 0;
}

.poll-common-vote-form__button.voting-disabled {
  opacity: 0.33 !important;
}
</style>
