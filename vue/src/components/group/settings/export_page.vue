<script setup lang="js">
import { computed, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import ExportDataOptions from '@/components/group/export_data_options.vue';

const route = useRoute();
const { t } = useI18n();

const group = computed(() => Records.groups.fuzzyFind(route.params.key));
const canExport = computed(() => Boolean(group.value && group.value.membershipFor(Session.user()) && group.value.adminsInclude(Session.user())));

onMounted(() => {
  if (group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value
    });
  }
});
</script>

<template lang="pug">
.group-settings-export.pt-4
  loading(v-if="!group")
  v-alert(v-else-if="!canExport" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-card.group-export-page(v-else variant="flat")
    v-card-title.px-5.pt-4 {{ t('export_data_modal.title') }}
    v-card-text.px-5.pb-5
      export-data-options(:group="group")
</template>
