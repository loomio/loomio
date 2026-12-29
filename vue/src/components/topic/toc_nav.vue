<script setup lang="js">
import ThreadTags from '@/components/tags/thread_tags.vue';
import EventBus      from '@/shared/services/event_bus';
import RangeSet      from '@/shared/services/range_set';
import Records       from '@/shared/services/records';
import TopicService  from '@/shared/services/topic_service';
import LmoUrlService from '@/shared/services/lmo_url_service';
import ScrollService from '@/shared/services/scroll_service';
import Session       from '@/shared/services/session';
import PushSubscriptionService from '@/shared/services/push_subscription_service';
import { colorIsTransparent } from '@/shared/helpers/color.mjs';
import { extractHeadings, resolvePinnedTitle } from '@/shared/helpers/extract_headings.mjs';
import { headingSelectorFromHash } from '@/shared/helpers/internal_spa_route.mjs';
import { notificationCatchUpTitleKey } from '@/shared/helpers/notification_volume_options';
import { ref, computed, watch, onMounted, onUnmounted } from 'vue';
import { useI18n } from 'vue-i18n';
import { useRoute } from 'vue-router';
import { useDisplay, useTheme } from 'vuetify';
import { pickBy } from 'lodash-es';
import { mdiCellphone, mdiEmailOutline, mdiLightningBolt, mdiMessageBadgeOutline } from '@mdi/js';

const volumeDisplayByState = {
  email_and_device_all_activity: { email: true,  device: true,  labelKey: 'change_volume_form.all_activity_option', summaryKey: 'change_volume_form.all_activity_option' },
  email_all_activity:            { email: true,  device: false, labelKey: 'strand_nav.email_all_activity', summaryKey: 'strand_nav.email_all_activity' },
  device_all_activity:           { email: false, device: true,  labelKey: 'change_volume_form.all_activity_option', summaryKey: 'change_volume_form.all_activity_option' },
  email_and_device:              { email: true,  device: true,  labelKey: 'change_volume_form.when_notified_option', summaryKey: 'strand_nav.email_and_device_when_notified' },
  email:                         { email: true,  device: false, labelKey: 'strand_nav.email_when_notified', summaryKey: 'strand_nav.email_when_notified' },
  device:                        { email: false, device: true,  labelKey: 'change_volume_form.when_notified_option', summaryKey: 'strand_nav.device_notification_when_notified' },
  catch_up:                      { email: true,  device: false, labelKey: 'strand_nav.daily_catch_up_email', summaryKey: 'strand_nav.daily_catch_up_email' },
  none:                          { email: false, device: false, labelKey: 'strand_nav.no_notifications', summaryKey: 'strand_nav.no_notifications' },
};

const props = defineProps({
  topic:             Object,
  loader:            Object,
});

const { t } = useI18n();
const route = useRoute();
const display = useDisplay();
const theme = useTheme();

const open        = ref(null);
const deviceNotificationsAvailable = ref(false);
const remoteItemHeadings = ref([]);
let headingsRequestId = 0;

function fetchRemoteItemHeadings() {
  if (!props.topic?.id) { return; }
  const requestId = ++headingsRequestId;
  Records.remote.get('topic_items/headings', { topic_id: props.topic.id })
    .then(rows => {
      if (requestId !== headingsRequestId) { return; }
      remoteItemHeadings.value = Array.isArray(rows) ? rows : [];
    })
    .catch(() => {});
}

