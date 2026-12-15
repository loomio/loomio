<script setup lang="js">
import { computed, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import openModal from '@/shared/helpers/open_modal';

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

function openConfirmModal(submit) {
  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit,
        text: {
          title: 'group_export_modal.title',
          helptext: 'group_export_modal.body',
          submit: 'group_export_modal.submit',
          flash: 'group_export_modal.flash'
        }
      }
    }
  });
}
</script>

<template lang="pug">
.group-settings-export.pt-4
  loading(v-if="!group")
  v-alert(v-else-if="!canExport" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-card.group-export-page(v-else variant="flat")
    v-card-title.px-5.pt-4 {{ t('export_data_modal.title') }}
    v-card-text.px-5.pb-5
      h4.my-4 {{ t('export_data_modal.as_csv') }}
      v-btn(variant="tonal" @click="openConfirmModal(() => group.exportCSV())")
        span {{ t('group_page.options.export_data_as_csv') }}
      h4.my-4 {{ t('export_data_modal.as_html') }}
      v-btn.export-data-modal__html(variant="tonal" @click="openConfirmModal(() => group.exportHTML())")
        span {{ t('group_page.options.export_data_as_html') }}
      h4.my-4 {{ t('export_data_modal.as_json') }}
      v-btn(variant="tonal" @click="openConfirmModal(() => group.export())")
        span {{ t('group_page.options.export_data_as_json') }}
      v-divider.my-6
      v-alert(variant="tonal")
        help-link(path="user_manual/groups/data_export")
        space
        span about exporting your data in the user manual
</template>
