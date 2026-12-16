<script setup lang="js">
import { computed, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import MembershipAbility from '@/shared/abilities/membership_ability';

const { membership } = defineProps({ membership: Object });
const { t } = useI18n();

const selectedRole = ref(membership.role());
const saving = ref(false);

const availableRoles = computed(() => MembershipAbility.availableRoles(membership));
const displayName = computed(() => membership.userName() || membership.userEmail);
const roleOptions = computed(() => [
  {
    value: 'member',
    title: t('select_role_modal.roles.member.title'),
    description: t('select_role_modal.roles.member.description')
  },
  {
    value: 'moderator',
    title: t('select_role_modal.roles.moderator.title'),
    description: t('select_role_modal.roles.moderator.description')
  },
  {
    value: 'admin',
    title: t('select_role_modal.roles.admin.title'),
    description: t('select_role_modal.roles.admin.description')
  }
]);

function close() {
  EventBus.$emit('closeModal');
}

async function submit() {
  if (saving.value) { return; }
  if (selectedRole.value === membership.role()) {
    close();
    return;
  }
  if (!availableRoles.value.includes(selectedRole.value)) { return; }

  const demotingSelfFromAdmin = membership.admin &&
    selectedRole.value !== 'admin' &&
    membership.userId === Session.userId;

  if (demotingSelfFromAdmin && !window.confirm(t('memberships_page.remove_admin_from_self.question'))) {
    return;
  }

  saving.value = true;
  try {
    await Records.memberships.setRole(membership, selectedRole.value);
    Flash.success(`select_role_modal.messages.${selectedRole.value}`, { name: displayName.value });
    close();
  } catch (error) {
    Flash.fromServer(error);
  } finally {
    saving.value = false;
  }
}
</script>

<template lang="pug">
v-card.select-role-modal(:title="t('select_role_modal.title')")
  template(v-slot:append)
    dismiss-modal-button
  v-card-text.select-role-modal__body
    p.text-medium-emphasis.mb-4.select-role-modal__intro {{ t('select_role_modal.intro', { name: displayName }) }}
    v-radio-group.select-role-modal__radios(v-model="selectedRole" hide-details)
      v-radio.mb-3(
        v-for="option in roleOptions"
        :key="option.value"
        :class="`select-role-modal__option--${option.value}`"
        :value="option.value"
        :disabled="!availableRoles.includes(option.value)"
      )
        template(#label)
          div
            .font-weight-medium {{ option.title }}
            .text-body-small.text-medium-emphasis {{ option.description }}
  v-card-actions.select-role-modal__actions.px-4.pb-4
    help-btn.select-role-modal__guide-link(path="user_manual/groups/roles")
    v-spacer
    v-btn.select-role-modal__cancel(variant="text" @click="close") {{ t('common.action.cancel') }}
    v-btn.select-role-modal__submit(
      color="primary"
      variant="elevated"
      :loading="saving"
      :disabled="selectedRole === membership.role()"
      @click="submit"
    ) {{ t('common.action.save') }}
</template>