// Refresh server-fetched headings when items are moved or permanently
// destroyed (shrinking or shifting topic ranges), without re-fetching on
// ordinary single new comments that already arrive in Records.topicItems.
watch(
  () => ({
    itemsCount: props.topic?.itemsCount ?? 0,
    rangesKey: RangeSet.serialize(props.topic?.ranges || []),
    lastSeq: props.topic?.lastSequenceId?.() ?? 0
  }),
  (next, prev) => {
    if (!prev) { return; }
    if (next.itemsCount === prev.itemsCount && next.rangesKey === prev.rangesKey) { return; }

    const isSimpleAppend = next.itemsCount === prev.itemsCount + 1 && next.lastSeq > prev.lastSeq;
    const remoteRemoved = (props.topic?.ranges?.length > 0) &&
      remoteItemHeadings.value.some(entry => !RangeSet.includesValue(props.topic.ranges, entry.sequence_id));

    if (!isSimpleAppend || remoteRemoved) {
      fetchRemoteItemHeadings();
    }
  }
);
const topicActions = computed(() => TopicService.actions(props.topic));
const topicable = computed(() => props.topic?.topicable?.() || null);
const baseUrl = computed(() => (topicable.value ? LmoUrlService.route({ model: topicable.value }) : ''));
const topicTitle = computed(() => topicable.value?.title || '');
const topicPoll = computed(() => (props.topic?.topicableType === 'Poll' ? topicable.value : null));
const topicAuthor = computed(() => topicable.value?.author?.() || null);
function extractModelHeadings(model, field) {
  if (!model) { return []; }
  const format = model[`${field}Format`] || 'html';
  const body = model.translationId
    ? model.translation()?.fields?.[field]
    : model[field];
  return extractHeadings(body, format, { maxLevel: 3 });
}

function topicItemHeadings(topic_item, model) {
  if (!model) { return []; }
  if (topic_item.kind === 'new_comment') { return extractModelHeadings(model, 'body'); }
  if (topic_item.kind === 'poll_created') { return extractModelHeadings(model, 'details'); }
  if (topic_item.kind === 'outcome_created') { return extractModelHeadings(model, 'statement'); }
  return [];
}

const contextHeadings = computed(() =>
  extractModelHeadings(topicable.value, props.topic?.topicableType === 'Poll' ? 'details' : 'description')
);

function avatarUserFor(actor) {
  if (!actor) { return null; }
  return {
    id: actor.id,
    name: actor.name,
    thumbUrl: actor.thumb_url,
    avatarKind: actor.avatar_kind || 'initials',
    avatarInitials: actor.avatar_initials || (actor.name || '').slice(0, 2).toUpperCase()
  };
}

// Combine locally loaded items (reactive to live edits, new comments,
// pin/unpin changes, and translations) with server-fetched headings for
// unloaded items. For comments/outcomes with headings, the first heading acts
// as the item's title unless overridden by a custom pinned_title; remaining
// headings nest underneath. Items with unpinned_at stay hidden from Jump-to.
const timelineEntries = computed(() => {
  const localItems = Records.topicItems.collection.chain()
    .find({ topicId: props.topic.id })
    .simplesort('positionKey')
    .data()
    .filter(item => item.sequenceId > 0);

  const loadedIds = new Set();
  const entries = [];

  for (const topic_item of localItems) {
    const model = topic_item.model();
    if (!model) { continue; }
    loadedIds.add(topic_item.id);
    if (model.discardedAt || topic_item.unpinnedAt) { continue; }

    const extracted = topicItemHeadings(topic_item, model);
    const isPinned = Boolean(topic_item.pinned);
    if (!isPinned && !extracted.length) { continue; }

    const isPoll = topic_item.kind === 'poll_created';
    const poll = isPoll ? model.poll() : null;
    const user = !isPoll && topic_item.actor() || null;

    if (isPinned) {
      const title = resolvePinnedTitle(topic_item.pinnedTitle, model, topic_item.actor()?.name || '');
      const usesFirstHeading = !isPoll && extracted.length > 0 && extracted[0].text === title;
      entries.push({
        key: topic_item.positionKey,
        sequenceId: topic_item.sequenceId,
        headingId: usesFirstHeading ? extracted[0].id : null,
        title,
        poll,
        user,
        headings: usesFirstHeading ? extracted.slice(1) : extracted
      });
    } else {
      entries.push({
        key: topic_item.positionKey,
        sequenceId: topic_item.sequenceId,
        headingId: extracted[0].id,
        title: extracted[0].text,
        poll,
        user,
        headings: extracted.slice(1)
      });
    }
  }

  const topicRanges = props.topic?.ranges;
  const hasTopicRanges = Array.isArray(topicRanges) && topicRanges.length > 0;

  for (const remote of remoteItemHeadings.value) {
    if (loadedIds.has(remote.id)) { continue; }
    if (!remote.headings?.length) { continue; }
    if (hasTopicRanges && !RangeSet.includesValue(topicRanges, remote.sequence_id)) { continue; }
    entries.push({
      key: remote.position_key,
      sequenceId: remote.sequence_id,
      headingId: remote.headings[0].id,
      title: remote.headings[0].text,
      poll: null,
      user: avatarUserFor(remote.actor),
      headings: remote.headings.slice(1)
    });
  }

  return entries.sort((a, b) => String(a.key).localeCompare(String(b.key)));
});

