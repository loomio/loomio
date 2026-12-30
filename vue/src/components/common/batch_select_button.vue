<script setup lang="js">
import { useAttrs } from 'vue';
import { useI18n } from 'vue-i18n';

defineOptions({ inheritAttrs: false });

const { label = '' } = defineProps({
  label: { type: String, default: '' }
});

const attrs = useAttrs();
const { t } = useI18n();
</script>

<template lang="pug">
v-btn.list-toolbar__select-toggle(
  v-bind="attrs"
  variant="tonal"
)
  common-icon.mr-1(name="mdi-checkbox-multiple-marked-outline" size="small" color="currentColor")
  span {{ label || t('common.actions') }}
</template>

<style>
.list-toolbar--selecting {
  position: sticky;
  top: 64px;
  z-index: 2;
  padding-top: 4px;
  background-color: rgb(var(--v-theme-background));
}

.list-toolbar__batch {
  width: 100%;
}

.list-toolbar__controls {
  min-width: 0;
}
</style>
