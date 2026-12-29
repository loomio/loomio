<script setup lang="js">
import { computed, onBeforeUnmount, onMounted, ref, toRef, watch } from 'vue';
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
  scopeLabel: { type: String, default: '' },
  selecting: { type: Boolean, default: false },
  toolbarTarget: { type: Object, default: null }
});

const emit = defineEmits(['refresh', 'update:selecting']);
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
  setSelecting,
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

watch(() => props.selecting, (val) => {
  if (val !== selectionMode.value) {
    setSelecting(val);
  }
}, { immediate: true });

watch(selectionMode, (val) => {
  if (val !== props.selecting) {
    emit('update:selecting', val);
  }
});

const effectiveScopeLabel = computed(() => props.scopeLabel || t('batch_polls.matching_polls'));
const hasSelection = computed(() => effectiveCount.value > 0);
const actionDisabled = computed(() => busy.value || !hasSelection.value);

const canRemind = computed(() => {
  if (!hasSelection.value) {
    return props.polls.some(poll => PollAbility.canRemind(poll) && poll.isVotable());
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(poll => PollAbility.canRemind(poll) && poll.isVotable());
});
const canClose = computed(() => {
  if (!hasSelection.value) {
    return props.polls.some(poll => PollAbility.canClose(poll));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(poll => PollAbility.canClose(poll));
});
const canDiscard = computed(() => {
  if (!hasSelection.value) {
    return props.polls.some(poll => PollAbility.canDestroy(poll));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(poll => PollAbility.canDestroy(poll));
});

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
  if (!hasSelection.value) { return; }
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
  if (!hasSelection.value) { return; }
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
  if (!hasSelection.value) { return; }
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
  Teleport(:to="toolbarTarget" :disabled="!toolbarTarget")
    batch-bar(
      v-if="isSignedIn && selectionMode"
      prefix="poll-batch-bar"
      :count="effectiveCount"
      :all-selected="allPageSelected || selectAllMatching"
      :indeterminate="somePageSelected && !selectAllMatching"
      :inline="!toolbarTarget"
      @toggle-all="togglePage"
      @clear="clear"
    )
      v-btn.poll-batch-bar__remind(
        v-if="canRemind"
        size="small"
        variant="text"
        :disabled="actionDisabled"
        @click="openBatchRemind"
      )
        common-icon.mr-1(name="mdi-bell-ring-outline" size="small" color="currentColor")
        span {{ t('batch_polls.remind') }}

      v-btn.poll-batch-bar__close(
        v-if="canClose"
        size="small"
        variant="text"
        :disabled="actionDisabled"
        @click="openBatchClose"
      )
        common-icon.mr-1(name="mdi-check-circle" size="small" color="currentColor")
        span {{ t('batch_polls.close') }}

      v-btn.poll-batch-bar__discard(
        v-if="canDiscard"
        size="small"
        variant="text"
        color="error"
        :disabled="actionDisabled"
        @click="openBatchDiscard"
      )
        common-icon.mr-1(name="mdi-delete-outline" size="small" color="currentColor")
        span {{ t('batch_polls.delete') }}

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
.poll-batch-banner {
  background-color: rgba(var(--v-theme-primary), 0.06);
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.v-card:has(.poll-preview-list) {
  overflow: clip;
}
</style>
