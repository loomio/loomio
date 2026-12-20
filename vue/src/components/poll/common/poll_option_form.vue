<script lang="js">
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import { I18n } from '@/i18n';
import { useI18n } from 'vue-i18n';
import { mdiGreaterThan, mdiGreaterThanOrEqual, mdiLessThan, mdiLessThanOrEqual } from '@mdi/js';

export default {
  setup() {
    const { t } = useI18n();
    return { t };
  },
  props: {
    pollOption: Object,
    poll: Object,
    submitFn: Function,
    edit: Boolean
  },

  data() {
    return {
      testEnabled: !!this.pollOption.testOperator,
      nameRules: [v => ((v || '').length <= 60) || I18n.global.t("poll_option_form.option_name_validation")],
      icons: [
        {title: I18n.global.t('poll_proposal_options.agree'), value: 'agree'},
        {title: I18n.global.t('poll_proposal_options.disagree'), value: 'disagree'},
        {title: I18n.global.t('poll_proposal_options.abstain'), value: 'abstain'},
        {title: I18n.global.t('poll_proposal_options.block'), value: 'block'}
      ]
    };
  },

  computed: {
    hasOptionIcon() { return this.poll.config().has_option_icon; },
    hasOptionPrompt() { return this.poll.config().per_option_reason_prompt; },
    hasOptionMeaning() { return this.poll.config().options_have_meaning; },
    isAbstainOption() { return this.pollOption.icon === 'abstain'; },
    cardTitle() { return this.edit ? 'poll_option_form.edit_option' : 'poll_poll_form.add_option_placeholder' },
    testOperatorItems() {
      return [
        {title: this.t('poll_option_form.at_least'), value: 'gte', icon: mdiGreaterThanOrEqual},
        {title: this.t('poll_option_form.more_than'), value: 'gt', icon: mdiGreaterThan},
        {title: this.t('poll_option_form.no_more_than'), value: 'lte', icon: mdiLessThanOrEqual},
        {title: this.t('poll_option_form.less_than'), value: 'lt', icon: mdiLessThan}
      ];
    },
    testAgainstItems() {
      return [
        {
          title: this.t(this.poll.weightedVoting ? 'poll_option_form.vote_weight_cast' : 'poll_option_form.votes_cast'),
          value: 'score_percent'
        },
        {
          title: this.t(this.poll.weightedVoting ? 'poll_option_form.eligible_vote_weight' : 'poll_option_form.eligible_voters'),
          value: 'voter_percent'
        }
      ];
    },
    testPercentMin() { return this.pollOption.testOperator === 'lt' ? 1 : 0; },
    testPercentMax() { return this.pollOption.testOperator === 'gt' ? 99 : 100; },
    testPercentValid() {
      const value = Number(this.pollOption.testPercent);
      if (this.pollOption.testPercent === null || this.pollOption.testPercent === '' || Number.isNaN(value)) return false;
      return value >= this.testPercentMin && value <= this.testPercentMax;
    },
    testPercentRules() {
      return [
        () => !this.testEnabled || this.pollOption.testOperator !== 'gt' || Number(this.pollOption.testPercent) < 100 || this.t('poll_option_form.must_be_less_than_100'),
        () => !this.testEnabled || this.pollOption.testOperator !== 'lt' || Number(this.pollOption.testPercent) > 0 || this.t('poll_option_form.must_be_greater_than_0')
      ];
    }
  },

  methods: {
    submit() {
      if (!this.isAbstainOption && this.testEnabled && !this.testPercentValid) return;

      if (this.isAbstainOption) {
        this.pollOption.excludeFromVotesCast = Boolean(this.pollOption.excludeFromVotesCast);
        this.pollOption.testOperator = null;
        this.pollOption.testPercent = null;
        this.pollOption.testAgainst = null;
      } else {
        this.pollOption.excludeFromVotesCast = false;
        if (!this.testEnabled) {
          this.pollOption.testOperator = null;
          this.pollOption.testPercent = null;
          this.pollOption.testAgainst = null;
        }
      }
      this.submitFn(this.pollOption);
      EventBus.$emit('closeModal');
    }
  },
  mounted() {
    this.pollOption.excludeFromVotesCast = this.isAbstainOption && Boolean(this.pollOption.excludeFromVotesCast);
    this.pollOption.testOperator = this.pollOption.testOperator || 'gte';
    this.pollOption.testPercent = this.pollOption.testPercent ?? 50;
    this.pollOption.testAgainst = this.pollOption.testAgainst || 'score_percent';
  },

  watch: {
    'pollOption.icon'(val) {
      if (val === 'abstain') {
        this.testEnabled = false;
      } else {
        this.pollOption.excludeFromVotesCast = false;
      }
      if (!this.pollOption.name || this.icons.map(icon => icon.text).includes(this.pollOption.name) ) {
        this.pollOption.name = this.icons.find(icon => icon.value == val).text
      }
    }
  }
};