const selectedSequenceId = computed(() => {
  const p = parseInt(route.params.sequence_id);
  const q = parseInt(route.query.sequence_id);
  if (Number.isInteger(p)) { return p; }
  if (Number.isInteger(q)) { return q; }
  return null;
});
const hasSelectedSequenceId = computed(() => Number.isInteger(selectedSequenceId.value));
const isRootActive = computed(() =>
  (!hasSelectedSequenceId.value || selectedSequenceId.value === 0) &&
  !route.hash &&
  !route.query.current_action
);
const isSignedIn         = computed(() => Session.isSignedIn());
const drawerColor        = computed(() =>
  !display.mdAndUp.value && colorIsTransparent(theme.current.value.colors['thread-drawer']) ? 'background' : 'thread-drawer'
);
const memberActions      = computed(() => Object.entries(pickBy(topicActions.value, a => a.name && a.collection === 'members' && a.canPerform())).map(([key, action]) => ({ key, action })));
const menuActions        = computed(() => {
  return Object.entries(pickBy(topicActions.value, a => a.name && a.collection === 'actions' && a.canPerform())).map(([key, action]) => ({ key, action }));
});
const volumeDisplay = computed(() => {
  const emailCatchUpDay = Session.user().emailCatchUpDay;
  const state = props.topic.notificationVolumeState(
    emailCatchUpDay != null,
    deviceNotificationsAvailable.value
  );
  if (state !== 'catch_up') return volumeDisplayByState[state];

  const labelKey = notificationCatchUpTitleKey(emailCatchUpDay);
  return { ...volumeDisplayByState[state], labelKey, summaryKey: labelKey };
});

function openVolumeForm() {
  EventBus.$emit('openModal', {
    component: 'ChangeVolumeForm',
    props: { model: props.topic }
  });
}

function closeDrawerOnMobile() {
  if (!display.mdAndUp.value) { open.value = false; }
}

function isHeadingActive(id, sequenceId = 0) {
  if (route.hash !== `#${id}`) { return false; }
  const activeSeq = hasSelectedSequenceId.value ? selectedSequenceId.value : 0;
  return activeSeq === sequenceId;
}

function isPinnedActive(sequenceId) {
  return selectedSequenceId.value === sequenceId && !route.hash && !route.query.current_action;
}

function isActionActive(action) {
  const hash = action === 'add-poll' ? '#start-vote' : '#add-comment';
  return route.hash === hash || route.query.current_action === action;
}

// Navigation itself is handled by `:to` and TopicPage's route watcher; click
// handlers only re-trigger the jump when clicking the already-active item and
// close the drawer on mobile.
function onRootClick() {
  if (!hasSelectedSequenceId.value && !route.hash && !route.query.current_action) {
    ScrollService.scrollTo('.sequenceId-0');
  }
  closeDrawerOnMobile();
}

