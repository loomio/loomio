<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import LmoUrlService from '@/shared/services/lmo_url_service';
import { approximate, exact } from '@/shared/helpers/format_time';

const MAX_PARTICIPANT_AVATARS = 4;

const {
  topic,
  showGroupName = true,
  selectable = false,
  selectionMode = false,
  selected = false
} = defineProps({
  topic: Object,
  groupPage: { type: Boolean, default: false },
  showGroupName: { type: Boolean, default: true },
  selectable: { type: Boolean, default: false },
  selectionMode: { type: Boolean, default: false },
  selected: { type: Boolean, default: false }
});

const emit = defineEmits(['toggle-select']);
const { t } = useI18n();

const urlFor = (model) => LmoUrlService.route({ model });

const topicable = computed(() => topic.topicable());
const isDirect = computed(() => !topic.groupId);
const isPoll = computed(() => topic.topicableType === 'Poll');
const needsVote = computed(() => (
  isPoll.value &&
  typeof topicable.value?.iCanVote === 'function' &&
  typeof topicable.value?.iHaveVoted === 'function' &&
  topicable.value.iCanVote() &&
  !topicable.value.iHaveVoted()
));
const isUnread = computed(() => topic.isUnread());
const isMuted = computed(() => typeof topic.isMuted === 'function' && topic.isMuted());

const otherDirectMembers = computed(() => {
  if (!isDirect.value || typeof topic.otherDirectMembers !== 'function') { return []; }
  return topic.otherDirectMembers();
});

const otherDirectMembersCount = computed(() => {
  if (!isDirect.value) { return 0; }
  if (typeof topic.otherDirectMembersCount === 'function') { return topic.otherDirectMembersCount(); }
  return otherDirectMembers.value.length;
});

const hasDirectMembersData = computed(() => (
  isDirect.value && (
    Boolean(topic.directMembersCount) ||
    Boolean(topic.directMemberIds?.length) ||
    otherDirectMembers.value.length > 0
  )
));

const directParticipantsLabel = computed(() => {
  if (!hasDirectMembersData.value) { return ''; }
  if (otherDirectMembersCount.value === 0) { return t('thread_preview.only_you'); }
  const names = otherDirectMembers.value.slice(0, 2).map(user => user.name).filter(Boolean).join(', ');
  if (otherDirectMembersCount.value <= 2) { return names; }
  const remaining = otherDirectMembersCount.value - Math.min(2, otherDirectMembers.value.length);
  return remaining > 0 ? `${names} +${remaining}` : names;
});

const directParticipantsMobileOnly = computed(() => otherDirectMembersCount.value >= 3);

const recentParticipants = computed(() => {
  if (typeof topic.recentParticipants !== 'function') { return []; }
  return topic.recentParticipants().slice(0, MAX_PARTICIPANT_AVATARS);
});

const displayParticipants = computed(() => {
  if (isDirect.value) {
    return otherDirectMembers.value.slice(0, MAX_PARTICIPANT_AVATARS);
  }
  const list = recentParticipants.value;
  if (list.length === 0) { return []; }
  const authorId = topic.author?.()?.id;
  if (list.length === 1 && authorId && list[0].id === authorId) { return []; }
  return list;
});

const participantsOverflowText = computed(() => {
  if (!isDirect.value || !displayParticipants.value.length) { return ''; }
  const overflow = otherDirectMembersCount.value - displayParticipants.value.length;
  return overflow > 0 ? `+${overflow}` : '';
});

const participantById = computed(() => {
  const map = {};
  displayParticipants.value.forEach(user => { map[user.id] = user; });
  return map;
});

const participantItems = computed(() =>
  displayParticipants.value.map(user => ({ id: user.id }))
);

const compactActivityTime = computed(() => {
  if (!topic.lastActivityAt) { return ''; }
  try {
    return approximate(topic.lastActivityAt);
  } catch (_e) {
    return '';
  }
});

const exactActivityTime = computed(() => {
  if (!topic.lastActivityAt) { return ''; }
  try {
    return exact(topic.lastActivityAt);
  } catch (_e) {
    return '';
  }
});

function onSelectClick(event) {
  if (!selectable) { return; }
  emit('toggle-select', topic, event);
}

function onRowClick(event) {
  if (!selectable || !selectionMode) { return; }
  emit('toggle-select', topic, event);
}
</script>

