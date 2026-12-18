<script setup lang="js">
import { computed, onBeforeUnmount, onMounted, ref, toRef } from 'vue';
import { useI18n } from 'vue-i18n';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import PollAbility from '@/shared/abilities/poll_ability';
import PollService from '@/shared/services/poll_service';
import openModal from '@/shared/helpers/open_modal';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';

const props = defineProps({
  polls: { type: Array, required: true },
  total: { type: Number, default: 0 },
  displayGroupName: { type: Boolean, default: false },
  fullName: { type: Boolean, default: false },
  filterParams: { type: Object, default: null },
  scopeLabel: { type: String, default: '' }
});

const emit = defineEmits(['refresh']);
const { t } = useI18n();
const busy = ref(false);

const isSignedIn = computed(() => Session.isSignedIn());
const pollsRef = toRef(props, 'polls');
const totalRef = toRef(props, 'total');
const filterParamsRef = toRef(props, 'filterParams');
const scopeKey = computed(() => JSON.stringify(props.filterParams || null));

const {
  selectAllMatching,
  selectionMode,
  selectedPageItems,
  allPageSelected,
  somePageSelected,
  effectiveCount,
  canSelectAllMatching,
  isSelected,
  toggle,
  togglePage,
  confirmSelectAllMatching,
  clear,
  buildPayload
} = useBatchSelection({
  items: pollsRef,
  total: totalRef,
  filterParams: filterParamsRef,
  scopeKey,
  idParamKey: 'poll_ids',
  excludedParamKey: 'excluded_poll_ids'
});

const effectiveScopeLabel = computed(() => props.scopeLabel || t('batch_polls.matching_polls'));
const hasSelection = computed(() => effectiveCount.value > 0);

const canRemind = computed(() =>
  hasSelection.value &&
  selectedPageItems.value.length > 0 &&
  selectedPageItems.value.every(poll => PollAbility.canRemind(poll) && poll.isVotable())
);
const canClose = computed(() =>
  hasSelection.value &&
  selectedPageItems.value.length > 0 &&
  selectedPageItems.value.every(poll => PollAbility.canClose(poll))
);
const canDiscard = computed(() =>
  hasSelection.value &&
  selectedPageItems.value.length > 0 &&
  selectedPageItems.value.every(poll => PollAbility.canDestroy(poll))
);

function selectionContext() {
  return {
    payload: buildPayload(),
    count: effectiveCount.value,
    items: selectedPageItems.value,
    selectAllMatching: selectAllMatching.value,
    scopeLabel: effectiveScopeLabel.value
  };
}

function openBatchRemind() {
  openModal({
    component: 'BatchPollRemindForm',
    props: {
      selection: selectionContext(),
      onReminded: () => {
        clear();
      }
    }
  });
}

function openBatchClose() {
  const payload = buildPayload();
  const count = effectiveCount.value;
  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => {
          busy.value = true;
          return PollService.closeBatch(payload, {
            onComplete: () => {
              clear();
              emit('refresh');
            }
          }).finally(() => { busy.value = false; });
        },
        text: {
          title: 'batch_polls.close_title',
          helptext: 'batch_polls.close_confirm',
          submit: 'batch_polls.close'
        },
        textArgs: { count }
      }
    }
  });
}

function openBatchDiscard() {
  const payload = buildPayload();
  const count = effectiveCount.value;
  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => {
          busy.value = true;
          return PollService.discardBatch(payload, {
            onComplete: () => {
              clear();
              emit('refresh');
            }
          }).finally(() => { busy.value = false; });
        },
        text: {
          title: 'batch_polls.delete_title',
          helptext: 'batch_polls.delete_confirm',
          submit: 'batch_polls.delete'
        },
        textArgs: { count }
      }
    }
  });
}

function onKeydown(event) {
  if (event.key === 'Escape' && selectionMode.value) {
    clear();
  }
}

function onRefreshEvent() {
  emit('refresh');
}

