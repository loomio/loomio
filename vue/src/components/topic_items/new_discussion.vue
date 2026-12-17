<script setup lang="js">
import DiscussionService  from '@/shared/services/discussion_service';
import { recordChecklistProgress } from '@/shared/helpers/checklist_progress.mjs';
import { pickBy } from 'lodash-es';
import Session from '@/shared/services/session';
import LmoUrlService from '@/shared/services/lmo_url_service';
import { computed, onMounted, ref } from 'vue';
import { useI18n } from 'vue-i18n';

const props = defineProps({
  topic_item: Object,
  itemable: Object,
  collapsed: Boolean,
  focused: Boolean
});

const { t } = useI18n();
const actions = ref([]);

const discussion = computed(() => props.itemable);
const topic = computed(() => props.itemable.topic());
const checklistProgress = computed(() => recordChecklistProgress(discussion.value));
const author = computed(() => discussion.value.author());
const authorName = computed(() => discussion.value.authorName());
const dockActions = computed(() => pickBy(actions.value, v => v.dock));
const menuActions = computed(() => pickBy(actions.value, v => v.menu));

function urlFor(model, action, params) {
  return LmoUrlService.route({model, action, params});
}

function rebuildActions() {
  actions.value = DiscussionService.actions(props.itemable);
}

function viewed(viewed) {
  if (viewed && Session.isSignedIn()) {
    topic.value.markAsSeen();
    if (Session.user().autoTranslate && actions.value['translate_thread'].canPerform()) {
      actions.value['translate_thread'].perform().then(() => { rebuildActions(); });
    }
  }
}

onMounted(() => {
  rebuildActions();
});

</script>

<template lang="pug">
.topic-new-discussion.context-panel#context(v-intersect.once="{handler: viewed}")
  topic-header.pt-3(:topicable="discussion")
  .mb-4.text-body-medium
    user-avatar.mr-2(:user='author')
    router-link.text-medium-emphasis.text-decoration-none(:to="urlFor(author)") {{authorName}}
    mid-dot
    router-link.text-medium-emphasis.text-decoration-none(:to='urlFor(discussion)')
      time-ago(:date='discussion.createdAt')
    template(v-if="checklistProgress.total > 0")
      mid-dot
      span.context-panel__tasks-progress.text-caption.text-medium-emphasis(
        :class="{ 'context-panel__tasks-progress--complete': checklistProgress.done === checklistProgress.total }"
        :title="t('tasks.progress_label', { done: checklistProgress.done, total: checklistProgress.total })"
      )
        common-icon.mr-1(name="mdi-checkbox-marked-outline" size="14" color="currentColor")
        | {{ checklistProgress.done }}/{{ checklistProgress.total }}

  template(v-if="!collapsed")
    formatted-text.context-panel__description(:model="discussion" field="description")
    link-previews(:model="discussion")
    attachment-list(:attachments="discussion.attachments")
    action-dock.py-2(:model='discussion' :actions='dockActions' :menu-actions='menuActions' variant="tonal")
</template>
<style>
abbr[title] {
  text-decoration: none;
}

a {
  cursor: pointer;
}

.context-panel__heading-pin {
  margin-left: 4px;
}

.context-panel__discussion-privacy i {
  position: relative;
  font-size: 14px;
  top: 2px;
}

.context-panel__description > p:last-of-type {
  margin-bottom: 24px;
}

.context-panel__tasks-progress {
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
}

.context-panel__tasks-progress--complete {
  color: rgb(var(--v-theme-success)) !important;
}
</style>
