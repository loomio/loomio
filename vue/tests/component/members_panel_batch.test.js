import { flushPromises, mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '@/../../config/locales/client.en.yml';

if (typeof globalThis.ResizeObserver === 'undefined') {
  globalThis.ResizeObserver = class ResizeObserver {
    observe() {}
    unobserve() {}
    disconnect() {}
  };
}

const mocks = vi.hoisted(() => {
  window.Loomio = {};
  return {
  route: { params: { key: 'igalia' }, query: {} },
  routerReplace: vi.fn(),
  routerPush: vi.fn(),
  isSignedIn: true,
  user: { id: 1, groupIds: () => [10], emailInvitationsAllowed: () => true },
  group: null,
  membershipsById: {},
  pageIds: [],
  total: 2,
  openModal: vi.fn(),
  resendBatch: vi.fn(),
  setRoleBatch: vi.fn(),
  setTitleBatch: vi.fn(),
  setDelegateBatch: vi.fn(),
  revokeBatch: vi.fn(),
  addToSubgroupBatch: vi.fn(),
  emit: vi.fn(),
  on: vi.fn(),
  off: vi.fn(),
  remotePatch: vi.fn(),
  flashSuccess: vi.fn(),
  flashFromServer: vi.fn()
  };
});

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ replace: mocks.routerReplace, push: mocks.routerPush })
}));
vi.mock('@/shared/services/flash', () => ({
  default: { success: mocks.flashSuccess, fromServer: mocks.flashFromServer }
}));
vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => mocks.isSignedIn,
    user: () => mocks.user,
    userId: 1
  }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit, $on: mocks.on, $off: mocks.off }
}));
vi.mock('@/shared/helpers/open_modal', () => ({ default: mocks.openModal }));
vi.mock('@/shared/services/app_config', () => ({
  default: { theme: { brand_colors: { primary: '#123456' } } }
}));
vi.mock('@/shared/services/lmo_url_service', () => ({ default: { route: ({ model }) => `/u/${model?.id || 0}` } }));
vi.mock('@/shared/services/page_loader', () => ({
  default: class PageLoader {
    constructor() {
      this.loading = false;
      this.status = 200;
      this.total = mocks.total;
      this.pageIds = { 1: mocks.pageIds };
    }
    fetch() { return Promise.resolve(); }
  }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: {
      fuzzyFind: () => mocks.group,
      findOrFetch: () => Promise.resolve(mocks.group)
    },
    memberships: {
      findById: (id) => mocks.membershipsById[id]
    },
    remote: {
      patch: mocks.remotePatch
    }
  }
}));
vi.mock('@/shared/services/membership_service', () => ({
  default: {
    resendBatch: mocks.resendBatch,
    setRoleBatch: mocks.setRoleBatch,
    setTitleBatch: mocks.setTitleBatch,
    setDelegateBatch: mocks.setDelegateBatch,
    revokeBatch: mocks.revokeBatch,
    addToSubgroupBatch: mocks.addToSubgroupBatch
  }
}));

import GroupMembersPanel from '@/components/group/members_panel.vue';
import BatchMemberSubgroupForm from '@/components/group/batch_member_subgroup_form.vue';
import BatchMemberTitleForm from '@/components/group/batch_member_title_form.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

function makeGroup(overrides = {}) {
  const subgroup = {
    id: 20,
    name: 'Working Group',
    parentId: 10,
    isEnabled: () => true,
    isDemo: () => false,
    adminsInclude: () => true,
    moderatorsInclude: () => false,
    membersInclude: () => true,
    membersCanAddMembers: true,
    moderatorsCanAddMembers: true
  };
  return {
    id: 10,
    name: 'Igalia',
    parentId: null,
    subgroupsCount: 1,
    adminMembershipsCount: 2,
    membershipsCount: 12,
    isVisibleToPublic: false,
    isEnabled: () => true,
    isDemo: () => false,
    adminsInclude: () => true,
    moderatorsInclude: () => false,
    membersInclude: () => true,
    membersCanAddMembers: false,
    moderatorsCanAddMembers: false,
    parentOrSelf: function() { return this; },
    subgroups: () => [subgroup],
    ...overrides
  };
}

