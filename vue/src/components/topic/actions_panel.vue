<script setup>
import { ref, computed, watch, nextTick, onUnmounted, defineAsyncComponent } from 'vue';
import { useRoute } from 'vue-router';
import { mdiLockOutline } from '@mdi/js';
import PollAbility from '@/shared/abilities/poll_ability';
import CommentAbility from '@/shared/abilities/comment_ability';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import ScrollService from '@/shared/services/scroll_service';

const PollCommonForm = defineAsyncComponent(() => import('@/components/poll/common/form'));
const PollCommonChooseTemplateWrapper = defineAsyncComponent(() => import('@/components/poll/common/choose_template_wrapper'));

const { topic } = defineProps({
  topic: { type: Object, required: true }
});

const route = useRoute();

function actionFromRoute(currentRoute) {
  if (currentRoute.query?.current_action === 'add-poll' || currentRoute.hash === '#start-vote') {
    return 'add-poll';
  }
  if (currentRoute.query?.current_action === 'add-comment' || currentRoute.hash === '#add-comment') {
    return 'add-comment';
  }
  return null;
}

const canAddComment = computed(() => CommentAbility.canCreate(topic));
const canStartPoll = computed(() => PollAbility.canCreate(topic));
const forceShowCommentForm = ref(actionFromRoute(route) === 'add-comment');
const currentAction = ref(actionFromRoute(route) || 'add-comment');
const newComment = ref(null);
const poll = ref(null);
const commentPanelRef = ref(null);
const pollStartFormRef = ref(null);
const pollFormMinHeight = ref(null);
const commentFormWasOpened = ref(currentAction.value === 'add-comment');
const pollFormWasOpened = ref(currentAction.value === 'add-poll');
let lastCommentHeight = 0;
let scrollFrameId = null;

function cancelPendingScroll() {
  if (scrollFrameId !== null) {
    cancelAnimationFrame(scrollFrameId);
    scrollFrameId = null;
  }
}

function scrollPollFormIntoView(attempts = 0) {
  scrollFrameId = null;
  if (!poll.value || currentAction.value !== 'add-poll') { return; }

  if (pollStartFormRef.value?.firstElementChild) {
    ScrollService.scrollTo('#add-comment');
    return;
  }

  if (attempts < 120) {
    scrollFrameId = requestAnimationFrame(() => scrollPollFormIntoView(attempts + 1));
  }
}

function preservePollHeight(height) {
  const existing = parseFloat(pollFormMinHeight.value) || 0;
  const next = Math.max(height || 0, existing);
  if (next > 0) {
    pollFormMinHeight.value = `${next}px`;
  }
}

// Retain visited drafts without collapsing panel height (which would clamp
// window.scrollY upward) while async vote components or templates load.
watch(currentAction, (action, prevAction) => {
  if (action === 'add-poll' && prevAction === 'add-comment' && commentPanelRef.value) {
    const height = commentPanelRef.value.offsetHeight;
    if (height > 0) {
      lastCommentHeight = height;
      preservePollHeight(height);
    }
  }
  if (action === 'add-comment') commentFormWasOpened.value = true;
  if (action === 'add-poll') pollFormWasOpened.value = true;
}, {flush: 'sync'});

function selectAction(action) {
  currentAction.value = action;
}

const resetComment = () => {
  newComment.value = Records.comments.build({
    bodyFormat: Session.defaultFormat(),
    topicId: topic.id,
    parentType: topic.topicableType,
    parentId: topic.topicableId,
    authorId: Session.userId
  });
};

const setPoll = (p) => {
  cancelPendingScroll();
  if (p && pollStartFormRef.value) {
    preservePollHeight(pollStartFormRef.value.offsetHeight);
  } else if (!p) {
    pollFormMinHeight.value = lastCommentHeight > 0 ? `${lastCommentHeight}px` : null;
  }
  poll.value = p;
  if (p) {
    nextTick(() => {
      scrollFrameId = requestAnimationFrame(() => scrollPollFormIntoView());
    });
  }
};
const resetPoll = () => {
  cancelPendingScroll();
  lastCommentHeight = 0;
  pollFormMinHeight.value = null;
  poll.value = null;
  currentAction.value = 'add-comment';
};

