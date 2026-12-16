<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';

const route = useRoute();
const { t } = useI18n();

const realGroup = computed(() => Records.groups.fuzzyFind(route.params.key));
const canUpdate = computed(() => Boolean(realGroup.value && GroupAbility.canUpdate(realGroup.value)));

const draft = ref(null);
const saving = ref(false);

const addMembersRole = computed({
  get() {
    if (!draft.value) { return 'admins'; }
    if (draft.value.membersCanAddMembers) { return 'members'; }
    if (draft.value.moderatorsCanAddMembers) { return 'moderators'; }
    return 'admins';
  },
  set(role) {
    if (!draft.value) { return; }
    draft.value.membersCanAddMembers = role === 'members';
    draft.value.moderatorsCanAddMembers = role === 'members' || role === 'moderators';
  }
});

watch(() => realGroup.value?.id, () => {
  if (!realGroup.value) { return; }
  draft.value = realGroup.value.clone();
  EventBus.$emit('currentComponent', {
    page: 'groupPage',
    title: realGroup.value.name,
    group: realGroup.value
  });
}, { immediate: true });

async function submit() {
  if (!draft.value || saving.value) { return; }
  saving.value = true;
  try {
    await draft.value.save();
    Flash.success('group_form.messages.group_updated');
  } catch (error) {
    Flash.serverError(error);
  } finally {
    saving.value = false;
  }
}
</script>

<template lang="pug">
.group-settings-permissions.pt-4
  loading(v-if="!realGroup")
  v-alert(v-else-if="!canUpdate" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-form(v-else-if="draft" @submit.prevent="submit")
    v-card.group-form(variant="flat")
      v-card-title.px-5.pt-4 {{ t('group_form.permissions') }}
      v-card-text.px-5.group-form__section.group-form__permissions
        p.text-body-medium.pb-4.group-form__privacy-statement.text-medium-emphasis
          span {{ t('group_form.permissions_explanation_roles') }}
          help-link.ml-1(path="user_manual/groups/settings/permissions")
        v-checkbox.group-form__parent-members-can-see-discussions(
          v-if="draft.parentId && (draft.privacyIsClosed() || draft.privacyIsParentMembers())"
          v-model="draft.parentMembersCanSeeDiscussions"
          hide-details
        )
          template(#label)
            div
              span {{ t('group_form.parent_group_members_can_see_private_threads') }}
              br
              span.text-body-small {{ t('group_form.parent_group_members_can_see_private_threads_help', { parent: draft.parent()?.name }) }}
        .group-form__add-members-role.my-3
          .text-body-medium.font-weight-medium {{ t('group_form.who_can_add_members') }}
          .text-body-small.text-medium-emphasis.mb-2 {{ t('group_form.who_can_add_members_help') }}
          v-radio-group(v-model="addMembersRole" hide-details)
            v-radio.group-form__add-members-role--members(value="members" :label="t('group_form.role_option_members')")
            v-radio.group-form__add-members-role--moderators(value="moderators" :label="t('group_form.role_option_moderators')")
            v-radio.group-form__add-members-role--admins(value="admins" :label="t('group_form.role_option_admins')")
        v-checkbox.group-form__members-can-add-guests(v-model="draft.membersCanAddGuests" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_add_guests') }}
              br
              span.text-body-small {{ t('group_form.members_can_add_guests_help') }}
        v-checkbox.group-form__members-can-announce(v-model="draft.membersCanAnnounce" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_announce') }}
              br
              span.text-body-small {{ t('group_form.members_can_announce_help') }}
        v-checkbox.group-form__members-can-create-subgroups(v-if="draft.isParent()" v-model="draft.membersCanCreateSubgroups" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_create_subgroups') }}
              br
              span.text-body-small {{ t('group_form.members_can_create_subgroups_help') }}
        v-checkbox.group-form__members-can-start-discussions(v-model="draft.membersCanStartDiscussions" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_start_discussions_v2') }}
              br
              span.text-body-small {{ t('group_form.members_can_start_discussions_help_v2') }}
        v-checkbox.group-form__non-members-can-start-discussions(v-if="!draft.privacyIsSecret()" v-model="draft.nonMembersCanStartDiscussions" hide-details)
          template(#label)
            div
              span {{ t('group_form.non_members_can_start_discussions') }}
              br
              span.text-body-small {{ t('group_form.non_members_can_start_discussions_help') }}
        v-checkbox.group-form__members-can-edit-discussions(v-model="draft.membersCanEditDiscussions" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_edit_discussions_v2') }}
              br
              span.text-body-small {{ t('group_form.members_can_edit_discussions_help_v2') }}
        v-checkbox.group-form__members-can-create-tags(v-model="draft.membersCanCreateTags" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_create_tags') }}
              br
              span.text-body-small {{ t('group_form.members_can_create_tags_help') }}
        v-checkbox.group-form__members-can-edit-comments(v-model="draft.membersCanEditComments" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_edit_comments') }}
              br
              span.text-body-small {{ t('group_form.members_can_edit_comments_help') }}
        v-checkbox.group-form__members-can-delete-comments(v-model="draft.membersCanDeleteComments" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_delete_comments') }}
              br
              span.text-body-small {{ t('group_form.members_can_delete_comments_help') }}
        v-checkbox.group-form__members-can-raise-motions(v-model="draft.membersCanRaiseMotions" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_raise_motions') }}
              br
              span.text-body-small {{ t('group_form.members_can_raise_motions_help') }}
        v-checkbox.group-form__members-can-create-templates(v-model="draft.membersCanCreateTemplates" hide-details)
          template(#label)
            div
              span {{ t('group_form.members_can_create_templates') }}
              br
              span.text-body-small {{ t('group_form.members_can_create_discussion_and_poll_templates_help') }}
        v-checkbox.group-form__admins-can-edit-user-content(v-model="draft.adminsCanEditUserContent" hide-details)
          template(#label)
            div
              span {{ t('group_form.admins_can_edit_user_content') }}
              br
              span.text-body-small {{ t('group_form.admins_can_edit_user_content_help') }}
      v-card-actions.px-5.pb-4
        help-btn.group-form__guide-link(path="user_manual/groups/settings/permissions")
        v-spacer
        v-btn.group-form__submit-button(color="primary" variant="elevated" type="submit" :loading="saving") {{ t('common.action.save_changes') }}
</template>
