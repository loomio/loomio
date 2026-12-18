<script setup lang="js">
import { computed, onBeforeUnmount, onMounted, ref, toRef } from 'vue';
import { useI18n } from 'vue-i18n';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import AppConfig from '@/shared/services/app_config';
import TopicAbility from '@/shared/abilities/topic_ability';
import TopicService from '@/shared/services/topic_service';
import openModal from '@/shared/helpers/open_modal';
import { useTopicSelection } from '@/shared/composables/use_topic_selection';

const props = defineProps({
  topics: { type: Array, required: true },
  total: { type: Number, default: 0 },
  groupPage: { type: Boolean, default: false },
  showGroupName: { type: Boolean, default: true },
  group: { type: Object, default: null },
  filterParams: { type: Object, default: null },
  scopeLabel: { type: String, default: '' }
});

const emit = defineEmits(['refresh']);
const { t } = useI18n();
const busy = ref(false);

const isSignedIn = computed(() => Session.isSignedIn());
const topicsRef = toRef(props, 'topics');
const totalRef = toRef(props, 'total');
const filterParamsRef = toRef(props, 'filterParams');
const scopeKey = computed(() => JSON.stringify(props.filterParams || null));

const {
  selectAllMatching,
  selectionMode,
  selectedPageTopics,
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
} = useTopicSelection({
  topics: topicsRef,
  total: totalRef,
  filterParams: filterParamsRef,
  scopeKey
});

const effectiveScopeLabel = computed(() => props.scopeLabel || t('batch_topics.matching_threads'));

// All-or-nothing client checks mirror the server's batch authorization rules.
const hasSelection = computed(() => effectiveCount.value > 0);
const canDismiss = computed(() =>
  hasSelection.value && (selectAllMatching.value || selectedPageTopics.value.some(topic => topic.isUnread()))
);
const canRecall = computed(() =>
  hasSelection.value && (selectAllMatching.value || selectedPageTopics.value.some(topic => topic.isDismissed()))
);
const allCanPin = computed(() =>
  props.groupPage && hasSelection.value &&
  selectedPageTopics.value.length > 0 &&
  selectedPageTopics.value.every(topic => TopicAbility.canPin(topic) && !topic.lockedAt && Boolean(topic.groupId))
);
const showPin = computed(() =>
  allCanPin.value && (selectAllMatching.value || selectedPageTopics.value.some(topic => !topic.pinnedAt))
);
const showUnpin = computed(() =>
  props.groupPage && hasSelection.value &&
  selectedPageTopics.value.length > 0 &&
  selectedPageTopics.value.every(topic => TopicAbility.canUnpin(topic)) &&
  (selectAllMatching.value || selectedPageTopics.value.some(topic => Boolean(topic.pinnedAt)))
);
const allCanUpdate = computed(() =>
  hasSelection.value &&
  selectedPageTopics.value.length > 0 &&
  selectedPageTopics.value.every(topic => TopicAbility.canUpdate(topic))
);
const showLock = computed(() =>
  allCanUpdate.value && (selectAllMatching.value || selectedPageTopics.value.some(topic => !topic.lockedAt))
);
const lockDisabledByPolls = computed(() =>
  !selectAllMatching.value && selectedPageTopics.value.some(topic => topic.activePollsCount > 0)
);
const showUnlock = computed(() =>
  allCanUpdate.value && (selectAllMatching.value || selectedPageTopics.value.some(topic => Boolean(topic.lockedAt)))
);
const canUpdateTags = computed(() =>
  hasSelection.value &&
  selectedPageTopics.value.length > 0 &&
  selectedPageTopics.value.every(topic => TopicAbility.canUpdateTags(topic))
);
const canMove = computed(() =>
  hasSelection.value &&
  selectedPageTopics.value.length > 0 &&
  selectedPageTopics.value.every(topic => TopicAbility.canMove(topic))
);
const canDiscard = computed(() =>
  hasSelection.value &&
  selectedPageTopics.value.length > 0 &&
  selectedPageTopics.value.every(topic => TopicAbility.canDiscard(topic))
);

function selectionContext() {
  const uniqueGroupIds = Array.from(new Set(selectedPageTopics.value.map(topic => topic.groupId)));
  const sameGroupId = props.group && !props.filterParams?.subgroups
    ? props.group.id
    : (!selectAllMatching.value && uniqueGroupIds.length === 1 ? uniqueGroupIds[0] : null);
  return {
    payload: buildPayload(),
    count: effectiveCount.value,
    topics: selectedPageTopics.value,
    selectAllMatching: selectAllMatching.value,
    scopeLabel: effectiveScopeLabel.value,
    sameGroupId
  };
}

