<script setup lang="js">
import { ref, computed, nextTick, onMounted, watch } from 'vue';
import { useRouter, useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { useDisplay } from 'vuetify';
import AppConfig from '@/shared/services/app_config';
import Session from '@/shared/services/session';
import { mapKeys, without, some, pick, snakeCase, pickBy, identity } from 'lodash-es';
import { I18n } from '@/i18n';
import Flash from '@/shared/services/flash';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import PollAbility from '@/shared/abilities/poll_ability';
import LmoUrlService from '@/shared/services/lmo_url_service';
import { addMinutes, intervalToDuration, format, formatDuration, addHours, isAfter } from 'date-fns';
import { toZonedTime, fromZonedTime } from 'date-fns-tz';
import PollTemplateInfoPanel  from '@/components/poll_template/info_panel';
import PollEventFields from '@/components/poll/event/fields.vue';
import RecipientsAutocomplete from '@/components/common/recipients_autocomplete';
import PollScheduleModal from '@/components/poll/common/schedule_modal.vue';
import { HandleDirective } from 'vue-slicksort';
import { useCurrentUserGroups } from '@/composables/useCurrentUserGroups';
import { pollReminderItems } from '@/shared/helpers/poll_reminder_items';
import { mdiGreaterThan, mdiGreaterThanOrEqual } from '@mdi/js';

const props = defineProps({
  poll: Object,
  redirectOnSave: Boolean
});

const emit = defineEmits(['setPoll', 'saveSuccess']);

const router = useRouter();
const route = useRoute();
const { t } = useI18n();
const { smAndDown } = useDisplay();

// url_for mixin functionality
const urlFor = (model, action, params) => LmoUrlService.route({model, action, params});
const mergeQuery = (obj) => ({query: pickBy(Object.assign({}, route.query, obj), identity)});

const { loadGroups } = useCurrentUserGroups();

// Template refs
const rootEl = ref(null);
const form = ref(null);

// Wizard state (pure client-side until final submit on Step 3)
const isWizard = ref(props.poll.isNew());
const wizardStep = ref(1);
const maxWizardStep = ref(1);
const initialRecipients = ref([]);
const prefillReady = ref(false);
const prefillLoadedKey = ref(null);
const noDelegatesHint = ref(false);
const issueVotesToNewMembers = ref(true);
const recipientsReset = ref(false);

const scrollWizardTop = () => {
  nextTick(() => {
    rootEl.value?.scrollIntoView?.({ behavior: 'smooth', block: 'start' });
  });
};

const someRecipients = computed(() => Boolean(
  props.poll.recipientAudience ||
  props.poll.recipientUserIds?.length ||
  props.poll.recipientEmails?.length ||
  props.poll.recipientChatbotIds?.length
));

const hasVoterRecipients = computed(() => Boolean(
  props.poll.recipientAudience ||
  props.poll.recipientUserIds?.length ||
  props.poll.recipientEmails?.length
));

const selectedPollHomeAudience = computed(() => {
  const kinds = String(props.poll.recipientAudience || '')
    .split(',')
    .map(kind => kind.trim())
    .filter(Boolean);
  if (props.poll.groupId) {
    return kinds.includes('group') || kinds.includes(`group-${props.poll.groupId}`);
  }
  return kinds.includes('topic');
});

const hasWizardVoters = computed(() => hasVoterRecipients.value || isDirect.value);

const audienceLabel = (audience) => {
  switch (audience.kind) {
    case 'group':
      return t('announcement.audiences.group', { name: audience.name });
    case 'delegates':
      return t('announcement.audiences.delegates_of_group', { name: audience.name });
    case 'topic':
      return t('announcement.audiences.topic');
    default:
      return audience.name;
  }
};

const loadInitialAudience = async () => {
  const targetParams = props.poll.bestNamedId ? props.poll.bestNamedId() : {};
  const cacheKey = `${props.poll.groupId || ''}:${props.poll.topicId || ''}:${pollTemplate.value?.voterAudience || ''}`;
  if (prefillLoadedKey.value === cacheKey && prefillReady.value) { return; }

  noDelegatesHint.value = false;
  if (!Object.keys(targetParams).length) {
    initialRecipients.value = [];
    prefillLoadedKey.value = cacheKey;
    prefillReady.value = true;
    return;
  }

  try {
    let preferred = pollTemplate.value?.voterAudience || null;
    const templateKeyOrId = props.poll.pollTemplateKeyOrId?.();
    if (!preferred && templateKeyOrId && Records.pollTemplates?.findOrFetchByKeyOrId) {
      const template = await Records.pollTemplates.findOrFetchByKeyOrId(templateKeyOrId);
      preferred = template?.voterAudience || null;
    }
    preferred ||= 'group';

    if (preferred === 'none') {
      initialRecipients.value = [];
      return;
    }

    const targetId = preferred === 'delegates'
      ? (props.poll.groupId ? `delegates-${props.poll.groupId}` : null)
      : (props.poll.groupId ? `group-${props.poll.groupId}` : 'topic');
    if (!targetId) {
      initialRecipients.value = [];
      return;
    }

    const data = await Records.fetch({
      path: 'announcements/available_audiences',
      params: {
        include_actor: 1,
        ...targetParams
      }
    });
    const match = (data?.audiences || []).find(a =>
      a.id === targetId || (preferred === 'group' && props.poll.groupId && a.id === 'group')
    );
    if (match) {
      initialRecipients.value = [{
        id: match.id,
        type: 'audience',
        kind: match.kind,
        icon: 'mdi-account-group',
        name: audienceLabel(match),
        size: match.size
      }];
    } else {
      initialRecipients.value = [];
      if (preferred === 'delegates') { noDelegatesHint.value = true; }
    }
  } catch (_error) {
    initialRecipients.value = [];
  } finally {
    prefillLoadedKey.value = cacheKey;
    prefillReady.value = true;
    recipientsReset.value = !recipientsReset.value;
  }
};

watch(() => props.poll.groupId, () => {
  if (isWizard.value && prefillLoadedKey.value) {
    prefillReady.value = false;
    props.poll.recipientAudience = null;
    props.poll.recipientUserIds = [];
    props.poll.recipientEmails = [];
    props.poll.recipientChatbotIds = [];
  }
});

// Data
const loading = ref(false);
const newOption = ref(null);
const lastPollType = ref(props.poll.pollType);
const pollOptions = ref(props.poll.pollOptionsAttributes || props.poll.clonePollOptions());
const pollTemplate = ref(null);
const currentHideResults = ref(props.poll.hideResults);
const initialWeightedVoting = ref(props.poll.weightedVoting);
const hideResultsItems = ref([
  { title: I18n.global.t('poll_common_card.do_not_hide_results'), value: 'off' },
  { title: I18n.global.t('poll_common_card.until_you_vote'), value: 'until_vote' },
  { title: I18n.global.t('poll_common_card.until_voting_is_closed'), value: 'until_closed' }
]);
const currentTimeZone = computed(() => Session.user().timeZone);
const currentDate = format(toZonedTime(new Date(), currentTimeZone.value), 'yyyy-MM-dd');
const newDateOption = ref(fromZonedTime(`${currentDate} 12:00`, currentTimeZone.value));
const minDate = ref(new Date());

const stvMethodItems = [
  { title: I18n.global.t('poll_stv_form.method_scottish'), value: 'scottish' },
  { title: I18n.global.t('poll_stv_form.method_meek'), value: 'meek' }
];
const stvQuotaItems = [
  { title: I18n.global.t('poll_stv_form.quota_droop'), value: 'droop' },
  { title: I18n.global.t('poll_stv_form.quota_hare'), value: 'hare' }
];
const quorumOperatorItems = computed(() => [
  { title: t('poll_common_form.quorum_at_least'), value: 'gte', icon: mdiGreaterThanOrEqual },
  { title: t('poll_common_form.quorum_more_than'), value: 'gt', icon: mdiGreaterThan }
]);
const quorumPlaceholderKey = computed(() => {
  const suffix = props.poll.quorumOperator === 'gt' ? '_gt' : '';
  return props.poll.weightedVoting
    ? `poll_common_form.quorum_vote_weight_placeholder${suffix}`
    : `poll_common_form.quorum_voters_placeholder${suffix}`;
});

// Methods
const validate = (field) => {
  return [ () => props.poll.errors[field] === undefined || props.poll.errors[field][0] ];
};

const optionHasVotes = (option) => {
  return (props.poll.results.find(o => o.id === option.id) || {vote_count: 0}).vote_count > 0;
};

const setPollOptionPriority = () => {
  let i = 0;
  pollOptions.value.forEach(o => o.priority = 0);
  visiblePollOptions.value.forEach(o => o.priority = i++);
};

const removeOption = (option) => {
  if (optionHasVotes(option)) {
    if (!confirm(I18n.global.t("poll_common_form.option_has_votes_confirm_delete"))) { return; }
  }

  newOption.value = null;
  if (option.id) {
    option.name = '';
    option.meaning = '';
    option['_destroy'] = 1;
  } else {
    pollOptions.value = without(pollOptions.value, option);
  }
};

const addDateOption = () => {
  setTimeout(() => {
    const optionName = newDateOption.value.toJSON();
    if (some(pollOptions.value, o => o.name === optionName)) {
      Flash.error('poll_poll_form.option_already_added');
    } else {
      pollOptions.value.push({name: optionName});
    }
  });
};

const addOption = () => {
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
      poll: props.poll,
      submitFn: option => {
        if (some(pollOptions.value, o => o.name.toLowerCase() === option.name.toLowerCase())) {
          Flash.error('poll_poll_form.option_already_added');
        } else {
          pollOptions.value.push(option);
        }
      }
    }
  });
};