function makeMembership(group, overrides = {}) {
  const id = overrides.id || 101;
  const userId = overrides.userId || id;
  return {
    id,
    groupId: group.id,
    userId,
    inviterId: 1,
    acceptedAt: overrides.acceptedAt !== undefined ? overrides.acceptedAt : new Date('2026-10-01T00:00:00Z'),
    createdAt: new Date('2026-10-01T00:00:00Z'),
    revokedAt: null,
    admin: false,
    moderator: false,
    delegate: false,
    userEmail: `user${id}@example.com`,
    group: () => group,
    user: () => ({ id: userId, name: `Member ${id}`, emailVerified: overrides.emailVerified ?? true, bot: false, title: () => null, clone: () => ({ id: userId }) }),
    clone: () => ({ id }),
    inviter: () => ({ id: 1, name: 'Admin' }),
    role() { return this.admin ? 'admin' : (this.moderator ? 'moderator' : 'member'); },
    ...overrides
  };
}

const stubs = {
  UserAvatar: true,
  TimeAgo: true,
  Space: true,
  CommonIcon: true,
  Loading: true,
  HelpBtn: true,
  HelpLink: true,
  SubgroupsFilterMenu: true,
  ListPagination: true,
  DismissModalButton: true,
  RouterLink: { template: '<a><slot /></a>' }
};