</script>
<template lang="pug">
form(v-on:submit.prevent='submit()')
  v-card.poll-common-option-form(:title="$t(cardTitle)")
    template(v-slot:append)
      help-btn.text-medium-emphasis.mr-2(path="en/user_manual/polls/settings#edit-voting-options" variant="text")
      dismiss-modal-button
    v-card-text
      div(v-if="hasOptionIcon")
        .text-body-large(v-t="'poll_option_form.icon'")
        .d-flex.mb-4.space-between
          label.poll-option-form__icon.mr-4.d-flex.flex-column.rounded.v-sheet.v-sheet--outlined.voting-enabled(
            v-for="icon in icons"
            :key="icon.value"
            :class="{'poll-option-form__icon-selected': pollOption.icon == icon.value, 'poll-option-form__icon-not-selected': pollOption.icon != icon.value}"
          )
            input(type="radio" :value="icon.value" v-model="pollOption.icon")
            v-avatar(size="48")
              img(:src="'/img/' + icon.value + '.svg?v=20260721'" :alt="icon.text" width="48" height="48" draggable="false")

        .lmo-validation-error(v-show="pollOption.name && !pollOption.icon")
          span.text-body-small.lmo-validation-error__message(v-t="'poll_option_form.please_select_an_icon'")

      v-text-field.poll-option-form__name.mb-4(
        autofocus
        :label="$t('poll_option_form.option_name')"
        v-model="pollOption.name"
        :placeholder="$t('poll_option_form.option_name_hint')"
        counter
        :rules="nameRules"
      )
      v-textarea(
        v-if="hasOptionMeaning"
        :label="$t('poll_option_form.meaning')"
        :placeholder="$t('poll_option_form.meaning_hint')"
        v-model="pollOption.meaning"
        counter="280")
      v-text-field(
        v-if="hasOptionPrompt"
        :label="$t('poll_option_form.prompt')"
        :placeholder="$t('poll_option_form.prompt_hint')"
        v-model="pollOption.prompt")

      template(v-if="poll.config().allow_vote_share_requirement")
        v-divider.pb-4
        v-checkbox.poll-option-form__exclude-from-votes-cast(
          v-if="isAbstainOption"
          v-model="pollOption.excludeFromVotesCast"
          :label="t('poll_option_form.exclude_from_votes_cast')"
          :hint="t('poll_option_form.exclude_from_votes_cast_hint')"
          persistent-hint
        )
        template(v-else)
          .text-body-large.pb-2.poll-option-form__vote-share-heading(v-t="'poll_option_form.vote_share_requirement'")
          v-checkbox.poll-option-form__vote-share-enabled(
            v-model="testEnabled"
            :label="poll.pollType == 'proposal' ? $t('poll_option_form.for_the_proposal_to_pass') : $t('poll_option_form.for_the_poll_to_be_valid', { poll_type: poll.translatedPollType() })"
          )
          .poll-option-form__vote-share-fields.d-flex.flex-column.flex-sm-row
            v-select.poll-option-form__test-operator.mr-4(
              :disabled="!testEnabled"
              v-model="pollOption.testOperator"
              :items="testOperatorItems"
            )
              template(v-slot:item="{ props: itemProps, item }")
                v-list-item(v-bind="itemProps")
                  template(v-slot:prepend)
                    v-icon.mr-2.text-medium-emphasis(:icon="item.icon" size="small")
              template(v-slot:selection="{ item }")
                v-icon.mr-2.text-medium-emphasis(:icon="item.icon" size="small")
                span {{ item.title }}

            v-number-input.poll-option-form__test-percent(
              :disabled="!testEnabled"
              v-model="pollOption.testPercent"
              :min="testPercentMin"
              :max="testPercentMax"
              :precision="0"
              :rules="testPercentRules"
              control-variant="hidden"
              autocomplete="off"
            )
              template(v-slot:append-inner)
                span.mr-4 %
              template(v-slot:append)
                span.mr-4(v-t="'poll_option_form.of'")

            v-select.poll-option-form__test-against(
              :disabled="!testEnabled"
              v-model="pollOption.testAgainst"
              :items="testAgainstItems"
              :item-props="item => ({class: 'poll-option-form__test-against--' + item.value})"
            )

    v-divider
    v-card-actions
      v-btn.poll-option-form__done-btn(
        color="primary" variant="elevated"
        type="submit"
        :disabled="(hasOptionIcon && !pollOption.icon) || !pollOption.name || (!isAbstainOption && testEnabled && !testPercentValid)"
      )
        span(v-t="'common.action.done'")
</template>

<style>
.poll-option-form__icon-selected {
  border: 1px solid rgb(var(--v-theme-primary)) !important;
}

.poll-option-form__icon-not-selected {
  opacity: 0.33 !important;
}

.poll-option-form__icon {
  cursor: pointer;
  border: 1px solid #333;
}
.poll-option-form__icon input {
  position: absolute;
  opacity: 0;
  width: 0;
  height: 0;
}
</style>
