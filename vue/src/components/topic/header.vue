<script setup lang="js">
import LmoUrlService from '@/shared/services/lmo_url_service';
import EventBus from '@/shared/services/event_bus';
import Session from '@/shared/services/session';
import TopicAbility from '@/shared/abilities/topic_ability';
import TopicTagsMenu from '@/components/tags/topic_tags_menu';
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';

const MAX_HEADER_AVATARS = 4;

const { t } = useI18n();

const { topicable, subpageTitle, subpageParentTo, showTags } = defineProps({
  topicable: Object,
  subpageTitle: String,
  subpageParentTo: String,
  // Cached topicables can render before their root activity item is loaded.
  showTags: {type: Boolean, default: true}
});

const topic = computed(() => topicable.topic());
const topicTopicable = computed(() => topic.value.topicable());
const group = computed(() => topicable.group());
const groups = computed(() => {
  if (!group.value) { return []; }
  return group.value.parentsAndSelf().map(group => {
    return {
      title: group.name,
      disabled: false,
      to: group.id ? LmoUrlService.route({model: group}) : '/direct'
    };
  });
});
const breadcrumbs = computed(() => {
  const items = groups.value.slice();
  if (subpageTitle) {
    items.push({
      title: topicable.title,
      disabled: false,
      to: subpageParentTo
    });
  } else if (topicable !== topicTopicable.value) {
    items.push({
      title: topicTopicable.value.title,
      disabled: false,
      to: LmoUrlService.route({model: topicTopicable.value})
    });
  }
  return items;
});
const tags = computed(() => topic.value.createdTopicItem().tags);
const isPinned = computed(() => !!topic.value.pinnedAt);
const canEditTags = computed(() => TopicAbility.canUpdateTags(topic.value));
const isDirect = computed(() => !topic.value.groupId);
const otherDirectMembers = computed(() => (
  isDirect.value && typeof topic.value.otherDirectMembers === 'function' ? topic.value.otherDirectMembers() : []
));
const otherDirectMembersCount = computed(() => {
  if (!isDirect.value) { return 0; }
  if (typeof topic.value.otherDirectMembersCount === 'function') { return topic.value.otherDirectMembersCount(); }
  return otherDirectMembers.value.length;
});
const hasDirectMembersData = computed(() => (
  isDirect.value && (
    Boolean(topic.value.directMembersCount) ||
    Boolean(topic.value.directMemberIds?.length) ||
    otherDirectMembers.value.length > 0
  )
));
const showDirectMembers = computed(() => (
  hasDirectMembersData.value && !subpageTitle && topicable === topicTopicable.value
));
const directMemberAvatars = computed(() => otherDirectMembers.value.slice(0, MAX_HEADER_AVATARS));
const directMemberById = computed(() => {
  const map = {};
  directMemberAvatars.value.forEach(user => { map[user.id] = user; });
  return map;
});
const directMemberItems = computed(() => directMemberAvatars.value.map(user => ({ id: user.id })));
const directMemberNames = computed(() =>
  otherDirectMembers.value.slice(0, 2).map(user => user.name).filter(Boolean).join(', ')
);
const directMembersOverflowText = computed(() => {
  const overflow = otherDirectMembersCount.value - directMemberAvatars.value.length;
  return overflow > 0 ? `+${overflow}` : '';
});
const directMembersTooltip = computed(() => {
  if (otherDirectMembersCount.value === 0) { return t('thread_preview.only_you'); }
  const names = directMemberAvatars.value.map(user => user.name).filter(Boolean).join(', ');
  const overflow = otherDirectMembersCount.value - directMemberAvatars.value.length;
  return overflow > 0 ? `${names} +${overflow}` : names;
});

function openMembersModal() {
  if (!Session.isSignedIn()) { return; }
  EventBus.$emit('openModal', {
    component: 'TopicMembersList',
    props: { topic: topic.value }
  });
}

function titleVisible(visible) {
  EventBus.$emit('content-title-visible', visible);
}
</script>

<template lang="pug">
.topic-header
  .d-flex.flex-wrap.align-center.text-body-medium
    .d-flex.flex-wrap.align-center.flex-grow-1.topic-header__trail
      v-breadcrumbs.ml-n3.context-panel__breadcrumbs(
        color="anchor"
        :items="breadcrumbs"
        :class="{ 'flex-grow-1': !showDirectMembers, 'context-panel__breadcrumbs--compact': showDirectMembers }"
      )
        template(v-slot:divider)
          common-icon(name="mdi-chevron-right")
      template(v-if="showDirectMembers")
        common-icon.topic-header__direct-divider.text-medium-emphasis(name="mdi-chevron-right" size="small")
        button.topic-header__direct-members(
          type="button"
          :aria-label="t('membership_card.thread_members')"
          :title="directMembersTooltip"
          @click="openMembersModal"
        )
          span.topic-header__direct-only-you.text-medium-emphasis(v-if="otherDirectMembersCount === 0") {{ t('thread_preview.only_you') }}
          template(v-else-if="otherDirectMembersCount <= 2")
            v-avatar-group.topic-header__direct-avatars(
              :items="directMemberItems"
              :size="22"
              :gap="-6"
              border
            )
              template(v-slot:item="{ props }")
                user-avatar(:key="props.id" :user="directMemberById[props.id]" :size="22" no-link)
            span.topic-header__direct-names {{ directMemberNames }}
          template(v-else)
            v-avatar-group.topic-header__direct-avatars(
              :items="directMemberItems"
              :overflow-text="directMembersOverflowText"
              :size="22"
              :gap="-6"
              border
            )
              template(v-slot:item="{ props }")
                user-avatar(:key="props.id" :user="directMemberById[props.id]" :size="22" no-link)
    tags-display(v-if="!subpageTitle && showTags" :tags="tags" :group="group")
    topic-tags-menu(v-if="!subpageTitle && showTags && canEditTags" :topic="topic")
  h1.text-headline-large.context-panel__heading#sequence-0.pt-2.mb-4(tabindex="-1" v-intersect="{handler: titleVisible}")
    span(v-if="subpageTitle") {{ subpageTitle }}
    plain-text(v-else :model='topicable' field='title')
    i.mdi.mdi-pin-outline.context-panel__heading-pin(v-if="isPinned && !subpageTitle")
</template>

<style>
.topic-header .v-breadcrumbs {
  padding: 4px 10px 4px 10px;
}
.topic-header .context-panel__breadcrumbs--compact {
  padding-right: 4px;
}
.topic-header__trail {
  min-width: 0;
}
.topic-header__direct-divider {
  margin-right: 2px;
}
.topic-header__direct-members {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 2px 6px;
  border: 0;
  border-radius: 6px;
  background: transparent;
  color: inherit;
  font: inherit;
  cursor: pointer;
  max-width: 100%;
  text-align: left;
}
.topic-header__direct-members:hover {
  background-color: rgba(var(--v-theme-on-surface), 0.06);
}
.topic-header__direct-names {
  color: rgb(var(--v-theme-anchor));
}
</style>
