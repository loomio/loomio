<script setup lang="js">
import { useI18n } from 'vue-i18n';

const {
  prefix,
  canSelectAllMatching = false,
  selectAllMatching = false,
  pageNotice = '',
  selectAllLabel = '',
  allSelectedNotice = ''
} = defineProps({
  prefix: { type: String, required: true },
  canSelectAllMatching: { type: Boolean, default: false },
  selectAllMatching: { type: Boolean, default: false },
  pageNotice: { type: String, default: '' },
  selectAllLabel: { type: String, default: '' },
  allSelectedNotice: { type: String, default: '' }
});

const emit = defineEmits(['select-all', 'clear']);
const { t } = useI18n();
</script>

<template lang="pug">
.batch-select-all-banner.d-flex.align-center.justify-center.flex-wrap.ga-2.px-4.py-2(
  v-if="canSelectAllMatching || selectAllMatching"
  :class="prefix"
)
  template(v-if="canSelectAllMatching")
    span.text-body-small {{ pageNotice }}
    v-btn(
      :class="`${prefix}__select-all`"
      size="small"
      variant="text"
      color="primary"
      @click="emit('select-all')"
    ) {{ selectAllLabel }}
  template(v-else-if="selectAllMatching")
    span.text-body-small {{ allSelectedNotice }}
    v-btn(
      :class="`${prefix}__clear`"
      size="small"
      variant="text"
      color="primary"
      @click="emit('clear')"
    ) {{ t('batch_topics.clear_selection') }}
</template>

<style>
.batch-select-all-banner {
  background-color: rgba(var(--v-theme-primary), 0.06);
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}
</style>
