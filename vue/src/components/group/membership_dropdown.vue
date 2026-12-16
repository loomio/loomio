<script lang="js">
import Session        from '@/shared/services/session';
import Records        from '@/shared/services/records';
import GroupAbility from '@/shared/abilities/group_ability';
import MembershipAbility from '@/shared/abilities/membership_ability';
import FlashService   from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import { manualUrl } from '@/shared/helpers/manual_url';
import { useI18n } from 'vue-i18n';

export default
{
  setup() {
    const { t, locale } = useI18n();
    return { t, locale, manualUrl };
  },
  props: {
    membership: Object
  },

  methods: {
    canPerformAction() {
      return this.canSetTitle() ||
             this.canSetName() ||
             this.canRemoveMembership() ||
             this.canResendMembership() ||
             this.canViewNotificationHistory() ||
             this.canSetRole() ||
             this.canMakeDelegate() ||
             this.canRemoveDelegate();
    },

    canSetName() {
      return GroupAbility.canUpdate(this.membership.group()) &&
      (!this.membership.user().name || !this.membership.user().emailVerified);
    },

    canSetTitle() {
      return MembershipAbility.canUpdate(this.membership);
    },

    setName() {
      EventBus.$emit('openModal', {
          component: 'UserNameModal',
          props: {
            user: this.membership.user().clone()
          }
      });
    },

    setTitle() {
      EventBus.$emit('openModal', {
        component: 'MembershipModal',
        props: {
          membership: this.membership.clone()
        }
      });
    },

    canResendMembership() {
      return MembershipAbility.canResend(this.membership);
    },

    canViewNotificationHistory() {
      return GroupAbility.canUpdate(this.membership.group());
    },

    viewNotificationHistory() {
      EventBus.$emit('openModal', {
        component: 'MembershipNotificationHistory',
        persistent: false,
        scrollable: true,
        props: {membership: this.membership}
      });
    },

    resendMembership() {
      return this.membership.resend().then(() => FlashService.success("membership_dropdown.invitation_resent"));
    },

    canRemoveMembership() {
      return MembershipAbility.canDestroy(this.membership);
    },

    removeMembership() {
      const namespace = this.membership.acceptedAt ? 'membership' : 'invitation';

      const messages = [];
      messages.push(this.$t(`membership_remove_modal.${namespace}.message`, { name: this.membership.user().name }));

      if (this.membership.group().parentId) {
        messages.push(this.$t("membership_remove_modal.membership.impact_for_subgroup"));
      } else {
        messages.push(this.$t("membership_remove_modal.membership.impact_for_group"));
      }

      EventBus.$emit('openModal', {
        component: 'ConfirmModal',
        props: {
          confirm: {
            membership: this.membership.clone(),
            text: {
              title:    `membership_remove_modal.${namespace}.title`,
              raw_helptext: messages.join('<br>'),
              flash:    `membership_remove_modal.${namespace}.flash`,
              submit:   `membership_remove_modal.${namespace}.submit`
            },
            submit:     () => this.membership.destroy(),
            redirect:   ((this.membership.user() === Session.user() ? 'dashboard' : undefined))
          }
        }
      });
    },

    canSetRole() {
      return MembershipAbility.canSetRole(this.membership);
    },

    availableRoles() {
      return MembershipAbility.availableRoles(this.membership);
    },

    roleOptions() {
      return [
        { value: 'member', title: this.t('membership_dropdown.roles.member') },
        { value: 'moderator', title: this.t('membership_dropdown.roles.moderator') },
        { value: 'admin', title: this.t('membership_dropdown.roles.admin') }
      ];
    },

    setRole(role) {
      if (role === this.membership.role()) { return; }
      if (!this.availableRoles().includes(role)) { return; }

      const demotingSelfFromAdmin = this.membership.admin &&
        role !== 'admin' &&
        this.membership.userId === Session.userId;

      if (demotingSelfFromAdmin && !window.confirm(this.t('memberships_page.remove_admin_from_self.question'))) {
        return;
      }

      const name = this.membership.userName() || this.membership.userEmail;
      return Records.memberships.setRole(this.membership, role)
        .then(() => FlashService.success(`membership_dropdown.role_messages.${role}`, { name }))
        .catch(error => FlashService.fromServer(error));
    },

    canMakeDelegate() {
      return !this.membership.delegate && GroupAbility.canUpdate(this.membership.group())
    },

    canRemoveDelegate() {
      return this.membership.delegate && GroupAbility.canUpdate(this.membership.group())
    },

    makeDelegate() {
      Records.memberships.remote.postMember(this.membership.id, 'make_delegate')
    },

    removeDelegate() {
      Records.memberships.remote.postMember(this.membership.id, 'remove_delegate')
    }
  }
};
</script>

