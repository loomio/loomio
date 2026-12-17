<script setup lang="js">
import { useI18n } from 'vue-i18n';
import ExportDataOptions from '@/components/group/export_data_options.vue';

const { group } = defineProps({ group: Object });
const { t } = useI18n();
</script>

<template lang="pug">
v-card(:title="t('export_data_modal.title')")
  template(v-slot:append)
    dismiss-modal-button
  v-card-text
    export-data-options(:group="group")
</template>
