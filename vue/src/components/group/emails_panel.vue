<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { mdiContentCopy } from '@mdi/js';
import AppConfig from '@/shared/services/app_config';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import DiscussionAbility from '@/shared/abilities/discussion_ability';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import BatchBar from '@/components/common/batch_bar.vue';
import BatchSelectButton from '@/components/common/batch_select_button.vue';

const route = useRoute();
const { t } = useI18n();

const group = ref(null);
const aliases = ref([]);
const batchBusy = ref(false);

const threadFromMailEnabled = computed(() => Boolean(AppConfig.features?.app?.thread_from_mail));
const isAdmin = computed(() => Boolean(group.value && group.value.adminsInclude?.(Session.user())));
const canView = computed(() => Boolean(
  group.value && threadFromMailEnabled.value && (
    isAdmin.value || (Boolean(group.value.handle) && DiscussionAbility.canCreate(group.value))
  )
));
const basePath = computed(() => (group.value?.handle ? `/${group.value.handle}` : `/g/${group.value?.key || route.params.key}`));
const groupEmailAddress = computed(() => {
  const handle = group.value?.handle;
  const host = AppConfig.theme?.reply_hostname;
  return handle && host ? `${handle}@${host}` : '';
});

const emails = computed(() => {
  if (!group.value || !isAdmin.value) { return []; }
  return Records.pendingEmails.find({ groupId: group.value.id, released: false });
});

const emailsTotal = computed(() => emails.value.length);
const aliasesTotal = computed(() => aliases.value.length);
const scopeKey = computed(() => `${group.value?.id || ''}`);

const emailSelection = useBatchSelection({
  items: emails,
  total: emailsTotal,
  filterParams: computed(() => null),
  scopeKey,
  idParamKey: 'pending_email_ids',
  excludedParamKey: 'excluded_pending_email_ids'
});

const aliasSelection = useBatchSelection({
  items: aliases,
  total: aliasesTotal,
  filterParams: computed(() => null),
  scopeKey,
  idParamKey: 'alias_ids',
  excludedParamKey: 'excluded_alias_ids'
});

const singleEmailSelected = computed(() => (
  emailSelection.effectiveCount.value === 1 ? emailSelection.selectedPageItems.value[0] || null : null
));

function userById(id) {
  return Records.users.find(id);
}

function copyAddress() {
  if (!groupEmailAddress.value) { return; }
  navigator.clipboard.writeText(groupEmailAddress.value);
  Flash.success('email_to_group.email_address_copied_to_clipboard');
}

function fetchAliases() {
  if (!group.value || !isAdmin.value) { return Promise.resolve(); }
  return Records.fetch({ path: 'pending_emails/aliases', params: { group_id: group.value.id } }).then(data => {
    aliases.value = data.aliases || [];
  });
}

function fetchEmails() {
  if (!group.value || !isAdmin.value) { return Promise.resolve(); }
  return Records.fetch({ path: 'pending_emails', params: { group_id: group.value.id } });
}

function initGroup() {
  emailSelection.clear();
  aliasSelection.clear();
  aliases.value = [];
  Records.groups.findOrFetch(route.params.key).then(found => {
    group.value = found;
    if (found) {
      EventBus.$emit('currentComponent', {
        page: 'groupPage',
        title: found.name,
        group: found
      });
    }
    if (isAdmin.value) {
      fetchEmails();
      fetchAliases();
    }
  }).catch(() => {
    // GroupPage owns route-level group fetch error handling.
  });
}

function openApprove() {
  const email = singleEmailSelected.value;
  if (!email || batchBusy.value) { return; }
  EventBus.$emit('openModal', {
    component: 'MemberEmailAliasModal',
    props: {
      pendingEmail: email,
      group: group.value,
      callbackFn: () => {
        emailSelection.clear();
        fetchAliases();
        fetchEmails();
      }
    }
  });
}