const setAnonymousVoting = (value) => {
  if (!value) { return; }
  props.poll.hideResults = 'until_closed';
  props.poll.stanceReasonRequired = 'disabled';
  props.poll.notifyOnClosingSoon = 'voters_uncast';
};

const editOption = (option) => {
  const clone = pick(option, 'name', 'icon', 'meaning', 'prompt', 'testOperator', 'testPercent', 'testAgainst', 'excludeFromVotesCast');

  EventBus.$emit('openModal', {
    component: 'PollOptionForm',
    props: {
      edit: true,
      pollOption: clone,
      poll: props.poll,
      submitFn: clone => {
        Object.assign(option, clone);
      }
    }
  });
};

const persistPoll = ({ flashKey, flashArgs } = {}) => {
  loading.value = true;
  props.poll.setErrors({});
  setPollOptionPriority();
  props.poll.pollOptionsAttributes = pollOptions.value.map((o) => mapKeys(o, (_, k) => k === '_destroy' ? k : snakeCase(k)));
  return props.poll.save().then(data => {
    EventBus.$emit('deleteDraft', 'poll', props.poll.id, 'details');

    const poll = Records.polls.find(data.polls[0].id);
    initialWeightedVoting.value = poll.weightedVoting;

    if (props.redirectOnSave) { router.replace(urlFor(poll)); }
    emit('saveSuccess', poll);
    if (flashKey) {
      Flash.success(flashKey, flashArgs || { poll_type: poll.translatedPollTypeCaps() });
    }
    return poll;
  }).catch(error => {
    const step1Fields = ['title', 'choiceCountMin', 'pointsPerVoter', 'eventStartsAt', 'eventEndsAt', 'timeZone', 'pollOptions', 'quorumPct', 'quorumOperator'];
    if (isWizard.value && step1Fields.some(field => props.poll.errors[field])) {
      wizardStep.value = 1;
      scrollWizardTop();
    }
    form.value?.validate();
    Flash.serverError(error, ['title', 'choiceCountMin', 'pointsPerVoter', 'closingAt', 'openingAt', 'eventStartsAt', 'eventEndsAt', 'timeZone', 'pollOptions', 'quorumPct', 'quorumOperator']);
  }).finally(() => loading.value = false);
};

