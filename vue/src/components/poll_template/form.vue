<script lang="js">
import AppConfig from '@/shared/services/app_config';
import { mapKeys, snakeCase, compact, without, some, pick } from 'lodash-es';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import UrlFor from '@/mixins/url_for';
import { HandleDirective } from 'vue-slicksort';
import { useI18n } from 'vue-i18n';
import { pollReminderItems } from '@/shared/helpers/poll_reminder_items';
import { mdiGreaterThan, mdiGreaterThanOrEqual } from '@mdi/js';

export default {
  setup() {
    const { t } = useI18n();
    return { t };
  },
  mixins: [UrlFor],
  directives: { handle: HandleDirective },

  props: {
    pollTemplate: Object,
    sourceProcessName: {
      type: String,
      default: null
    },
    fromPoll: {
      type: Boolean,
      default: false
    }
  },

  data() {
    return {
      newOption: null,
      lastPollType: this.pollTemplate.pollType,
      pollOptions: this.pollTemplate.pollOptionsAttributes(),
      stvMethodItems: [
        { title: this.$t('poll_stv_form.method_scottish'), value: 'scottish' },
        { title: this.$t('poll_stv_form.method_meek'), value: 'meek' }
      ],
      stvQuotaItems: [
        { title: this.$t('poll_stv_form.quota_droop'), value: 'droop' },
        { title: this.$t('poll_stv_form.quota_hare'), value: 'hare' }
      ],

      votingMethodsI18n: {
        proposal: {
          title: 'decision_tools_card.proposal_title',
          hint: 'poll_common_form.voting_methods.show_thumbs_hint'
        },
        poll: {
          title: 'poll_common_form.voting_methods.choose',
          hint: 'poll_common_form.voting_methods.choose_hint'
        },
        score: {
          title: 'poll_common_form.voting_methods.score',
          hint: 'poll_common_form.voting_methods.score_hint'
        },
        dot_vote: {
          title: 'poll_common_form.voting_methods.allocate',
          hint: 'poll_common_form.voting_methods.allocate_hint'
        },
        ranked_choice: {
          title: 'poll_common_form.voting_methods.rank',
          hint: 'poll_common_form.voting_methods.ranked_choice_hint'
        },
        meeting: {
          title: 'poll_common_form.voting_methods.time_poll',
          hint: 'poll_common_form.voting_methods.time_poll_hint'
        },
        event: {
          title: 'poll_common_form.voting_methods.event_rsvp',
          hint: 'calendar.event_description'
        },
        count: {
          title: 'decision_tools_card.count_title',
          hint: 'poll_common_form.voting_methods.show_thumbs_hint'
        },
        question: {
          title: 'poll_common_form.voting_methods.question',
          hint: 'poll_common_form.voting_methods.question_hint'
        },
        stv: {
          title: 'poll_common_form.voting_methods.stv',
          hint: 'poll_common_form.voting_methods.stv_hint'
        },
      },

      currentHideResults: this.pollTemplate.hideResults,
      hideResultsItems: [
        { title: this.$t('poll_common_card.do_not_hide_results'), value: 'off' },
        { title: this.$t('poll_common_card.until_you_vote'), value: 'until_vote' },
        { title: this.$t('poll_common_card.until_voting_is_closed'), value: 'until_closed' }
      ]
    };
  },

  methods: {
    titleVisible(visible) { EventBus.$emit('content-title-visible', visible); },
    setAnonymousVoting(value) {
      if (!value) { return; }
      this.pollTemplate.hideResults = 'until_closed';
      this.pollTemplate.stanceReasonRequired = 'disabled';
      this.pollTemplate.notifyOnClosingSoon = 'voters_uncast';
    },
    validate(field) {
      return [ () => this.pollTemplate.errors[field] === undefined || this.pollTemplate.errors[field][0] ]
    },
    setPollOptionPriority() {
      let i = 0;
      this.pollOptions.forEach(o => o.priority = i++);
    },

    removeOption(option) {
      this.newOption = null;
      this.pollOptions = without(this.pollOptions, option);
    },

    addOption() {
      const option = {
        name: '',
        meaning: '',
        prompt: '',
        icon: null,
        testOperator: null,
        testPercent: null,
        testAgainst: null,
        excludeFromVotesCast: false
      };

      EventBus.$emit('openModal', {
        component: 'PollOptionForm',
        props: {
          pollOption: option,
          poll: this.pollTemplate,
          submitFn: option => {
            if (some(this.pollOptions, o => o.name.toLowerCase() === option.name.toLowerCase())) {
              Flash.error('poll_poll_form.option_already_added');
            } else {
              this.pollOptions.push(option);
            }
          }
        }
      }
      );
    },

    editOption(option) {
      const clone = pick(option, 'name', 'icon', 'meaning', 'prompt', 'testOperator', 'testPercent', 'testAgainst', 'excludeFromVotesCast');

      EventBus.$emit('openModal', {
        component: 'PollOptionForm',
        props: {
          edit: true,
          pollOption: clone,
          poll: this.pollTemplate,
          submitFn: clone => {
            return Object.assign(option, clone);
          }
        }
      }
      );
    },

    submit() {
      this.pollTemplate.setErrors({});
      this.setPollOptionPriority();
      this.pollTemplate.pollOptions = this.pollOptions.map((o) => mapKeys(o, (_, k) => snakeCase(k)))
      this.pollTemplate.save().then(() => {
        EventBus.$emit('deleteDraft', 'pollTemplate', this.pollTemplate.id, 'details');
        EventBus.$emit('deleteDraft', 'pollTemplate', this.pollTemplate.id, 'processIntroduction');
        Flash.success("poll_common.poll_template_saved");
        const group = this.pollTemplate.group();
        const fallback = group?.id ? this.urlFor(group) : '/groups';
        this.$router.push(this.$route.query.return_to || fallback);
      }).catch(error => {
        this.$refs.form.validate();
        Flash.error('common.check_for_errors_and_try_again');
      });
    }
  },

  computed: {
    hasOptions() { return this.pollTemplate.config().has_options; },
    breadcrumbs() {
      return compact([this.pollTemplate.group().parentId && this.pollTemplate.group().parent(), this.pollTemplate.group()]).map(g => {
        return {
          title: g.name,
          disabled: false,
          to: this.urlFor(g)
        };
      });
    },

    votingMethodsItems() {
      return Object.keys(this.votingMethodsI18n)
        .filter(key => !AppConfig.pollTypes[key]?.deprecated || key === this.pollTemplate.pollType)
        .map(key => ({title: this.$t(this.votingMethodsI18n[key].title), value: key}));
    },

    knownOptions() {
      return (AppConfig.pollTypes[this.pollTemplate.pollType].common_poll_options || []);
    },

    allowAnonymous() { return !this.pollTemplate.config().prevent_anonymous; },
    allowWeightedVoting() { return !this.pollTemplate.config().prevent_weighted_voting; },
    stanceReasonRequiredItems() {
      return compact([
        {title: this.$t('poll_common_form.stance_reason_required'), value: 'required'},
        this.pollTemplate.pollType === 'proposal' && {title: this.$t('poll_common_form.stance_reason_required_for_disagree_or_block'), value: 'required_for_disagree_or_block'},
        this.pollTemplate.pollType === 'proposal' && {title: this.$t('poll_common_form.stance_reason_required_for_block'), value: 'required_for_block'},
        {title: this.$t('poll_common_form.stance_reason_optional'), value: 'optional'},
        {title: this.$t('poll_common_form.stance_reason_disabled'), value: 'disabled'}
      ]);
    },

    titlePath() {
      if (this.pollTemplate.pollType === 'proposal') {
        return (this.pollTemplate.isNew() && 'poll_common.new_proposal_template') || 'poll_common.edit_proposal_template';
      } else {
        return (this.pollTemplate.isNew() && 'poll_common.new_poll_template') || 'poll_common.edit_poll_template';
      }
    },

    closingSoonItems() {
      return pollReminderItems(this.$t);
    },

    quorumOperatorItems() {
      return [
        { title: this.$t('poll_common_form.quorum_at_least'), value: 'gte', icon: mdiGreaterThanOrEqual },
        { title: this.$t('poll_common_form.quorum_more_than'), value: 'gt', icon: mdiGreaterThan }
      ];
    },

    voterAudienceItems() {
      return [
        { title: this.$t('poll_common_settings.voter_audience_group'), value: 'group' },
        { title: this.$t('poll_common_settings.voter_audience_delegates'), value: 'delegates' },
        { title: this.$t('poll_common_settings.voter_audience_none'), value: 'none' }
      ];
    },

    quorumPlaceholderKey() {
      const suffix = this.pollTemplate.quorumOperator === 'gt' ? '_gt' : '';
      return this.pollTemplate.weightedVoting
        ? `poll_common_form.quorum_vote_weight_placeholder${suffix}`
        : `poll_common_form.quorum_voters_placeholder${suffix}`;
    },

    optionFormat() { return this.pollTemplate.pollOptionNameFormat; },
    hasOptionIcon() { return this.pollTemplate.config().has_option_icon; },
    i18nItems() {
      return compact('agree abstain disagree consent objection block yes no'.split(' ').map(name => {
        if (this.pollTemplate.pollOptionNames.includes(name)) { return null; }
        return {
          title: this.$t('poll_proposal_options.'+name),
          value: name
        };
      }));
    }
  }
};

