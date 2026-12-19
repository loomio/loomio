<script setup lang="js">
import { mergeProps, useAttrs } from 'vue';
import { useI18n } from 'vue-i18n';

defineOptions({ inheritAttrs: false });

const attrs = useAttrs();
const { t } = useI18n();
</script>

<template lang="pug">
v-tooltip(location="bottom" :text="t('common.action.select')")
  template(#activator="{ props: tooltipProps }")
    v-btn.list-toolbar__select-toggle.text-medium-emphasis(
      v-bind="mergeProps(tooltipProps, attrs)"
      icon
      density="comfortable"
      variant="tonal"
      :aria-label="t('common.action.select')"
    )
      common-icon(name="mdi-checkbox-multiple-marked-outline")
</template>

<style>
/* Mirrors v-list-item padding + 36px prepend + 16px/12px spacer (and light-mode card border)
   so the Select toggle sits in the exact same column as avatars and checkboxes below. */
.list-toolbar--aligned {
  display: grid !important;
  grid-template-columns: 36px minmax(0, 1fr);
  column-gap: 16px;
  align-items: start;
  padding-inline-start: 16px;
}

.v-theme--light .list-toolbar--aligned {
  border-inline-start: thin solid transparent;
}

.list-toolbar--selecting {
  position: sticky;
  top: 64px;
  z-index: 2;
  background-color: rgb(var(--v-theme-background));
}

.list-toolbar__batch {
  width: 100%;
}

.list-toolbar__controls {
  min-width: 0;
}

@media (max-width: 599.98px) {
  .list-toolbar--aligned {
    column-gap: 12px;
    padding-inline-start: 12px;
  }
}
</style>