const validateStep1 = async () => {
  const result = await form.value?.validate();
  if (result && !result.valid) { return false; }
  if (!String(props.poll.title || '').trim()) {
    props.poll.setErrors({ title: [t('common.validation.required')] });
    await form.value?.validate();
    Flash.serverError({ errors: { title: [t('common.validation.required')] } }, ['title']);
    return false;
  }
  return true;
};

const goToWizardStep = async (nextStep) => {
  if (nextStep === wizardStep.value) { return; }
  if (wizardStep.value === 1 && nextStep > 1 && !(await validateStep1())) { return; }
  if (nextStep >= 2) { props.poll.notifyRecipients = false; }
  wizardStep.value = nextStep;
  maxWizardStep.value = Math.max(maxWizardStep.value, nextStep);
  scrollWizardTop();
  if (nextStep >= 2) { loadInitialAudience(); }
};

const submit = async () => {
  if (isWizard.value) {
    await goToWizardStep(2);
    return;
  }

  persistPoll({ flashKey: 'poll_common_form.poll_type_updated' });
};

const submitWizard = ({ openMode, openingAt, closingAt, notifyRecipients, notifyOnOpen, message }) => {
  const autoIssue = Boolean(selectedPollHomeAudience.value && issueVotesToNewMembers.value);
  props.poll.includeActor = true;
  props.poll.specifiedVotersOnly = !(autoIssue || isDirect.value);

  if (openMode === 'now') {
    props.poll.openNow = true;
    props.poll.openingAt = null;
    props.poll.closingAt = closingAt;
    props.poll.notifyRecipients = notifyRecipients;
    props.poll.notifyOnOpen = notifyRecipients;
    props.poll.recipientMessage = message;
  } else if (openMode === 'schedule') {
    props.poll.openNow = false;
    props.poll.openingAt = openingAt;
    props.poll.closingAt = closingAt;
    props.poll.notifyRecipients = false;
    props.poll.notifyOnOpen = notifyOnOpen;
    props.poll.recipientMessage = null;
  } else {
    props.poll.openNow = false;
    props.poll.openingAt = null;
    props.poll.closingAt = closingAt || null;
    props.poll.notifyRecipients = false;
    props.poll.notifyOnOpen = true;
    props.poll.recipientMessage = null;
  }

  const flashKey = openMode === 'now'
    ? 'poll_common_form.voting_opened'
    : (openMode === 'schedule' ? 'poll_common_form.voting_scheduled' : 'poll_common_form.poll_saved_as_draft');
  persistPoll({ flashKey });
};

