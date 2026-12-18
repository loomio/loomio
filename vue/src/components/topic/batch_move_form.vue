<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import TopicService from '@/shared/services/topic_service';

const { selection, onMoved = null, close = null } = defineProps({
  selection: { type: Object, required: true },
  onMoved: { type: Function, default: null },
  close: { type: Function, default: null }
});

const { t } = useI18n();
const destinationId = ref(null);
const availableGroups = computed(() => Session.user().groups());
const loading = ref(false);
const moveAccess = ref(null);
const accessLoading = ref(false);
const accessError = ref(false);
const accessRetry = ref(0);
const retainMembersAsGuests = ref(false);

const loadedTopics = computed(() => selection.topics || []);
const anyLoadedAnonymousPoll = computed(() =>
  !selection.selectAllMatching && loadedTopics.value.some(topic => topic.hasAnonymousPolls)
);
const allLoadedDirect = computed(() =>
  !selection.selectAllMatching && loadedTopics.value.length > 0 && loadedTopics.value.every(topic => !topic.groupId)
);
const directAllowed = computed(() =>
  !anyLoadedAnonymousPoll.value && !(moveAccess.value && moveAccess.value.anonymous_poll_topics_count > 0)
);
const isDirect = computed(() => destinationId.value === 'direct');
const destinationItems = computed(() => [{
  title: t('move_discussion_form.direct_thread'),
  value: 'direct',
  props: { disabled: anyLoadedAnonymousPoll.value || allLoadedDirect.value }
}].concat(availableGroups.value.map(group => ({
  title: group.fullName,
  value: group.id,
  props: { disabled: Boolean(selection.sameGroupId && selection.sameGroupId === group.id) }
}))));

const targetGroup = computed(() => (destinationId.value && !isDirect.value ? Records.groups.find(destinationId.value) : null));

watch([destinationId, accessRetry], async ([id], _previous, onCleanup) => {
  let cancelled = false;
  onCleanup(() => { cancelled = true; });
  moveAccess.value = null;
  accessLoading.value = false;
  accessError.value = false;
  retainMembersAsGuests.value = false;
  if (!id) { return; }

  accessLoading.value = true;
  try {
    const params = isDirect.value
      ? { ...selection.payload, make_direct: true }
      : { ...selection.payload, group_id: id };
    const result = await TopicService.moveAccessBatch(params);
    if (!cancelled) { moveAccess.value = result; }
  } catch (_error) {
    if (!cancelled) { accessError.value = true; }
  } finally {
    if (!cancelled) { accessLoading.value = false; }
  }
});

const canSubmit = computed(() => {
  if (loading.value || !destinationId.value || accessLoading.value || !moveAccess.value) { return false; }
  if (isDirect.value && !directAllowed.value) { return false; }
  return true;
});

function submit() {
  if (!canSubmit.value) { return; }
  loading.value = true;
  const params = isDirect.value
    ? { ...selection.payload, make_direct: true, retain_members_as_guests: retainMembersAsGuests.value }
    : { ...selection.payload, group_id: destinationId.value, retain_members_as_guests: retainMembersAsGuests.value };

  TopicService.moveBatch(params).then(() => {
    onMoved?.();
    EventBus.$emit('closeModal');
  }).catch(() => {}).finally(() => {
    loading.value = false;
  });
}
</script>

<template lang="pug">
v-card.batch-move-form(:title="selection.count === 1 ? t('move_discussion_form.move_thread_title') : t('batch_topics.move_title', { count: selection.count })")
  template(v-slot:append)
    dismiss-modal-button(:close="close")
  v-card-text
    v-alert.mb-3(v-if="selection.selectAllMatching" type="info" variant="tonal" density="compact")
      span {{ t('batch_topics.move_scope_hint', { count: selection.count, scope: selection.scopeLabel }) }}

    v-select.batch-move-form__group-dropdown(
      v-model="destinationId"
      :disabled="loading"
      :required="true"
      :items="destinationItems"
      :label="t('move_discussion_form.destination')"
    )
    v-progress-linear(v-if="accessLoading" indeterminate)

    v-alert.batch-move-form__access-error.mt-2(v-if="accessError" type="error" variant="tonal")
      | {{ t('move_discussion_form.access_preview_error') }}
      v-btn.batch-move-form__retry.ml-2(size="small" variant="tonal" @click="accessRetry++") {{ t('common.action.retry') }}

    v-alert.batch-move-form__anonymous-warning.mt-2(
      v-if="isDirect && moveAccess && moveAccess.anonymous_poll_topics_count > 0"
      type="error"
      variant="tonal"
      density="compact"
    )
      span {{ t('batch_topics.move_direct_anonymous_warning', { count: moveAccess.anonymous_poll_topics_count }) }}

    v-alert.batch-move-form__privacy-warning.mt-2(
      v-if="!isDirect && moveAccess && moveAccess.private_to_public_count > 0 && targetGroup"
      type="warning"
      variant="tonal"
      density="compact"
    )
      span {{ t('batch_topics.move_private_to_public_warning', { count: moveAccess.private_to_public_count, group_name: targetGroup.name }) }}

    v-alert.batch-move-form__access-warning.mt-2(
      v-if="moveAccess && moveAccess.members_losing_access_count > 0 && directAllowed"
      type="warning"
      variant="tonal"
    )
      p {{ t('move_discussion_form.members_losing_access', { count: moveAccess.members_losing_access_count }) }}
      v-checkbox.batch-move-form__retain-members(
        v-if="moveAccess.can_retain_members_as_guests"
        v-model="retainMembersAsGuests"
        :disabled="loading"
        :label="t('move_discussion_form.keep_members_as_guests')"
        hide-details
      )
      p(v-else) {{ t('move_discussion_form.guest_access_unavailable') }}

    v-alert.batch-move-form__direct-hint.mt-2(
      v-if="isDirect && directAllowed"
      type="info"
      variant="tonal"
      density="compact"
    )
      span {{ t('move_discussion_form.direct_thread_hint') }}
  v-card-actions
    v-spacer
    v-btn.batch-move-form__submit(
      :disabled="!canSubmit"
      :loading="loading"
      color="primary"
      variant="tonal"
      @click="submit"
    ) {{ t('move_discussion_form.confirm') }}
</template>
