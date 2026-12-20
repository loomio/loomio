<script setup>
import Session             from '@/shared/services/session';
import Records             from '@/shared/services/records';
import EventBus            from '@/shared/services/event_bus';
import PollTemplateService from '@/shared/services/poll_template_service';
import { HandleDirective } from 'vue-slicksort';
import { ref, computed, watch } from 'vue';

const vHandle = HandleDirective;

const PROPOSAL_TYPES = ['proposal', 'question'];
const POLL_TYPES = ['score', 'poll', 'ranked_choice', 'dot_vote', 'meeting', 'event', 'count', 'stv'];

const props = defineProps({
  topic: Object,
  group: Object
});

const emit = defineEmits(['setPoll']);

const isSorting = ref(false);
const showHidden = ref(false);
const hiddenAlert = ref(Session.user().hasExperienced('dismissPollTemplatesAlert'));
const returnTo = Session.returnTo();
const proposalTemplates = ref([]);
const pollMethodTemplates = ref([]);
const discussionTemplate = ref(null);

const discussion = computed(() => props.topic && props.topic.discussion());

const isGroupMember = computed(() => Boolean(props.group?.id && props.group.membersInclude(Session.user())));

// Thread guests are not group members, so the server returns built-in default
// templates (groupId: null) rather than the group's private templates.
const templateGroupId = computed(() => (isGroupMember.value ? props.group.id : null));

const userIsAdmin = computed(() => props.group.adminsInclude(Session.user()));

const userCanCreateTemplates = computed(() => PollTemplateService.canCreateTemplate(props.group));

const recommendedTemplates = computed(() => {
  if (!discussionTemplate.value?.pollTemplateKeysOrIds?.length) { return []; }
  return discussionTemplate.value.pollTemplates();
});

function queryTemplates(pollTypes, { hidden = false } = {}) {
  return Records.pollTemplates.collection.chain().
    find({groupId: templateGroupId.value}).
    find({example: {$ne: true}}).
    find({hiddenAt: hidden ? {$ne: null} : null, discardedAt: null}).
    find({pollType: {$in: pollTypes}}).
    simplesort('position').data();
}

const queriedProposals = computed(() => queryTemplates(PROPOSAL_TYPES));
const queriedPolls = computed(() => queryTemplates(POLL_TYPES));

// Sorting rewrites each section's list locally through v-model, so keep refs synced from the queries.
watch(queriedProposals, templates => { proposalTemplates.value = templates; }, {immediate: true});
watch(queriedPolls, templates => { pollMethodTemplates.value = templates; }, {immediate: true});

const hiddenTemplates = computed(() => queryTemplates(PROPOSAL_TYPES.concat(POLL_TYPES), { hidden: true }));
const hasHiddenTemplates = computed(() => hiddenTemplates.value.length > 0);
const hasVisibleTemplates = computed(() =>
  recommendedTemplates.value.length > 0 ||
  proposalTemplates.value.length > 0 ||
  pollMethodTemplates.value.length > 0
);
const firstSection = computed(() => {
  if (!isSorting.value && recommendedTemplates.value.length) return 'recommended';
  if (proposalTemplates.value.length) return 'proposals';
  if (pollMethodTemplates.value.length) return 'polls';
  return 'empty';
});

function actionsFor(list) {
  return list.map(template => PollTemplateService.actions(template, props.group));
}

const proposalActions = computed(() => actionsFor(proposalTemplates.value));
const pollActions = computed(() => actionsFor(pollMethodTemplates.value));
const hiddenActions = computed(() => actionsFor(hiddenTemplates.value));

function dismissAlert() {
  hiddenAlert.value = true;
  Records.users.saveExperience('dismissPollTemplatesAlert');
}

function cloneTemplate(template) {
  const poll = template.buildPoll();
  if (props.topic) {
    poll.topicId = props.topic.id;
    poll.groupId = props.topic.groupId;
  }
  emit('setPoll', poll);
}

function sortEnded() {
  isSorting.value = false;
  setTimeout(() => {
    const ids = proposalTemplates.value.concat(pollMethodTemplates.value).map(p => p.id || p.key);
    Records.remote.post('poll_templates/positions', {group_id: props.group.id, ids});
  });
}

// init
if (discussion.value && discussion.value.discussionTemplateId && (isGroupMember.value || !props.group?.id)) {
  Records.discussionTemplates.findOrFetchById(discussion.value.discussionTemplateId).then(dt => {
    if (!dt) { return; }
    discussionTemplate.value = dt;
  }).catch(() => {});
}

if (props.group) {
  Records.pollTemplates.fetchByGroupId(templateGroupId.value);
}

EventBus.$on('sortPollTemplates', () => { isSorting.value = true; });
</script>

