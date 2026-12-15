<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import AppConfig from '@/shared/services/app_config';
import LmoUrlService from '@/shared/services/lmo_url_service';
import Records from '@/shared/services/records';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';
import { groupPrivacy, groupPrivacyOptions, groupPrivacyStatement, groupMembershipGrantedUpon } from '@/shared/helpers/helptext';

const route = useRoute();
const { t } = useI18n();

const realGroup = computed(() => Records.groups.fuzzyFind(route.params.key));
const canUpdate = computed(() => Boolean(realGroup.value && GroupAbility.canUpdate(realGroup.value)));

const formRef = ref(null);
const draft = ref(null);
const saving = ref(false);

const groupUrl = computed(() => (draft.value ? AppConfig.root_url + LmoUrlService.group(draft.value) : ''));
const privacyOptions = computed(() => (draft.value ? groupPrivacyOptions(draft.value) : []));
const privacyStatement = computed(() => (draft.value ? t(groupPrivacyStatement(draft.value), { parent: draft.value.parentName() }) : ''));
const membershipGrantedUponOptions = computed(() => (
  AppConfig.features.app.create_user && !draft.value?.parentId
    ? ['approval', 'invitation']
    : ['request', 'approval', 'invitation']
));

watch(() => realGroup.value?.id, () => {
  if (!realGroup.value) { return; }
  draft.value = realGroup.value.clone();
  EventBus.$emit('currentComponent', {
    page: 'groupPage',
    title: realGroup.value.name,
    group: realGroup.value
  });
}, { immediate: true });

watch(() => draft.value?.groupPrivacy, () => {
  if (!draft.value) { return; }
  if (draft.value.membershipGrantedUpon === 'request' &&
      (draft.value.groupPrivacy === 'secret' || (!draft.value.parentId && draft.value.groupPrivacy !== 'open'))) {
    draft.value.membershipGrantedUpon = 'approval';
  }
});

function privacyStringFor(privacy) {
  return t(groupPrivacy(draft.value, privacy), { parent: draft.value.parentName() });
}

function validate(field) {
  return [() => !draft.value?.errors?.[field] || draft.value.errors[field][0]];
}

function copyText(text) {
  navigator.clipboard.writeText(text).then(
    () => Flash.success('common.copied'),
    () => Flash.error('invitation_form.error')
  );
}

async function submit() {
  if (!draft.value || saving.value) { return; }
  saving.value = true;
  draft.value.discussionPrivacyOptions = draft.value.groupPrivacy === 'open' ? 'public_only' : 'private_only';
  draft.value.parentMembersCanSeeDiscussions = (() => {
    switch (draft.value.groupPrivacy) {
      case 'open': return true;
      case 'closed':
      case 'parent_members': return draft.value.parentMembersCanSeeDiscussions;
      case 'secret': return false;
      default: return draft.value.parentMembersCanSeeDiscussions;
    }
  })();

  try {
    await draft.value.save();
    Flash.success('group_form.messages.group_updated');
  } catch (error) {
    formRef.value?.validate();
    Flash.serverError(error, ['groupPrivacy', 'requestToJoinPrompt']);
  } finally {
    saving.value = false;
  }
}
</script>

<template lang="pug">
.group-settings-privacy.pt-4
  loading(v-if="!realGroup")
  v-alert(v-else-if="!canUpdate" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-form(v-else-if="draft" ref="formRef" @submit.prevent="submit")
    v-card.group-form(variant="flat")
      v-card-title.px-5.pt-4 {{ t('group_form.privacy') }}
      v-card-text.px-5
        .group-form__section.group-form__privacy
          p.text-medium-emphasis.text-body-small.mb-4 {{ privacyStatement }}
          v-radio-group(v-model="draft.groupPrivacy" :rules="validate('groupPrivacy')")
            v-radio(
              v-for="privacy in privacyOptions"
              :key="privacy"
              :class="'group-form__privacy-' + privacy"
              :value="privacy"
              :aria-label="privacy"
            )
              template(#label)
                .group-form__privacy-title
                  strong {{ t('common.privacy.' + privacy) }}
                  mid-dot
                  span {{ privacyStringFor(privacy) }}

        .group-form__section.group-form__explore-listing(v-if="!draft.parentId && draft.groupPrivacy != 'secret'")
          v-list-subheader {{ t('group_form.list_in_the_groups_directory') }}
          v-radio-group(v-model="draft.listedInExplore")
            v-radio(:value="true")
              template(#label)
                span {{ t('group_form.list_in_directory_yes') }}
            v-radio(:value="false")
              template(#label)
                span {{ t('group_form.list_in_directory_no') }}

        .group-form__section.group-form__joining.lmo-form-group(v-if="draft.groupPrivacy != 'secret'")
          v-list-subheader {{ t('group_form.how_do_people_join') }}
          v-radio-group(v-model="draft.membershipGrantedUpon")
            v-radio(
              v-for="granted in membershipGrantedUponOptions"
              :key="granted"
              :class="'group-form__membership-granted-upon-' + granted"
              :value="granted"
            )
              template(#label)
                span {{ t(groupMembershipGrantedUpon(granted)) }}

        v-text-field(
          v-if="draft.groupPrivacy != 'secret' && draft.membershipGrantedUpon != 'invitation'"
          readonly
          :label="t('group_form.share_this_url_with_people_who_want_to_join')"
          :model-value="groupUrl"
        )
          template(#append-inner)
            v-tooltip(location="bottom" :text="t('invitation_form.copy_to_clipboard')")
              template(#activator="{ props }")
                v-btn.shareable-link-modal__copy(
                  v-bind="props"
                  icon
                  variant="tonal"
                  color="info"
                  :title="t('common.copy')"
                  @click="copyText(groupUrl)"
                )
                  common-icon(name="mdi-content-copy")

        v-textarea(
          v-if="draft.groupPrivacy != 'secret' && draft.membershipGrantedUpon == 'approval'"
          :label="t('group_form.request_to_join_prompt')"
          :rules="validate('requestToJoinPrompt')"
          counter
          v-model="draft.requestToJoinPrompt"
          :placeholder="t('group_form.default_request_to_join_prompt')"
        )
      v-card-actions.px-5.pb-4
        help-btn.group-form__guide-link(path="user_manual/groups/settings/privacy")
        v-spacer
        v-btn.group-form__submit-button(color="primary" variant="elevated" type="submit" :loading="saving") {{ t('common.action.save_changes') }}
</template>
