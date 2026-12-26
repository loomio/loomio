<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import LmoUrlService from '@/shared/services/lmo_url_service';

const { poll, mode } = defineProps({
  poll: Object,
  mode: { type: String, default: 'results' }
});
const { t } = useI18n();
const isVoterRoll = computed(() => mode === 'voters');

function exportResultsUrl(ext) {
  return LmoUrlService.poll(poll, { export: 1 }, { action: 'export', ext, absolute: true });
}

function exportVotersUrl(ext) {
  return LmoUrlService.poll(poll, {}, { action: 'export_voters', ext, absolute: true });
}
</script>

<template lang="pug">
v-card.poll-export-modal(:title="t(isVoterRoll ? 'poll_export_modal.voter_roll_title' : 'poll_export_modal.results_title')")
  template(v-slot:append)
    dismiss-modal-button
  v-card-text
    template(v-if="isVoterRoll")
      p.text-body-medium.text-medium-emphasis.mb-4 {{ t('poll_export_modal.voter_roll_intro') }}

      h4.mb-1 {{ t('poll_export_modal.as_xlsx') }}
      p.text-body-medium.text-medium-emphasis.mb-3 {{ t('poll_export_modal.voter_roll_xlsx_description') }}
      v-btn.poll-export-modal__voters-xlsx(variant="tonal" :href="exportVotersUrl('xlsx')")
        span {{ t('poll_common_form.export_voters_xlsx') }}

      h4.mt-5.mb-1 {{ t('poll_export_modal.as_csv') }}
      p.text-body-medium.text-medium-emphasis.mb-3 {{ t('poll_export_modal.voter_roll_csv_description') }}
      v-btn.poll-export-modal__voters-csv(variant="tonal" :href="exportVotersUrl('csv')")
        span {{ t('poll_common_form.export_voters_csv') }}
    template(v-else)
      h4.mb-1 {{ t('poll_export_modal.as_xlsx') }}
      p.text-body-medium.text-medium-emphasis.mb-3 {{ t('poll_export_modal.results_xlsx_description') }}
      v-btn.poll-export-modal__results-xlsx(variant="tonal" :href="exportResultsUrl('xlsx')")
        span {{ t('poll_common.export_xlsx') }}

      h4.mt-5.mb-1 {{ t('poll_export_modal.as_csv') }}
      p.text-body-medium.text-medium-emphasis.mb-3 {{ t('poll_export_modal.results_csv_description') }}
      v-btn.poll-export-modal__results-csv(variant="tonal" :href="exportResultsUrl('csv')")
        span {{ t('poll_common.export_csv') }}

      template(v-if="poll.pollType === 'stv'")
        h4.mt-5.mb-1 {{ t('poll_export_modal.as_blt') }}
        p.text-body-medium.text-medium-emphasis.mb-3 {{ t('poll_export_modal.results_blt_description') }}
        v-btn.poll-export-modal__results-blt(variant="tonal" :href="exportResultsUrl('blt')")
          span {{ t('poll_common.export_blt') }}

    v-divider.my-6
    v-alert(variant="tonal")
      help-link(path="user_manual/polls/auditing_results") {{ t('poll_common_votes_panel.how_to_audit_results') }}
      space
      span {{ t('poll_export_modal.manual_link_suffix') }}
</template>
