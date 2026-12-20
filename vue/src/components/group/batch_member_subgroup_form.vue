<script setup lang="js">
import { computed, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import MembershipService from '@/shared/services/membership_service';

const { selection, subgroups, onAdded = null, close = null } = defineProps({
  selection: { type: Object, required: true },
  subgroups: { type: Array, required: true },
  onAdded: { type: Function, default: null },
  close: { type: Function, default: null }
});

const { t } = useI18n();
const selectedSubgroupId = ref(subgroups.length === 1 ? subgroups[0].id : null);
const saving = ref(false);

const subgroupItems = computed(() =>
  subgroups.map(sg => ({ value: sg.id, title: sg.name }))
);

function submit() {
  if (!selectedSubgroupId.value || saving.value) { return; }
  saving.value = true;
  MembershipService.addToSubgroupBatch({
    ...selection.payload,
    subgroup_id: selectedSubgroupId.value
  }).then(() => {
    onAdded?.();
    EventBus.$emit('closeModal');
  }).catch(() => {}).finally(() => {
    saving.value = false;
  });
}
</script>

<template lang="pug">
v-card.batch-member-subgroup-form(:title="t('batch_members.subgroup_title', { count: selection.count }, selection.count)")
  template(v-slot:append)
    dismiss-modal-button(:close="close")
  v-card-text
    v-alert.mb-3(v-if="selection.selectAllMatching" type="info" variant="tonal" density="compact")
      span {{ t('batch_members.subgroup_scope_hint', { count: selection.count, scope: selection.scopeLabel }) }}

    v-select.batch-member-subgroup-form__select(
      v-model="selectedSubgroupId"
      :items="subgroupItems"
      :label="t('batch_members.subgroup_select_label')"
      :disabled="saving"
      variant="outlined"
      density="comfortable"
      hide-details
    )
  v-card-actions
    v-spacer
    v-btn.batch-member-subgroup-form__submit(
      color="primary"
      variant="tonal"
      :disabled="!selectedSubgroupId || saving"
      :loading="saving"
      @click="submit"
    ) {{ t('batch_members.subgroup_submit') }}
</template>