</script>
<template lang="pug">
.poll-template-form
  .d-flex
    v-breadcrumbs.px-0.py-4(color="anchor" :items="breadcrumbs")
      template(v-slot:divider)
        common-icon(name="mdi-chevron-right")
    v-spacer
  v-card.poll-template-form-card
    template(v-slot:title)
      span(v-intersect="{handler: titleVisible}") {{ $t(titlePath) }}
    template(v-slot:append)
      v-btn.back-button(v-if="$route.query.return_to" icon variant="text" :aria-label="$t('common.action.cancel')" :to='$route.query.return_to')
        common-icon(name="mdi-close")

    v-card-text
      v-alert.poll-template-form__help.mb-6(v-if="pollTemplate.isNew()" type="info" variant="tonal")
        span {{ t(fromPoll ? 'poll_common.save_poll_as_template_hint' : 'poll_common.reuse_voting_options_and_settings') }}
        help-link.ml-1(path="user_manual/polls/poll_templates")
      v-form#poll-template-form(ref="form" @submit.prevent="submit")
        v-select.poll-template-form__voting-method(
          :label="$t('poll_common_form.voting_method')"
          v-model="pollTemplate.pollType"
          :items="votingMethodsItems"
          :hint="$t(votingMethodsI18n[pollTemplate.pollType].hint)"
        )

        v-text-field.poll-template-form-fields__process-name(
          v-model="pollTemplate.processName"
          :label="$t('poll_common_form.process_name')"
          :placeholder="sourceProcessName"
          :hint="$t('poll_common_form.process_name_hint')"
          :rules="validate('processName')"
        )

        v-text-field.poll-template-form-fields__process-subtitle(
          v-model="pollTemplate.processSubtitle"
          :label="$t('poll_common_form.process_subtitle')"
          :hint="$t('poll_common_form.process_subtitle_hint')"
          :rules="validate('processSubtitle')"
        )

        lmo-textarea.poll-template-form-fields__process-introduction(
          :model='pollTemplate'
          field="processIntroduction"
          :placeholder="$t('poll_common_form.process_introduction_hint')"
          :label="$t('poll_common_form.process_introduction')"
        )

        v-text-field.poll-template-form-fields__title(
          :label="$t('discussion_template.default_title_label')"
          :hint="$t('discussion_template.default_title_hint')"
          v-model='pollTemplate.title'
          maxlength='250')
        validation-errors(:subject='pollTemplate' field='title')

        v-text-field.poll-template-form-fields__title-placeholder(
          :hint="$t('discussion_template.title_placeholder_hint')"
          :label="$t('discussion_template.title_placeholder_label')"
          :placeholder="$t('discussion_template.title_placeholder_placeholder')"
          v-model='pollTemplate.titlePlaceholder'
          maxlength='250'
          :rules="validate('titlePlaceholder')"
        )

        tags-field(:model="pollTemplate" template)

        lmo-textarea.poll-template-form-fields__details(
          :model='pollTemplate'
          field="details"
          :placeholder="$t('poll_common_form.example_details_placeholder')"
          :label="$t('poll_common_form.details')"
        )

        template(v-if="hasOptions")
          v-divider.my-4
          .text-body-large.py-2.poll-common-form__options-heading(v-t="'poll_common_form.options'")
          v-alert(v-if="!pollOptions.length" variant="tonal" type="info")
            span(v-t="'poll_common_form.no_options_add_some'")
          sortable-list.poll-common-form__options-list(
            v-model:list="pollOptions"
            append-to=".app-is-booted"
            use-drag-handle
            lock-axis="y"
            v-if="pollOptions.length"
          )
            sortable-item(
              v-for="(option, priority) in pollOptions"
              :index="priority"
              :key="option.name"
            )
              v-list-item.mb-2(lines="two" rounded variant="tonal" style="user-select: none")
                template(v-slot:prepend v-if="hasOptionIcon" v-handle)
                  v-avatar(size="48")
                    img(:src="'/img/' + option.icon + '.svg?v=20260721'" aria-hidden="true")

                v-list-item-title(v-handle)
                  span(v-if="optionFormat == 'i18n'" v-t="'poll_proposal_options.'+option.name")
                  span(v-if="optionFormat == 'plain'") {{option.name}}
                  span(v-if="optionFormat == 'iso8601'")
                    poll-meeting-time(:name="option.name")
                v-list-item-subtitle.poll-common-vote-form__allow-wrap
                  p.font-italic.mb-1(v-if="option.excludeFromVotesCast") {{ t('poll_option_form.excluded_from_votes_cast') }}
                  p.font-italic.mb-1(v-t="{path: `poll_option_form.${option.testOperator}_${option.testAgainst}`, args: {percent: option.testPercent} }" v-if="option.testOperator")
                  p {{option.meaning}}

                template(v-slot:append)
                  div.ml-0(v-if="pollTemplate.pollType != 'meeting'")
                    v-btn.poll-common-form__edit-option(icon variant="text" @click="editOption(option)" :title="$t('common.action.edit')")
                      common-icon(name="mdi-pencil")
                  v-btn(
                    icon
                    variant="text"
                    @click="removeOption(option)"
                    :title="$t('common.action.delete')"
                  )
                    common-icon(name="mdi-delete")
                  common-icon(name="mdi-drag-vertical" style="cursor: grab" v-handle :title="$t('common.action.move')" v-if="pollTemplate.pollType != 'meeting'")

          .d-flex.justify-center
            v-btn.poll-template-form__add-option-btn.my-2(color="primary" variant="tonal" @click="addOption")
              span(v-t="'poll_common_add_option.modal.title'")

          .d-flex(v-if="pollTemplate.pollType == 'score'")
            v-text-field.poll-score-form__min(
              v-model="pollTemplate.scoreMin"
              type="number"
              :step="1"
              :label="$t('poll_common.min_score')")
            v-spacer
            v-text-field.poll-score-form__max(
              v-model="pollTemplate.scoreMax"
              type="number"
              :step="1"
              :label="$t('poll_common.max_score')")

          template(v-if="pollTemplate.pollType == 'poll'")
            v-divider.my-4
            .text-body-large.pb-4(v-t="'poll_common_form.how_many_options_can_a_voter_choose'")
            .d-flex
              v-text-field.poll-common-form__minimum-stance-choices.mr-2(
                v-model="pollTemplate.choiceCountMin"
                type="number"
                :step="1"
                :hint="$t('poll_common_form.choose_at_least')"
                :label="$t('poll_common_form.minimum_choices')")
              v-text-field.poll-common-form__maximum-stance-choices.ml-2(
                v-model="pollTemplate.choiceCountMax"
                type="number"
                :step="1"
                :hint="$t('poll_common_form.choose_at_most')"
                :label="$t('poll_common_form.maximum_choices')")

          .d-flex.align-center(v-if="pollTemplate.pollType == 'ranked_choice'")
            v-divider.my-4
            v-text-field.lmo-number-input(
              v-model="pollTemplate.choiceCountMin"
              :label="$t('poll_ranked_choice_form.minimum_stance_choices_helptext')"
              :hint="$t('poll_ranked_choice_form.minimum_stance_choices_hint')"
              type="number"
              :min="1"
              :rules="validate('choiceCountMin')"
            )

          template(v-if="pollTemplate.pollType == 'dot_vote'")
            v-divider.my-4
            p.mt-4.text-body-large.mb-4(v-t="'poll_common_form.how_many_points_does_each_voter_have_to_allocate'")
            v-text-field(
              :label="$t('poll_dot_vote_form.dots_per_person')"
              type="number"
              min="1"
              v-model="pollTemplate.pointsPerVoter"
              :rules="validate('pointsPerVoter')"
            )

          template(v-if="pollTemplate.pollType == 'stv'")
            v-divider.my-4
            p.mt-4.text-body-large.mb-2 {{ $t('poll_stv_form.settings_title') }}
            .text-body-medium.pb-4.text-medium-emphasis {{ $t('poll_stv_form.settings_helptext') }}
            v-text-field.lmo-number-input(
              v-model="pollTemplate.stvSeats"
              :label="$t('poll_stv_form.seats_label')"
              type="number"
              :min="1"
            )
            v-select.mt-2(
              v-model="pollTemplate.stvMethod"
              :items="stvMethodItems"
              :label="$t('poll_stv_form.method_label')"
            )
            v-select.mt-2(
              v-model="pollTemplate.stvQuota"
              :items="stvQuotaItems"
              :label="$t('poll_stv_form.quota_label')"
            )

        template(v-if="pollTemplate.config().allow_none_of_the_above")
          v-checkbox.poll-settings-allow-none-of-the-above(
            hide-details
            v-model="pollTemplate.showNoneOfTheAbove"
            :label="$t('poll_common_settings.show_none_of_the_above')"
          )

        v-divider.my-4

        .text-body-large.pb-2(v-t="'poll_common_form.deadline'")
        .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_common_form.default_duration_in_days_hint'")
        v-text-field.poll-template-form-fields__duration(
          :label="$t('poll_common_form.default_duration_in_days')"
          type="number"
          min="1"
          v-model="pollTemplate.defaultDurationInDays"
          :rules="validate('defaultDurationInDays')"
        )

        v-divider.my-4
        .text-body-large.pb-2(v-t="'poll_common_settings.who_can_vote'")
        v-select.poll-template-form__voter-audience.mb-4(
          v-model="pollTemplate.voterAudience"
          :items="voterAudienceItems"
          :label="$t('poll_common_settings.who_can_vote')"
          :hint="$t('poll_common_settings.voter_audience_hint')"
          persistent-hint
        )

        v-divider.mb-4
        .text-body-large.pb-2(v-t="'poll_common_form.reminder_notification'")
        .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_common_form.reminder_helptext'")
        v-select(
          :disabled="pollTemplate.anonymous"
          :label="$t('poll_common_settings.notify_on_closing_soon.voting_title')"
          v-model="pollTemplate.notifyOnClosingSoon"
          :items="closingSoonItems")

        template(v-if="allowAnonymous")
          v-divider.mb-4
          .poll-common-form__anonymous-voting-title.text-body-large.pb-2 {{ t('poll_common_form.anonymous_voting') }}
          .text-body-medium.text-medium-emphasis {{ t('poll_common_form.anonymous_votes_stored_separately') }}
          v-checkbox.poll-settings-anonymous(
            hide-details
            v-model="pollTemplate.anonymous"
            @update:model-value="setAnonymousVoting"
            :label="$t('poll_common_form.votes_are_anonymous')")

        template(v-if="allowWeightedVoting")
          v-divider.mb-4
          .poll-common-form__weighted-voting-title.text-body-large.pb-2 {{ t('poll_common_form.weighted_voting') }}
          .text-body-medium.text-medium-emphasis
            span {{ t('poll_common_form.give_voters_different_vote_weights') }}
            help-link.ml-1(path="user_manual/polls/weighted_voting")
          v-checkbox.poll-settings-weighted-voting(
            hide-details
            v-model="pollTemplate.weightedVoting"
            :label="$t('poll_common_form.use_weighted_voting')")
          p.poll-common-form__anonymous-weighted-note.text-body-small.text-medium-emphasis.mt-1(v-if="pollTemplate.anonymous && pollTemplate.weightedVoting") {{ t('poll_common_form.anonymous_weighted_voting_note') }}

        template(v-if="pollTemplate.config().allow_quorum")
          v-divider.mb-4
          .poll-common-form__quorum-title.text-body-large.pb-2 {{ t('poll_common_form.quorum') }}
          .text-body-medium.pb-4.text-medium-emphasis {{ t(pollTemplate.weightedVoting ? 'poll_common_form.quorum_vote_weight_hint' : 'poll_common_form.quorum_hint') }}
          .poll-common-form__quorum-fields.d-flex.flex-column.flex-sm-row.ga-4.mb-4
            v-select.poll-common-form__quorum-operator(
              v-model="pollTemplate.quorumOperator"
              :items="quorumOperatorItems"
              :label="t('poll_common_form.quorum_operator')"
              :rules="validate('quorumOperator')"
              style="flex: 0 1 190px"
              hide-details="auto"
            )
              template(v-slot:item="{ props: itemProps, item }")
                v-list-item(v-bind="itemProps")
                  template(v-slot:prepend)
                    v-icon.mr-2.text-medium-emphasis(:icon="item.icon" size="small")
              template(v-slot:selection="{ item }")
                v-icon.mr-2.text-medium-emphasis(:icon="item.icon" size="small")
                span {{ item.title }}
            v-number-input.poll-common-form__quorum(
              v-model="pollTemplate.quorumPct"
              :label="t('poll_common_form.quorum')"
              :placeholder="t(quorumPlaceholderKey)"
              :min="0"
              :max="pollTemplate.quorumOperator === 'gt' ? 99 : 100"
              :rules="validate('quorumPct')"
              autocomplete="off"
              control-variant="hidden"
              style="flex: 1 1 auto"
              hide-details="auto"
            )
              template(v-slot:append-inner)
                span.mr-4 %
          .poll-common-form__quorum-tip.text-body-medium.pb-4.font-italic.text-medium-emphasis(
            v-if="pollTemplate.quorumPct && pollTemplate.config().allow_vote_share_requirement"
          ) {{ t('poll_common_form.quorum_tip_vote_share_requirement') }}

        template(v-if="allowAnonymous")
          v-divider.mb-4
          .text-body-large.pb-2 {{ t('poll_common_card.hide_results') }}
          .text-body-medium.pb-4.text-medium-emphasis {{ t('poll_common_form.hide_results_description') }}
          v-select.poll-common-settings__hide-results(
            :label="$t('poll_common_card.hide_results')"
            :items="hideResultsItems"
            v-model="pollTemplate.hideResults"
            :disabled="pollTemplate.anonymous"
          )

        template(v-if="pollTemplate.config().can_shuffle_options")
          v-divider.pb-4
          .text-body-large.pb-2(v-t="'poll_common_settings.shuffle_options'")
          .text-body-medium.text-medium-emphasis(v-t="'poll_common_settings.reduce_bias_by_showing_options_in_random_order'")
          v-checkbox.poll-settings-shuffle-options(
            hide-details
            v-model="pollTemplate.shuffleOptions"
            :label="$t('poll_common_settings.show_options_in_random_order')")

        v-divider.pb-4
        .text-body-large.pb-2(v-t="'poll_common_form.vote_reason'")
        .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_common_form.vote_reason_description'")
        v-select(
          :disabled="pollTemplate.anonymous"
          :label="$t('poll_common_form.stance_reason_required_label')"
          :items="stanceReasonRequiredItems"
          v-model="pollTemplate.stanceReasonRequired"
        )

        v-text-field(
          v-if="pollTemplate.stanceReasonRequired != 'disabled' && (!pollTemplate.config().per_option_reason_prompt)"
          v-model="pollTemplate.reasonPrompt"
          :label="$t('poll_common_form.reason_prompt')"
          :placeholder="$t('poll_option_form.prompt_hint')")

        v-checkbox(
          v-if="pollTemplate.stanceReasonRequired != 'disabled'"
          v-model="pollTemplate.limitReasonLength"
          :label="$t('poll_common_form.limit_reason_length')"
        )

        v-divider.mb-4
        .text-body-large.pb-2(v-t="'poll_common_outcome_form.outcome_statement_template'")
        .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_common_outcome_form.statement_template_hint'")
        lmo-textarea(
          :model='pollTemplate'
          field="outcomeStatement"
          :placeholder="$t('poll_common_outcome_form.statement_template_placeholder')"
        )

        v-divider.mb-4
        .text-body-large.pb-2 Decision review
        .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_common_outcome_form.review_due_in_days_hint'")
        v-text-field(
          :label="$t('poll_common_outcome_form.review_due_in_days')"
          type="number"
          min="1"
          v-model="pollTemplate.outcomeReviewDueInDays"
          :rules="validate('outcomeReviewDueInDays')"
        )

    v-card-text
      v-divider.mb-4
      .text-body-large.pb-2(v-t="'thread_arrangement_form.thread_settings'")
      topic-settings-fields(:model="pollTemplate" kind="poll")

    v-card-actions.poll-template-form-actions
      help-btn(path='en/user_manual/polls/poll_templates')
      v-spacer
      v-btn.poll-template-form__submit(
        variant="elevated"
        color="primary"
        type="submit"
        form="poll-template-form"
        :loading="pollTemplate.processing"
      )
        span(v-t="'common.action.save_template'")

</template>