function onHeadingClick(id, sequenceId = 0) {
  if (isHeadingActive(id, sequenceId)) {
    const selector = headingSelectorFromHash(`#${id}`, sequenceId);
    if (selector) { ScrollService.scrollTo(selector); }
  }
  closeDrawerOnMobile();
}

function onNewToYouClick() {
  if (route.hash === '#new-to-you') { EventBus.$emit('jump-to-unread'); }
  closeDrawerOnMobile();
}

function onLatestClick() {
  if (route.hash === '#latest') { EventBus.$emit('jump-to-latest'); }
  closeDrawerOnMobile();
}

function onPinnedClick(sequenceId) {
  if (isPinnedActive(sequenceId)) { ScrollService.scrollTo(`.sequenceId-${sequenceId}`); }
  closeDrawerOnMobile();
}

function onActionClick(action) {
  const targetHash = action === 'add-poll' ? '#start-vote' : '#add-comment';
  if (route.hash === targetHash && !hasSelectedSequenceId.value) {
    EventBus.$emit(action === 'add-poll' ? 'show-add-poll-form' : 'show-add-comment-form');
    ScrollService.scrollTo('#add-comment');
  }
  closeDrawerOnMobile();
}

function toggleTopicNav() { open.value = !open.value; }

onUnmounted(() => EventBus.$off('toggleTopicNav', toggleTopicNav));

onMounted(() => {
  PushSubscriptionService.hasAnyPush()
    .then(available => { deviceNotificationsAvailable.value = available; })
    .catch(() => {});

  props.topic.fetchUsersNotifiedCount();
  EventBus.$on('toggleTopicNav', toggleTopicNav);

  Records.topicItems.fetch({
    params: {
      exclude_types: 'topic',
      topic_id: props.topic.id,
      pinned: true,
      per: 200
    }
  });

  fetchRemoteItemHeadings();
});
</script>

