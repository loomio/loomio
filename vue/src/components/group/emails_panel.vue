<script setup lang="js">
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import BatchBar from '@/components/common/batch_bar.vue';
import BatchSelectButton from '@/components/common/batch_select_button.vue';

const route = useRoute();
const { t } = useI18n();

const group = ref(null);
const aliases = ref([]);
const batchBusy = ref(false);

const emails = computed(() => {
  if (!group.value) { return []; }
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

function fetchAliases() {
  if (!group.value) { return Promise.resolve(); }
  return Records.fetch({ path: 'pending_emails/aliases', params: { group_id: group.value.id } }).then(data => {
    aliases.value = data.aliases || [];
  });
}

function fetchEmails() {
  if (!group.value) { return Promise.resolve(); }
  return Records.fetch({ path: 'pending_emails', params: { group_id: group.value.id } });
}

function initGroup() {
  emailSelection.clear();
  aliasSelection.clear();
  Records.groups.findOrFetch(route.params.key).then(found => {
    group.value = found;
    fetchEmails();
    fetchAliases();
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

function onKeydown(event) {
  if (event.key === 'Escape') {
    if (emailSelection.selectionMode.value) { emailSelection.clear(); }
    if (aliasSelection.selectionMode.value) { aliasSelection.clear(); }
  }
}

watch(() => route.params.key, initGroup, { immediate: true });
onMounted(() => window.addEventListener('keydown', onKeydown));
onBeforeUnmount(() => window.removeEventListener('keydown', onKeydown));
</script>

<template lang="pug">
.group-emails-panel
  h2.my-4.text-headline-small {{ t('email_to_group.unreleased_emails') }}
  loading(v-if="!group")
  template(v-else)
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
          size="small"
          variant="text"
          color="primary"
          :disabled="batchBusy || !singleEmailSelected"
          @click="openApprove"
        )
          common-icon.mr-1(name="mdi-check" size="small" color="currentColor")
          span {{ t('membership_requests_page.approve') }}

        v-btn.email-batch-bar__block(
          size="small"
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
        v-list-item.group-emails-panel__email(
          v-for="email in emails"
          :key="email.id"
          link
          :class="{ 'group-emails-panel__row--selected': emailSelection.isSelected(email) }"
          @click="emailSelection.toggle(email, $event)"
        )
          template(v-slot:prepend)
            .group-emails-panel__prepend(
              role="button"
              tabindex="0"
              :aria-label="t('batch_emails.select_email')"
              :aria-pressed="emailSelection.isSelected(email)"
              @click.prevent.stop="emailSelection.toggle(email, $event)"
              @keydown.enter.prevent.stop="emailSelection.toggle(email, $event)"
              @keydown.space.prevent.stop="emailSelection.toggle(email, $event)"
            )
              v-checkbox-btn(
                v-if="emailSelection.selectionMode.value"
                inline
                density="comfortable"
                :model-value="emailSelection.isSelected(email)"
                readonly
                tabindex="-1"
              )
              template(v-else)
                .group-emails-panel__icon-wrap
                  common-icon(name="mdi-email-outline")
                .group-emails-panel__hover-check(aria-hidden="true")
                  v-checkbox-btn(inline density="comfortable" :model-value="false" readonly tabindex="-1")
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
            size="small"
            variant="text"
            color="error"
            :disabled="batchBusy || aliasSelection.effectiveCount.value === 0"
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
          v-list-item.group-emails-panel__alias(
            v-for="alias in aliases"
            :key="alias.id"
            link
            :class="{ 'group-emails-panel__row--selected': aliasSelection.isSelected(alias) }"
            @click="aliasSelection.toggle(alias, $event)"
          )
            template(v-slot:prepend)
              .group-emails-panel__prepend(
                role="button"
                tabindex="0"
                :aria-label="t('batch_emails.select_alias')"
                :aria-pressed="aliasSelection.isSelected(alias)"
                @click.prevent.stop="aliasSelection.toggle(alias, $event)"
                @keydown.enter.prevent.stop="aliasSelection.toggle(alias, $event)"
                @keydown.space.prevent.stop="aliasSelection.toggle(alias, $event)"
              )
                v-checkbox-btn(
                  v-if="aliasSelection.selectionMode.value"
                  inline
                  density="comfortable"
                  :model-value="aliasSelection.isSelected(alias)"
                  readonly
                  tabindex="-1"
                )
                template(v-else)
                  .group-emails-panel__icon-wrap
                    common-icon(:name="alias.user_id ? 'mdi-email-outline' : 'mdi-cancel'")
                  .group-emails-panel__hover-check(aria-hidden="true")
                    v-checkbox-btn(inline density="comfortable" :model-value="false" readonly tabindex="-1")
            v-list-item-title
              span {{ alias.email }}
            v-list-item-subtitle
              span(v-if="alias.user_id && userById(alias.user_id)") {{ t('email_to_group.belongs_to_name', { name: userById(alias.user_id).name }) }}
              span(v-else-if="!alias.user_id") {{ t('membership_requests_page.ignore') }}
              mid-dot
              time-ago(:date="alias.created_at")
</template>

<style>
.group-emails-panel__email,
.group-emails-panel__alias {
  border-bottom: 1px solid rgba(var(--v-border-color), 0.08);
  padding-top: 10px !important;
  padding-bottom: 10px !important;
}

.group-emails-panel__email:last-child,
.group-emails-panel__alias:last-child {
  border-bottom: none;
}

.group-emails-panel__email .v-list-item__prepend > .v-list-item__spacer,
.group-emails-panel__alias .v-list-item__prepend > .v-list-item__spacer {
  width: 16px;
}

.group-emails-panel__row--selected {
  background-color: rgba(var(--v-theme-primary), 0.08);
}

.group-emails-panel__prepend {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  cursor: pointer;
}

.group-emails-panel__hover-check {
  display: none;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

@media (hover: hover) {
  .group-emails-panel__email:hover .group-emails-panel__icon-wrap,
  .group-emails-panel__alias:hover .group-emails-panel__icon-wrap,
  .group-emails-panel__prepend:hover .group-emails-panel__icon-wrap,
  .group-emails-panel__prepend:focus-visible .group-emails-panel__icon-wrap {
    display: none;
  }

  .group-emails-panel__email:hover .group-emails-panel__hover-check,
  .group-emails-panel__alias:hover .group-emails-panel__hover-check,
  .group-emails-panel__prepend:hover .group-emails-panel__hover-check,
  .group-emails-panel__prepend:focus-visible .group-emails-panel__hover-check {
    display: flex;
  }
}
</style>
