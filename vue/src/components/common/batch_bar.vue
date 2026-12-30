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
    .batch-bar__trailing.d-flex.align-center.ga-2.ml-auto(v-if="$slots.trailing")
      slot(name="trailing")
  .batch-bar__close.d-flex.align-center
    v-tooltip(location="bottom" :text="t('common.action.cancel')")
      template(#activator="{ props: tooltipProps }")
        v-btn(
          v-bind="tooltipProps"
          :class="`${prefix}__clear`"
          icon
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
  grid-template-columns: 36px minmax(0, 1fr) auto;
  align-items: start;
  width: 100%;
  min-height: 36px;
  padding-inline: 16px 12px;
}

.batch-bar--toolbar {
  background-color: rgb(var(--v-theme-surface));
  border: thin solid rgba(var(--v-border-color), var(--v-border-opacity));
  border-radius: 12px;
  padding-block: 6px;
}

.batch-bar--inline {
  position: sticky;
  top: 64px;
  z-index: 2;
  background-color: rgb(var(--v-theme-surface));
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.batch-bar__prepend,
.batch-bar__close {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

.batch-bar__content {
  min-width: 0;
  min-height: 36px;
  margin-inline-start: 16px;
}

.batch-bar__close {
  margin-inline-start: 8px;
}

.batch-bar__divider {
  height: 20px;
  align-self: center;
}

.batch-bar .v-btn--disabled:is(.text-error, .text-primary) {
  color: rgb(var(--v-theme-on-surface)) !important;
}

@media (max-width: 599.98px) {
  .batch-bar {
    padding-inline: 12px 8px;
  }

  .batch-bar__content {
    margin-inline-start: 12px;
  }
}
</style>