describe('GroupMembersPanel batch actions', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    vi.stubGlobal('visualViewport', undefined);
    mocks.route.query = {};
    mocks.isSignedIn = true;
    mocks.remotePatch.mockResolvedValue({ updated: true });
    mocks.resendBatch.mockResolvedValue({ meta: { updated_count: 1 } });
    mocks.setRoleBatch.mockResolvedValue({ meta: { updated_count: 2 } });
    mocks.setDelegateBatch.mockResolvedValue({ meta: { updated_count: 2 } });
    mocks.revokeBatch.mockResolvedValue({ meta: { updated_count: 1, removed_self: false } });
    mocks.addToSubgroupBatch.mockResolvedValue({ meta: { added_count: 2, already_member_count: 0, subgroup_name: 'Working Group' } });
  });

  afterEach(() => wrapper?.unmount());

  it('reveals checkboxes on avatar click, supports Gmail select-all, and gates Resend vs Add to subgroup', async () => {
    const group = makeGroup();
    const accepted = makeMembership(group, { id: 101, acceptedAt: new Date('2026-10-01T00:00:00Z') });
    const pending = makeMembership(group, { id: 102, acceptedAt: null });
    mocks.group = group;
    mocks.membershipsById = { 101: accepted, 102: pending };
    mocks.pageIds = [101, 102];
    mocks.total = 45;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.membership-dropdown').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar').exists()).toBe(false);

    // Click accepted member avatar -> enters selection mode; direct actions shown without More menu
    await wrapper.findAll('.members-panel__prepend')[0].trigger('click');
    expect(wrapper.find('.member-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__count').text()).toContain('1 selected');
    expect(wrapper.find('.member-batch-bar__more').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__set-title').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__make-delegate').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__notification-history').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__set-name').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__subgroup').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__resend').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__role').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__remove').exists()).toBe(true);

    // Select all on page -> 2 selected keeps batch Set title and Remove; Gmail banner appears for all 45 members
    await wrapper.find('.member-batch-bar__select-all').trigger('click');
    await flushPromises();
    expect(wrapper.find('.member-batch-banner').exists()).toBe(true);
    expect(wrapper.find('.member-batch-banner__select-all').text()).toContain('45');
    expect(wrapper.find('.member-batch-bar__more').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__set-title').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__remove').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__subgroup').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__resend').exists()).toBe(false);

    // Confirm select all 45 -> Remove opens ConfirmModal with select_all payload
    await wrapper.find('.member-batch-banner__select-all').trigger('click');
    expect(wrapper.find('.member-batch-bar__count').text()).toContain('45 selected');

    await wrapper.find('.member-batch-bar__remove').trigger('click');
    const confirmCall = mocks.openModal.mock.calls.at(-1)[0];
    expect(confirmCall.component).toBe('ConfirmModal');
    await confirmCall.props.confirm.submit();
    expect(mocks.revokeBatch).toHaveBeenCalledWith(
      { select_all: true, filter_params: { group_id: 10 } },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });

  it('shows Resend when only pending invitations are selected and opens ConfirmModal', async () => {
    const group = makeGroup();
    const pending = makeMembership(group, { id: 102, acceptedAt: null });
    mocks.group = group;
    mocks.membershipsById = { 102: pending };
    mocks.pageIds = [102];
    mocks.total = 1;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    await wrapper.find('.members-panel__prepend').trigger('click');
    expect(wrapper.find('.member-batch-bar__resend').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__subgroup').exists()).toBe(false);

    await wrapper.find('.member-batch-bar__resend').trigger('click');
    const confirmCall = mocks.openModal.mock.calls.at(-1)[0];
    expect(confirmCall.component).toBe('ConfirmModal');
    await confirmCall.props.confirm.submit();
    expect(mocks.resendBatch).toHaveBeenCalledWith(
      { membership_ids: [102] },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });

  it('shows Set name only for a single unverified user and limits regular members to their own row', async () => {
    const group = makeGroup({ adminsInclude: () => false, moderatorsInclude: () => false, subgroups: () => [] });
    const selfMembership = makeMembership(group, { id: 101, userId: 1 });
    const otherMembership = makeMembership(group, { id: 102, userId: 2, inviterId: 99 });
    mocks.group = group;
    mocks.membershipsById = { 101: selfMembership, 102: otherMembership };
    mocks.pageIds = [101, 102];
    mocks.total = 2;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    // Only the member's own row is selectable
    const prepends = wrapper.findAll('.members-panel__prepend');
    expect(prepends.length).toBe(1);

    await prepends[0].trigger('click');
    expect(wrapper.find('.member-batch-bar__set-title').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__remove').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__role').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__notification-history').exists()).toBe(false);
    expect(wrapper.find('.member-batch-banner').exists()).toBe(false);
  });

  it('shows Set name for an admin selecting a single unverified member', async () => {
    const group = makeGroup();
    const unverified = makeMembership(group, { id: 103, emailVerified: false });
    mocks.group = group;
    mocks.membershipsById = { 103: unverified };
    mocks.pageIds = [103];
    mocks.total = 1;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    await wrapper.find('.members-panel__prepend').trigger('click');
    expect(wrapper.find('.member-batch-bar__set-name').exists()).toBe(true);
  });

  it('shows direct Make/Remove delegate buttons for homogeneous selections and a Delegate menu for mixed selections', async () => {
    const group = makeGroup();
    const regular = makeMembership(group, { id: 101, delegate: false });
    const delegate = makeMembership(group, { id: 102, delegate: true });
    mocks.group = group;
    mocks.membershipsById = { 101: regular, 102: delegate };
    mocks.pageIds = [101, 102];
    mocks.total = 2;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    await wrapper.findAll('.members-panel__prepend')[0].trigger('click');
    expect(wrapper.find('.member-batch-bar__make-delegate').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__remove-delegate').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__delegate').exists()).toBe(false);

    // Selecting both regular and delegate switches to the Delegate dropdown
    await wrapper.findAll('.members-panel__prepend')[1].trigger('click');
    expect(wrapper.find('.member-batch-bar__delegate').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__make-delegate').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__remove-delegate').exists()).toBe(false);

    // Deselecting regular leaves only delegate -> direct Remove delegate button
    await wrapper.findAll('.members-panel__prepend')[0].trigger('click');
    expect(wrapper.find('.member-batch-bar__remove-delegate').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__make-delegate').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__delegate').exists()).toBe(false);

    await wrapper.find('.member-batch-bar__remove-delegate').trigger('click');
    expect(mocks.setDelegateBatch).toHaveBeenCalledWith(
      { membership_ids: [102], delegate: false },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });

  it('links accepted member rows to profiles when not selecting and selects pending invitations on row click', async () => {
    const group = makeGroup();
    const accepted = makeMembership(group, { id: 101, acceptedAt: new Date('2026-10-01T00:00:00Z') });
    const pending = makeMembership(group, { id: 102, acceptedAt: null });
    mocks.group = group;
    mocks.membershipsById = { 101: accepted, 102: pending };
    mocks.pageIds = [101, 102];
    mocks.total = 2;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    const rows = wrapper.findAll('.members-panel__member');
    const items = wrapper.findAllComponents({ name: 'VListItem' });
    expect(items[0].props('to')).toBe('/u/101');
    expect(items[1].props('to')).toBeUndefined();

    // Clicking the pending invitation row toggles selection
    await rows[1].trigger('click');
    expect(wrapper.find('.member-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__count').text()).toContain('1 selected');
    expect(items[0].props('to')).toBeUndefined();
  });

  it('shows a labeled Actions button and previews disabled actions before any member is selected', async () => {
    const group = makeGroup();
    const accepted = makeMembership(group, { id: 101, acceptedAt: new Date('2026-10-01T00:00:00Z') });
    const pending = makeMembership(group, { id: 102, acceptedAt: null });
    mocks.group = group;
    mocks.membershipsById = { 101: accepted, 102: pending };
    mocks.pageIds = [101, 102];
    mocks.total = 2;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    const actionsBtn = wrapper.find('.members-panel__select-toggle');
    expect(actionsBtn.exists()).toBe(true);
    expect(actionsBtn.text()).toContain('Actions');
    expect(wrapper.find('.members-panel__edit-weights').exists()).toBe(false);

    // Stays visible when search is opened
    await wrapper.find('.members-panel__search-button').trigger('click');
    expect(wrapper.find('.members-panel__select-toggle').exists()).toBe(true);

    // Clicking Actions opens the batch bar at 0 selected with disabled action buttons
    await wrapper.find('.members-panel__select-toggle').trigger('click');
    expect(wrapper.find('.member-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.member-batch-bar__count').text()).toContain('0 selected');
    expect(wrapper.findAll('.members-panel__checkbox').length).toBe(2);
    expect(wrapper.find('.members-panel__edit-weights').exists()).toBe(true);
    expect(wrapper.find('.members-panel__edit-weights').attributes('disabled')).toBeUndefined();

    for (const selector of [
      '.member-batch-bar__resend',
      '.member-batch-bar__role',
      '.member-batch-bar__subgroup',
      '.member-batch-bar__remove',
      '.member-batch-bar__more'
    ]) {
      const btn = wrapper.find(selector);
      expect(btn.exists(), `${selector} should be visible at 0 selected`).toBe(true);
      expect(btn.attributes('disabled'), `${selector} should be disabled at 0 selected`).toBeDefined();
    }

    // Clicking a disabled action does nothing
    await wrapper.find('.member-batch-bar__remove').trigger('click');
    expect(mocks.openModal).not.toHaveBeenCalled();

    // Selecting an accepted member switches to count, reveals direct actions, and hides More + Edit vote weights
    await wrapper.findAll('.members-panel__prepend')[0].trigger('click');
    expect(wrapper.find('.member-batch-bar__count').text()).toContain('1 selected');
    expect(wrapper.find('.member-batch-bar__remove').attributes('disabled')).toBeUndefined();
    expect(wrapper.find('.member-batch-bar__role').attributes('disabled')).toBeUndefined();
    expect(wrapper.find('.member-batch-bar__set-title').attributes('disabled')).toBeUndefined();
    expect(wrapper.find('.member-batch-bar__make-delegate').attributes('disabled')).toBeUndefined();
    expect(wrapper.find('.member-batch-bar__more').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__resend').exists()).toBe(false);
    expect(wrapper.find('.members-panel__edit-weights').exists()).toBe(false);
  });

  it('only previews actions a regular member can perform when Actions is clicked', async () => {
    const group = makeGroup({ adminsInclude: () => false, moderatorsInclude: () => false, subgroups: () => [] });
    const selfMembership = makeMembership(group, { id: 101, userId: 1 });
    const otherMembership = makeMembership(group, { id: 102, userId: 2, inviterId: 99 });
    mocks.group = group;
    mocks.membershipsById = { 101: selfMembership, 102: otherMembership };
    mocks.pageIds = [101, 102];
    mocks.total = 2;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    await wrapper.find('.members-panel__select-toggle').trigger('click');
    expect(wrapper.find('.member-batch-bar__count').text()).toContain('0 selected');
    expect(wrapper.find('.member-batch-bar__set-title').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.member-batch-bar__remove').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.member-batch-bar__role').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__delegate').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__subgroup').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__notification-history').exists()).toBe(false);
    expect(wrapper.find('.member-batch-bar__resend').exists()).toBe(false);
  });

  it('edits and saves vote weights inline and displays non-default weight chips', async () => {
    const group = makeGroup();
    const m1 = makeMembership(group, { id: 101, weight: '1' });
    const m2 = makeMembership(group, { id: 102, weight: '2.5' });
    mocks.group = group;
    mocks.membershipsById = { 101: m1, 102: m2 };
    mocks.pageIds = [101, 102];
    mocks.total = 2;

    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    // Non-default weight shows as a chip in normal view; default weight 1 does not
    const rows = wrapper.findAll('.members-panel__member');
    expect(rows[0].find('.members-panel__weight-chip').exists()).toBe(false);
    expect(rows[1].find('.members-panel__weight-chip').text()).toContain('Vote weight 2.5');

    // Clicking Actions -> Edit vote weights enters weight mode via query param
    await wrapper.find('.members-panel__select-toggle').trigger('click');
    await wrapper.find('.members-panel__edit-weights').trigger('click');
    expect(mocks.routerReplace).toHaveBeenCalledWith({ query: { mode: 'weights' } });

    wrapper.unmount();
    mocks.route.query = { mode: 'weights' };
    wrapper = mount(GroupMembersPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.members-panel__weights-banner').exists()).toBe(true);
    expect(wrapper.find('.members-panel__select-toggle').exists()).toBe(false);
    expect(wrapper.find('.members-panel__prepend').exists()).toBe(false);
    expect(wrapper.find('.members-panel__member.v-list-item--link').exists()).toBe(false);

    const inputs = wrapper.findAll('.members-panel__weight-input input');
    expect(inputs.length).toBe(2);
    expect(inputs[0].element.value).toBe('1');
    expect(inputs[1].element.value).toBe('2.5');
    expect(wrapper.find('.members-panel__weights-save').attributes('disabled')).toBeDefined();

    await inputs[0].setValue('3');
    expect(wrapper.find('.members-panel__weights-save').attributes('disabled')).toBeUndefined();

    await wrapper.find('.members-panel__weights-save').trigger('click');
    await flushPromises();
    expect(mocks.remotePatch).toHaveBeenCalledWith('memberships/set_weights', {
      group_id: 10,
      weights: { '101': '3' }
    });
    expect(mocks.flashSuccess).toHaveBeenCalledWith('poll_common_form.vote_weights_updated');

    await wrapper.find('.members-panel__weights-cancel').trigger('click');
    expect(mocks.routerReplace).toHaveBeenLastCalledWith({ query: {} });
  });
});