<template lang="pug">
.poll-common-templates-list
  v-alert.ma-4(v-if="userIsAdmin && !discussion && !hiddenAlert" type="info" variant="tonal" closable @click:close="dismissAlert")
    span(v-t="'poll_common.these_are_templates'")
    space
    span(v-t="'common.templates_admin_hint'")

  .d-flex.align-center(v-if="userCanCreateTemplates && firstSection === 'empty'" :class="{'px-4 pt-2': !discussion, 'pt-1': discussion}")
    v-spacer
    v-btn(variant="tonal" size="small" :to="'/poll_templates/browse?group_id='+group.id+'&return_to='+returnTo")
      span.text-medium-emphasis(v-t="'discussion_form.new_template'")

  v-list.decision-tools-card__poll-types(lines="two" density="comfortable")
    .poll-common-templates-list__recommended(v-if="!isSorting && recommendedTemplates.length")
      .d-flex.align-center.pr-4
        v-list-subheader.poll-common-templates-list__subheader
          common-icon.mr-2(size="small" name="mdi-star")
          span(v-t="'decision_tools_card.recommended'")
        template(v-if="userCanCreateTemplates && firstSection === 'recommended'")
          v-spacer
          v-btn(variant="tonal" size="small" :to="'/poll_templates/browse?group_id='+group.id+'&return_to='+returnTo")
            span.text-medium-emphasis(v-t="'discussion_form.new_template'")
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

    .poll-common-templates-list__proposals(v-if="proposalTemplates.length")
      .d-flex.align-center.pr-4
        v-list-subheader.poll-common-templates-list__subheader
          common-icon.mr-2(size="small" name="mdi-thumbs-up-down")
          span(v-t="'dashboard_page.filtering.proposals'")
        template(v-if="userCanCreateTemplates && firstSection === 'proposals'")
          v-spacer
          v-btn(variant="tonal" size="small" :to="'/poll_templates/browse?group_id='+group.id+'&return_to='+returnTo")
            span.text-medium-emphasis(v-t="'discussion_form.new_template'")
      .decision-tools-card__proposals-sort(v-if="isSorting")
        sortable-list(v-model:list="proposalTemplates" @sort-end="sortEnded" append-to=".decision-tools-card__proposals-sort" lock-axis="y" axis="y")
          sortable-item(v-for="(template, index) in proposalTemplates" :index="index" :key="template.id || template.key")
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
          v-for="(template, i) in proposalTemplates"
          @click="cloneTemplate(template)"
          :class="['decision-tools-card__poll-type--' + template.pollType, template.key && 'decision-tools-card__template--' + template.key]"
          :key="template.id || template.key"
          lines="two"
        )
          v-list-item-title
            span {{ template.processName }}
          v-list-item-subtitle {{ template.processSubtitle }}
          template(v-slot:append)
            action-menu(:actions="proposalActions[i]" size="small" icon :name="$t('action_dock.more_actions')")

    v-divider.my-2(v-if="proposalTemplates.length && pollMethodTemplates.length")

    .poll-common-templates-list__polls(v-if="pollMethodTemplates.length")
      .d-flex.align-center.pr-4
        v-list-subheader.poll-common-templates-list__subheader
          common-icon.mr-2(size="small" name="mdi-poll")
          span(v-t="'group_page.polls'")
        template(v-if="userCanCreateTemplates && firstSection === 'polls'")
          v-spacer
          v-btn(variant="tonal" size="small" :to="'/poll_templates/browse?group_id='+group.id+'&return_to='+returnTo")
            span.text-medium-emphasis(v-t="'discussion_form.new_template'")
      .decision-tools-card__polls-sort(v-if="isSorting")
        sortable-list(v-model:list="pollMethodTemplates" @sort-end="sortEnded" append-to=".decision-tools-card__polls-sort" lock-axis="y" axis="y")
          sortable-item(v-for="(template, index) in pollMethodTemplates" :index="index" :key="template.id || template.key")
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
          v-for="(template, i) in pollMethodTemplates"
          @click="cloneTemplate(template)"
          :class="['decision-tools-card__poll-type--' + template.pollType, template.key && 'decision-tools-card__template--' + template.key]"
          :key="template.id || template.key"
          lines="two"
        )
          v-list-item-title
            span {{ template.processName }}
          v-list-item-subtitle {{ template.processSubtitle }}
          template(v-slot:append)
            action-menu(:actions="pollActions[i]" size="small" icon :name="$t('action_dock.more_actions')")

    v-list-item(v-if="!isSorting && !hasVisibleTemplates")
      v-list-item-title.text-medium-emphasis(v-t="'poll_common.all_templates_hidden'")

    .d-flex.justify-center.my-2(v-if="userIsAdmin && hasHiddenTemplates && !showHidden")
      v-btn.poll-common-templates-list__show-hidden.text-medium-emphasis(variant="text" size="small" @click="showHidden = true")
        span(v-t="'discussion_template.show_hidden_templates'")

    template(v-if="userIsAdmin && showHidden")
      v-divider.my-2
      v-list-subheader(v-t="'discussion_template.hidden_templates'")
      v-list-item.decision-tools-card__poll-type(
        v-for="(template, i) in hiddenTemplates"
        @click="cloneTemplate(template)"
        :class="['decision-tools-card__poll-type--' + template.pollType, template.key && 'decision-tools-card__template--' + template.key]"
        :key="template.id || template.key"
        lines="two"
      )
        v-list-item-title
          span {{ template.processName }}
        v-list-item-subtitle {{ template.processSubtitle }}
        template(v-slot:append)
          action-menu(:actions="hiddenActions[i]" size="small" icon :name="$t('action_dock.more_actions')")
      .d-flex.justify-center.my-2
        v-btn.text-medium-emphasis(variant="text" size="small" @click="showHidden = false")
          span(v-t="'discussion_template.show_fewer'")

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
