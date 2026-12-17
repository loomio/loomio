import { flushPromises, mount } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  setRole: vi.fn(),
  flashSuccess: vi.fn(),
  flashFromServer: vi.fn(),
  canUpdateGroup: true,
  canDestroy: false,
  availableRoles: ['member', 'moderator', 'admin'],
  userId: 1
}));

vi.mock('@/shared/services/records', () => ({
  default: { memberships: { setRole: mocks.setRole, remote: { postMember: vi.fn() } } }
}));
vi.mock('@/shared/services/flash', () => ({
  default: { success: mocks.flashSuccess, fromServer: mocks.flashFromServer }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: vi.fn() }
}));
vi.mock('@/shared/services/session', () => ({
  default: {
    user: () => ({ id: mocks.userId }),
    get userId() { return mocks.userId; }
  }
}));
vi.mock('@/shared/abilities/group_ability', () => ({
  default: { canUpdate: () => mocks.canUpdateGroup }
}));
vi.mock('@/shared/abilities/membership_ability', () => ({
  default: {
    canUpdate: () => false,
    canResend: () => false,
    canDestroy: () => mocks.canDestroy,
    availableRoles: () => mocks.availableRoles,
    canSetRole: () => mocks.availableRoles.length > 1
  }
}));
vi.mock('vue-i18n', () => ({
  useI18n: () => ({ t: key => key, locale: { value: 'en' } })
}));

import MembershipDropdown from '@/components/group/membership_dropdown.vue';

const stubs = {
  VMenu: { template: '<div><slot name="activator" :props="{}" /><slot /></div>' },
  VBtn: { template: '<button><slot /></button>' },
  VList: { template: '<div><slot /></div>' },
  VDivider: { template: '<hr />' },
  VListItem: {
    props: ['disabled', 'active', 'to'],
    emits: ['click'],
    template: '<div :data-disabled="String(!!disabled)" :data-active="String(!!active)" @click="!disabled && $emit(\'click\')"><slot name="prepend" /><slot /></div>'
  },
  VListItemTitle: { template: '<span><slot /></span>' },
  VListItemSubtitle: { template: '<small><slot /></small>' },
  'common-icon': { props: ['name'], template: '<i :data-icon="name" />' }
};

function makeMembership(overrides = {}) {
  return {
    id: 42,
    userId: 2,
    admin: false,
    moderator: false,
    delegate: false,
    acceptedAt: new Date(),
    group: () => ({ id: 7, parentId: null }),
    user: () => ({ id: 2, name: 'Alex', emailVerified: true }),
    userName: () => 'Alex',
    userEmail: 'alex@example.com',
    role() {
      if (this.admin) { return 'admin'; }
      if (this.moderator) { return 'moderator'; }
      return 'member';
    },
    ...overrides
  };
}

const mountOptions = {
  global: {
    plugins: [createVuetify()],
    mocks: { $t: key => key },
    directives: { t: () => {} },
    stubs
  }
};

describe('MembershipDropdown inline role picker', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.canUpdateGroup = true;
    mocks.canDestroy = false;
    mocks.availableRoles = ['member', 'moderator', 'admin'];
    mocks.userId = 1;
    mocks.setRole.mockResolvedValue({});
  });

  it('shows inline role choices at the top of the menu with a roles help link and switches role in one click', async () => {
    const membership = makeMembership();
    const wrapper = mount(MembershipDropdown, { props: { membership }, ...mountOptions });

    expect(wrapper.get('.membership-dropdown__roles-help').attributes('href')).toContain('/user_manual/groups/settings/permissions');
    expect(wrapper.get('.membership-dropdown__role--member').attributes('data-active')).toBe('true');

    await wrapper.get('.membership-dropdown__role--moderator').trigger('click');
    await flushPromises();

    expect(mocks.setRole).toHaveBeenCalledWith(membership, 'moderator');
    expect(mocks.flashSuccess).toHaveBeenCalledWith('membership_dropdown.role_messages.moderator', { name: 'Alex' });
    wrapper.unmount();
  });

  it('disables roles the actor cannot assign', () => {
    mocks.availableRoles = ['member', 'moderator'];
    const membership = makeMembership({ userId: 1, moderator: true });
    const wrapper = mount(MembershipDropdown, { props: { membership }, ...mountOptions });

    expect(wrapper.get('.membership-dropdown__role--member').attributes('data-disabled')).toBe('false');
    expect(wrapper.get('.membership-dropdown__role--moderator').attributes('data-disabled')).toBe('false');
    expect(wrapper.get('.membership-dropdown__role--admin').attributes('data-disabled')).toBe('true');
    wrapper.unmount();
  });

  it('asks for confirmation when an admin demotes themselves', async () => {
    const confirmSpy = vi.spyOn(window, 'confirm').mockReturnValue(false);
    const membership = makeMembership({ userId: 1, admin: true });
    const wrapper = mount(MembershipDropdown, { props: { membership }, ...mountOptions });

    await wrapper.get('.membership-dropdown__role--moderator').trigger('click');
    await flushPromises();

    expect(confirmSpy).toHaveBeenCalledWith('memberships_page.remove_admin_from_self.question');
    expect(mocks.setRole).not.toHaveBeenCalled();
    confirmSpy.mockRestore();
    wrapper.unmount();
  });

  it('hides the role section when the actor cannot change roles', () => {
    mocks.availableRoles = [];
    const membership = makeMembership();
    const wrapper = mount(MembershipDropdown, { props: { membership }, ...mountOptions });

    expect(wrapper.find('.membership-dropdown__role-header').exists()).toBe(false);
    expect(wrapper.find('.membership-dropdown__role--moderator').exists()).toBe(false);
    wrapper.unmount();
  });

  it('hides the dropdown completely when the actor has no available actions', () => {
    mocks.canUpdateGroup = false;
    mocks.availableRoles = [];
    const membership = makeMembership();
    const wrapper = mount(MembershipDropdown, { props: { membership }, ...mountOptions });

    expect(wrapper.find('.membership-dropdown').exists()).toBe(false);
    wrapper.unmount();
  });

  it('shows the dropdown with only remove when a moderator can remove a member', () => {
    mocks.canUpdateGroup = false;
    mocks.canDestroy = true;
    mocks.availableRoles = [];
    const membership = makeMembership();
    const wrapper = mount(MembershipDropdown, { props: { membership }, ...mountOptions });

    expect(wrapper.find('.membership-dropdown').exists()).toBe(true);
    expect(wrapper.find('.membership-dropdown__role-header').exists()).toBe(false);
    expect(wrapper.find('.membership-dropdown__remove').exists()).toBe(true);
    wrapper.unmount();
  });
});