<template lang="pug">
v-navigation-drawer.lmo-no-print.disable-select.topic-sidebar(v-if="topic" v-model="open" :permanent="$vuetify.display.mdAndUp" app fixed location="right" clipped :color="drawerColor" floating)
  v-list(nav slim density="compact" :lines="false")
    v-list-subheader(v-t="'strand_nav.jump_to'")
    v-list-item(
      color="info"
      value="toc-start"
      :title="topicTitle"
      :to="baseUrl"
      :active="isRootActive"
      @click="onRootClick"
    )
      template(v-slot:prepend)
        poll-common-icon-panel(v-if="topicPoll && topicPoll.showResults()" :poll="topicPoll" show-my-stance :size="24" :stanceSize="12")
        v-icon(v-else-if="topicAuthor")
          user-avatar(:user="topicAuthor" :size="24" no-link)
        v-icon(v-else) mdi-pin-outline
    .topic-nav__headings(v-if="contextHeadings.length")
      v-list-item.topic-nav__heading(
        v-for="heading in contextHeadings"
        :key="`0-${heading.id}`"
        :value="`toc-heading-0-${heading.id}`"
        :to="`${baseUrl}#${heading.id}`"
        :active="isHeadingActive(heading.id, 0)"
        color="info"
        @click="onHeadingClick(heading.id, 0)"
      )
        template(v-slot:prepend)
          span.topic-nav__heading-prepend(aria-hidden="true")
        v-list-item-title.topic-nav__heading-title {{ heading.text }}
    template(v-for="item in timelineEntries" :key="item.key")
      v-list-item.topic-nav__pinned(
        :class="{ 'topic-nav__pinned--comment': !item.poll }"
        color="info"
        :value="'toc-pinned-' + item.key"
        :title="item.title"
        :to="item.headingId ? `${baseUrl}/${item.sequenceId}#${item.headingId}` : `${baseUrl}/${item.sequenceId}`"
        :active="item.headingId ? isHeadingActive(item.headingId, item.sequenceId) : isPinnedActive(item.sequenceId)"
        @click="item.headingId ? onHeadingClick(item.headingId, item.sequenceId) : onPinnedClick(item.sequenceId)"
      )
        template(v-slot:prepend)
          poll-common-icon-panel(v-if="item.poll && item.poll.showResults()" :poll="item.poll" show-my-stance :size="24" :stanceSize="12")
          v-icon(v-else-if="item.user")
            user-avatar(:user="item.user" :size="24" no-link)
          v-icon(v-else) mdi-pin-outline
      .topic-nav__headings(v-if="item.headings.length")
        v-list-item.topic-nav__heading(
          v-for="heading in item.headings"
          :key="`${item.sequenceId}-${heading.id}`"
          :value="`toc-heading-${item.sequenceId}-${heading.id}`"
          :to="`${baseUrl}/${item.sequenceId}#${heading.id}`"
          :active="isHeadingActive(heading.id, item.sequenceId)"
          color="info"
          @click="onHeadingClick(heading.id, item.sequenceId)"
        )
          template(v-slot:prepend)
            span.topic-nav__heading-prepend(aria-hidden="true")
          v-list-item-title.topic-nav__heading-title {{ heading.text }}
    v-list-item(
      v-if="loader.firstUnreadSequenceId()"
      color="info"
      value="toc-new-to-you"
      :prepend-icon="mdiMessageBadgeOutline"
      :title="t('strand_nav.new_to_you')"
      :to="`${baseUrl}#new-to-you`"
      :active="route.hash === '#new-to-you'"
      @click="onNewToYouClick"
    )
    v-list-item(
      v-if="loader.lastSequenceId() !== topic.lastSequenceId()"
      color="info"
      value="toc-latest"
      :prepend-icon="mdiLightningBolt"
      :title="t('strand_nav.latest')"
      :to="`${baseUrl}#latest`"
      :active="route.hash === '#latest'"
      @click="onLatestClick"
    )
    v-list-item(
      v-if="topicActions.add_comment.canPerform()"
      color="info"
      value="toc-add-comment"
      :title="t(topicActions.add_comment.name)"
      :to="`${baseUrl}#add-comment`"
      :active="isActionActive('add-comment')"
      @click="onActionClick('add-comment')"
    )
      template(v-slot:prepend)
        common-icon(:name="topicActions.add_comment.icon")
    v-list-item(
      v-if="topicActions.start_vote.canPerform()"
      color="info"
      value="toc-start-vote"
      :title="t(topicActions.start_vote.name)"
      :to="`${baseUrl}#start-vote`"
      :active="isActionActive('add-poll')"
      @click="onActionClick('add-poll')"
    )
      template(v-slot:prepend)
        common-icon(:name="topicActions.start_vote.icon")
  thread-tags(:topic="topic")
  template(v-if="isSignedIn")

    v-list(nav slim density="compact" :lines="false")
      v-list-subheader(v-t="'strand_nav.notifications'")
      v-list-item.topic-sidebar__notification-settings(:aria-label="$t(volumeDisplay.summaryKey)" @click="openVolumeForm")
        template(v-slot:prepend)
          v-icon.topic-sidebar__notification-email-icon.text-medium-emphasis(v-if="volumeDisplay.email" :icon="mdiEmailOutline" aria-hidden="true")
          v-icon.topic-sidebar__notification-device-icon.text-medium-emphasis(v-if="volumeDisplay.device" :icon="mdiCellphone" aria-hidden="true")
        v-list-item-title {{ $t(volumeDisplay.labelKey) }}

    v-list(nav slim density="compact" :lines="false" v-if="memberActions.length")
      v-list-subheader(v-t="'membership_card.thread_members'")
      v-list-item(
        v-for="{ key, action } in memberActions"
        :key="key"
        :class="`action-dock__button--${key}`"
        :title="$t(action.name, (action.nameArgs && action.nameArgs()) || {})"
        @click="action.perform()")
        template(v-slot:prepend)
          common-icon(:name="action.icon")

    v-list(nav slim density="compact" :lines="false" v-if="menuActions.length")
      v-list-subheader(v-t="'members_panel.header_actions'")
      template(v-for="{ key, action } in menuActions" :key="key")
        v-tooltip(v-if="action.disabled && action.disabled()" location="start" :text="$t(action.disabledReason)")
          template(v-slot:activator="{ props }")
            div(v-bind="props")
              v-list-item(
                disabled
                :class="`action-dock__button--${key}`"
                :title="$t(action.name, (action.nameArgs && action.nameArgs()) || {})")
                template(v-slot:prepend)
                  common-icon(:name="action.icon")
        v-menu(v-else-if="action.menu" location="start")
          template(v-slot:activator="{ props }")
            v-list-item(
              v-bind="props"
              :class="`action-dock__button--${key}`"
              :title="$t(action.name, (action.nameArgs && action.nameArgs()) || {})")
              template(v-slot:prepend)
                common-icon(:name="action.icon")
          v-list(density="compact")
            v-list-item(
              v-for="item in action.menu"
              :key="item.name"
              :title="$t(item.name)"
              @click="item.perform()")
              template(v-slot:prepend)
                common-icon(:name="item.icon")
        v-list-item(
          v-else
          :class="`action-dock__button--${key}`"
          :title="$t(action.name, (action.nameArgs && action.nameArgs()) || {})"
          :to="action.to && action.to()"
          @click="action.perform && action.perform()")
          template(v-slot:prepend)
            common-icon(:name="action.icon")