<template lang="pug">
.membership-dropdown.lmo-no-print(v-if='canPerformAction()')
  v-menu.lmo-dropdown-menu(offset-y)
    template(v-slot:activator="{props}")
      v-btn.membership-dropdown__button(icon variant="text" v-bind="props")
        //- span(v-t="'membership_dropdown.membership_options'")
        common-icon(name="mdi-dots-vertical")
    v-list.group-actions-dropdown__menu-content
      template(v-if='canSetRole()')
        .d-flex.align-center.justify-space-between.px-4.pt-1.pb-1.membership-dropdown__role-header
          span.text-caption.text-medium-emphasis.font-weight-medium {{ t('membership_dropdown.role_heading') }}
          a.text-caption.text-medium-emphasis.text-decoration-underline.membership-dropdown__roles-help(
            :href="manualUrl('user_manual/groups/settings/permissions', locale)"
            target="_blank"
            rel="noopener noreferrer"
            @click.stop
          ) {{ t('common.help') }}
        v-list-item(
          v-for="option in roleOptions()"
          :key="option.value"
          :class="`membership-dropdown__role--${option.value}`"
          :active="membership.role() === option.value"
          :disabled="!availableRoles().includes(option.value)"
          @click="setRole(option.value)"
        )
          template(v-slot:prepend)
            common-icon.mr-2(
              size="small"
              :name="membership.role() === option.value ? 'mdi-radiobox-marked' : 'mdi-radiobox-blank'"
              :color="membership.role() === option.value ? 'primary' : undefined"
            )
          v-list-item-title {{ option.title }}
        v-divider.my-1
      v-list-item.membership-dropdown__set-name(v-if='canSetName()' @click='setName()')
        v-list-item-title(v-t="'membership_dropdown.set_name_and_username'")
      v-list-item.membership-dropdown__set-title(v-if='canSetTitle()' @click='setTitle()')
        v-list-item-title {{ t('membership_dropdown.set_title') }}
      v-list-item.membership-dropdown__resend(v-if='canResendMembership()' @click='resendMembership()', :disabled='membership.resent')
        v-list-item-title(v-t="'membership_dropdown.resend'", v-if='!membership.resent')
        v-list-item-title(v-t="'membership_dropdown.invitation_resent'", v-if='membership.resent')
      v-list-item.membership-dropdown__notification-history(v-if='canViewNotificationHistory()' @click='viewNotificationHistory()')
        v-list-item-title {{ t('membership_notification_history.invitation_delivery_history') }}
      v-list-item.membership-dropdown__make-delegate(v-if='canMakeDelegate()' @click='makeDelegate()')
        v-list-item-title(v-t="'membership_dropdown.make_delegate'")
      v-list-item.membership-dropdown__make-delegate(v-if='canRemoveDelegate()' @click='removeDelegate()')
        v-list-item-title(v-t="'membership_dropdown.revoke_delegate'")
      v-list-item.membership-dropdown__remove(v-if='canRemoveMembership()' @click='removeMembership()')
        v-list-item-title(v-if='membership.acceptedAt' v-t="'membership_dropdown.remove_from.group'")
        //- v-list-item-title(v-if='membership.acceptedAt')
        //-   span "remove membership"
        v-list-item-title(v-t="'membership_dropdown.cancel_invitation'", v-if='!membership.acceptedAt')
</template>
