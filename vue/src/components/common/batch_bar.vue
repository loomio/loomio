<script setup lang="js">
import { useI18n } from 'vue-i18n';

defineProps({
  prefix: { type: String, required: true },
  count: { type: Number, required: true },
  allSelected: { type: Boolean, default: false },
  indeterminate: { type: Boolean, default: false },
  inline: { type: Boolean, default: false }
});

const emit = defineEmits(['toggle-all', 'clear']);
const { t } = useI18n();
</script>

<template lang="pug">
.batch-bar(
  :class="[prefix, inline ? 'batch-bar--inline py-1' : 'batch-bar--toolbar']"
)
  .batch-bar__prepend
    v-checkbox-btn(
      :class="`${prefix}__select-all`"
      inline
      density="comfortable"
      :model-value="allSelected"
      :indeterminate="indeterminate"
      :aria-label="t('batch_topics.select_all_on_page')"
      @click="emit('toggle-all')"
    )
  .batch-bar__content.d-flex.align-center.flex-wrap.ga-1
    span.batch-bar__count.text-body-medium.font-weight-medium.mr-2(:class="`${prefix}__count`")
      | {{ t('batch_topics.selected_count', { count }) }}
    slot
    v-spacer
    v-tooltip(location="bottom" :text="t('common.action.cancel')")
      template(#activator="{ props: tooltipProps }")
        v-btn(
          v-bind="tooltipProps"
          :class="`${prefix}__clear`"
          icon
          size="small"
          density="comfortable"
          variant="text"
          :aria-label="t('common.action.cancel')"
          @click="emit('clear')"
        )
          common-icon(name="mdi-close")
</template>

<style>
/* Mirrors v-list-item grid geometry (padding-inline + 36px prepend + 16px/12px spacer)
   so the select-all checkbox and selected count align structurally with row checkboxes and titles. */
.batch-bar {
  display: grid;
  grid-template-columns: 36px minmax(0, 1fr);
  column-gap: 16px;
  align-items: center;
  width: 100%;
  min-height: 36px;
  padding-inline: 16px;
}

.v-theme--light .batch-bar--toolbar {
  border-inline: thin solid transparent;
}

.batch-bar--inline {
  position: sticky;
  top: 64px;
  z-index: 2;
  background-color: rgb(var(--v-theme-surface));
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.batch-bar__prepend {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

.batch-bar__content {
  min-width: 0;
}

@media (max-width: 599.98px) {
  .batch-bar {
    column-gap: 12px;
    padding-inline: 12px;
  }
}
</style>
