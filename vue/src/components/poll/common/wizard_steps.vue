<script setup lang="js">
import { useI18n } from 'vue-i18n';

const { step = 1, maxStep = 1 } = defineProps({
  step: {
    type: Number,
    default: 1
  },
  maxStep: {
    type: Number,
    default: 1
  }
});

const emit = defineEmits(['update:step']);
const { t } = useI18n();

const steps = [
  { number: 1, key: 'poll_common_form.wizard_step_details' },
  { number: 2, key: 'poll_common_form.wizard_step_voters' },
  { number: 3, key: 'poll_common_form.wizard_step_open_and_close' }
];
</script>

<template lang="pug">
v-stepper.poll-wizard-steps(
  :model-value="step"
  flat
  bg-color="transparent"
  hide-actions
  :aria-label="t('poll_common_form.wizard_steps_label')"
  @update:model-value="emit('update:step', $event)"
)
  v-stepper-header
    template(v-for="(item, index) in steps" :key="item.number")
      v-divider(v-if="index > 0")
      v-stepper-item(
        :value="item.number"
        :title="t(item.key)"
        :complete="step > item.number"
        :editable="item.number <= maxStep && item.number !== step"
        color="primary"
      )
</template>

<style>
.poll-wizard-steps .v-stepper-header {
  box-shadow: none;
}

.poll-wizard-steps .v-stepper-header .v-divider {
  margin: 0 12px;
}

.poll-wizard-steps .v-stepper-item {
  border-radius: 999px;
  overflow: hidden;
  padding: 0.5rem 0.75rem;
}
</style>
