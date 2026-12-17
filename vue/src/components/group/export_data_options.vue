<script setup lang="js">
import { useI18n } from 'vue-i18n';
import openModal from '@/shared/helpers/open_modal';

const { group } = defineProps({ group: Object });
const { t } = useI18n();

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
.group-export-options
  h4.mt-4.mb-1 {{ t('export_data_modal.members_csv') }}
  p.text-body-medium.text-medium-emphasis.mb-3 {{ t('export_data_modal.members_csv_description') }}
  v-btn.export-data-modal__members-csv(variant="tonal" @click="openConfirmModal(() => group.exportMembersCSV())")
    span {{ t('group_page.options.export_members_as_csv') }}

  h4.mt-5.mb-1 {{ t('export_data_modal.polls_csv') }}
  p.text-body-medium.text-medium-emphasis.mb-3 {{ t('export_data_modal.polls_csv_description') }}
  v-btn.export-data-modal__polls-csv(variant="tonal" @click="openConfirmModal(() => group.exportPollsCSV())")
    span {{ t('group_page.options.export_polls_as_csv') }}

  v-divider.my-6

  h4.mb-1 {{ t('export_data_modal.as_xlsx') }}
  p.text-body-medium.text-medium-emphasis.mb-3 {{ t('export_data_modal.as_xlsx_description') }}
  v-btn.export-data-modal__xlsx(variant="tonal" @click="openConfirmModal(() => group.exportXLSX())")
    span {{ t('group_page.options.export_data_as_xlsx') }}

  h4.mt-5.mb-1 {{ t('export_data_modal.as_csv_zip') }}
  p.text-body-medium.text-medium-emphasis.mb-3 {{ t('export_data_modal.as_csv_zip_description') }}
  v-btn.export-data-modal__csv(variant="tonal" @click="openConfirmModal(() => group.exportCSV())")
    span {{ t('group_page.options.export_data_as_csv_zip') }}

  h4.mt-5.mb-1 {{ t('export_data_modal.as_html') }}
  p.text-body-medium.text-medium-emphasis.mb-3 {{ t('export_data_modal.as_html_description') }}
  v-btn.export-data-modal__html(variant="tonal" @click="openConfirmModal(() => group.exportHTML())")
    span {{ t('group_page.options.export_data_as_html') }}

  h4.mt-5.mb-1 {{ t('export_data_modal.as_json') }}
  p.text-body-medium.text-medium-emphasis.mb-3 {{ t('export_data_modal.as_json_description') }}
  v-btn.export-data-modal__json(variant="tonal" @click="openConfirmModal(() => group.export())")
    span {{ t('group_page.options.export_data_as_json') }}

  v-divider.my-6
  v-alert(variant="tonal")
    help-link(path="user_manual/groups/data_export")
    space
    span {{ t('export_data_modal.manual_link_suffix') }}
</template>