describe('BatchMemberSubgroupForm', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.addToSubgroupBatch.mockResolvedValue({
      meta: { added_count: 2, already_member_count: 0, subgroup_name: 'Working Group' }
    });
  });

  afterEach(() => wrapper?.unmount());

  it('auto-selects a single subgroup and submits addToSubgroupBatch', async () => {
    const onAdded = vi.fn();
    wrapper = mount(BatchMemberSubgroupForm, {
      props: {
        selection: {
          payload: { membership_ids: [101, 102] },
          count: 2,
          selectAllMatching: false,
          scopeLabel: 'members in Igalia'
        },
        subgroups: [{ id: 20, name: 'Working Group' }],
        onAdded
      },
      global: { plugins: [vuetify, i18n], stubs }
    });

    await wrapper.find('.batch-member-subgroup-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.addToSubgroupBatch).toHaveBeenCalledWith({
      membership_ids: [101, 102],
      subgroup_id: 20
    });
    expect(onAdded).toHaveBeenCalled();
    expect(mocks.emit).toHaveBeenCalledWith('closeModal');
  });
});

describe('BatchMemberTitleForm', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.setTitleBatch.mockResolvedValue({ meta: { updated_count: 2 } });
  });

  afterEach(() => wrapper?.unmount());

  it('submits setTitleBatch across multiple members', async () => {
    const onSaved = vi.fn();
    wrapper = mount(BatchMemberTitleForm, {
      props: {
        selection: {
          payload: { membership_ids: [101, 102] },
          count: 2,
          selectAllMatching: false,
          scopeLabel: 'members in Igalia'
        },
        initialTitle: '',
        onSaved
      },
      global: { plugins: [vuetify, i18n], stubs }
    });

    await wrapper.find('input').setValue('Board Member');
    await wrapper.find('.membership-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.setTitleBatch).toHaveBeenCalledWith({
      membership_ids: [101, 102],
      title: 'Board Member'
    });
    expect(onSaved).toHaveBeenCalled();
    expect(mocks.emit).toHaveBeenCalledWith('closeModal');
  });
});