<template lang="pug">
v-list-item.topic-preview.topic-preview__link(
  :to="selectionMode ? undefined : urlFor(topic)"
  :link="selectable && selectionMode ? true : undefined"
  :class="{ 'topic-preview--selected': selected, 'topic-preview--selecting': selectable && selectionMode, 'topic-preview--unread': isUnread }"
  @click="onRowClick"
)
  template(v-slot:prepend)
    .topic-preview__prepend(
      v-if="selectable"
      :class="{ 'topic-preview__prepend--selecting': selectionMode }"
      role="button"
      tabindex="0"
      :aria-label="t('batch_topics.select_thread')"
      :aria-pressed="selected"
      @click.prevent.stop="onSelectClick"
      @keydown.enter.prevent.stop="onSelectClick"
      @keydown.space.prevent.stop="onSelectClick"
    )
      v-checkbox-btn.topic-preview__checkbox(
        v-if="selectionMode"
        inline
        density="comfortable"
        :model-value="selected"
        readonly
        tabindex="-1"
      )
      template(v-else)
        .topic-preview__avatar-wrap
          v-avatar(v-if="isPoll" :size="36" style="overflow: visible")
            poll-common-icon-panel(:poll="topicable" show-my-stance :size="36")
          user-avatar(v-else :user="topic.author()" :size="36" no-link)
        .topic-preview__hover-check(aria-hidden="true")
          v-checkbox-btn(inline density="comfortable" :model-value="false" readonly tabindex="-1")
    template(v-else)
      v-avatar(v-if="isPoll" :size="36" style="overflow: visible")
        poll-common-icon-panel(:poll="topicable" show-my-stance :size="36")
      user-avatar(v-else :user="topic.author()" :size="36" no-link)

  v-list-item-title.topic-preview__title-row
    span.topic-preview__pin-icon(v-if="topic.pinnedAt" :title="t('context_panel.thread_status.pinned')")
      common-icon(size="x-small" name="mdi-pin-outline")
    plain-text.topic-preview__title(
      :model="topicable"
      field="title"
      :class="{ 'topic-preview__title--unread': isUnread }"
    )
    v-chip.topic-preview__locked-chip.ml-2(v-if="topic.lockedAt" size="x-small" label variant="tonal" color="warning")
      span {{ t('discussions_panel.locked') }}

  v-list-item-subtitle.topic-preview__meta-row.text-body-small
    span.topic-preview__group-name(v-if="showGroupName") {{ topic.group().name }}
    span.topic-preview__dot(v-if="showGroupName" aria-hidden="true") ·
    template(v-if="directParticipantsLabel")
      span.topic-preview__direct-members(:class="{ 'd-inline d-sm-none': directParticipantsMobileOnly }") {{ directParticipantsLabel }}
      span.topic-preview__dot(:class="{ 'd-inline d-sm-none': directParticipantsMobileOnly }" aria-hidden="true") ·
    span.topic-preview__counts
      span.topic-preview__items-count {{ t('thread_preview.items_count', { count: topic.itemsCount }, topic.itemsCount) }}
      span.topic-preview__unread-count(v-if="topic.hasUnreadActivity()") , {{ t('thread_preview.unread_count', { count: topic.unreadItemsCount() }) }}
    span.topic-preview__tasks-progress(
      v-if="topic.tasksTotalCount > 0"
      :class="{ 'topic-preview__tasks-progress--complete': topic.tasksDoneCount === topic.tasksTotalCount }"
      :title="t('tasks.progress_label', { done: topic.tasksDoneCount, total: topic.tasksTotalCount })"
    )
      span.topic-preview__dot(aria-hidden="true") ·
      common-icon(name="mdi-checkbox-marked-outline" size="14" color="currentColor")
      span {{ topic.tasksDoneCount }}/{{ topic.tasksTotalCount }}
    span.topic-preview__status-pill(
      v-if="topic.activePollsCount > 0 && !isPoll"
      :title="t('thread_preview.active_polls', { count: topic.activePollsCount }, topic.activePollsCount)"
    )
      span.topic-preview__dot(aria-hidden="true") ·
      common-icon(size="x-small" name="mdi-poll")
      span {{ topic.activePollsCount }}
    span.topic-preview__poll-closing(v-if="isPoll")
      span.topic-preview__dot(aria-hidden="true") ·
      poll-common-closing-at(:poll="topicable" approximate)
    span.topic-preview__muted-icon(v-if="isMuted" :title="t('thread_preview.muted')")
      span.topic-preview__dot(aria-hidden="true") ·
      common-icon(size="x-small" name="mdi-bell-off-outline")
    span.topic-preview__mobile-time.d-inline-flex.d-sm-none.align-center.ga-1
      span.topic-preview__dot(aria-hidden="true") ·
      span {{ compactActivityTime }}
    v-chip.topic-preview__needs-vote-mobile.d-inline-flex.d-sm-none(
      v-if="needsVote"
      size="x-small"
      color="primary"
      variant="tonal"
    ) {{ t('poll_common.vote') }}
    tags-display.topic-preview__tags(
      v-if="topic.tags && topic.tags.length"
      :tags="topic.tags"
      :group="topic.group()"
      size="x-small"
    )

  template(v-slot:append)
    .topic-preview__append.d-none.d-sm-flex.align-center.ga-3.ml-3
      v-avatar-group.topic-preview__participants(
        v-if="participantItems.length"
        :items="participantItems"
        :overflow-text="participantsOverflowText"
        :size="24"
        :gap="-6"
        border
      )
        template(v-slot:item="{ props }")
          user-avatar(:key="props.id" :user="participantById[props.id]" :size="24" no-link)
      v-chip.topic-preview__needs-vote(
        v-if="needsVote"
        size="x-small"
        color="primary"
        variant="tonal"
      ) {{ t('poll_common.vote') }}
      .topic-preview__time.text-body-small
        span.text-medium-emphasis(:title="exactActivityTime") {{ compactActivityTime }}