onMounted(() => {
  window.addEventListener('keydown', onKeydown);
  EventBus.$on('refreshPollList', onRefreshEvent);
});

onBeforeUnmount(() => {
  window.removeEventListener('keydown', onKeydown);
  EventBus.$off('refreshPollList', onRefreshEvent);
});
</script>

<template lang="pug">
.poll-preview-list
  .poll-batch-bar.d-flex.align-center.flex-wrap.ga-1.px-4.py-1(v-if="isSignedIn && selectionMode")
    v-checkbox-btn.poll-batch-bar__select-all(
      inline
      :model-value="allPageSelected || selectAllMatching"
      :indeterminate="somePageSelected && !selectAllMatching"
      :aria-label="t('batch_topics.select_all_on_page')"
      @click="togglePage"
    )
    span.poll-batch-bar__count.text-body-medium.font-weight-medium.ml-2.mr-2
      | {{ t('batch_topics.selected_count', { count: effectiveCount }) }}

    v-btn.poll-batch-bar__remind(
      v-if="canRemind"
      size="small"
      variant="text"
      :disabled="busy"
      @click="openBatchRemind"
    )
      common-icon.mr-1(name="mdi-bell-ring-outline" size="small" color="currentColor")
      span {{ t('batch_polls.remind') }}

    v-btn.poll-batch-bar__close(
      v-if="canClose"
      size="small"
      variant="text"
      :disabled="busy"
      @click="openBatchClose"
    )
      common-icon.mr-1(name="mdi-check-circle" size="small" color="currentColor")
      span {{ t('batch_polls.close') }}

    v-btn.poll-batch-bar__discard(
      v-if="canDiscard"
      size="small"
      variant="text"
      color="error"
      :disabled="busy"
      @click="openBatchDiscard"
    )
      common-icon.mr-1(name="mdi-delete-outline" size="small" color="currentColor")
      span {{ t('batch_polls.delete') }}

    v-spacer
    v-btn.poll-batch-bar__clear(
      icon
      size="small"
      variant="text"
      :aria-label="t('batch_topics.clear_selection')"
      @click="clear"
    )
      common-icon(name="mdi-close")

  .poll-batch-banner.d-flex.align-center.justify-center.flex-wrap.ga-2.px-4.py-2(
    v-if="isSignedIn && (canSelectAllMatching || selectAllMatching)"
  )
    template(v-if="canSelectAllMatching")
      span.text-body-small {{ t('batch_polls.page_selected_notice', { page_count: polls.length }) }}
      v-btn.poll-batch-banner__select-all(
        size="small"
        variant="text"
        color="primary"
        @click="confirmSelectAllMatching"
      ) {{ t('batch_polls.select_all_matching', { total, scope: effectiveScopeLabel }) }}
    template(v-else-if="selectAllMatching")
      span.text-body-small {{ t('batch_polls.all_matching_selected_notice', { count: effectiveCount, scope: effectiveScopeLabel }) }}
      v-btn.poll-batch-banner__clear(
        size="small"
        variant="text"
        color="primary"
        @click="clear"
      ) {{ t('batch_topics.clear_selection') }}

  v-list.py-0(lines="two")
    slot(name="subheader")
    poll-common-preview(
      v-for="poll in polls"
      :key="poll.id"
      :poll="poll"
      :display-group-name="displayGroupName"
      :full-name="fullName"
      :selectable="isSignedIn"
      :selection-mode="selectionMode"
      :selected="isSelected(poll)"
      @toggle-select="toggle"
    )
</template>

<style>
.poll-batch-bar {
  position: sticky;
  top: 64px;
  z-index: 2;
  background-color: rgb(var(--v-theme-surface));
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.poll-batch-bar__select-all {
  flex: 0 0 auto;
  width: 36px;
  justify-content: center;
}

.poll-batch-banner {
  background-color: rgba(var(--v-theme-primary), 0.06);
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.v-card:has(.poll-preview-list) {
  overflow: clip;
}
</style>
