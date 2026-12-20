<script setup lang="js">
import { ref, computed, watch, onMounted } from 'vue';
import { useRouter, useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Session from '@/shared/services/session';
import DiscussionAbility from '@/shared/abilities/discussion_ability';
import DiscussionService from '@/shared/services/discussion_service';
import { compact } from 'lodash-es';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import { I18n } from '@/i18n';
import LmoUrlService from '@/shared/services/lmo_url_service';
import SubscriptionService from '@/shared/services/subscription_service';
import NativeBridge from '@/shared/services/native_bridge.mjs';
import RecipientsAutocomplete from '@/components/common/recipients_autocomplete';
import DiscussionTemplateHelpPanel from '@/components/discussion_template/help_panel';
import { useCurrentUserGroups } from '@/composables/useCurrentUserGroups';

const props = defineProps({
  discussion: Object,
  isPage: Boolean,
  user: Object,
  users: { type: Array, default: () => [] }
});

const router = useRouter();
const route = useRoute();
const { t } = useI18n();

// url_for mixin functionality
const urlFor = (model, action, params) => LmoUrlService.route({model, action, params});

const { loadGroups } = useCurrentUserGroups();

// Template refs
const form = ref(null);

// Data
const tab = ref(0);
const upgradeUrl = SubscriptionService.upgradeUrl();
const isIOS = NativeBridge.isIOS();
const submitIsDisabled = ref(false);
const searchResults = ref([]);
const initialRecipients = ref([]);
const discussionTemplate = ref(null);
const loaded = ref(false);

// Computed
const suggestedPollTemplates = computed(() => {
  if (!discussionTemplate.value) { return []; }
  return discussionTemplate.value.pollTemplates();
});

// Methods
const validate = (field) => {
  return [ () => props.discussion.errors[field] === undefined || props.discussion.errors[field][0] ];
};

const isDirect = computed(() => !props.discussion.groupId);

const groupItems = computed(() => {
  const groups = Session.user().groups().slice();
  const selectedGroup = props.discussion.groupId && props.discussion.group();
  if (selectedGroup && !groups.some(group => group.id === selectedGroup.id)) {
    groups.push(selectedGroup);
  }
  return groups.map(g => ({
    title: g.fullName,
    value: g.id
  }));
});

const isGroupMember = computed(() => {
  return !!props.discussion.groupId &&
    props.discussion.group().membersInclude(Session.user());
});

// A locked thread cannot notify anyone, even when a thread admin edits it.

const isNonMemberDiscussion = computed(() => {
  return props.discussion.isNew() &&
    !!props.discussion.groupId &&
    !isGroupMember.value;
});

const submit = () => {
  if (!props.discussion.id && !canStartThread.value) { return; }
  const actionName = props.discussion.id ? 'updated' : 'started';
  props.discussion.setErrors();
  form.value.resetValidation();
  props.discussion.save().then(data => {
    EventBus.$emit('deleteDraft', 'discussion', props.discussion.id, 'description');

    const discussionKey = data.discussions[0].key;
    Records.discussions.findOrFetchById(discussionKey, {}, true).then(discussion => {
      Flash.success(`discussion_form.discussion_${actionName}`);
      router.push(urlFor(discussion));
    });
  }).catch(error => {
    form.value.validate();
    Flash.serverError(error, ['title']);
  });
};

const titleVisible = (visible) => EventBus.$emit('content-title-visible', visible);

// Computed
const cardTitle = computed(() => {
  if (isMovingItems.value) {
    return t('discussion_form.moving_items_title');
  } else if (props.discussion.id) {
    return isDirect.value
      ? t('discussion_form.edit_direct_thread')
      : t('discussion_form.edit_discussion_context');
  } else {
    return isDirect.value
      ? t('discussion_form.new_direct_thread_title')
      : t('discussion_form.new_discussion_title');
  }
});

const showTemplateHelpPanel = computed(() => (
  Boolean(discussionTemplate.value) && !(isDirect.value && discussionTemplate.value.key === 'blank')
));

const templateTagGroup = computed(() => (
  isDirect.value && discussionTemplate.value?.groupId ? discussionTemplate.value.group() : null
));

const titlePlaceholder = computed(() => {
  if (discussionTemplate.value && discussionTemplate.value.titlePlaceholder) {
    return I18n.global.t('common.prefix_eg', {val: discussionTemplate.value.titlePlaceholder});
  } else {
    return I18n.global.t('discussion_form.title_placeholder');
  }
});

const subscriptionActive = computed(() => props.discussion.group().isEnabled());

const canStartThread = computed(() => {
  return DiscussionAbility.canCreate(props.discussion.group());
});

const showUpgradeMessage = computed(() => {
  return !props.discussion.id && !subscriptionActive.value;
});

const canCompose = computed(() => !!props.discussion.id || (loaded.value && canStartThread.value));

const isMovingItems = computed(() => {
  return props.discussion.selectedTopicItemIds.length;
});

// Watcher
watch(() => props.discussion.groupId, (groupId) => {
  const seen = new Set();
  const users = compact([props.user, ...(props.users || [])])
    .filter(u => {
      if (seen.has(u.id)) { return false; }
      seen.add(u.id);
      return true;
    })
    .map(u => ({
      id: u.id,
      type: 'user',
      name: u.nameOrEmail(),
      user: u
    }));
  initialRecipients.value = [];
  initialRecipients.value = initialRecipients.value.concat(users);
  props.discussion.private = props.discussion.privateDefaultValue();
}, { immediate: true });

// Mounted
onMounted(() => {
  loadGroups().then(() => {
    if (isNonMemberDiscussion.value) {
      props.discussion.update({
        recipientAudience: null,
        recipientUserIds: [],
        recipientEmails: [],
        recipientChatbotIds: []
      });
    }

    const templatePromise = props.discussion.discussionTemplateId
      ? Records.discussionTemplates.findOrFetchById(props.discussion.discussionTemplateId)
      : props.discussion.discussionTemplateKey
        ? Records.discussionTemplates.findOrFetchByKey(props.discussion.discussionTemplateKey, props.discussion.groupId)
        : null;

    if (templatePromise) {
      templatePromise.then(template => {
        discussionTemplate.value = template;
        if ( props.discussion.isNew() &&
             (template.recipientAudience === 'group') &&
             props.discussion.groupId &&
             DiscussionAbility.canAnnounce(props.discussion) )
        {
          initialRecipients.value = [{
            type: 'audience',
            id: 'group',
            icon: 'mdi-account-group',
            name: I18n.global.t('announcement.audiences.group', {name: props.discussion.group().name}),
            size: props.discussion.group().acceptedMembershipsCount
          }];
        }
      })
      .finally(() => { loaded.value = true; });
    } else {
      loaded.value = true;
    }
  });
});
</script>

<template lang="pug">
v-form(ref="form" @submit.prevent="submit")
  v-card.discussion-form(v-submit-on-mod-enter="submit")
    template(v-slot:title)
      span(v-intersect="{handler: titleVisible}") {{ cardTitle }}
    template(v-slot:append)
      dismiss-modal-button(
        v-if="!isPage"
        aria-hidden='true'
        :model="discussion")
      v-btn(
        v-if="isPage && discussion.id"
        icon
        variant="text"
        aria-hidden='true'
        :to="urlFor(discussion)"
      )
        common-icon(name="mdi-close")
      v-btn.back-button(variant="text" v-if="isPage && $route.query.return_to" icon :aria-label="$t('common.action.cancel')" :to='$route.query.return_to')
        common-icon(name="mdi-close")

    v-card-item
      discussion-template-help-panel.mb-8(v-if="showTemplateHelpPanel" :discussion-template="discussionTemplate")
      v-select.discussion-form__group-select.pb-4(
        v-if="!isDirect"
        :disabled="!!discussion.id || isNonMemberDiscussion"
        v-model="discussion.groupId"
        :items="groupItems"
        :label="t('common.group')"
        persistent-hint
      )
      v-alert.discussion-form__direct-hint.mb-4(v-if="isDirect && !discussion.id" type="info" variant="tonal" density="compact") {{ t('discussion_form.direct_thread_hint') }}

      div(v-if="showUpgradeMessage")
        p(v-if="!subscriptionActive && isIOS") {{ $t('current_plan_button.subscription_ended') }}
        p(v-else-if="!subscriptionActive" v-html="$t('discussion.subscription_canceled', {upgradeUrl: upgradeUrl})")

      v-alert.discussion-form__forbidden(v-if="loaded && !discussion.id && subscriptionActive && !canStartThread" type="error" variant="tonal") {{ $t('error_page.forbidden') }}

      .discussion-form__group-selected(v-if="canCompose")
        common-notify-fields.mb-4(
          v-if="loaded && isDirect && !discussion.id && !isNonMemberDiscussion"
          :model="discussion"
          :initial-recipients="initialRecipients"
          hide-divider
        )

        v-text-field#discussion-title.discussion-form__title-input(
          :label="$t('discussion_form.title_label')"
          :placeholder="titlePlaceholder"
          :rules="validate('title')"
          v-model='discussion.title' maxlength='255'
        )

        tags-field(v-if="!discussion.id && !isNonMemberDiscussion" :model="discussion" :template-group="templateTagGroup")

        lmo-textarea(
          :model='discussion'
          field="description"
          :allow-mentions="!isNonMemberDiscussion"
          :label="$t('discussion_form.context_label')"
          :placeholder="$t('discussion_form.context_placeholder')"
        )

        template(v-if="!discussion.id && suggestedPollTemplates.length")
          .text-title-small.text-medium-emphasis.mt-4(v-t="'discussion_form.recommended_poll_templates'")
          v-card.mt-2
            v-list-item(v-for="pt in suggestedPollTemplates" :key="pt.id || pt.key" lines="two")
              v-list-item-title {{ pt.processName }}
              v-list-item-subtitle {{ pt.processSubtitle }}
            v-divider

        common-notify-fields(v-if="loaded && (!isDirect || !!discussion.id) && !isNonMemberDiscussion" :model="discussion" :initial-recipients="initialRecipients")
    v-card-actions(v-if="canCompose")
      help-btn(path='en/user_manual/discussions/starting_a_discussion')
      v-spacer
      v-btn.discussion-form__submit(
        variant="elevated"
        color="primary"
        type="submit"
        :disabled="submitIsDisabled"
        :loading="discussion.processing"
      )
        span(v-if="!discussion.id") {{ isDirect ? t('discussion_form.start_direct_thread') : t('discussion_form.start_discussion') }}
        span(v-if="discussion.id") {{ t('common.action.save') }}
</template>
