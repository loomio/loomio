<script setup lang="js">
import Session             from '@/shared/services/session';
import Records             from '@/shared/services/records';
import EventBus            from '@/shared/services/event_bus';
import PollTemplateService from '@/shared/services/poll_template_service';
import { HandleDirective } from 'vue-slicksort';
import { ref, computed, watch } from 'vue';
import { useI18n } from 'vue-i18n';

const { t } = useI18n();
const vHandle = HandleDirective;

const ALL_POLL_TYPES = ['proposal', 'question', 'poll', 'meeting', 'score', 'ranked_choice', 'dot_vote', 'event', 'count', 'stv'];

const { topic, group } = defineProps({
  topic: Object,
  group: Object
});

const emit = defineEmits(['setPoll']);

const isSorting = ref(false);
const returnTo = Session.returnTo();
const templates = ref([]);
const discussionTemplate = ref(null);

const discussion = computed(() => topic && topic.discussion());

const isGroupMember = computed(() => Boolean(group?.id && group.membersInclude(Session.user())));

// Thread guests are not group members, so the server returns built-in default
// templates (groupId: null) rather than the group's private templates.
const templateGroupId = computed(() => (isGroupMember.value ? group.id : null));

const moreTemplatesRoute = computed(() => {
  const query = {};
  if (group?.id) { query.group_id = group.id; }
  if (discussion.value?.id) { query.discussion_id = discussion.value.id; }
  if (returnTo) { query.return_to = returnTo; }
  return { path: '/poll_templates/browse', query };
});

const recommendedTemplates = computed(() => {
  if (!discussionTemplate.value?.pollTemplateKeysOrIds?.length) { return []; }
  return discussionTemplate.value.pollTemplates();
});

const queriedTemplates = computed(() =>
  Records.pollTemplates.collection.chain()
    .find({ groupId: templateGroupId.value })
    .find({ example: { $ne: true } })
    .find({ hiddenAt: null, discardedAt: null })
    .find({ pollType: { $in: ALL_POLL_TYPES } })
    .simplesort('position')
    .data()
);

// Sorting rewrites the list locally through v-model, so keep a ref synced from the query.
watch(queriedTemplates, list => { templates.value = list; }, { immediate: true });

const hasVisibleTemplates = computed(() =>
  recommendedTemplates.value.length > 0 || templates.value.length > 0
);

const templateActions = computed(() =>
  templates.value.map(template => PollTemplateService.actions(template, group))
);

function cloneTemplate(template) {
  const poll = template.buildPoll();
  if (topic) {
    poll.topicId = topic.id;
    poll.groupId = topic.groupId;
  }
  emit('setPoll', poll);
}

function sortEnded() {
  isSorting.value = false;
  setTimeout(() => {
    const ids = templates.value.map(p => p.id || p.key);
    Records.remote.post('poll_templates/positions', { group_id: group.id, ids });
  });
}

// init
if (discussion.value && discussion.value.discussionTemplateId && (isGroupMember.value || !group?.id)) {
  Records.discussionTemplates.findOrFetchById(discussion.value.discussionTemplateId).then(dt => {
    if (!dt) { return; }
    discussionTemplate.value = dt;
  }).catch(() => {});
}

watch(
  () => [Boolean(group), templateGroupId.value],
  ([hasGroup, groupId]) => {
    if (hasGroup) {
      Records.pollTemplates.fetchByGroupId(groupId);
    }
  },
  { immediate: true }
);

EventBus.$on('sortPollTemplates', () => { isSorting.value = true; });
</script>

<template lang="pug">
.poll-common-templates-list
  v-list.decision-tools-card__poll-types(lines="two" density="comfortable")
    .poll-common-templates-list__recommended(v-if="!isSorting && recommendedTemplates.length")
      v-list-subheader.poll-common-templates-list__subheader
        common-icon.mr-2(size="small" name="mdi-star")
        span {{ t('decision_tools_card.recommended') }}
      v-list-item.decision-tools-card__poll-type(
        v-for="template in recommendedTemplates"
        @click="cloneTemplate(template)"
        :class="['decision-tools-card__poll-type--' + template.pollType, template.key && 'decision-tools-card__template--' + template.key]"
        :key="'rec-' + (template.id || template.key)"
        lines="two"
      )
        v-list-item-title
          span {{ template.processName }}
        v-list-item-subtitle {{ template.processSubtitle }}
      v-divider.my-2

    .poll-common-templates-list__templates(v-if="templates.length")
      .decision-tools-card__templates-sort(v-if="isSorting")
        sortable-list(v-model:list="templates" @sort-end="sortEnded" append-to=".decision-tools-card__templates-sort" lock-axis="y" axis="y")
          sortable-item(v-for="(template, index) in templates" :index="index" :key="template.id || template.key")
            v-list-item.decision-tools-card__poll-type(
              :class="['decision-tools-card__poll-type--' + template.pollType, template.key && 'decision-tools-card__template--' + template.key]"
              lines="two"
            )
              v-list-item-title
                span {{ template.processName }}
              v-list-item-subtitle {{ template.processSubtitle }}
              template(v-slot:append)
                common-icon(name="mdi-drag-vertical")
      template(v-else)
        v-list-item.decision-tools-card__poll-type(
          v-for="(template, i) in templates"
          @click="cloneTemplate(template)"
          :class="['decision-tools-card__poll-type--' + template.pollType, template.key && 'decision-tools-card__template--' + template.key]"
          :key="template.id || template.key"
          lines="two"
        )
          v-list-item-title
            span {{ template.processName }}
          v-list-item-subtitle {{ template.processSubtitle }}
          template(v-slot:append)
            action-menu(:actions="templateActions[i]" size="small" icon :name="t('action_dock.more_actions')")

    v-list-item(v-if="!isSorting && !hasVisibleTemplates")
      v-list-item-title.text-medium-emphasis {{ t('poll_common.all_templates_hidden') }}

  v-alert.poll-common-templates-list__info.ma-4(type="info" variant="tonal")
    p.text-body-medium.mb-2 {{ t('poll_common.default_templates_info') }}
    p.text-body-medium.mb-3 {{ t('poll_common.default_templates_gallery_info') }}
    v-btn.poll-common-templates-list__more-templates(
      variant="tonal"
      size="small"
      :to="moreTemplatesRoute"
    )
      span {{ t('poll_common.browse_more_templates') }}
</template>

<style>
.sortable-list-item {
  cursor: grab;
}

.decision-tools-card__poll-type {
  user-select: none;
}

.poll-common-templates-list__subheader .v-list-subheader__text {
  display: inline-flex;
  align-items: center;
  font-weight: 600;
}
</style>