function runAction(actionNameKey, runner) {
  if (busy.value || !hasSelection.value) { return; }
  const payload = buildPayload();
  const count = effectiveCount.value;
  const execute = () => {
    busy.value = true;
    return runner(payload, {
      onComplete: () => {
        clear();
        emit('refresh');
      }
    }).catch(() => {}).finally(() => {
      busy.value = false;
    });
  };

  if (selectAllMatching.value) {
    openModal({
      component: 'ConfirmModal',
      props: {
        confirm: {
          submit: execute,
          text: {
            title: 'batch_topics.confirm_action_title',
            helptext: 'batch_topics.confirm_action_body',
            submit: actionNameKey
          },
          textArgs: {
            count,
            action: t(actionNameKey).toLowerCase(),
            scope: effectiveScopeLabel.value
          }
        }
      }
    });
  } else {
    execute();
  }
}

function openBatchTags() {
  openModal({
    component: 'BatchTagsDialog',
    persistent: false,
    props: {
      selection: selectionContext(),
      group: props.group,
      onApplied: () => {
        clear();
        emit('refresh');
      }
    }
  });
}

function openBatchMove() {
  openModal({
    component: 'BatchMoveForm',
    props: {
      selection: selectionContext(),
      onMoved: () => {
        clear();
        emit('refresh');
      }
    }
  });
}

function openBatchDiscard() {
  const payload = buildPayload();
  const count = effectiveCount.value;
  const threadDeletionDays = AppConfig.threadDeletionDelayDays;
  const helpText = threadDeletionDays
    ? 'batch_topics.delete_confirm_with_days'
    : 'batch_topics.delete_confirm_reversible';

  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => TopicService.discardBatch(payload, {
          onComplete: () => {
            clear();
            emit('refresh');
          }
        }),
        text: {
          title: 'batch_topics.delete_title',
          helptext: helpText,
          submit: 'batch_topics.delete'
        },
        textArgs: { count, days: threadDeletionDays }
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
  EventBus.$on('refreshTopicList', onRefreshEvent);
});

onBeforeUnmount(() => {
  window.removeEventListener('keydown', onKeydown);
  EventBus.$off('refreshTopicList', onRefreshEvent);
});
</script>

