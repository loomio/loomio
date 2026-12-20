<script setup lang="js">
import { computed, onMounted, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { VCard, VCardActions, VCardText } from 'vuetify/components';
import { addDays, isAfter, isValid, startOfHour } from 'date-fns';
import Flash from '@/shared/services/flash';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import PollService from '@/shared/services/poll_service';
import { exact } from '@/shared/helpers/format_time';

const props = defineProps({
  poll: Object,
  wizard: {
    type: Boolean,
    default: false
  },
  inline: {
    type: Boolean,
    default: false
  },
  hasVoters: {
    type: Boolean,
    default: true
  },
  savingExternal: {
    type: Boolean,
    default: false
  },
  recipientChatbotIds: {
    type: Array,
    default: () => []
  },
  close: Function
});

const emit = defineEmits(['back', 'done', 'submit']);
const { t } = useI18n();

const isNewPoll = computed(() => !props.poll.id);
const isReopen = computed(() => Boolean(props.poll.closedAt));
const isOpen = computed(() => Boolean(props.poll.openedAt && !props.poll.closedAt));
const isScheduled = computed(() => Boolean(props.poll.openingAt && !props.poll.openedAt && !props.poll.closedAt));
const isUnopened = computed(() => !props.poll.openedAt && !props.poll.closedAt);

function defaultClosingDate(base = new Date()) {
  if (!isReopen.value && props.poll.closingAt) {
    const existing = new Date(props.poll.closingAt);
    if (isValid(existing) && isAfter(existing, new Date())) {
      return existing;
    }
  }
  if (!isReopen.value && props.poll.pollType === 'event' && props.poll.eventStartsAt) {
    const eventStart = new Date(props.poll.eventStartsAt);
    if (isValid(eventStart) && isAfter(eventStart, new Date())) {
      return eventStart;
    }
  }
  const days = props.poll.defaultDurationInDays || 7;
  return startOfHour(addDays(base, days));
}

const openMode = ref(isNewPoll.value && !props.hasVoters ? 'draft' : (isScheduled.value ? 'schedule' : 'now'));
const forcedDraft = ref(isNewPoll.value && !props.hasVoters);
const notifyRecipients = ref(true);
const notifyOnOpen = ref(props.poll.notifyOnOpen ?? true);
const message = ref('');
const saving = ref(false);
const isBusy = computed(() => saving.value || props.savingExternal);
const previewNotificationCount = ref(null);
let countRequestSeq = 0;

function fetchPreviewNotificationCount() {
  if (!isNewPoll.value) { return; }
  const emails = props.poll.recipientEmails || [];
  const userIds = props.poll.recipientUserIds || [];
  const chatbotIds = props.poll.recipientChatbotIds || [];
  const audience = props.poll.recipientAudience || null;
  if (!emails.length && !userIds.length && !chatbotIds.length && !audience) {
    previewNotificationCount.value = 0;
    return;
  }
  if (!Records.remote?.fetch) { return; }
  const seq = ++countRequestSeq;
  Records.remote.fetch({
    path: 'announcements/count',
    params: {
      recipient_emails_cmr: emails.join(','),
      recipient_user_xids: userIds.join('x'),
      recipient_chatbot_xids: chatbotIds.join('x'),
      recipient_audience: audience,
      ...(props.poll.bestNamedId ? props.poll.bestNamedId() : {})
    }
  }).then(data => {
    if (seq === countRequestSeq) { previewNotificationCount.value = data.count; }
  }).catch(() => {
    if (seq === countRequestSeq) { previewNotificationCount.value = null; }
  });
}

onMounted(fetchPreviewNotificationCount);

watch(
  () => [
    props.poll.recipientAudience,
    (props.poll.recipientUserIds || []).join(','),
    (props.poll.recipientEmails || []).join(','),
    (props.poll.recipientChatbotIds || []).join(','),
    props.poll.groupId
  ],
  fetchPreviewNotificationCount
);

const notificationCount = computed(() => {
  if (!isUnopened.value) { return null; }
  if (isNewPoll.value) { return previewNotificationCount.value; }
  const actorIsVoter = props.poll.anonymous
    ? Boolean(props.poll.anonymousVoterEligible)
    : Boolean(typeof props.poll.myStance === 'function' && props.poll.myStance());
  const voterRecipients = Math.max(0, (props.poll.voteCountEligible || 0) - (actorIsVoter ? 1 : 0));
  return voterRecipients + (props.recipientChatbotIds?.length || 0);
});

const notificationCountText = computed(() => {
  if (notificationCount.value === null) { return null; }
  if (notificationCount.value === 0) { return t('announcement.form.notified_none'); }
  if (notificationCount.value === 1) { return t('announcement.form.single_notification'); }
  return t('announcement.form.multiple_notifications', { notified: notificationCount.value });
});

watch(() => props.hasVoters, (hasVoters) => {
  if (!isNewPoll.value) { return; }
  if (!hasVoters && openMode.value !== 'draft') {
    openMode.value = 'draft';
    forcedDraft.value = true;
  } else if (hasVoters && forcedDraft.value && openMode.value === 'draft') {
    openMode.value = 'now';
    forcedDraft.value = false;
  }
});

const scheduleState = ref({
  openingAt: isScheduled.value && props.poll.openingAt ? new Date(props.poll.openingAt) : null,
  closingAt: defaultClosingDate(),
  errors: {}
});

const closingFieldKey = ref(0);

watch(() => scheduleState.value.openingAt, (nextOpeningAt) => {
  if (openMode.value !== 'schedule' || !isValid(nextOpeningAt)) { return; }
  if (!isValid(scheduleState.value.closingAt) || !isAfter(scheduleState.value.closingAt, nextOpeningAt)) {
    scheduleState.value.closingAt = startOfHour(addDays(nextOpeningAt, props.poll.defaultDurationInDays || 7));
    closingFieldKey.value += 1;
  }
});

const minClosingDate = computed(() => {
  if (isUnopened.value && openMode.value === 'schedule' && isValid(scheduleState.value.openingAt)) {
    return scheduleState.value.openingAt;
  }
  return new Date();
});

const modalTitle = computed(() => {
  if (isReopen.value) {
    return t('poll_common_reopen_form.title', { poll_type: props.poll.translatedPollType() });
  }
  if (isOpen.value) {
    return t('poll_common_form.change_closing_time');
  }
  return t('poll_common_form.open_and_close');
});

const submitLabel = computed(() => {
  if (isReopen.value) { return t('common.action.reopen'); }
  if (isOpen.value) { return t('common.action.save_changes'); }
  if (openMode.value === 'draft') { return t('poll_common_form.save_draft'); }
  return t(openMode.value === 'schedule' ? 'poll_common_form.schedule_voting' : 'poll_common_form.open_voting');
});

const submitDisabled = computed(() => {
  if (isBusy.value) { return true; }
  if (openMode.value === 'draft') { return false; }
  if (isNewPoll.value && !props.hasVoters) { return true; }
  if (!scheduleState.value.closingAt) { return true; }
  if (isUnopened.value && openMode.value === 'schedule' && !scheduleState.value.openingAt) { return true; }
  return false;
});

function closeModal() {
  if (props.inline) {
    emit('done');
  } else if (props.close) {
    props.close();
  } else {
    EventBus.$emit('closeModal');
  }
}

function goBackToVoters() {
  if (props.inline) {
    emit('back');
    return;
  }
  EventBus.$emit('openModal', {
    component: 'PollMembers',
    persistent: false,
    props: { poll: props.poll, wizard: true }
  });
}

function submit() {
  if (submitDisabled.value) { return; }

  if (isNewPoll.value) {
    emit('submit', {
      openMode: openMode.value,
      openingAt: openMode.value === 'schedule' ? scheduleState.value.openingAt : null,
      closingAt: openMode.value === 'draft' ? null : scheduleState.value.closingAt,
      notifyRecipients: notifyRecipients.value,
      notifyOnOpen: notifyOnOpen.value,
      message: message.value
    });
    return;
  }

  saving.value = true;
  scheduleState.value.errors = {};

  if (isReopen.value) {
    props.poll.closingAt = scheduleState.value.closingAt;
    props.poll.openingAt = null;
    props.poll.reopen().then(() => {
      Flash.success('poll_common_reopen_form.success', { poll_type: props.poll.translatedPollType() });
      const remindAction = PollService.actions(props.poll).remind_poll;
      if (remindAction?.canPerform()) {
        remindAction.perform();
      } else {
        closeModal();
      }
    }).catch(error => {
      Flash.fromServer(error.flash || error);
    }).finally(() => {
      saving.value = false;
    });
    return;
  }

  if (isOpen.value) {
    Records.remote.patch(`polls/${props.poll.id}`, { poll: { closing_at: scheduleState.value.closingAt } }).then(() => {
      return Records.polls?.remote?.fetchById?.(props.poll.id);
    }).then(() => {
      Flash.success('poll_common_form.poll_type_updated', { poll_type: props.poll.translatedPollTypeCaps() });
      closeModal();
    }).catch(error => {
      Flash.fromServer(error.flash || error);
    }).finally(() => {
      saving.value = false;
    });
    return;
  }

  const payload = {
    closing_at: scheduleState.value.closingAt
  };
  if (openMode.value === 'schedule') {
    payload.opening_at = scheduleState.value.openingAt;
    payload.notify_on_open = notifyOnOpen.value;
  } else {
    payload.notify_recipients = notifyRecipients.value;
    payload.recipient_message = message.value;
    if (props.recipientChatbotIds.length) {
      payload.recipient_chatbot_ids = props.recipientChatbotIds;
    }
  }

  Records.polls.remote.postMember(props.poll.key || props.poll.id, 'open', payload).then(() => {
    Flash.success(openMode.value === 'schedule' ? 'poll_common_form.voting_scheduled' : 'poll_common_form.voting_opened');
    closeModal();
  }).catch(error => {
    Flash.fromServer(error.flash || error);
  }).finally(() => {
    saving.value = false;
  });
}
</script>

<template lang="pug">
component.poll-schedule-modal(
  :is="inline ? 'div' : VCard"
  :title="inline ? undefined : modalTitle"
  :style="inline ? undefined : 'max-height: 90vh; display: flex; flex-direction: column; overflow-y: auto'"
)
  template(v-if="!inline" v-slot:append)
    help-btn.text-medium-emphasis.mr-2(path="en/user_manual/polls/settings#open-and-close" variant="text")
    dismiss-modal-button

  component.poll-schedule-modal__body(:is="inline ? 'div' : VCardText" :class="inline ? 'pt-4' : undefined")
    poll-common-wizard-steps.mb-4(v-if="wizard && isUnopened && !inline" :step="3")

    p.text-medium-emphasis.mb-4(v-if="isReopen") {{ t('poll_common_reopen_form.helptext', { poll_type: poll.translatedPollType() }) }}

    template(v-if="isUnopened")
      .text-body-large.mb-2 {{ t('poll_common_form.when_does_voting_open') }}
      v-radio-group.poll-schedule-modal__open-mode.mb-2(v-model="openMode" density="compact" hide-details)
        v-radio(value="now" :disabled="isNewPoll && !hasVoters" :label="t('poll_common_form.open_voting_now')")
        v-radio(value="schedule" :disabled="isNewPoll && !hasVoters" :label="t('poll_common_form.schedule_opening_time')")
        v-radio(v-if="isNewPoll" value="draft" :label="t('poll_common_form.save_as_draft_open_later')")
      p.text-body-small.text-medium-emphasis.mb-3(v-if="isNewPoll && !hasVoters") {{ t('poll_common_form.add_voters_before_opening') }}
      poll-common-opening-at-field.mt-4.mb-2(v-if="openMode === 'schedule'" :poll="scheduleState")

    p.text-body-medium.text-medium-emphasis.mb-4(v-if="isOpen && poll.openedAt")
      | {{ t('poll_common_form.voting_opened_at', { time: exact(poll.openedAt) }) }}

    template(v-if="openMode !== 'draft'")
      .text-body-large.mb-4(:class="{ 'mt-5': isUnopened }") {{ t('poll_common_form.when_does_voting_close') }}
      poll-common-closing-at-field.mb-4(:key="closingFieldKey" :poll="scheduleState" :min-date="minClosingDate")

    template(v-if="isUnopened")
      v-divider.my-4
      v-alert.poll-schedule-modal__draft-hint(v-if="openMode === 'draft'" density="compact" type="info" variant="tonal")
        span {{ t('poll_common_form.save_as_draft_hint') }}
      template(v-else-if="openMode === 'schedule'")
        v-checkbox.poll-schedule-modal__notify-on-open(
          :label="t('poll_common_form.notify_voters_when_voting_opens', { poll_type: poll.translatedPollType() })"
          v-model="notifyOnOpen"
          density="compact"
          hide-details
        )
      template(v-else)
        .d-flex.flex-wrap.align-center.justify-space-between.ga-2(:class="{ 'mb-3': notifyRecipients }")
          v-checkbox.poll-schedule-modal__notify-invitees(
            :label="t('poll_common_form.notify_invitees')"
            v-model="notifyRecipients"
            density="compact"
            hide-details
          )
          span.poll-schedule-modal__notification-count.text-body-small.text-medium-emphasis(
            v-if="notifyRecipients ? notificationCountText : true"
          ) {{ notifyRecipients ? notificationCountText : t('announcement.form.notified_none') }}
        v-textarea.poll-schedule-modal__message(
          v-if="notifyRecipients"
          rows="2"
          auto-grow
          hide-details
          v-model="message"
          :label="t('announcement.form.invitation_message_label')"
          :placeholder="t('announcement.form.poll_reminder.message_placeholder')"
        )

  v-divider.mt-2
  component.d-flex.align-center.py-3(:is="inline ? 'div' : VCardActions" :class="inline ? 'px-0' : 'px-4'")
    v-btn.poll-schedule-modal__back(v-if="(wizard || inline) && isUnopened" variant="text" :disabled="isBusy" @click="goBackToVoters") {{ t('common.action.back') }}
    v-spacer
    v-btn.poll-schedule-modal__submit(
      :class="{ 'poll-common-reopen-form__submit': isReopen }"
      color="primary"
      variant="elevated"
      :loading="isBusy"
      :disabled="submitDisabled"
      @click="submit"
    ) {{ submitLabel }}
</template>