</template>

<style>
.topic-sidebar .v-list {
  background: inherit;
}

.topic-sidebar .v-list-item-title {
  white-space: normal !important;
}

.topic-sidebar .topic-sidebar__notification-settings .v-list-item-title {
  white-space: nowrap !important;
}

.topic-nav__stance-icon-container {
  display: inline-block;
}

.topic-nav__toc {
  display: flex;
  flex-direction: column;
  min-height: 70%;
}

.topic-nav__headings {
  position: relative;
}

.topic-nav__headings::before {
  content: "";
  position: absolute;
  inset-inline-start: 20px;
  top: 2px;
  bottom: 6px;
  width: 1px;
  background-color: rgba(var(--v-border-color), var(--v-border-opacity));
  pointer-events: none;
  z-index: 1;
}

.topic-nav__heading {
  min-height: 26px !important;
  padding-top: 2px !important;
  padding-bottom: 2px !important;
}

.topic-nav__heading-prepend {
  display: inline-block;
  width: 24px;
  flex-shrink: 0;
}

.topic-nav__heading-title {
  font-size: 0.8125rem !important;
  font-weight: 400 !important;
  line-height: 1.3 !important;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.topic-nav__heading:not(.v-list-item--active) .topic-nav__heading-title {
  color: rgba(var(--v-theme-on-surface), 0.72);
}

.topic-nav__pinned--comment .v-list-item-title {
  font-weight: 400 !important;
}

.topic-nav__entry:empty {
  flex-grow: 1;
}

.topic-nav__entry {
  display: block;
  border-left: 2px solid #ccc;
  padding-left: 8px;
  padding-right: 8px;
  margin-left: 8px;
  min-height: 2px;
}

.topic-nav__entry--selected {
  border-color: rgb(var(--v-theme-primary)) !important;
}

.topic-nav__entry:hover {
  border-color: rgb(var(--v-theme-primary)) !important;
}

.topic-nav__entry:hover, .topic-nav__entry--visible {
  background-color: #f8f8f8;
}

.v-theme--dark .topic-nav__entry {
  border-left: 2px solid #999;
}
.v-theme--dark .topic-nav__entry:hover, .v-theme--dark .topic-nav__entry--visible {
  background-color: rgb(var(--v-theme-surface));
}
</style>
