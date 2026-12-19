<script setup lang="js">
import { ref } from 'vue';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import MembershipService from '@/shared/services/membership_service';

const { selection, initialTitle = '', onSaved = null, close = null } = defineProps({
  selection: { type: Object, required: true },
  initialTitle: { type: String, default: '' },
  onSaved: { type: Function, default: null },
  close: { type: Function, default: null }
});

const { t } = useI18n();
const title = ref(initialTitle);
const saving = ref(false);

function submit() {
  if (saving.value) { return; }
  saving.value = true;
  MembershipService.setTitleBatch({
    ...selection.payload,
    title: title.value
  }).then(() => {
    onSaved?.();
    EventBus.$emit('closeModal');
  }).catch(() => {}).finally(() => {
    saving.value = false;
  });
}
</script>

<template lang="pug">
v-card.batch-member-title-form(:title="t('batch_members.title_modal_title', { count: selection.count }, selection.count)")
  template(v-slot:append)
    dismiss-modal-button(:close="close")
  v-card-text.membership-form
    v-alert.mb-3(v-if="selection.selectAllMatching" type="info" variant="tonal" density="compact")
      span {{ t('batch_members.title_scope_hint', { count: selection.count, scope: selection.scopeLabel }) }}

    label(for="batch-membership-title") {{ t('membership_form.title_label') }}
    v-text-field#batch-membership-title.membership-form__title-input(
      v-model="title"
      autofocus
      :disabled="saving"
      :placeholder="t('membership_form.title_placeholder')"
      :hint="selection.count > 1 ? t('batch_members.title_clear_hint') : undefined"
      :persistent-hint="selection.count > 1"
      maxlength="255"
      @keyup.enter="submit"
    )
  v-card-actions.membership-form-actions
    v-spacer
    v-btn.membership-form__submit(
      color="primary"
      variant="tonal"
      :loading="saving"
      @click="submit"
    ) {{ t('common.action.save') }}
</template>
