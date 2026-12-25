<script lang="js">
import { eventHeadline, eventTitle, eventPollType } from '@/shared/helpers/helptext';
import { recordChecklistProgress } from '@/shared/helpers/checklist_progress.mjs';
import LmoUrlService  from '@/shared/services/lmo_url_service';
import ItemTags from '@/components/tags/item_tags.vue';
import { useI18n } from 'vue-i18n';

export default {
  components: { ItemTags },
  setup() {
    const { t } = useI18n();
    return { t };
  },
  props: {
    topic_item: Object,
    itemable: Object,
    collapsed: Boolean,
    dateTime: Date,
    focused: Boolean,
    unread: Boolean
  },

  computed: {
    group() {
      return this.topic_item.topic().group();
    },
    isDelegate() {
      const actor = this.topic_item.actor();
      const group = this.group;
      return actor && group && actor.delegates && actor.delegates[group.id]
    },
    datetime() { return this.dateTime || this.itemable?.castAt || this.itemable?.createdAt || this.topic_item.createdAt; },
    headline() {
      const actor = this.topic_item.actor();
      const pollTypeKey = this.topic_item.isPollTopicItem() ? eventPollType(this.topic_item) : '';
      return this.$t(eventHeadline(this.topic_item, true ), { // useNesting
        author:   actor.nameWithTitle(this.group),
        username: actor.username,
        key:      this.itemable?.key,
        title:    eventTitle(this.topic_item),
        polltype: pollTypeKey ? this.$t(pollTypeKey).toLowerCase() : null
      });
    },

    link() {
      return LmoUrlService.topic_item(this.topic_item);
    },

    checklistProgress() {
      return recordChecklistProgress(this.itemable);
    }
  }
};

</script>

<template lang="pug">
h3.topic-item__headline.topic-item__title.text-body-medium.pb-1(tabindex="-1")
  .d-flex.flex-wrap.align-center.ga-1
    .d-flex.flex-wrap.align-center
      span.topic-item__headline.text-medium-emphasis.text-decoration-none(v-html='headline')
      space(v-if="isDelegate")
      v-chip(v-if="isDelegate" size="x-small" variant="tonal" label :title="$t('members_panel.delegate_popover')")
        span {{ t('members_panel.delegate') }}
      mid-dot.text-medium-emphasis
      router-link.actor-link(:to='link')
        time-ago.text-medium-emphasis(:date='datetime')
      template(v-if="checklistProgress.total > 0")
        mid-dot.text-medium-emphasis
        span.topic-item__tasks-progress.text-caption.text-medium-emphasis(
          :class="{ 'topic-item__tasks-progress--complete': checklistProgress.done === checklistProgress.total }"
          :title="t('tasks.progress_label', { done: checklistProgress.done, total: checklistProgress.total })"
        )
          common-icon.mr-1(name="mdi-checkbox-marked-outline" size="14" color="currentColor")
          | {{ checklistProgress.done }}/{{ checklistProgress.total }}
      v-badge(v-if="unread" variant="tonal" color="info" inline location="right" :content="$t('thread_item.new')")
    item-tags.ml-auto(:topic-item="topic_item")

</template>
<style>
.topic-item__headline strong {
  font-weight: 400;
}
.topic-item__headline .actor-link {
  text-decoration: none;
  color: inherit;
}
.topic-item__headline .actor-link:hover {
  text-decoration: underline;
}
.topic-item__tasks-progress {
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
}
.topic-item__tasks-progress--complete {
  color: rgb(var(--v-theme-success)) !important;
}
</style>
