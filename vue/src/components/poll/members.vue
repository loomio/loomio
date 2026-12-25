<script setup lang="js">
import { computed, nextTick, onMounted, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import { map, debounce } from 'lodash-es';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import RecipientsAutocomplete from '@/components/common/recipients_autocomplete';
import StanceService from '@/shared/services/stance_service';
import PollAbility from '@/shared/abilities/poll_ability';
import LmoUrlService from '@/shared/services/lmo_url_service';
import { voteWeightValid } from '@/shared/helpers/vote_weight';

const { poll, initialVoterAudience = null } = defineProps({
  poll: Object,
  initialVoterAudience: {
    type: String,
    default: null
  }
});
const { t } = useI18n();

const limit = 50;
const initialRecipients = ref([]);
const prefillReady = ref(poll.voteCountEligible !== 0 || Boolean(poll.closedAt));
const noDelegatesHint = ref(false);
const issueVotesToNewMembers = ref(true);
const showAutoIssueControl = ref(Boolean(!poll.specifiedVotersOnly));
const autoIssueSaving = ref(false);
const notifyOnOpenSaving = ref(false);
const userIds = ref([]);
const users = computed(() => userIds.value.map(id => Records.users.findById(id)));
const isGuest = ref({});
const isGroupAdmin = ref({});
const isTopicAdmin = ref({});
const reset = ref(false);
const saving = ref(false);
const isLoading = ref(false);
const query = ref('');
const message = ref('');
const stanceIdsByUserId = ref({});
const weightsByUserId = ref({});
const weightsSaving = ref(false);
const weightUser = ref(null);
const weightValue = ref('');
const weightDialog = ref(false);
const removeUser = ref(null);
const removeDialog = ref(false);
const removing = ref(false);
const resetWeight = ref('1');
const weightMode = ref('membership');
const setAllDialog = ref(false);
const voterTotal = ref(0);
const page = ref(1);
let fetchSequence = 0;

const isScheduled = computed(() => poll.isScheduled());
const isUnopened = computed(() => !poll.openedAt && !poll.closedAt);
const someRecipients = computed(() => poll.recipientAudience ||
  poll.recipientUserIds.length ||
  poll.recipientEmails.length ||
  poll.recipientChatbotIds.length);
const selectedPollHomeAudience = computed(() => {
  const kinds = String(poll.recipientAudience || '')
    .split(',')
    .map(kind => kind.trim())
    .filter(Boolean);
  if (poll.groupId) {
    return kinds.includes('group') || kinds.includes(`group-${poll.groupId}`);
  }
  return kinds.includes('topic');
});
const canManageWeights = computed(() => (!poll.anonymous || !poll.openedAt) && poll.weightedVoting && !poll.closedAt && poll.adminsInclude(Session.user()));
const showReadOnlyWeights = computed(() => poll.anonymous && !!poll.openedAt && poll.weightedVoting && !poll.closedAt && poll.adminsInclude(Session.user()));
const canExportVoters = computed(() => PollAbility.canExportVoters(poll) && voterTotal.value > 0);
const canRemoveVoters = computed(() => (!poll.anonymous || !poll.openedAt) && !poll.closedAt && poll.adminsInclude(Session.user()));
const canEditPollSettings = computed(() => !poll.closedAt && (poll.adminsInclude(Session.user()) || poll.authorId === Session.user().id));
const canUseMemberWeights = computed(() => Boolean(poll.groupId));
const totalPages = computed(() => Math.max(1, Math.ceil(voterTotal.value / limit)));
const pageFirst = computed(() => voterTotal.value ? (page.value - 1) * limit + 1 : 0);
const pageLast = computed(() => Math.min(page.value * limit, voterTotal.value));

function exportVotersUrl(ext) {
  return LmoUrlService.poll(poll, {}, { action: 'export_voters', ext, absolute: true });
}

function isDelegate(user) {
  const group = poll.group();
  return Boolean(group && user.delegates && user.delegates[group.id]);
}

function toHash(ids) {
  return Object.fromEntries(ids.map(id => [id, true]));
}

// Keep the server's page, total, and voter metadata together; ignore responses
// from an older search or page.
const fetchStances = debounce(() => {
  isLoading.value = true;
  const currentQuery = query.value;
  const currentPage = page.value;
  const sequence = ++fetchSequence;
  Records.fetch({
    path: 'stances/users',
    params: {
      exclude_types: 'poll group',
      poll_id: poll.id,
      query: currentQuery,
      offset: (currentPage - 1) * limit,
      limit
    }
  }).then(data => {
    if (sequence !== fetchSequence || currentQuery !== query.value || currentPage !== page.value) return;
    voterTotal.value = data.meta.total;
    if (page.value > totalPages.value) {
      changePage(totalPages.value);
      return;
    }
    isGuest.value = toHash(data.meta.guest_ids);
    isGroupAdmin.value = toHash(data.meta.group_admin_ids);
    isTopicAdmin.value = toHash(data.meta.topic_admin_ids);
    if (canManageWeights.value) {
      Object.assign(stanceIdsByUserId.value, data.meta.stance_ids_by_user_id);
      Object.assign(weightsByUserId.value, data.meta.weights_by_user_id);
    } else if (showReadOnlyWeights.value && data.meta.weights_by_user_id) {
      Object.assign(weightsByUserId.value, data.meta.weights_by_user_id);
    }
    userIds.value = map(data.users, 'id');
  }).catch(error => {
    Flash.fromServer(error);
  }).finally(() => {
    if (sequence === fetchSequence && currentQuery === query.value && currentPage === page.value) isLoading.value = false;
  });
}, 300);

function newQuery(value) {
  if (query.value === value) return;
  query.value = value;
  page.value = 1;
  userIds.value = [];
  voterTotal.value = 0;
  isLoading.value = true;
  fetchStances();
}

function changePage(value) {
  page.value = value;
  userIds.value = [];
  isLoading.value = true;
  fetchStances();
}

function openWeightDialog(user) {
  weightUser.value = user;
  weightValue.value = weightsByUserId.value[user.id];
  weightDialog.value = true;
}

function saveWeight() {
  if (weightsSaving.value || !voteWeightValid(weightValue.value)) return;
  const user = weightUser.value;
  weightsSaving.value = true;
  const request = poll.anonymous
    ? Records.remote.patch(`polls/${poll.id}/set_voter_weight`, {voter_id: user.id, weight: weightValue.value}).then(data => {
        weightsByUserId.value[user.id] = data.weight;
      })
    : Records.remote.patch(`stances/${stanceIdsByUserId.value[user.id]}/set_weight`, {weight: weightValue.value}).then(data => {
        weightsByUserId.value[user.id] = data.stances[0].weight;
      });
  request.then(() => Records.polls.remote.fetchById(poll.id)).then(() => {
    weightDialog.value = false;
    Flash.success('poll_common_form.vote_weights_updated');
  }).catch(error => {
    Flash.fromServer(error);
  }).finally(() => {
    weightsSaving.value = false;
  });
}

function openSetAllDialog() {
  weightMode.value = canUseMemberWeights.value ? 'membership' : 'value';
  setAllDialog.value = true;
}

function resetWeights() {
  weightsSaving.value = true;
  const params = {poll_id: poll.id, mode: weightMode.value};
  if (weightMode.value === 'value') params.weight = resetWeight.value;
  Records.remote.patch('stances/reset_weights', params).then(() => Records.polls.remote.fetchById(poll.id)).then(() => {
    weightsByUserId.value = {};
    fetchStances();
    setAllDialog.value = false;
    Flash.success('poll_common_form.vote_weights_updated');
  }).catch(error => Flash.fromServer(error)).finally(() => { weightsSaving.value = false; });
}

function openRemoveDialog(user) {
  removeUser.value = user;
  removeDialog.value = true;
}

function removeVoter() {
  const user = removeUser.value;
  removing.value = true;
  StanceService.revoke.perform(poll, user)
    .then(() => (poll.anonymous && Records.polls?.remote?.fetchById ? Records.polls.remote.fetchById(poll.id) : null))
    .then(() => {
      delete stanceIdsByUserId.value[user.id];
      delete weightsByUserId.value[user.id];
      fetchStances();
      removeDialog.value = false;
    }).catch(error => {
      Flash.fromServer(error);
    }).finally(() => {
      removing.value = false;
    });
}

function audienceLabel(audience) {
  switch (audience.kind) {
    case 'group':
      return t('announcement.audiences.group', { name: audience.name });
    case 'delegates':
      return t('announcement.audiences.delegates_of_group', { name: audience.name });
    case 'topic':
      return t('announcement.audiences.topic');
    default:
      return audience.name;
  }
}

async function loadInitialAudience() {
  if (poll.voteCountEligible !== 0 || poll.closedAt) {
    prefillReady.value = true;
    return;
  }

  try {
    let preferred = initialVoterAudience;
    const templateKeyOrId = poll.pollTemplateKeyOrId?.();
    if (!preferred && templateKeyOrId && Records.pollTemplates?.findOrFetchByKeyOrId) {
      const template = await Records.pollTemplates.findOrFetchByKeyOrId(templateKeyOrId);
      preferred = template?.voterAudience || null;
    }
    preferred ||= 'group';

    if (preferred === 'none') {
      initialRecipients.value = [];
      return;
    }

    const targetId = preferred === 'delegates'
      ? (poll.groupId ? `delegates-${poll.groupId}` : null)
      : (poll.groupId ? `group-${poll.groupId}` : 'topic');
    if (!targetId) { return; }

    const targetParams = poll.bestNamedId ? poll.bestNamedId() : { poll_id: poll.id };
    const data = await Records.fetch({
      path: 'announcements/available_audiences',
      params: {
        include_actor: 1,
        exclude_members: 1,
        ...targetParams
      }
    });
    const match = (data?.audiences || []).find(a => a.id === targetId);
    if (match) {
      initialRecipients.value = [{
        id: match.id,
        type: 'audience',
        kind: match.kind,
        icon: 'mdi-account-group',
        name: audienceLabel(match),
        size: match.size
      }];
    } else if (preferred === 'delegates') {
      noDelegatesHint.value = true;
    }
  } catch (_error) {
    // Leave the voter picker empty if prefill cannot be loaded.
  } finally {
    prefillReady.value = true;
  }
}

function setAutoIssueToNewMembers(enabled) {
  autoIssueSaving.value = true;
  const specifiedVotersOnly = !enabled;
  Records.remote.patch(`polls/${poll.id}`, { poll: { specified_voters_only: specifiedVotersOnly } }).then(() => {
    poll.specifiedVotersOnly = specifiedVotersOnly;
    return Records.polls?.remote?.fetchById?.(poll.id);
  }).catch(error => {
    Flash.fromServer(error);
  }).finally(() => {
    autoIssueSaving.value = false;
  });
}

function setNotifyOnOpen(enabled) {
  notifyOnOpenSaving.value = true;
  Records.remote.patch(`polls/${poll.id}`, { poll: { notify_on_open: enabled } }).then(() => {
    poll.notifyOnOpen = enabled;
  }).catch(error => {
    Flash.fromServer(error);
  }).finally(() => {
    notifyOnOpenSaving.value = false;
  });
}

function clearPendingRecipients() {
  noDelegatesHint.value = false;
  initialRecipients.value = [];
  poll.recipientAudience = null;
  poll.recipientUserIds = [];
  poll.recipientEmails = [];
  poll.recipientChatbotIds = [];
  nextTick(() => { reset.value = !reset.value; });
}

function inviteRecipients() {
  saving.value = true;
  const enableAutoIssue = selectedPollHomeAudience.value && issueVotesToNewMembers.value && poll.specifiedVotersOnly;
  const payload = {
    poll_id: poll.id,
    recipient_audience: poll.recipientAudience,
    recipient_user_ids: poll.recipientUserIds,
    recipient_chatbot_ids: poll.recipientChatbotIds,
    recipient_emails: poll.recipientEmails,
    include_actor: true,
    recipient_message: message.value,
    exclude_members: true,
    notify_recipients: !isUnopened.value && poll.notifyRecipients,
    issue_votes_to_new_members: enableAutoIssue
  };
  return Records.remote.post('announcements', payload).then(data => {
    const count = (data.stances || data.users || []).length;
    if (!isUnopened.value && poll.notifyRecipients) {
      Flash.success('announcement.flash.success', { count });
    } else {
      Flash.success('poll_common_form.count_voters_added', { count });
    }
    if (enableAutoIssue) {
      poll.specifiedVotersOnly = false;
      showAutoIssueControl.value = true;
    }
    clearPendingRecipients();
    const refresh = Records.polls?.remote?.fetchById
      ? Records.polls.remote.fetchById(poll.id).catch(() => {})
      : Promise.resolve();
    return refresh.then(() => fetchStances());
  }).catch(error => {
    Flash.fromServer(error.flash || error);
  }).finally(() => {
    saving.value = false;
  });
}

onMounted(() => {
  poll.notifyRecipients = !isUnopened.value;
  loadInitialAudience();
  fetchStances();
});
</script>

<template lang="pug">
v-card.poll-members-form(
  :title="t('poll_common_form.manage_voters')"
  style="max-height: 90vh; display: flex; flex-direction: column; overflow-y: auto"
)
  template(v-slot:append)
    help-btn.text-medium-emphasis.mr-2(path="en/user_manual/polls/manage_voters#invite-people-to-vote" variant="text")
    dismiss-modal-button
  .px-4.pt-4(:class="{ 'pb-4': someRecipients }")
    v-alert.poll-members-form__no-delegates-hint.mb-3(v-if="noDelegatesHint && !someRecipients" density="compact" type="info" variant="tonal")
      span {{ t('poll_common_form.no_delegates_in_group_hint') }}
    recipients-autocomplete(
      v-if="!poll.closedAt && prefillReady"
      :label="t('poll_common_form.find_or_invite_voters')"
      :placeholder="t('announcement.form.placeholder')"
      :model="poll"
      :reset="reset"
      :excludedAudiences="['voters', 'voters_uncast', 'non_voters', 'voters_cast']"
      :excludedUserIds="userIds"
      :initialRecipients="initialRecipients"
      hideEmptyMenu
      preserveSearchOnBlur
      @update:search="newQuery"
      includeActor
      :without-notification="isUnopened"
      :excludeMembers="true")
    v-checkbox.poll-members-form__issue-to-new-members.mt-1(
      v-if="!poll.closedAt && someRecipients && selectedPollHomeAudience && poll.specifiedVotersOnly"
      v-model="issueVotesToNewMembers"
      :label="t(poll.groupId ? 'poll_common_form.issue_votes_to_new_group_members' : 'poll_common_form.issue_votes_to_new_thread_members')"
      density="compact"
      hide-details
    )
    .mt-2(v-if="!poll.closedAt && someRecipients && !isUnopened")
      v-checkbox.poll-members-form__notify-invitees(
        :label="t('poll_common_form.notify_invitees')"
        v-model="poll.notifyRecipients"
        density="compact"
        hide-details
      )
      .poll-members-form__notification-slot.mt-2
        v-textarea.poll-members-form__message(
          :class="{ 'poll-members-form__slot-hidden': !poll.notifyRecipients }"
          :tabindex="poll.notifyRecipients ? undefined : -1"
          :aria-hidden="!poll.notifyRecipients"
          rows="2"
          auto-grow
          hide-details
          v-model="message"
          :label="t('announcement.form.invitation_message_label')"
          :placeholder="t('announcement.form.invitation_message_placeholder')"
        )
        .poll-members-form__no-notify.d-flex.align-center(v-if="!poll.notifyRecipients")
          v-alert.w-100(density="compact" type="info" variant="tonal")
            span {{ t('poll_common_form.voters_will_not_be_notified') }}
    .d-flex.align-center.mt-4(v-if="!poll.closedAt && someRecipients")
      v-spacer
      v-btn.poll-members-form__submit(color="primary" variant="elevated" :loading="saving" @click="inviteRecipients()")
        span(v-if="isUnopened || !poll.notifyRecipients") {{ t('poll_common_form.add_voters') }}
        span(v-else) {{ t('common.action.invite') }}
  .px-4.pt-2(v-if="!someRecipients && canEditPollSettings && showAutoIssueControl")
    v-checkbox.poll-members-form__auto-issue-toggle(
      :model-value="!poll.specifiedVotersOnly"
      :disabled="autoIssueSaving"
      :label="t(poll.groupId ? 'poll_common_form.new_group_members_receive_votes' : 'poll_common_form.new_thread_members_receive_votes')"
      density="compact"
      hide-details
      @update:model-value="setAutoIssueToNewMembers"
    )
  .d-flex.flex-wrap.align-center.ga-2.px-4.pt-4(v-if="!someRecipients && (canManageWeights || canExportVoters || (poll.weightedVoting && poll.voteWeightEligible != null))")
    span.poll-members-form__total-weight.text-body-small.text-medium-emphasis(v-if="poll.weightedVoting && poll.voteWeightEligible != null")
      | {{ t('poll_common_form.total_issued_vote_weight', { weight: poll.voteWeightEligible }) }}
    v-spacer
    v-btn.poll-members-form__export-voters-xlsx(v-if="canExportVoters" variant="tonal" size="small" :href="exportVotersUrl('xlsx')") {{ t('poll_common_form.export_voters_xlsx') }}
    v-btn.poll-members-form__export-voters-csv(v-if="canExportVoters" variant="tonal" size="small" :href="exportVotersUrl('csv')") {{ t('poll_common_form.export_voters_csv') }}
    v-btn.poll-members-form__set-all(v-if="canManageWeights" variant="tonal" size="small" :disabled="weightsSaving" @click="openSetAllDialog") {{ t('poll_common_form.set_all_vote_weights') }}
  v-list.poll-members-form__list(v-if="!someRecipients" style="flex: 1; min-height: 0; overflow-y: auto")
    v-list-item(v-for="user in users" :key="user.id")
      template(v-slot:prepend)
        user-avatar.mr-2(:user="user" :size="32")
      v-list-item-title
        span.mr-2 {{user.nameWithTitle(poll.group())}}
        v-chip.mr-1(v-if="isDelegate(user)" variant="tonal" size="x-small" label :title="t('members_panel.delegate_popover')")
          | {{ t('members_panel.delegate') }}
        v-chip.mr-1(v-if="isGuest[user.id]" variant="outlined" size="x-small" label :title="t('announcement.inviting_guests_to_discussion')")
          span {{ t('members_panel.guest') }}
        v-chip.mr-1(v-if="isGroupAdmin[user.id] || isTopicAdmin[user.id]" variant="outlined" size="x-small" label)
          span {{ t('members_panel.admin') }}
        v-chip.mr-1(v-if="!user.emailVerified" variant="outlined" size="x-small" label :title="t('announcement.members_list.has_not_joined_yet_hint')")
          span {{ t('announcement.members_list.has_not_joined_yet') }}
      template(v-slot:append)
        v-btn.poll-members-form__weight.mr-1(
          v-if="canManageWeights"
          variant="text"
          size="small"
          :aria-label="t('poll_common_form.edit_vote_weight_for', {name: user.nameOrEmail(), weight: weightsByUserId[user.id]})"
          @click="openWeightDialog(user)")
          span {{ weightsByUserId[user.id] }}
        span.poll-members-form__weight-readonly.text-body-medium.text-medium-emphasis.mr-2(
          v-else-if="showReadOnlyWeights && weightsByUserId[user.id] != null") {{ weightsByUserId[user.id] }}
        v-btn.poll-members-form__remove(
          v-if="canRemoveVoters"
          variant="text"
          icon
          size="small"
          :aria-label="t('poll_common_form.remove_voter_named', {name: user.nameOrEmail()})"
          @click="openRemoveDialog(user)")
          common-icon(name="mdi-delete-outline")

    v-list-item(v-if="query && users.length == 0 && !isLoading")
      v-list-item-title {{ t('discussions_panel.no_results_found', { search: query }) }}
    .d-flex.justify-center(v-if="isLoading")
      loading
  .d-flex.flex-wrap.align-center.justify-space-between.ga-2.px-4.py-2(v-if="!someRecipients")
    span.poll-members-form__page-count.text-body-small.text-medium-emphasis {{ t('poll_common_form.voter_page_count', {first: pageFirst, last: pageLast, total: voterTotal}) }}
    v-pagination.poll-members-form__pagination(
      v-if="totalPages > 1"
      :model-value="page"
      :length="totalPages"
      :total-visible="7"
      :disabled="isLoading"
      @update:model-value="changePage")
  v-dialog.poll-members-form__set-all-dialog(v-model="setAllDialog" max-width="480")
    v-card(:title="t('poll_common_form.set_all_vote_weights_title')")
      v-card-text
        p.poll-members-form__set-all-search-note.text-body-small.text-medium-emphasis(v-if="query.trim()") {{ t('poll_common_form.set_all_vote_weights_search_note') }}
        v-radio-group(v-model="weightMode" hide-details)
          v-radio(v-if="canUseMemberWeights" value="membership" :label="t('poll_common_form.set_each_member_default_vote_weight')")
          v-radio(value="value" :label="t('poll_common_form.set_all_vote_weights_the_same')")
        p.text-body-small.text-medium-emphasis(v-if="weightMode === 'membership'") {{ t('poll_common_form.member_vote_weights_hint') }}
        v-text-field.mt-3(
          v-if="weightMode === 'value'"
          v-model="resetWeight"
          type="text"
          inputmode="decimal"
          :label="t('poll_common_form.weight_for_all')"
          :error="!voteWeightValid(resetWeight)")
      v-card-actions
        v-spacer
        v-btn.poll-members-form__set-all-cancel(variant="text" :disabled="weightsSaving" @click="setAllDialog = false") {{ t('common.action.cancel') }}
        v-btn(color="primary" :disabled="weightsSaving || (weightMode === 'value' && !voteWeightValid(resetWeight))" :loading="weightsSaving" @click="resetWeights") {{ t('poll_common_form.set_all') }}
  v-dialog(v-model="weightDialog" max-width="480")
    v-card(:title="t('poll_common_form.edit_vote_weight')")
      v-card-text
        v-text-field.poll-members-form__weight-input(
          v-if="weightUser"
          v-model="weightValue"
          type="text"
          inputmode="decimal"
          :label="t('poll_common_form.vote_weight_for', {name: weightUser.nameOrEmail()})"
          :error="!voteWeightValid(weightValue)"
          v-submit-on-mod-enter.enter="saveWeight")
      v-card-actions
        v-spacer
        v-btn(variant="text" :disabled="weightsSaving" @click="weightDialog = false") {{ t('common.action.cancel') }}
        v-btn.poll-members-form__save-weight(color="primary" :disabled="weightsSaving || !voteWeightValid(weightValue)" :loading="weightsSaving" @click="saveWeight") {{ t('common.action.save') }}
  v-dialog.poll-members-form__remove-dialog(v-model="removeDialog" max-width="480")
    v-card(:title="t('poll_common_form.remove_voter')")
      v-card-text(v-if="removeUser") {{ t('poll_common_form.remove_voter_and_any_vote_confirmation', {name: removeUser.nameOrEmail()}) }}
      v-card-actions
        v-spacer
        v-btn.poll-members-form__cancel-remove(variant="text" :disabled="removing" @click="removeDialog = false") {{ t('common.action.cancel') }}
        v-btn.poll-members-form__confirm-remove(color="error" :disabled="removing" :loading="removing" @click="removeVoter") {{ t('poll_common_form.remove_voter') }}
</template>

<style>
.poll-members-form__notification-slot {
  display: grid;
}

.poll-members-form__notification-slot > * {
  grid-area: 1 / 1;
}

.poll-members-form__slot-hidden {
  visibility: hidden;
  pointer-events: none;
}

.poll-members-form__weight {
  min-width: 56px;
  max-width: 112px;
  border-radius: 999px;
}
</style>