</template>

<style>
.topic-preview {
  border-bottom: 1px solid rgba(var(--v-border-color), 0.08);
  padding-top: 10px !important;
  padding-bottom: 10px !important;
}

.topic-preview:last-child {
  border-bottom: none;
}

.topic-preview .v-list-item__prepend {
  align-self: flex-start;
  padding-top: 2px;
}

.topic-preview .v-list-item__prepend > .v-list-item__spacer {
  width: 16px;
}

.topic-preview .v-list-item__avatar {
  overflow: visible;
}

.topic-preview--selected {
  background-color: rgba(var(--v-theme-primary), 0.08);
}

.topic-preview--selecting .topic-preview__tags {
  pointer-events: none;
}

.topic-preview__prepend {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  cursor: pointer;
}

.topic-preview__hover-check {
  display: none;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

@media (hover: hover) {
  .topic-preview:hover .topic-preview__avatar-wrap,
  .topic-preview__prepend:hover .topic-preview__avatar-wrap,
  .topic-preview__prepend:focus-visible .topic-preview__avatar-wrap {
    display: none;
  }

  .topic-preview:hover .topic-preview__hover-check,
  .topic-preview__prepend:hover .topic-preview__hover-check,
  .topic-preview__prepend:focus-visible .topic-preview__hover-check {
    display: flex;
  }
}

.topic-preview__title-row {
  display: block;
  white-space: normal !important;
  line-height: 1.35;
}

.topic-preview__title {
  font-weight: 400;
  color: rgba(var(--v-theme-on-surface), var(--v-medium-emphasis-opacity));
}

.topic-preview__title--unread {
  font-weight: 500;
  color: rgba(var(--v-theme-on-surface), var(--v-high-emphasis-opacity));
}

.topic-preview__pin-icon {
  display: inline-flex;
  vertical-align: -2px;
  margin-right: 4px;
}

.topic-preview__locked-chip {
  vertical-align: 1px;
}

.topic-preview__meta-row {
  display: flex !important;
  align-items: center;
  flex-wrap: wrap;
  gap: 5px 6px;
  margin-top: 4px;
  overflow: visible !important;
  -webkit-line-clamp: unset !important;
  opacity: 1 !important;
  color: rgba(var(--v-theme-on-surface), var(--v-medium-emphasis-opacity));
}

.topic-preview__dot {
  opacity: 0.6;
}

.topic-preview__status-pill,
.topic-preview__poll-closing,
.topic-preview__muted-icon {
  display: inline-flex;
  align-items: center;
  gap: 5px;
}

.topic-preview__tags {
  display: inline-flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 4px 2px;
}

.topic-preview__append {
  flex-shrink: 0;
}

.topic-preview__needs-vote,
.topic-preview__needs-vote-mobile {
  font-weight: 600;
}

.topic-preview__time {
  min-width: 78px;
  text-align: right;
  white-space: nowrap;
}

@media (max-width: 599.98px) {
  .topic-preview {
    padding-inline: 12px !important;
  }

  .topic-preview .v-list-item__prepend > .v-list-item__spacer {
    width: 12px;
  }

  .topic-preview .v-list-item__append {
    display: none !important;
  }

  .topic-preview__tags {
    flex-basis: 100%;
    margin-top: 2px;
  }
}

.topic-preview__tasks-progress {
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
}

.topic-preview__tasks-progress--complete {
  color: rgb(var(--v-theme-success));
}
</style>