<template lang="pug">
.topic-preview-list
  .topic-batch-bar.d-flex.align-center.flex-wrap.ga-1.px-4.py-1(v-if="isSignedIn && selectionMode")
    v-checkbox-btn.topic-batch-bar__select-all(
      inline
      :model-value="allPageSelected || selectAllMatching"
      :indeterminate="somePageSelected && !selectAllMatching"
      :aria-label="t('batch_topics.select_all_on_page')"
      @click="togglePage"
    )
    span.topic-batch-bar__count.text-body-medium.font-weight-medium.ml-2.mr-2
      | {{ t('batch_topics.selected_count', { count: effectiveCount }) }}

    v-btn.topic-batch-bar__dismiss(
      v-if="canDismiss"
      size="small"
      variant="text"
      :disabled="busy"
      @click="runAction('batch_topics.mark_as_read', (p, o) => TopicService.dismissBatch(p, o))"
    )
      common-icon.mr-1(name="mdi-check" size="small" color="currentColor")
      span {{ t('batch_topics.mark_as_read') }}

    v-btn.topic-batch-bar__recall(
      v-if="canRecall"
      size="small"
      variant="text"
      :disabled="busy"
      @click="runAction('batch_topics.mark_as_unread', (p, o) => TopicService.recallBatch(p, o))"
    )
      common-icon.mr-1(name="mdi-email-outline" size="small" color="currentColor")
      span {{ t('batch_topics.mark_as_unread') }}

    v-btn.topic-batch-bar__pin(
      v-if="showPin"
      size="small"
      variant="text"
      :disabled="busy"
      @click="runAction('batch_topics.pin', (p, o) => TopicService.pinBatch(p, o))"
    )
      common-icon.mr-1(name="mdi-pin-outline" size="small" color="currentColor")
      span {{ t('batch_topics.pin') }}

    v-btn.topic-batch-bar__unpin(
      v-if="showUnpin"
      size="small"
      variant="text"
      :disabled="busy"
      @click="runAction('batch_topics.unpin', (p, o) => TopicService.unpinBatch(p, o))"
    )
      common-icon.mr-1(name="mdi-pin-off" size="small" color="currentColor")
      span {{ t('batch_topics.unpin') }}

    v-tooltip(v-if="showLock && lockDisabledByPolls" :text="t('action_dock.lock_thread_disabled_open_polls')")
      template(v-slot:activator="{ props: tipProps }")
        span(v-bind="tipProps")
          v-btn.topic-batch-bar__lock(
            size="small"
            variant="text"
            disabled
          )
            common-icon.mr-1(name="mdi-lock-outline" size="small" color="currentColor")
            span {{ t('batch_topics.lock') }}
    v-btn.topic-batch-bar__lock(
      v-else-if="showLock"
      size="small"
      variant="text"
      :disabled="busy"
      @click="runAction('batch_topics.lock', (p, o) => TopicService.lockBatch(p, o))"
    )
      common-icon.mr-1(name="mdi-lock-outline" size="small" color="currentColor")
      span {{ t('batch_topics.lock') }}

    v-btn.topic-batch-bar__unlock(
      v-if="showUnlock"
      size="small"
      variant="text"
      :disabled="busy"
      @click="runAction('batch_topics.unlock', (p, o) => TopicService.unlockBatch(p, o))"
    )
      common-icon.mr-1(name="mdi-lock-open-outline" size="small" color="currentColor")
      span {{ t('batch_topics.unlock') }}

    v-btn.topic-batch-bar__tags(
      v-if="canUpdateTags"
      size="small"
      variant="text"
      :disabled="busy"
      @click="openBatchTags"
    )
      common-icon.mr-1(name="mdi-tag-plus-outline" size="small" color="currentColor")
      span {{ t('batch_topics.tags') }}

    v-btn.topic-batch-bar__move(
      v-if="canMove"
      size="small"
      variant="text"
      :disabled="busy"
      @click="openBatchMove"
    )
      common-icon.mr-1(name="mdi-file-move-outline" size="small" color="currentColor")
      span {{ t('batch_topics.move') }}

    v-btn.topic-batch-bar__discard(
      v-if="canDiscard"
      size="small"
      variant="text"
      color="error"
      :disabled="busy"
      @click="openBatchDiscard"
    )
      common-icon.mr-1(name="mdi-delete-outline" size="small" color="currentColor")
      span {{ t('batch_topics.delete') }}

    v-spacer
    v-btn.topic-batch-bar__clear(
      icon
      size="small"
      variant="text"
      :aria-label="t('batch_topics.clear_selection')"
      @click="clear"
    )
      common-icon(name="mdi-close")

  .topic-batch-banner.d-flex.align-center.justify-center.flex-wrap.ga-2.px-4.py-2(
    v-if="isSignedIn && (canSelectAllMatching || selectAllMatching)"
  )
    template(v-if="canSelectAllMatching")
      span.text-body-small {{ t('batch_topics.page_selected_notice', { page_count: topics.length }) }}
      v-btn.topic-batch-banner__select-all(
        size="small"
        variant="text"
        color="primary"
        @click="confirmSelectAllMatching"
      ) {{ t('batch_topics.select_all_matching', { total, scope: effectiveScopeLabel }) }}
    template(v-else-if="selectAllMatching")
      span.text-body-small {{ t('batch_topics.all_matching_selected_notice', { count: effectiveCount, scope: effectiveScopeLabel }) }}
      v-btn.topic-batch-banner__clear(
        size="small"
        variant="text"
        color="primary"
        @click="clear"
      ) {{ t('batch_topics.clear_selection') }}

  v-list.topic-previews.py-0(lines="two")
    topic-preview(
      v-for="topic in topics"
      :key="topic.id"
      :topic="topic"
      :group-page="groupPage"
      :show-group-name="showGroupName"
      :selectable="isSignedIn"
      :selection-mode="selectionMode"
      :selected="isSelected(topic)"
      @toggle-select="toggle"
    )
</template>

<style>
.topic-batch-bar {
  position: sticky;
  top: 64px;
  z-index: 2;
  background-color: rgb(var(--v-theme-surface));
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.topic-batch-bar__select-all {
  flex: 0 0 auto;
  width: 36px;
  justify-content: center;
}

.v-card:has(.topic-preview-list) {
  overflow: clip;
}

.topic-batch-banner {
  background-color: rgba(var(--v-theme-primary), 0.06);
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}
</style>