function openBatchBlock() {
  const count = emailSelection.effectiveCount.value;
  if (count === 0 || batchBusy.value) { return; }
  const payload = emailSelection.buildPayload();
  const singleSender = singleEmailSelected.value?.senderEmail || '';

  EventBus.$emit('openModal', {
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => {
          batchBusy.value = true;
          return Records.remote.post('pending_emails/block', payload).then(data => {
            const blockedCount = data?.meta?.updated_count ?? count;
            EventBus.$emit('closeModal');
            Flash.success('batch_emails.blocked', { count: blockedCount });
            emailSelection.clear();
            fetchAliases();
            fetchEmails();
          }).catch(error => {
            Flash.serverError(error);
          }).finally(() => {
            batchBusy.value = false;
          });
        },
        text: {
          title: t('batch_emails.block_title', { count }, count),
          helptext: count === 1
            ? t('email_to_group.confirm_block_body', { sender: singleSender })
            : t('batch_emails.block_confirm', { count }, count),
          submit: 'email_to_group.block_email',
          translated: true
        }
      }
    }
  });
}

function runBatchDeleteAliases() {
  const count = aliasSelection.effectiveCount.value;
  if (count === 0 || batchBusy.value) { return; }
  const payload = aliasSelection.buildPayload();

  batchBusy.value = true;
  Records.remote.delete('pending_emails/destroy_alias', payload).then(data => {
    const deletedCount = data?.meta?.updated_count ?? count;
    Flash.success('batch_emails.aliases_deleted', { count: deletedCount });
    aliasSelection.clear();
    fetchAliases();
    fetchEmails();
  }).catch(error => {
    Flash.serverError(error);
  }).finally(() => {
    batchBusy.value = false;
  });
}

watch(() => route.params.key, initGroup, { immediate: true });
</script>

