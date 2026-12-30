<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import LmoUrlService from '@/shared/services/lmo_url_service';

const {
  poll,
  displayGroupName = false,
  fullName = false,
  selectable = false,
  selectionMode = false,
  selected = false
} = defineProps({
  poll: Object,
  displayGroupName: { type: Boolean, default: false },
  fullName: { type: Boolean, default: false },
  selectable: { type: Boolean, default: false },
  selectionMode: { type: Boolean, default: false },
  selected: { type: Boolean, default: false }
});

const emit = defineEmits(['toggle-select']);
const { t } = useI18n();

const link = computed(() => LmoUrlService.route({ model: poll }));
const needsVote = computed(() => poll.iCanVote() && !poll.iHaveVoted());

function onSelectClick(event) {
  if (!selectable) { return; }
  emit('toggle-select', poll, event);
}

function onRowClick(event) {
  if (!selectable || !selectionMode) { return; }
  emit('toggle-select', poll, event);
}
</script>

<template lang="pug">
v-list-item.batch-row.poll-common-preview(
  :to="selectionMode ? undefined : link"
  :link="selectable && selectionMode ? true : undefined"
  :class="{ 'batch-row--selected': selected, 'batch-row--selecting': selectable && selectionMode }"
  @click="onRowClick"
)
  template(v-slot:prepend)
    batch-row-toggle(
      v-if="selectable"
      prefix="poll-common-preview"
      :selected="selected"
      :selection-mode="selectionMode"
      :label="t('batch_polls.select_poll')"
      @toggle="onSelectClick"
    )
      v-avatar(:size="36" style="overflow: visible")
        poll-common-icon-panel(:poll="poll" show-my-stance :size="36")
    v-avatar(v-else :size="36" style="overflow: visible")
      poll-common-icon-panel(:poll="poll" show-my-stance :size="36")

  v-list-item-title.poll-common-preview__title-row(
    :class="{ 'poll-common-preview__title--needs-vote': needsVote }"
  )
    plain-text(:model="poll" field="title")

  v-list-item-subtitle.poll-common-preview__meta-row.text-body-small
    span(v-if="displayGroupName && poll.groupId")
      span(v-if="fullName") {{ poll.group().fullName }}
      span(v-else) {{ poll.group().name }}
    span(v-else) {{ t('poll_common_collapsed.by_who', { name: poll.authorName() }) }}
    span.poll-common-preview__mobile-time.d-inline-flex.d-sm-none.align-center.ga-1
      span.poll-common-preview__dot(aria-hidden="true") ·
      poll-common-closing-at(:poll="poll" approximate)
    v-chip.poll-common-preview__needs-vote-mobile.d-inline-flex.d-sm-none(
      v-if="needsVote"
      size="x-small"
      color="primary"
      variant="tonal"
    ) {{ t('poll_common.vote') }}
    tags-display.poll-common-preview__tags(
      v-if="poll.topic() && poll.topic().tags && poll.topic().tags.length"
      :tags="poll.topic().tags"
      :group="poll.group()"
      size="x-small"
    )

  template(v-slot:append)
    .poll-common-preview__append.d-none.d-sm-flex.align-center.ga-3.ml-3
      v-chip.poll-common-preview__needs-vote(
        v-if="needsVote"
        size="x-small"
        color="primary"
        variant="tonal"
      ) {{ t('poll_common.vote') }}
      .poll-common-preview__time.text-body-small.text-medium-emphasis
        poll-common-closing-at(:poll="poll" approximate)
</template>

<style>
.poll-common-preview .v-avatar {
  overflow: visible !important;
}

.batch-row--selecting .poll-common-preview__tags {
  pointer-events: none;
}

.poll-common-preview__title-row {
  display: block;
  white-space: normal !important;
  line-height: 1.35;
  font-weight: 400;
  color: rgba(var(--v-theme-on-surface), var(--v-medium-emphasis-opacity));
}

.poll-common-preview__title--needs-vote {
  font-weight: 500;
  color: rgba(var(--v-theme-on-surface), var(--v-high-emphasis-opacity));
}

.poll-common-preview__meta-row {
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

.poll-common-preview__dot {
  opacity: 0.6;
}

.poll-common-preview__tags {
  display: inline-flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 4px 2px;
}

.poll-common-preview__append {
  flex-shrink: 0;
}

.poll-common-preview__needs-vote,
.poll-common-preview__needs-vote-mobile {
  font-weight: 600;
}

.poll-common-preview__time {
  min-width: 78px;
  text-align: right;
  white-space: nowrap;
}

@media (max-width: 599.98px) {
  .poll-common-preview .v-list-item__append {
    display: none !important;
  }

  .poll-common-preview__tags {
    flex-basis: 100%;
    margin-top: 2px;
  }
}
</style>
