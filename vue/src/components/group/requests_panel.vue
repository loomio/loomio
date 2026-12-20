<script setup lang="js">
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { orderBy } from 'lodash-es';
import Records from '@/shared/services/records';
import GroupAbility from '@/shared/abilities/group_ability';
import EventBus from '@/shared/services/event_bus';
import MembershipRequestService from '@/shared/services/membership_request_service';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import BatchBar from '@/components/common/batch_bar.vue';
import BatchSelectButton from '@/components/common/batch_select_button.vue';

const route = useRoute();
const { t } = useI18n();

const group = ref(null);
const pendingTotal = ref(0);
const batchBusy = ref(false);
const isDeclining = ref(false);
const declineReason = ref('');

const canManage = computed(() => Boolean(group.value) && GroupAbility.canManageMembershipRequests(group.value));

const requests = computed(() => {
  if (!canManage.value) { return []; }
  return group.value.membershipRequests();
});

const unapprovedRequestsByOldestFirst = computed(() => {
  const unapproved = requests.value.filter(request => request.isPending());
  return orderBy(unapproved, ['createdAt'], ['asc']);
});

const approvedRequestsByNewestFirst = computed(() => {
  const approved = requests.value.filter(request => !request.isPending());
  return orderBy(approved, [request => request.responseAt()], ['desc']);
});

const effectiveTotal = computed(() => Math.max(pendingTotal.value, unapprovedRequestsByOldestFirst.value.length));
const batchFilterParams = computed(() => (group.value ? { group_id: group.value.id } : null));
const scopeKey = computed(() => `${group.value?.id || ''}`);

const {
  selectionMode,
  allPageSelected,
  somePageSelected,
  effectiveCount,
  canSelectAllMatching,
  selectAllMatching,
  isSelected,
  toggleSelecting,
  toggle,
  togglePage,
  confirmSelectAllMatching,
  clear,
  buildPayload
} = useBatchSelection({
  items: unapprovedRequestsByOldestFirst,
  total: effectiveTotal,
  filterParams: batchFilterParams,
  scopeKey,
  idParamKey: 'membership_request_ids',
  excludedParamKey: 'excluded_membership_request_ids'
});

const hasSelection = computed(() => effectiveCount.value > 0);
const canSubmitDecline = computed(() => declineReason.value.trim().length > 0 && !batchBusy.value);

function fetchRequests() {
  if (!canManage.value) { return Promise.resolve(); }
  return Promise.all([
    Records.membershipRequests.fetchPendingByGroup(group.value.key, { per: 100 }).then(data => {
      const total = data?.meta?.total;
      pendingTotal.value = typeof total === 'number' ? total : unapprovedRequestsByOldestFirst.value.length;
    }),
    Records.membershipRequests.fetchPreviousByGroup(group.value.key, { per: 100 })
  ]);
}

function initGroup() {
  clear();
  Records.groups.findOrFetch(route.params.key).then(found => {
    group.value = found;
    fetchRequests();
  }).catch(() => {
    // GroupPage owns route-level group fetch error handling.
  });
}

function onRequestToggle(request, event) {
  toggle(request, event);
}

function afterBatch() {
  clear();
  fetchRequests();
}

function runApprove() {
  if (!hasSelection.value || batchBusy.value) { return; }
  const payload = buildPayload();
  const count = effectiveCount.value;

  const submit = () => {
    batchBusy.value = true;
    return MembershipRequestService.approveBatch(payload, { onComplete: afterBatch })
      .catch(() => {})
      .finally(() => { batchBusy.value = false; });
  };

  if (count === 1 && !selectAllMatching.value) {
    submit();
    return;
  }

  EventBus.$emit('openModal', {
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit,
        text: {
          title: t('batch_requests.approve_title', { count }, count),
          helptext: t('batch_requests.approve_confirm', { count, group: group.value?.name || '' }, count),
          submit: 'membership_requests_page.approve',
          translated: true
        }
      }
    }
  });
}

function openDecline() {
  if (!hasSelection.value || batchBusy.value) { return; }
  declineReason.value = '';
  isDeclining.value = true;
}

function closeDecline() {
  isDeclining.value = false;
}

function submitDecline() {
  if (!canSubmitDecline.value) { return; }
  batchBusy.value = true;
  const payload = { ...buildPayload(), decline_reason: declineReason.value.trim() };
  MembershipRequestService.declineBatch(payload, { onComplete: afterBatch })
    .then(() => { closeDecline(); })
    .catch(() => {})
    .finally(() => { batchBusy.value = false; });
}

function runIgnore() {
  if (!hasSelection.value || batchBusy.value) { return; }
  batchBusy.value = true;
  MembershipRequestService.ignoreBatch(buildPayload(), { onComplete: afterBatch })
    .then(() => { closeDecline(); })
    .catch(() => {})
    .finally(() => { batchBusy.value = false; });
}

function onKeydown(event) {
  if (event.key === 'Escape' && selectionMode.value && !isDeclining.value) {
    clear();
  }
}

watch(() => route.params.key, initGroup, { immediate: true });
onMounted(() => window.addEventListener('keydown', onKeydown));
onBeforeUnmount(() => window.removeEventListener('keydown', onKeydown));
</script>

