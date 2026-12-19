<script setup lang="js">
import { computed, onMounted, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import PollService from '@/shared/services/poll_service';

const { selection, onReminded = null, close = null } = defineProps({
  selection: { type: Object, required: true },
  onReminded: { type: Function, default: null },
  close: { type: Function, default: null }
});

const { t } = useI18n();
const audience = ref('voters_uncast');
const message = ref('');
const preview = ref(null);
const loadingPreview = ref(true);
const previewError = ref(false);
const saving = ref(false);

const hasAnonymousPolls = computed(() => {
  if (preview.value) { return preview.value.anonymous_polls_count > 0; }
  return !selection.selectAllMatching && (selection.items || []).some(poll => poll.anonymous);
});

const hasInactivePolls = computed(() =>
  Boolean(preview.value && preview.value.inactive_polls_count > 0)
);

const recipientCount = computed(() => {
  if (!preview.value) { return null; }
  return audience.value === 'voters_uncast'
    ? preview.value.uncast_voters_count
    : preview.value.voters_count;
});

const canSubmit = computed(() => {
  if (saving.value || loadingPreview.value || previewError.value || !preview.value) { return false; }
  if (hasInactivePolls.value) { return false; }
  if (audience.value === 'voters_uncast' && hasAnonymousPolls.value) { return false; }
  return (recipientCount.value || 0) > 0;
});

async function loadPreview() {
  loadingPreview.value = true;
  previewError.value = false;
  try {
    const result = await PollService.remindPreviewBatch(selection.payload);
    preview.value = result;
    if (result.anonymous_polls_count > 0) {
      audience.value = 'voters';
    }
  } catch (_error) {
    previewError.value = true;
  } finally {
    loadingPreview.value = false;
  }
}

function submit() {
  if (!canSubmit.value) { return; }
  saving.value = true;
  PollService.remindBatch({
    ...selection.payload,
    recipient_audience: audience.value,
    recipient_message: message.value
  }).then(() => {
    onReminded?.();
    EventBus.$emit('closeModal');
  }).catch(() => {}).finally(() => {
    saving.value = false;
  });
}

onMounted(loadPreview);
</script>

<template lang="pug">
v-card.batch-poll-remind-form(:title="t('batch_polls.remind_title', { count: selection.count })")
  template(v-slot:append)
    dismiss-modal-button(:close="close")
  v-card-text
    v-alert.mb-3(v-if="selection.selectAllMatching" type="info" variant="tonal" density="compact")
      span {{ t('batch_polls.remind_scope_hint', { count: selection.count, scope: selection.scopeLabel }) }}

    v-progress-linear.mb-3(v-if="loadingPreview" indeterminate)

    v-alert.batch-poll-remind-form__error.mb-3(v-if="previewError" type="error" variant="tonal")
      span {{ t('batch_polls.remind_preview_error') }}
      v-btn.ml-2(size="small" variant="tonal" @click="loadPreview") {{ t('common.action.retry') }}

    v-alert.batch-poll-remind-form__inactive-warning.mb-3(
      v-if="hasInactivePolls"
      type="error"
      variant="tonal"
      density="compact"
    )
      span {{ t('batch_polls.remind_inactive_warning', { count: preview.inactive_polls_count }) }}

    v-radio-group.batch-poll-remind-form__audience(
      v-model="audience"
      :label="t('batch_polls.remind_who')"
      :disabled="saving || loadingPreview"
    )
      v-radio.batch-poll-remind-form__audience-uncast(
        value="voters_uncast"
        :disabled="hasAnonymousPolls"
        :label="preview && preview.uncast_voters_count != null ? t('batch_polls.remind_uncast_with_count', { count: preview.uncast_voters_count }) : t('batch_polls.remind_uncast_label')"
      )
      v-radio.batch-poll-remind-form__audience-all(
        value="voters"
        :label="preview ? t('batch_polls.remind_all_with_count', { count: preview.voters_count }) : t('batch_polls.remind_all_label')"
      )

    v-alert.batch-poll-remind-form__anonymous-note.mb-3(
      v-if="hasAnonymousPolls"
      type="info"
      variant="tonal"
      density="compact"
    )
      span {{ t('batch_polls.remind_anonymous_uncast_disabled') }}

    v-alert.batch-poll-remind-form__empty-warning.mb-3(
      v-if="preview && !hasInactivePolls && recipientCount === 0"
      type="warning"
      variant="tonal"
      density="compact"
    )
      span {{ t('batch_polls.remind_no_recipients') }}

    v-textarea.batch-poll-remind-form__message(
      v-model="message"
      :disabled="saving"
      :label="t('announcement.form.poll_reminder.message_label')"
      :placeholder="t('announcement.form.poll_reminder.message_placeholder')"
      rows="3"
      auto-grow
    )
  v-card-actions
    v-spacer
    v-btn.batch-poll-remind-form__submit(
      color="primary"
      variant="tonal"
      :disabled="!canSubmit"
      :loading="saving"
      @click="submit"
    ) {{ t('batch_polls.remind_submit') }}
</template>
