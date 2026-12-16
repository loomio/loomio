import { flushPromises, mount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  group: null,
  canUpdate: true,
  save: vi.fn()
}));

vi.mock('vue-i18n', () => ({ useI18n: () => ({ t: key => key }) }));
vi.mock('vue-router', () => ({ useRoute: () => ({ params: { key: 'our-group' } }) }));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: vi.fn() } }));
vi.mock('@/shared/services/flash', () => ({ default: { serverError: vi.fn(), success: vi.fn() } }));
vi.mock('@/shared/services/records', () => ({
  default: { groups: { fuzzyFind: () => mocks.group } }
}));
vi.mock('@/shared/services/group_service', () => ({
  default: {
    actions: () => ({
      edit_tags: { name: 'loomio_tags.card_title', icon: 'mdi-tag-outline', menu: true, canPerform: () => mocks.canUpdate },
      chatbots: { name: 'chatbot.chat_integrations', icon: 'mdi-connection', menu: true, canPerform: () => mocks.canUpdate },
      export_data: { name: 'group_page.options.export_data', icon: 'mdi-database-export', menu: true, canPerform: () => mocks.canUpdate }
    })
  }
}));
vi.mock('@/shared/abilities/group_ability', () => ({ default: { canUpdate: () => mocks.canUpdate } }));

import GroupSettingsPanel from '@/components/group/settings_panel.vue';
import GroupSettingsFeaturesPage from '@/components/group/settings/features_page.vue';
import GroupSettingsPermissionsPage from '@/components/group/settings/permissions_page.vue';

const stubs = {
  VCard: { template: '<div><slot /></div>' },
  VCardTitle: { template: '<h2><slot /></h2>' },
  VCardText: { template: '<div><slot /></div>' },
  VCardActions: { template: '<div><slot /></div>' },
  VForm: { emits: ['submit'], template: '<form @submit="$emit(\'submit\', $event)"><slot /></form>' },
  VCheckbox: { props: ['modelValue'], template: '<input type="checkbox" :checked="modelValue" />' },
  VRadioGroup: { props: ['modelValue'], emits: ['update:modelValue'], template: '<div><slot /></div>' },
  VRadio: { props: ['value', 'label'], template: '<label :data-value="value">{{ label }}</label>' },
  VSpacer: { template: '<span />' },
  HelpBtn: { props: ['path'], template: '<a :data-path="path" />' },
  VList: { template: '<div><slot /></div>' },
  VListItem: { props: ['to'], template: '<a :data-to="to"><slot name="prepend" /><slot /><slot name="append" /></a>' },
  VListItemTitle: { template: '<span><slot /></span>' },
  VListItemSubtitle: { template: '<span><slot /></span>' },
  VBtn: { props: ['to'], template: '<button :data-to="to"><slot /></button>' },
  VSwitch: { props: ['modelValue'], emits: ['update:modelValue'], template: '<input type="checkbox" :checked="modelValue" @change="$emit(\'update:modelValue\', $event.target.checked)" />' },
  VAlert: { template: '<div class="alert"><slot /></div>' },
  VIcon: { template: '<i />' },
  CommonIcon: { template: '<i />' }
};

describe('group settings pages', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.canUpdate = true;
    mocks.save.mockResolvedValue({});
    mocks.group = {
      id: 1,
      key: 'abc',
      handle: 'our-group',
      name: 'Our Group',
      calendarEnabled: true,
      tasksEnabled: true,
      membersCanAddMembers: false,
      moderatorsCanAddMembers: false,
      isParent: () => true,
      privacyIsClosed: () => false,
      privacyIsParentMembers: () => false,
      privacyIsSecret: () => true,
      clone() {
        return { ...this, save: mocks.save };
      }
    };
  });

  it('links admins to profile, privacy, permissions, and features settings pages', () => {
    const wrapper = mount(GroupSettingsPanel, { global: { stubs } });
    expect(wrapper.get('.action-dock__button--settings_profile').attributes('data-to')).toBe('/our-group/settings/profile');
    expect(wrapper.get('.action-dock__button--settings_privacy').attributes('data-to')).toBe('/our-group/settings/privacy');
    expect(wrapper.get('.action-dock__button--settings_permissions').attributes('data-to')).toBe('/our-group/settings/permissions');
    expect(wrapper.get('.action-dock__button--settings_features').attributes('data-to')).toBe('/our-group/settings/features');
    expect(wrapper.get('.action-dock__button--edit_tags').attributes('data-to')).toBe('/our-group/settings/tags');
    expect(wrapper.get('.action-dock__button--chatbots').attributes('data-to')).toBe('/our-group/settings/integrations');
    expect(wrapper.get('.action-dock__button--export_data').attributes('data-to')).toBe('/our-group/settings/export');
    wrapper.unmount();
  });

  it('hides admin settings links from non-admins', () => {
    mocks.canUpdate = false;
    const wrapper = mount(GroupSettingsPanel, { global: { stubs } });
    expect(wrapper.find('.action-dock__button--settings_profile').exists()).toBe(false);
    expect(wrapper.find('.action-dock__button--settings_features').exists()).toBe(false);
    wrapper.unmount();
  });

  it('saves toggled features on the features settings page', async () => {
    const wrapper = mount(GroupSettingsFeaturesPage, { global: { stubs } });
    const checkbox = wrapper.get('.group-settings-panel__feature-calendar input');
    await checkbox.setValue(false);
    await flushPromises();
    expect(mocks.save).toHaveBeenCalledTimes(1);
    wrapper.unmount();
  });

  it('maps the 3-way member intake role selector onto member and moderator flags', async () => {
    const wrapper = mount(GroupSettingsPermissionsPage, { global: { stubs } });
    expect(wrapper.vm.$.setupState.addMembersRole).toBe('admins');

    wrapper.vm.$.setupState.addMembersRole = 'moderators';
    expect(wrapper.vm.$.setupState.draft.membersCanAddMembers).toBe(false);
    expect(wrapper.vm.$.setupState.draft.moderatorsCanAddMembers).toBe(true);

    wrapper.vm.$.setupState.addMembersRole = 'members';
    expect(wrapper.vm.$.setupState.draft.membersCanAddMembers).toBe(true);
    expect(wrapper.vm.$.setupState.draft.moderatorsCanAddMembers).toBe(true);

    wrapper.vm.$.setupState.addMembersRole = 'admins';
    expect(wrapper.vm.$.setupState.draft.membersCanAddMembers).toBe(false);
    expect(wrapper.vm.$.setupState.draft.moderatorsCanAddMembers).toBe(false);
    wrapper.unmount();
  });
});
