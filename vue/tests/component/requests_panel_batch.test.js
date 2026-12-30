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
    route: { params: { key: 'all-hands' }, query: {} },
    group: null,
    requests: [],
    pendingTotal: 2,
    approveBatch: vi.fn(),
    declineBatch: vi.fn(),
    ignoreBatch: vi.fn(),
    fetchPendingByGroup: vi.fn(),
    fetchPreviousByGroup: vi.fn(),
    emit: vi.fn()
  };
});

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit }
}));
vi.mock('@/shared/abilities/group_ability', () => ({
  default: { canManageMembershipRequests: () => true }
}));
vi.mock('@/shared/services/lmo_url_service', () => ({
  default: { route: ({ model }) => `/u/${model?.username || model?.id || 0}` }
}));
vi.mock('@/shared/services/app_config', () => ({
  default: { theme: { brand_colors: { primary: '#123456' } } }
}));
vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, timeZone: 'UTC', dateFormat: 'relative' }), userId: 1, isSignedIn: () => true }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { findOrFetch: () => Promise.resolve(mocks.group) },
    membershipRequests: {
      fetchPendingByGroup: (...args) => mocks.fetchPendingByGroup(...args),
      fetchPreviousByGroup: (...args) => mocks.fetchPreviousByGroup(...args)
    }
  }
}));
vi.mock('@/shared/services/membership_request_service', () => ({
  default: {
    approveBatch: (...args) => mocks.approveBatch(...args),
    declineBatch: (...args) => mocks.declineBatch(...args),
    ignoreBatch: (...args) => mocks.ignoreBatch(...args)
  }
}));

import RequestsPanel from '@/components/group/requests_panel.vue';
import MembershipRequest from '@/components/group/membership_request.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

function makeRequest(overrides = {}) {
  const id = overrides.id || 1;
  const approvedAt = overrides.approvedAt ?? null;
  const declinedAt = overrides.declinedAt ?? null;
  const actor = { id: 100 + id, name: overrides.name || `Applicant ${id}`, username: `app${id}` };
  return {
    id,
    groupId: 10,
    requestorId: actor.id,
    requestorEmail: `app${id}@example.com`,
    introduction: `Hello from applicant ${id}`,
    approvedAt,
    declinedAt,
    declineReason: overrides.declineReason || null,
    createdAt: new Date(`2026-12-0${id}T00:00:00Z`),
    actor: () => actor,
    byExistingUser: () => true,
    responder: () => ({ name: 'Admin' }),
    isPending: () => !approvedAt && !declinedAt,
    responseAt: () => approvedAt || declinedAt,
    formattedResponse: () => (approvedAt ? 'Approved' : 'Declined')
  };
}

const stubs = {
  UserAvatar: true,
  TimeAgo: true,
  Space: true,
  MidDot: true,
  CommonIcon: true,
  Loading: true,
  MembershipRequest,
  RouterLink: { template: '<a><slot /></a>' }
};

describe('RequestsPanel batch actions', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.requests = [
      makeRequest({ id: 1, name: 'Nadia' }),
      makeRequest({ id: 2, name: 'Ben' }),
      makeRequest({ id: 3, name: 'Past Applicant', approvedAt: new Date('2026-12-01T00:00:00Z') })
    ];
    mocks.pendingTotal = 120;
    mocks.group = {
      id: 10,
      key: 'all-hands',
      name: 'All Hands Sailing Club',
      membershipRequests: () => mocks.requests
    };
    mocks.fetchPendingByGroup.mockImplementation(() => Promise.resolve({ meta: { total: mocks.pendingTotal } }));
    mocks.fetchPreviousByGroup.mockResolvedValue({});
    mocks.approveBatch.mockResolvedValue({ meta: { updated_count: 1 } });
    mocks.declineBatch.mockResolvedValue({ meta: { updated_count: 2 } });
    mocks.ignoreBatch.mockResolvedValue({ meta: { updated_count: 1 } });
  });

  afterEach(() => wrapper?.unmount());

  it('selects pending requests on row click, supports Gmail select-all, and runs approve/ignore', async () => {
    wrapper = mount(RequestsPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    // No per-row inline approve/decline buttons
    expect(wrapper.find('.membership-requests-page__approve').exists()).toBe(false);
    expect(wrapper.find('.request-batch-bar').exists()).toBe(false);

    // Clicking anywhere on a pending request enters selection mode
    const rows = wrapper.findAll('.membership-request--selectable');
    expect(rows.length).toBe(2);
    await rows[0].trigger('click');

    expect(wrapper.find('.request-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.request-batch-bar__count').text()).toContain('1 selected');

    // Single approve runs directly without ConfirmModal
    await wrapper.find('.request-batch-bar__approve').trigger('click');
    expect(mocks.approveBatch).toHaveBeenCalledWith(
      { membership_request_ids: [1] },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );

    // Select both -> Gmail select-all banner appears for all 120 pending requests
    await rows[1].trigger('click');
    expect(wrapper.find('.request-batch-banner__select-all').text()).toContain('120');

    // Confirm select all -> Approve opens ConfirmModal
    await wrapper.find('.request-batch-banner__select-all').trigger('click');
    expect(wrapper.find('.request-batch-bar__count').text()).toContain('120 selected');

    await wrapper.find('.request-batch-bar__approve').trigger('click');
    const confirmCall = mocks.emit.mock.calls.find(([event]) => event === 'openModal');
    expect(confirmCall).toBeTruthy();
    expect(confirmCall[1].component).toBe('ConfirmModal');
    await confirmCall[1].props.confirm.submit();
    expect(mocks.approveBatch).toHaveBeenLastCalledWith(
      { select_all: true, filter_params: { group_id: 10 } },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );

    // Ignore runs directly on toolbar
    await wrapper.find('.request-batch-bar__ignore').trigger('click');
    expect(mocks.ignoreBatch).toHaveBeenCalledWith(
      { select_all: true, filter_params: { group_id: 10 } },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });

  it('shows a labeled Actions button and previews disabled actions at 0 selected', async () => {
    wrapper = mount(RequestsPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    const selectBtn = wrapper.find('.list-toolbar__select-toggle');
    expect(selectBtn.text()).toContain('Actions');

    await selectBtn.trigger('click');
    expect(wrapper.find('.request-batch-bar__count').text()).toContain('0 selected');
    expect(wrapper.find('.request-batch-bar__approve').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.request-batch-bar__decline').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.request-batch-bar__ignore').attributes('disabled')).toBeDefined();
  });
});