// Computed
const titlePlaceholder = computed(() => {
  if (pollTemplate.value && pollTemplate.value.titlePlaceholder) {
    return I18n.global.t('common.prefix_eg', {val: pollTemplate.value.titlePlaceholder});
  } else {
    return I18n.global.t('poll_proposal_form.title_placeholder');
  }
});

const knownOptions = computed(() => {
  return (AppConfig.pollTypes[props.poll.pollType].common_poll_options || []);
});

const formattedDuration = computed(() => {
  if (!props.poll.meetingDuration) { return ''; }
  const minutes = parseInt(props.poll.meetingDuration);
  const duration = intervalToDuration({ start: new Date, end: addMinutes(new Date, minutes) });
  return formatDuration(duration, { format: ['hours', 'minutes'] });
});

const visiblePollOptions = computed(() => pollOptions.value.filter(o => !o._destroy));

const hasOptions = computed(() => props.poll.config().has_options);
const minOptions = computed(() => props.poll.config().min_options);
const allowAnonymous = computed(() => !props.poll.config().prevent_anonymous);
const allowWeightedVoting = computed(() => !props.poll.config().prevent_weighted_voting);
const willTurnOffWeightedVoting = computed(() => !props.poll.isNew() && initialWeightedVoting.value && !props.poll.weightedVoting);
const willTurnOnWeightedVoting = computed(() => !props.poll.isNew() && !initialWeightedVoting.value && props.poll.weightedVoting);

const stanceReasonRequiredItems = computed(() => [
  {title: I18n.global.t('poll_common_form.stance_reason_required'), value: 'required'},
  props.poll.pollType === 'proposal' && {title: I18n.global.t('poll_common_form.stance_reason_required_for_disagree_or_block'), value: 'required_for_disagree_or_block'},
  props.poll.pollType === 'proposal' && {title: I18n.global.t('poll_common_form.stance_reason_required_for_block'), value: 'required_for_block'},
  {title: I18n.global.t('poll_common_form.stance_reason_optional'), value: 'optional'},
  {title: I18n.global.t('poll_common_form.stance_reason_disabled'), value: 'disabled'}
].filter(Boolean));

const titlePath = computed(() => {
  return (isWizard.value && 'action_dock.new_poll_type') || 'action_dock.edit_poll_type';
});

const titleVisible = (visible) => {
  if (props.redirectOnSave) { EventBus.$emit('content-title-visible', visible); }
};

const titleArgs = computed(() => {
  return {pollType: props.poll.translatedPollType().toLowerCase()};
});

const closesSoon = computed(() => {
  return Boolean(props.poll.closingAt && !isAfter(props.poll.closingAt, addHours(new Date(), 24)));
});

const closingSoonItems = computed(() => pollReminderItems(t));

const optionFormat = computed(() => props.poll.pollOptionNameFormat);
const hasOptionIcon = computed(() => props.poll.config().has_option_icon);

const isDirect = computed(() => !props.poll.topicId && !props.poll.groupId);

const helpPath = computed(() => {
  if (isWizard.value && wizardStep.value === 2) {
    return 'en/user_manual/polls/manage_voters#invite-people-to-vote';
  }
  if (isWizard.value && wizardStep.value === 3) {
    return 'en/user_manual/polls/settings#open-and-close';
  }
  return 'en/user_manual/polls/settings';
});

const groupItems = computed(() => {
  const groups = Session.user().groups().filter(g => PollAbility.canCreateInGroup(g));
  const selectedGroup = props.poll.groupId && props.poll.group();
  if (selectedGroup && !groups.some(group => group.id === selectedGroup.id)) {
    groups.push(selectedGroup);
  }
  return groups.map(g => ({
    title: g.fullName,
    value: g.id
  }));
});

// Lifecycle
onMounted(() => {
  if (props.redirectOnSave) {
    EventBus.$emit('content-title-visible', false);
    EventBus.$emit('currentComponent', { title: I18n.global.t(titlePath.value, titleArgs.value), page: 'pollFormPage' });
  }
  loadGroups();

  Records.pollTemplates.findOrFetchByKeyOrId(props.poll.pollTemplateKeyOrId()).then(template => {
    pollTemplate.value = template;
  });
});