const signIn = () => EventBus.$emit('openModal', { component: 'AuthModal', props: { preventClose: false } });
const isLoggedIn = () => Session.isSignedIn();

const showAddCommentForm = computed(() => {
  if (!canAddComment.value) return false;
  if (forceShowCommentForm.value) return true;
  if (topic.topicableType === 'Poll') {
    const p = topic.topicable();
    return !p || !p.isVotable() || p.iHaveVoted();
  }
  return true;
});

watch(() => [route.query?.current_action, route.hash], () => {
  const nextAction = actionFromRoute(route);
  if (!nextAction) { return; }
  if (nextAction === 'add-comment') { forceShowCommentForm.value = true; }
  currentAction.value = nextAction;
});

watch(() => topic.id, () => {
  resetComment();
  resetPoll();
  commentFormWasOpened.value = true;
  pollFormWasOpened.value = false;
});

resetComment();

EventBus.$on('show-add-comment-form', () => { forceShowCommentForm.value = true; currentAction.value = 'add-comment'; });
EventBus.$on('show-add-poll-form', () => { currentAction.value = 'add-poll'; });

onUnmounted(() => {
  cancelPendingScroll();
  EventBus.$off('show-add-comment-form');
  EventBus.$off('show-add-poll-form');
});
</script>

<template lang="pug">
section.actions-panel#add-comment(:key="topic.id" :class="{'mt-2 px-2 px-sm-4': !topic.newestFirst}")
  template(v-if="topic.lockedAt")
    v-alert(:icon="mdiLockOutline" variant="tonal")
      span(v-t="{path: 'notifications.without_title.thread_locked', args: {actor: topic.locker().name} }")
      mid-dot
      time-ago(:date='topic.lockedAt')
  template(v-if="showAddCommentForm")
    .add-comment-panel.pt-4(v-if="!canStartPoll")
      comment-form(
        :comment="newComment"
        @comment-submitted="resetComment")
    template(v-else)
      v-tabs.activity-panel__actions.mb-3(grow :model-value="currentAction" @update:model-value="selectAction")
        v-tab.activity-panel__add-comment(value='add-comment' :id="`topic-${topic.id}-comment-tab`" :aria-controls="`topic-${topic.id}-comment-panel`")
          span(v-t="'comment_form.add_a_comment'")
        v-tab.activity-panel__add-poll(value='add-poll' :id="`topic-${topic.id}-poll-tab`" :aria-controls="`topic-${topic.id}-poll-panel`")
          span(v-t="'discussion_context.start_a_vote'")
      .actions-panel__forms
        section(ref="commentPanelRef" v-if="commentFormWasOpened" v-show="currentAction === 'add-comment'" role="tabpanel" :id="`topic-${topic.id}-comment-panel`" :aria-labelledby="`topic-${topic.id}-comment-tab`")
          .add-comment-panel
            comment-form(
              :comment="newComment"
              @comment-submitted="resetComment")
        section(v-if="pollFormWasOpened" v-show="currentAction === 'add-poll'" role="tabpanel" :id="`topic-${topic.id}-poll-panel`" :aria-labelledby="`topic-${topic.id}-poll-tab`")
          .poll-common-start-form(ref="pollStartFormRef" :style="pollFormMinHeight ? { minHeight: pollFormMinHeight } : null")
            poll-common-form(
              v-if="poll"
              :poll="poll"
              @setPoll="setPoll"
              @saveSuccess="resetPoll")
            poll-common-choose-template-wrapper(
              v-if="!poll"
              @setPoll="setPoll"
              :topic="topic"
            )
  template(v-if="!topic.lockedAt && !canAddComment")
    .add-comment-panel__join-actions.mb-2
      join-group-button(
        v-if='isLoggedIn() && topic.group()'
        :group='topic.group()'
      )
      v-btn.add-comment-panel__sign-in-btn(
        variant="tonal"
        color="primary"
        @click='signIn()'
        v-if='!isLoggedIn()'
      )
        span(v-t="'comment_form.sign_in'")
  .actions-panel-end

</template>

<style>
.add-comment-panel__sign-in-btn {
  width: 100%;
}

.add-comment-panel__join-actions button {
  width: 100%;
}

.actions-panel__forms {
  overflow-anchor: none;
}
</style>