<template lang="pug">
.group-emails-panel.pt-4
  loading(v-if="!group")
  v-alert(v-else-if="!canView" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  template(v-else)
    v-card.group-emails-panel__address-card.mb-6(variant="flat")
      v-card-title.px-5.pt-4 {{ t('email_to_group.start_threads_by_email') }}
      v-card-text.px-5
        template(v-if="groupEmailAddress")
          p.text-medium-emphasis.mb-3 {{ t('email_to_group.send_email_to_start_thread') }}
          v-text-field.group-emails-panel__address-input(
            readonly
            variant="solo-filled"
            density="comfortable"
            hide-details
            :model-value="groupEmailAddress"
            :aria-label="t('email_to_group.start_threads_by_email')"
          )
            template(#append-inner)
              v-btn.group-emails-panel__copy-btn(
                icon
                variant="text"
                size="small"
                :aria-label="t('email_to_group.copy_address')"
                :title="t('email_to_group.copy_address')"
                @click="copyAddress"
              )
                v-icon(:icon="mdiContentCopy" size="small")
          p.text-medium-emphasis.mt-3.mb-2 {{ t('email_to_group.subject_body_attachments_thread') }}
          p.text-medium-emphasis.mb-0 {{ t('email_to_group.forward_email_to_move_conversation') }}
          p.text-body-small.text-medium-emphasis.mt-3.mb-0(v-if="isAdmin")
            | {{ t('email_to_group.change_address_hint') }}
            |
            router-link.group-emails-panel__profile-link(:to="`${basePath}/settings/profile`") {{ t('group_form.profile') }}
        template(v-else)
          p.text-medium-emphasis.mb-0
            | {{ t('email_to_group.set_handle_hint') }}
            |
            router-link.group-emails-panel__profile-link(:to="`${basePath}/settings/profile`") {{ t('group_form.profile') }}
      v-card-actions.px-5.pb-4
        help-btn.group-emails-panel__help-btn(path="user_manual/groups/email")

    template(v-if="isAdmin")
      h2.mt-6.mb-2.text-headline-small {{ t('email_to_group.unreleased_emails') }}
      p.text-body-medium.text-medium-emphasis.mb-3 {{ t('email_to_group.unreleased_emails_description') }}

      .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pb-3(
        v-if="emails.length > 0"
        :class="{ 'list-toolbar--selecting': emailSelection.selectionMode.value }"
      )
        batch-bar(
          v-if="emailSelection.selectionMode.value"
          prefix="email-batch-bar"
          :count="emailSelection.effectiveCount.value"
          :all-selected="emailSelection.allPageSelected.value"
          :indeterminate="emailSelection.somePageSelected.value"
          @toggle-all="emailSelection.togglePage"
          @clear="emailSelection.clear"
        )
          v-btn.email-batch-bar__approve(
            v-if="emailSelection.effectiveCount.value === 0 || singleEmailSelected"
            variant="text"
            color="primary"
            :disabled="batchBusy || !singleEmailSelected"
            @click="openApprove"
          )
            common-icon.mr-1(name="mdi-check" size="small" color="currentColor")
            span {{ t('membership_requests_page.approve') }}

          v-btn.email-batch-bar__block(
            variant="text"
            color="error"
            :disabled="batchBusy || emailSelection.effectiveCount.value === 0"
            @click="openBatchBlock"
          )
            common-icon.mr-1(name="mdi-cancel" size="small" color="currentColor")
            span {{ t('email_to_group.block_email') }}

        batch-select-button(
          v-else
          :aria-pressed="emailSelection.selectionMode.value"
          @click="emailSelection.toggleSelecting"
        )

      v-card(variant="flat")
        p.text-center.pa-4.mb-0.text-medium-emphasis(v-if="emails.length === 0")
          | {{ t('email_to_group.no_emails_to_release') }}
        v-list.py-0(v-else lines="two")
          v-list-item.batch-row.group-emails-panel__email(
            v-for="email in emails"
            :key="email.id"
            link
            :class="{ 'batch-row--selected': emailSelection.isSelected(email) }"
            @click="emailSelection.toggle(email, $event)"
          )
            template(v-slot:prepend)
              batch-row-toggle(
                prefix="group-emails-panel"
                :selected="emailSelection.isSelected(email)"
                :selection-mode="emailSelection.selectionMode.value"
                :label="t('batch_emails.select_email')"
                @toggle="emailSelection.toggle(email, $event)"
              )
                common-icon(name="mdi-email-outline")
            v-list-item-title
              span {{ email.senderName }} &lt;{{ email.senderEmail }}&gt;
            v-list-item-subtitle {{ email.subject }}

      template(v-if="aliases.length > 0")
        h2.mt-6.mb-3.text-headline-small {{ t('email_to_group.email_aliases') }}
        .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pb-3(
          :class="{ 'list-toolbar--selecting': aliasSelection.selectionMode.value }"
        )
          batch-bar(
            v-if="aliasSelection.selectionMode.value"
            prefix="alias-batch-bar"
            :count="aliasSelection.effectiveCount.value"
            :all-selected="aliasSelection.allPageSelected.value"
            :indeterminate="aliasSelection.somePageSelected.value"
            @toggle-all="aliasSelection.togglePage"
            @clear="aliasSelection.clear"
          )
            v-btn.alias-batch-bar__delete(
              v-if="aliasSelection.effectiveCount.value > 0"
              variant="text"
              color="error"
              :disabled="batchBusy"
              @click="runBatchDeleteAliases"
            )
              common-icon.mr-1(name="mdi-delete-outline" size="small" color="currentColor")
              span {{ t('common.action.delete') }}

          batch-select-button(
            v-else
            :aria-pressed="aliasSelection.selectionMode.value"
            @click="aliasSelection.toggleSelecting"
          )

        v-card(variant="flat")
          v-list.py-0(lines="two")
            v-list-item.batch-row.group-emails-panel__alias(
              v-for="alias in aliases"
              :key="alias.id"
              link
              :class="{ 'batch-row--selected': aliasSelection.isSelected(alias) }"
              @click="aliasSelection.toggle(alias, $event)"
            )
              template(v-slot:prepend)
                batch-row-toggle(
                  prefix="group-emails-panel"
                  :selected="aliasSelection.isSelected(alias)"
                  :selection-mode="aliasSelection.selectionMode.value"
                  :label="t('batch_emails.select_alias')"
                  @toggle="aliasSelection.toggle(alias, $event)"
                )
                  common-icon(:name="alias.user_id ? 'mdi-email-outline' : 'mdi-cancel'")
              v-list-item-title
                span {{ alias.email }}
              v-list-item-subtitle
                span(v-if="alias.user_id && userById(alias.user_id)") {{ t('email_to_group.belongs_to_name', { name: userById(alias.user_id).name }) }}
                span(v-else-if="!alias.user_id") {{ t('membership_requests_page.ignore') }}
                mid-dot
                time-ago(:date="alias.created_at")
</template>