// Expose handle directive for template
defineOptions({
  directives: { handle: HandleDirective }
});
</script>
<template lang="pug">
.poll-common-form(ref="rootEl")
  v-card-title.px-0.pt-4.d-flex.align-center
    span(tabindex="-1" v-intersect="{handler: titleVisible}" v-t="{path: titlePath, args: titleArgs}")
    v-spacer
    help-btn.text-medium-emphasis.mr-2(:path="helpPath" variant="text")

    v-btn(v-if="poll.id" icon variant="text" :to="urlFor(poll)" aria-hidden='true')
      common-icon(name="mdi-close")
    v-btn.dismiss-modal-button(v-else icon variant="text" @click="$emit('setPoll', null)" aria-hidden='true')
      common-icon(name="mdi-close")

  poll-common-wizard-steps.mb-2(v-if="isWizard" :step="wizardStep" :max-step="maxWizardStep" @update:step="goToWizardStep")

  .poll-members-form(v-if="isWizard" v-show="wizardStep === 2")
    .pt-2.pb-4
      v-alert.poll-members-form__no-delegates-hint.mb-3(v-if="noDelegatesHint && !someRecipients" density="compact" type="info" variant="tonal")
        span {{ t('poll_common_form.no_delegates_in_group_hint') }}
      v-alert.mb-3(v-if="isDirect" density="compact" type="info" variant="tonal")
        span {{ t('poll_common_form.direct_poll_self_voter_hint') }}
      recipients-autocomplete(
        v-if="prefillReady"
        :label="t('poll_common_form.find_or_invite_voters')"
        :placeholder="t('announcement.form.placeholder')"
        :model="poll"
        :reset="recipientsReset"
        :excludedAudiences="['voters', 'voters_uncast', 'non_voters', 'voters_cast']"
        :initialRecipients="initialRecipients"
        includeActor
        :excludeMembers="false"
      )
      v-checkbox.poll-members-form__issue-to-new-members.mt-2(
        v-if="someRecipients && selectedPollHomeAudience"
        v-model="issueVotesToNewMembers"
        :label="t(poll.groupId ? 'poll_common_form.issue_votes_to_new_group_members' : 'poll_common_form.issue_votes_to_new_thread_members')"
        density="compact"
        hide-details
      )
      v-alert.mt-3(v-if="poll.anonymous && poll.weightedVoting" density="compact" type="info" variant="tonal")
        span {{ t('poll_common_form.custom_weights_draft_hint') }}
    v-divider.mt-2
    .poll-members-form__wizard-footer.d-flex.flex-wrap.align-center.ga-3.py-3
      v-btn.poll-members-form__back-btn(variant="text" @click="goToWizardStep(1)") {{ t('common.action.back') }}
      v-spacer
      v-btn.poll-members-form__next-btn(
        color="primary"
        variant="elevated"
        @click="goToWizardStep(3)"
      ) {{ t('poll_common_form.next_open_and_close') }}

  poll-schedule-modal(
    v-if="isWizard && maxWizardStep >= 3"
    v-show="wizardStep === 3"
    inline
    wizard
    :poll="poll"
    :has-voters="hasWizardVoters"
    :saving-external="loading"
    @back="goToWizardStep(2)"
    @submit="submitWizard"
  )

  v-form(v-show="!isWizard || wizardStep === 1" ref="form" @submit.prevent="submit")

    poll-template-info-panel.mb-4(v-if="pollTemplate" :poll-template="pollTemplate")

    v-select.poll-common-form__group-select(
      v-if="!poll.topicId && !isDirect"
      v-model="poll.groupId"
      :items="groupItems"
      :label="t('common.group')"
    )
    v-alert.poll-common-form__direct-hint.mb-4(
      v-if="isDirect && !poll.id"
      type="info"
      variant="tonal"
      density="compact"
    ) {{ t('discussion_form.direct_thread_hint') }}

    v-text-field.poll-common-form-fields__title.mb-2(
      type='text'
      required='true'
      :placeholder="titlePlaceholder"
      :label="$t('poll_common_form.title')"
      v-model='poll.title'
      :rules="validate('title')"
      maxlength='250'
    )


    lmo-textarea.poll-common-form-fields__details(
      :model='poll'
      field="details"
      :placeholder="$t('poll_common_form.details_placeholder')"
      :label="$t('poll_common_form.details')"
    )

    poll-event-fields(v-if="poll.pollType === 'event'" :poll="poll")

    template(v-if="hasOptions && poll.pollType !== 'event'")
      v-divider.my-4
      .text-body-large.py-2.poll-common-form__options-heading( v-t="'poll_common_form.options'")
      //p.text-body-small.text-medium-emphasis(v-if="optionFormat == 'iso8601'" v-t="'poll_meeting_form.participants_see_local_times'")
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
          v-for="(option, priority) in visiblePollOptions"
          :index="priority"
          :key="option.name"
        )
          v-list-item.mb-2.poll-common-form__option(
            :class="option.icon && 'poll-common-form__option--' + option.icon"
            lines="two"
            rounded
            variant="tonal"
            style="user-select: none"
            @click="smAndDown && poll.pollType != 'meeting' ? editOption(option) : null"
          )
            template(v-slot:prepend v-if="hasOptionIcon" v-handle)
              v-avatar(:size="smAndDown ? 36 : 48")
                img(:src="'/img/' + option.icon + '.svg?v=20260721'" :width="smAndDown ? 36 : 48" :height="smAndDown ? 36 : 48" aria-hidden="true")

            v-list-item-title(v-handle style="white-space: normal")
              span(v-if="optionFormat == 'i18n'" v-t="'poll_proposal_options.'+option.name")
              span(v-if="optionFormat == 'plain'") {{option.name}}
              span(v-if="optionFormat == 'iso8601'")
                poll-meeting-time(:name="option.name" :zone="currentTimeZone")
            v-list-item-subtitle.poll-common-vote-form__allow-wrap
              p.font-italic.mb-1(v-if="option.excludeFromVotesCast") {{ t('poll_option_form.excluded_from_votes_cast') }}
              p.font-italic.mb-1(v-t="{path: `poll_option_form.${option.testOperator}_${option.testAgainst}`, args: {percent: option.testPercent} }" v-if="option.testOperator")
              p {{option.meaning}}

            template(v-slot:append)
              div.ml-0(v-if="poll.pollType != 'meeting' && !smAndDown")
                v-btn.poll-common-form__edit-option(icon variant="text" @click.stop="editOption(option)" :title="$t('common.action.edit')")
                  common-icon(name="mdi-pencil")
              v-btn(
                icon
                :density="smAndDown ? 'compact' : 'default'"
                variant="text"
                @click.stop="removeOption(option)"
                :title="$t('common.action.delete')"
              )
                common-icon(name="mdi-delete")
              common-icon(name="mdi-drag-vertical" style="cursor: grab" v-handle :title="$t('common.action.move')" v-if="poll.pollType != 'meeting'")

      template(v-if="optionFormat == 'i18n'")
        p This poll cannot have new options added. (contact support if you see this message)

      template(v-if="optionFormat == 'plain'")
        .d-flex.justify-center
          v-btn.poll-common-form__add-option-btn.my-2(
            variant="tonal"
            color="primary"
            @click="addOption"
          )
            span(v-t="'poll_common_add_option.modal.title'")

      template(v-if="optionFormat == 'iso8601'")
        .text-body-large.py-2(v-t="'poll_poll_form.new_option'")
        .d-flex.align-center
          date-time-picker(:min="minDate" v-model="newDateOption" :time-zone="currentTimeZone")
          v-btn.poll-meeting-form__option-button.ml-4(
            color="primary" variant="tonal"
            @click='addDateOption()'
          )
            span(v-t="'poll_poll_form.add_option_placeholder'")
        .d-flex.align-center.mt-4
          v-text-field.poll-meeting-form__duration.flex-grow-1(
            :label="$t('poll_meeting_form.meeting_duration')"
            v-model="poll.meetingDuration"
            :hint="formattedDuration ? formattedDuration : null"
            type="number"
          )

    template(v-if="poll.pollType == 'count'")
      p.text-body-large.mb-2(v-t="'poll_count_form.agree_target_helptext'")
      .d-flex
        v-text-field.poll-common-form__agree-target(
          v-model="poll.agreeTarget"
          type="number"
          :step="1"
          :label="$t('poll_count_form.agree_target_label')"
        )

    template(v-if="poll.pollType == 'score'")
      v-divider.my-4
      p.mt-4.text-body-large.mb-4(v-t="'poll_common_form.define_minimum_and_maxmimum_score'")
      .d-flex
        v-text-field.poll-score-form__min.mr-2(
          v-model="poll.scoreMin"
          type="number"
          :step="1"
          :label="$t('poll_common.min_score')")
        v-text-field.poll-score-form__max(
          v-model="poll.scoreMax"
          type="number"
          :step="1"
          :label="$t('poll_common.max_score')")

    template(v-if="poll.pollType == 'poll'")
      v-divider.my-4
      p.mt-4.text-body-large.mb-4(v-t="'poll_common_form.how_many_options_can_a_voter_choose'")
      .d-flex
        v-text-field.poll-common-form__minimum-stance-choices.mr-2(
          v-model="poll.choiceCountMin"
          type="number"
          :step="1"
          :hint="$t('poll_common_form.choose_at_least')"
          :label="$t('poll_common_form.minimum_choices')")
        v-text-field.poll-common-form__maximum-stance-choices(
          v-model="poll.choiceCountMax"
          type="number"
          :step="1"
          :hint="$t('poll_common_form.choose_at_most')"
          :label="$t('poll_common_form.maximum_choices')")

    template(v-if="poll.pollType == 'ranked_choice'")
      v-divider.my-4
      p.mt-4.text-body-large.mb-2(v-t="'poll_ranked_choice_form.minimum_stance_choices_helptext'")
      .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_ranked_choice_form.how_many_ranking_positions_explained'")
      .d-flex.align-center(v-if="poll.pollType == 'ranked_choice'")
        v-text-field.lmo-number-input(
          v-model="poll.choiceCountMin"
          :label="$t('poll_ranked_choice_form.number_of_choices')"
          type="number"
          :min="1"
          :max="poll.pollOptionNames.length"
          :rules="validate('choiceCountMin')"
        )

    template(v-if="poll.pollType == 'stv'")
      v-divider.my-4
      p.mt-4.text-body-large.mb-2(v-t="'poll_stv_form.settings_title'")
      .text-body-medium.pb-4.text-medium-emphasis(v-t="'poll_stv_form.settings_helptext'")
      v-text-field.lmo-number-input(
        v-model="poll.stvSeats"
        :label="$t('poll_stv_form.seats_label')"
        type="number"
        :min="1"
        :max="poll.pollOptionNames.length - 1"
        :rules="validate('stvSeats')"
      )
      v-select.mt-2(
        v-model="poll.stvMethod"
        :items="stvMethodItems"
        :label="$t('poll_stv_form.method_label')"
        :rules="validate('stvMethod')"
      )
      v-select.mt-2(
        v-model="poll.stvQuota"
        :items="stvQuotaItems"
        :label="$t('poll_stv_form.quota_label')"
        :rules="validate('stvQuota')"
      )

    template(v-if="poll.pollType == 'dot_vote'")
      v-divider.my-4
      p.mt-4.text-body-large.mb-4(v-t="'poll_common_form.how_many_points_does_each_voter_have_to_allocate'")
      v-text-field(
        :label="$t('poll_dot_vote_form.dots_per_person')"
        type="number"
        min="1"
        v-model="poll.pointsPerVoter"
        :rules="validate('pointsPerVoter')"
      )

    template(v-if="poll.config().allow_none_of_the_above")
      v-divider.my-4
      v-checkbox.poll-settings-allow-none-of-the-above(
        hide-details
        v-model="poll.showNoneOfTheAbove"
        :label="$t('poll_common_settings.show_none_of_the_above')"
      )

    .poll-common-form__settings.my-4
      template(v-if="allowAnonymous")
        v-divider.my-4
        .poll-common-form__anonymous-voting-title.text-body-large.pb-2 {{ t('poll_common_form.anonymous_voting') }}
        .poll-common-form__anonymous-voting-explanation.text-body-medium.pb-2.text-medium-emphasis
          span {{ t('poll_common_form.anonymous_votes_stored_separately') }}
          help-link.ml-1(path="user_manual/polls/anonymous_voting")
        v-checkbox.poll-settings-anonymous(
          hide-label
          :disabled="!!poll.openedAt"
          v-model="poll.anonymous"
          @update:model-value="setAnonymousVoting"
          :label="$t('poll_common_form.votes_are_anonymous')")

      template(v-if="allowWeightedVoting")
        v-divider.my-4
        .poll-common-form__weighted-voting-title.text-body-large.pb-2 {{ t('poll_common_form.weighted_voting') }}
        .text-body-medium.pb-2.text-medium-emphasis
          span {{ t('poll_common_form.give_voters_different_vote_weights') }}
          help-link.ml-1(path="user_manual/polls/weighted_voting")
        v-checkbox.poll-settings-weighted-voting(
          hide-details
          :disabled="poll.anonymous && !!poll.openedAt"
          v-model="poll.weightedVoting"
          :label="t('poll_common_form.use_weighted_voting')")
        p.poll-common-form__anonymous-weighted-note.text-body-small.text-medium-emphasis.mt-1(v-if="poll.anonymous && poll.weightedVoting") {{ t('poll_common_form.anonymous_weighted_voting_note') }}
        v-alert.mt-2(v-if="willTurnOffWeightedVoting" type="warning" variant="tonal" density="compact")
          span.mr-1(v-if="poll.openedAt") {{ t('poll_common_form.issued_vote_weights_will_change') }}
          span {{ t('poll_common_form.weighted_voting_off_warning') }}
        v-alert.mt-2(v-if="willTurnOnWeightedVoting" :type="poll.openedAt ? 'warning' : 'info'" variant="tonal" density="compact")
          span.mr-1(v-if="poll.openedAt") {{ t('poll_common_form.issued_vote_weights_will_change') }}
          span {{ t(poll.groupId ? 'poll_common_form.weighted_voting_on_group' : 'poll_common_form.weighted_voting_on_direct') }}

      template(v-if="poll.config().allow_quorum")
        v-divider.my-4
        .poll-common-form__quorum-title.text-body-large.pb-2 {{ t('poll_common_form.quorum') }}
        .poll-common-form__quorum-hint.text-body-medium.pb-4.text-medium-emphasis
          span {{ t(poll.weightedVoting ? 'poll_common_form.quorum_vote_weight_hint' : 'poll_common_form.quorum_hint') }}
          help-link.ml-1(path="user_manual/polls/quorum")
        .poll-common-form__quorum-fields.d-flex.flex-column.flex-sm-row.ga-4.mb-4
          v-select.poll-common-form__quorum-operator(
            v-model="poll.quorumOperator"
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
            v-model="poll.quorumPct"
            :label="t('poll_common_form.quorum')"
            :placeholder="t(quorumPlaceholderKey)"
            :min="0"
            :max="poll.quorumOperator === 'gt' ? 99 : 100"
            :rules="validate('quorumPct')"
            autocomplete="off"
            control-variant="hidden"
            style="flex: 1 1 auto"
            hide-details="auto"
          )
            template(v-slot:append-inner)
              span.mr-4 %
        .poll-common-form__quorum-tip.text-body-medium.pb-4.font-italic.text-medium-emphasis(
          v-if="poll.quorumPct && poll.pollType == 'proposal' && poll.config().allow_vote_share_requirement"
        ) {{ t('poll_common_form.quorum_tip_vote_share_requirement') }}

      v-divider.my-4
      .poll-common-form__reminder-title.text-body-large.pb-2(v-t="'poll_common_form.reminder_notification'")
      .text-body-medium.pb-4.text-medium-emphasis
        span {{ t('poll_common_form.reminder_helptext') }}
        help-link.ml-1(path="user_manual/polls/settings#reminder")
      p(v-if="closesSoon"
        v-t="{path: 'poll_common_settings.notify_on_closing_soon.voting_closes_too_soon', args: {pollType: poll.translatedPollType()}}")
      v-select.poll-common-settings__notify-on-closing-soon(
        :disabled="poll.anonymous"
        :label="$t('poll_common_settings.notify_on_closing_soon.voting_title')"
        v-model="poll.notifyOnClosingSoon"
        :items="closingSoonItems")

      template(v-if="allowAnonymous")
        v-divider.my-4
        .text-body-large.pb-2(v-t="'poll_common_card.hide_results'")
        .text-body-medium.pb-4.text-medium-emphasis
          span {{ t('poll_common_form.hide_results_description') }}
          help-link.ml-1(path="user_manual/polls/settings#hide-results")
        v-select.poll-common-settings__hide-results(
          :label="$t('poll_common_card.hide_results')"
          :items="hideResultsItems"
          v-model="poll.hideResults"
          :disabled="poll.anonymous || (!!poll.openedAt && currentHideResults == 'until_closed')"
        )

      template(v-if="poll.config().can_shuffle_options")
        v-divider.my-4
        .poll-common-form__shuffle-title.text-body-large.pb-2(v-t="'poll_common_settings.shuffle_options'")
        .poll-common-form__shuffle-hint.text-body-medium.pb-2.text-medium-emphasis(v-t="'poll_common_settings.reduce_bias_by_showing_options_in_random_order'")
        v-checkbox.poll-settings-shuffle-options(
          hide-details
          v-model="poll.shuffleOptions"
          :label="$t('poll_common_settings.show_options_in_random_order')")

      template(v-if="!poll.config().hide_reason_required")
        v-divider.my-4
        .text-body-large.pb-2(v-t="'poll_common_form.vote_reason'")
        .text-body-medium.pb-4.text-medium-emphasis
          span {{ t('poll_common_form.vote_reason_description') }}
          help-link.ml-1(path="user_manual/polls/settings#vote-reason")
        v-select.poll-common-form__stance-reason-required(
          :disabled="poll.anonymous"
          :label="$t('poll_common_form.stance_reason_required_label')"
          :items="stanceReasonRequiredItems"
          v-model="poll.stanceReasonRequired"
        )

        v-text-field(
          v-if="poll.stanceReasonRequired != 'disabled' && !poll.config().per_option_reason_prompt"
          v-model="poll.reasonPrompt"
          :label="$t('poll_common_form.reason_prompt')"
          :placeholder="$t('poll_option_form.prompt_hint')")

        v-checkbox(
          v-if="poll.stanceReasonRequired != 'disabled'"
          v-model="poll.limitReasonLength"
          :label="$t('poll_common_form.limit_reason_length')"
        )

      common-notify-fields(v-if="poll.id && !isWizard" :model="poll" includeActor)

    v-card-actions.poll-common-form-actions
      v-spacer

      v-btn.poll-common-form__submit(
        color="primary"
        type="submit"
        :loading="loading"
        :disabled="hasOptions && pollOptions.length < minOptions"
        variant="elevated"
      )
        span(v-if='isWizard') {{ t('poll_common_form.next_voters') }}
        span(v-else) {{ t('common.action.save_changes') }}

</template>

<style scoped>
.poll-common-form {
  scroll-margin-top: 72px;
}
</style>
