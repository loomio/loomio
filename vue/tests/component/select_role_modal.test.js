import { flushPromises, mount } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  setRole: vi.fn(),
  flashSuccess: vi.fn(),
  flashFromServer: vi.fn(),
  emit: vi.fn(),
  availableRoles: ['member', 'moderator', 'admin'],
  userId: 1
}));

vi.mock('@/shared/services/records', () => ({
  default: { memberships: { setRole: mocks.setRole } }
}));
vi.mock('@/shared/services/flash', () => ({
  default: { success: mocks.flashSuccess, fromServer: mocks.flashFromServer }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit }
}));
vi.mock('@/shared/services/session', () => ({
  default: {
    get userId() { return mocks.userId; }
  }
}));
vi.mock('@/shared/abilities/membership_ability', () => ({
  default: { availableRoles: () => mocks.availableRoles }
}));
vi.mock('vue-i18n', () => ({
  useI18n: () => ({ t: key => key })
}));

import SelectRoleModal from '@/components/group/select_role_modal.vue';

const stubs = {
  VCard: { props: ['title'], template: '<div><h2>{{ title }}</h2><slot name="append" /><slot /></div>' },
  VCardText: { template: '<div><slot /></div>' },
  VCardActions: { template: '<div><slot /></div>' },
  VRadioGroup: {
    props: ['modelValue'],
    emits: ['update:modelValue'],
    template: '<div><slot /></div>'
  },
  VRadio: {
    props: ['value', 'disabled'],
    template: '<label :data-role="value" :data-disabled="String(!!disabled)"><slot name="label" /></label>'
  },
  VBtn: {
    props: ['disabled', 'loading'],
    emits: ['click'],
    template: '<button :disabled="disabled" @click="$emit(\'click\')"><slot /></button>'
  },
  VSpacer: { template: '<span />' },
  'dismiss-modal-button': { template: '<button type="button" />' },
  'help-btn': { props: ['path'], template: '<a class="help-btn" :data-path="path" />' }
};

function makeMembership(overrides = {}) {
  return {
    id: 42,
    userId: 2,
    admin: false,
    moderator: false,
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

const mountOptions = { global: { plugins: [createVuetify()], mocks: { $t: key => key }, stubs } };

describe('SelectRoleModal', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.availableRoles = ['member', 'moderator', 'admin'];
    mocks.userId = 1;
    mocks.setRole.mockResolvedValue({});
  });

  it('links to the group roles user manual page and saves the selected role', async () => {
    const membership = makeMembership();
    const wrapper = mount(SelectRoleModal, { props: { membership }, ...mountOptions });

    expect(wrapper.get('.select-role-modal__guide-link').attributes('href')).toContain('/user_manual/groups/roles');

    wrapper.vm.$.setupState.selectedRole = 'moderator';
    await wrapper.vm.$.setupState.submit();
    await flushPromises();

    expect(mocks.setRole).toHaveBeenCalledWith(membership, 'moderator');
    expect(mocks.flashSuccess).toHaveBeenCalledWith('select_role_modal.messages.moderator', { name: 'Alex' });
    expect(mocks.emit).toHaveBeenCalledWith('closeModal');
    wrapper.unmount();
  });

  it('disables roles the actor is not permitted to assign', () => {
    mocks.availableRoles = ['member', 'moderator'];
    const membership = makeMembership({ userId: 1, moderator: true });
    const wrapper = mount(SelectRoleModal, { props: { membership }, ...mountOptions });

    expect(wrapper.get('.select-role-modal__option--member').attributes('data-disabled')).toBe('false');
    expect(wrapper.get('.select-role-modal__option--moderator').attributes('data-disabled')).toBe('false');
    expect(wrapper.get('.select-role-modal__option--admin').attributes('data-disabled')).toBe('true');
    wrapper.unmount();
  });

  it('asks for confirmation when an admin demotes themselves', async () => {
    const confirmSpy = vi.spyOn(window, 'confirm').mockReturnValue(false);
    const membership = makeMembership({ userId: 1, admin: true });
    const wrapper = mount(SelectRoleModal, { props: { membership }, ...mountOptions });

    wrapper.vm.$.setupState.selectedRole = 'moderator';
    await wrapper.vm.$.setupState.submit();
    await flushPromises();

    expect(confirmSpy).toHaveBeenCalledWith('memberships_page.remove_admin_from_self.question');
    expect(mocks.setRole).not.toHaveBeenCalled();
    confirmSpy.mockRestore();
    wrapper.unmount();
  });
});
