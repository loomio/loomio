import { shallowMount, flushPromises } from '@vue/test-utils';
import { reactive, nextTick } from 'vue';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  route: null,
  replace: vi.fn(),
  signedIn: true,
  groups: [],
  cachedGuestTopics: [],
  remoteGet: vi.fn(),
  emit: vi.fn()
}));

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ replace: mocks.replace })
}));
vi.mock('vue-i18n', () => ({ useI18n: () => ({ t: key => key }) }));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: mocks.emit } }));
vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => mocks.signedIn,
    user: () => ({ groups: () => mocks.groups })
  }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    topics: {
      collection: {
        find: () => mocks.cachedGuestTopics
      }
    },
    remote: {
      get: (...args) => mocks.remoteGet(...args)
    }
  }
}));
vi.mock('@/components/dashboard/groups_filter_menu.vue', () => ({
  default: { name: 'GroupsFilterMenu', template: '<div><slot /></div>' }
}));
vi.mock('@/components/dashboard/welcome.vue', () => ({
  default: { name: 'DashboardWelcome', template: '<div class="dashboard-welcome" />' }
}));

import DashboardPage from '@/components/dashboard/page.vue';

describe('dashboard welcome gating', () => {
  let wrapper;

  beforeEach(() => {
    vi.resetAllMocks();
    mocks.route = reactive({ path: '/dashboard', query: {} });
    mocks.signedIn = true;
    mocks.groups = [];
    mocks.cachedGuestTopics = [];
    mocks.remoteGet.mockResolvedValue({ topics: [], meta: { total: 0 } });
  });

  afterEach(() => wrapper?.unmount());

  async function mountPage() {
    wrapper = shallowMount(DashboardPage, {
      global: {
        directives: { intersect: () => {} },
        stubs: {
          VMain: { template: '<main><slot /></main>' },
          VContainer: { template: '<div><slot /></div>' },
          DashboardCards: { template: '<div class="dashboard-cards" />' },
          RouterView: { template: '<div class="router-view" />' },
          Loading: { template: '<div class="loading" />' },
          DashboardWelcome: false,
          GroupsFilterMenu: false
        }
      }
    });
    await flushPromises();
    return wrapper;
  }

  it('shows the welcome screen when signed in with no groups and no visible threads', async () => {
    await mountPage();

    expect(mocks.remoteGet).toHaveBeenCalledWith('topics', { offset: 0, limit: 25, filter: 'unlocked', exclude_direct: 1 });
    expect(wrapper.find('.dashboard-welcome').exists()).toBe(true);
    expect(wrapper.find('.dashboard-page__panel').exists()).toBe(false);
  });

  it('redirects legacy dashboard direct query links to /direct', async () => {
    mocks.route.query = { direct: '1', unread: '1' };
    await mountPage();

    expect(mocks.replace).toHaveBeenCalledWith({ path: '/direct', query: { unread: '1' } });
  });

  it('shows the threads panel instead of welcome when a zero-group guest has cached guest threads', async () => {
    mocks.cachedGuestTopics = [{ id: 9, readerGuest: true }];
    await mountPage();

    expect(mocks.remoteGet).not.toHaveBeenCalled();
    expect(wrapper.find('.dashboard-welcome').exists()).toBe(false);
    expect(wrapper.find('.dashboard-page__panel').exists()).toBe(true);
  });

  it('shows the threads panel when a zero-group guest has server threads on a fresh reload', async () => {
    mocks.remoteGet.mockResolvedValue({ topics: [{ id: 9 }], meta: { total: 1 } });
    await mountPage();

    expect(wrapper.find('.dashboard-welcome').exists()).toBe(false);
    expect(wrapper.find('.dashboard-page__panel').exists()).toBe(true);
  });

  it('does not hijack dashboard sub-routes for users with no groups', async () => {
    mocks.route.path = '/dashboard/polls';
    await mountPage();

    expect(mocks.remoteGet).not.toHaveBeenCalled();
    expect(wrapper.find('.dashboard-welcome').exists()).toBe(false);
    expect(wrapper.find('.dashboard-page__panel').exists()).toBe(true);
  });

  it('shows the normal dashboard without querying topics when the user belongs to a group', async () => {
    mocks.groups = [{ id: 1 }];
    await mountPage();

    expect(mocks.remoteGet).not.toHaveBeenCalled();
    expect(wrapper.find('.dashboard-welcome').exists()).toBe(false);
    expect(wrapper.find('.dashboard-page__panel').exists()).toBe(true);

    mocks.route.query = { unread: '1' };
    await nextTick();
    await flushPromises();
    expect(mocks.remoteGet).not.toHaveBeenCalled();
  });
});