<template lang="pug">
.requests-panel
  h2.my-4.text-headline-small {{ t('membership_requests_card.heading') }}
  loading(v-if="!group")
  template(v-else)
    .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pb-3(
      v-if="unapprovedRequestsByOldestFirst.length > 0"
      :class="{ 'list-toolbar--selecting': selectionMode, 'list-toolbar--aligned': !selectionMode }"
    )
      batch-bar(
        v-if="selectionMode"
        prefix="request-batch-bar"
        :count="effectiveCount"
        :all-selected="allPageSelected || selectAllMatching"
        :indeterminate="somePageSelected && !selectAllMatching"
        @toggle-all="togglePage"
        @clear="clear"
      )
        v-btn.request-batch-bar__approve(
          v-if="hasSelection"
          size="small"
          variant="text"
          color="primary"
          :disabled="batchBusy"
          @click="runApprove"
        )
          common-icon.mr-1(name="mdi-check" size="small" color="currentColor")
          span {{ t('membership_requests_page.approve') }}

        v-btn.request-batch-bar__decline(
          v-if="hasSelection"
          size="small"
          variant="text"
          :disabled="batchBusy"
          @click="openDecline"
        )
          common-icon.mr-1(name="mdi-close" size="small" color="currentColor")
          span {{ t('membership_requests_page.decline') }}

        v-btn.request-batch-bar__ignore(
          v-if="hasSelection"
          size="small"
          variant="text"
          :disabled="batchBusy"
          @click="runIgnore"
        )
          common-icon.mr-1(name="mdi-eye-off" size="small" color="currentColor")
          span {{ t('membership_requests_page.ignore') }}

      batch-select-button(
        v-else
        :aria-pressed="selectionMode"
        @click="toggleSelecting"
      )

    v-card.requests-panel__card(variant="flat")
      .request-batch-banner.d-flex.align-center.justify-center.flex-wrap.ga-2.px-4.py-2(
        v-if="canSelectAllMatching || selectAllMatching"
      )
        template(v-if="canSelectAllMatching")
          span.text-body-small {{ t('batch_requests.page_selected_notice', { page_count: unapprovedRequestsByOldestFirst.length }) }}
          v-btn.request-batch-banner__select-all(
            size="small"
            variant="text"
            color="primary"
            @click="confirmSelectAllMatching"
          ) {{ t('batch_requests.select_all_matching', { total: effectiveTotal, name: group.name }) }}
        template(v-else-if="selectAllMatching")
          span.text-body-small {{ t('batch_requests.all_matching_selected_notice', { count: effectiveCount, name: group.name }) }}
          v-btn.request-batch-banner__clear(
            size="small"
            variant="text"
            color="primary"
            @click="clear"
          ) {{ t('batch_topics.clear_selection') }}

      p.text-center.pa-4.mb-0(v-if="!unapprovedRequestsByOldestFirst.length && !approvedRequestsByNewestFirst.length")
        | {{ t('common.no_results_found') }}
      p.text-center.pa-4.mb-0.text-medium-emphasis(v-else-if="!unapprovedRequestsByOldestFirst.length")
        | {{ t('membership_requests_page.no_pending_requests') }}
      v-list.py-0(v-else lines="two")
        membership-request(
          v-for="request in unapprovedRequestsByOldestFirst"
          :key="request.id"
          :request="request"
          :selectable="true"
          :selected="isSelected(request)"
          :selection-mode="selectionMode"
          @toggle="onRequestToggle(request, $event)"
        )

    template(v-if="approvedRequestsByNewestFirst.length > 0")
      h3.mt-6.mb-3.text-title-medium.text-medium-emphasis {{ t('membership_requests_page.previous_requests') }}
      v-card.requests-panel__previous(variant="flat")
        v-list.py-0(lines="two")
          membership-request(
            v-for="request in approvedRequestsByNewestFirst"
            :key="request.id"
            :request="request"
            :selectable="false"
          )

  v-dialog(:model-value="isDeclining" max-width="600" @update:model-value="value => { if (!value) closeDecline(); }")
    v-card.membership-request__decline-dialog(:title="t('batch_requests.decline_title', { count: effectiveCount }, effectiveCount)")
      v-card-text
        p.membership-request__decline-help.mb-4.text-medium-emphasis
          | {{ t('batch_requests.decline_help', { count: effectiveCount }, effectiveCount) }}
        v-textarea.membership-request__decline-reason-input(
          v-model="declineReason"
          :label="t('membership_requests_page.decline_reason')"
          required
          :maxlength="500"
          autofocus
        )
      v-card-actions
        v-btn.membership-request__ignore(:disabled="batchBusy" @click="runIgnore") {{ t('membership_requests_page.ignore') }}
        v-spacer
        v-btn(@click="closeDecline") {{ t('common.action.cancel') }}
        v-btn.membership-request__response-submit(
          color="primary"
          variant="elevated"
          :disabled="!canSubmitDecline"
          :loading="batchBusy"
          @click="submitDecline"
        ) {{ t('membership_requests_page.decline') }}
</template>

<style>
.request-batch-banner {
  background-color: rgba(var(--v-theme-primary), 0.06);
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}
</style>
