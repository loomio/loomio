<script setup lang="js">
import { computed, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import Records from '@/shared/services/records';
import GroupService from '@/shared/services/group_service';
import GroupAbility from '@/shared/abilities/group_ability';

const route = useRoute();
const { t } = useI18n();

const group = computed(() => Records.groups.fuzzyFind(route.params.key));
const basePath = computed(() => (group.value?.handle ? `/${group.value.handle}` : `/g/${group.value?.key || route.params.key}`));
const canUpdate = computed(() => Boolean(group.value && GroupAbility.canUpdate(group.value)));

onMounted(() => {
  if (group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value
    });
  }
});

const allActions = computed(() => (group.value ? GroupService.actions(group.value) : {}));
const parentGroup = computed(() => (
  typeof group.value?.parentOrSelf === 'function' ? (group.value.parentOrSelf() || group.value) : group.value
));
const subscriptionNeedsAttention = computed(() => (
  ['past_due', 'on_hold', 'canceled'].includes(parentGroup.value?.subscription?.state)
));

const DESCRIPTIONS = {
  edit_tags: 'group_settings_panel.edit_tags_description',
  manage_subscription: 'group_settings_panel.manage_subscription_description',
  change_volume: 'group_settings_panel.change_volume_description',
  email_group: 'group_settings_panel.email_group_description',
  group_stats: 'group_settings_panel.group_stats_description',
  become_coordinator: 'group_settings_panel.become_coordinator_description',
  chatbots: 'group_settings_panel.chatbots_description',
  api_docs: 'group_settings_panel.api_docs_description',
  export_data: 'group_settings_panel.export_data_description',
  leave_group: 'group_settings_panel.leave_group_description',
  destroy_group: 'group_settings_panel.destroy_group_description'
};

const PAGE_ROUTES = {
  edit_tags: 'settings/tags',
  email_group: 'settings/email',
  chatbots: 'settings/integrations',
  export_data: 'settings/export'
};

function buildItems(keys, { danger = false } = {}) {
  const actions = allActions.value;
  return keys
    .map(key => {
      const action = actions[key];
      if (!action || !action.menu || !action.canPerform()) { return null; }
      const title = action.nameArgs ? t(action.name, action.nameArgs()) : t(action.name);
      const pageRoute = PAGE_ROUTES[key] ? `${basePath.value}/${PAGE_ROUTES[key]}` : undefined;
      return {
        key,
        title,
        description: DESCRIPTIONS[key] ? t(DESCRIPTIONS[key]) : '',
        icon: action.icon === 'mdi-connection' ? 'mdi-robot-outline' : action.icon,
        to: pageRoute || (action.to ? action.to() : undefined),
        href: pageRoute ? undefined : (action.href ? action.href() : undefined),
        perform: pageRoute ? undefined : action.perform,
        danger,
        warning: key === 'manage_subscription' && subscriptionNeedsAttention.value
      };
    })
    .filter(Boolean);
}

const adminSettingsItems = computed(() => {
  if (!canUpdate.value) { return []; }
  return [
    {
      key: 'settings_profile',
      title: t('group_form.profile'),
      description: t('group_settings_panel.profile_description'),
      icon: 'mdi-card-account-details-outline',
      to: `${basePath.value}/settings/profile`
    },
    {
      key: 'settings_privacy',
      title: t('group_form.privacy'),
      description: t('group_settings_panel.privacy_description'),
      icon: 'mdi-lock-outline',
      to: `${basePath.value}/settings/privacy`
    },
    {
      key: 'settings_permissions',
      title: t('group_form.permissions'),
      description: t('group_settings_panel.permissions_description'),
      icon: 'mdi-shield-account-outline',
      to: `${basePath.value}/settings/permissions`
    },
    {
      key: 'settings_features',
      title: t('group_settings_panel.features'),
      description: t('group_settings_panel.features_description'),
      icon: 'mdi-tune',
      to: `${basePath.value}/settings/features`
    }
  ];
});

const sections = computed(() => [
  {
    key: 'admin',
    title: t('group_settings_panel.group_administration'),
    items: [...adminSettingsItems.value, ...buildItems(['edit_tags', 'manage_subscription'])]
  },
  {
    key: 'membership',
    title: t('group_settings_panel.your_membership'),
    items: buildItems(['change_volume', 'email_group', 'group_stats', 'become_coordinator'])
  },
  {
    key: 'integrations',
    title: t('group_settings_panel.integrations_and_data'),
    items: buildItems(['chatbots', 'api_docs', 'export_data'])
  },
  {
    key: 'danger',
    title: t('group_settings_panel.leave_or_delete'),
    items: buildItems(['leave_group', 'destroy_group'], { danger: true })
  }
].filter(section => section.items.length > 0));

function trigger(item) {
  if (!item.to && !item.href && typeof item.perform === 'function') {
    item.perform();
  }
}
</script>

<template lang="pug">
.group-settings-panel.pt-4(v-if="group")
  v-card.mb-4(
    v-for="section in sections"
    :key="section.key"
    variant="flat"
  )
    .px-5.pt-4.pb-1.text-overline.text-medium-emphasis {{ section.title }}
    v-list.px-2.pb-2(lines="two")
      v-list-item(
        v-for="item in section.items"
        :key="item.key"
        :class="['action-dock__button--' + item.key, item.danger ? 'text-error' : '', item.warning ? 'text-warning' : '']"
        :to="item.to"
        :href="item.href"
        @click="trigger(item)"
      )
        template(#prepend)
          common-icon.mr-3(:name="item.icon" :color="item.danger ? 'error' : (item.warning ? 'warning' : undefined)")
        v-list-item-title(:class="item.danger ? 'text-error' : (item.warning ? 'text-warning' : '')") {{ item.title }}
        v-list-item-subtitle.text-wrap {{ item.description }}
        template(#append)
          common-icon(name="mdi-chevron-right" size="small")
</template>
