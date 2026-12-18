import { shallowMount, flushPromises } from '@vue/test-utils';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  replace: vi.fn(),
  signedIn: true,
  groups: [],
  loadGroups: vi.fn(),
  emit: vi.fn(),
  on: vi.fn(),
  off: vi.fn()
}));

vi.mock('vue-router', () => ({ useRouter: () => ({ replace: mocks.replace }) }));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit, $on: mocks.on, $off: mocks.off }
}));
vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => mocks.signedIn,
    user: () => ({ groups: () => mocks.groups })
  }
}));
vi.mock('@/composables/useCurrentUserGroups', () => ({
  useCurrentUserGroups: () => ({ loadGroups: (...args) => mocks.loadGroups(...args) })
}));
vi.mock('@/components/dashboard/welcome.vue', () => ({
  default: { name: 'DashboardWelcome', template: '<div class="dashboard-welcome" />' }
}));

import HomePage from '@/components/home/page.vue';

describe('home page', () => {
  let wrapper;

  beforeEach(() => {
    vi.resetAllMocks();
    mocks.signedIn = true;
    mocks.groups = [];
    mocks.loadGroups.mockResolvedValue();
  });

  afterEach(() => wrapper?.unmount());

  async function mountPage() {
    wrapper = shallowMount(HomePage, {
      global: {
        stubs: {
          VMain: { template: '<main><slot /></main>' },
          VContainer: { template: '<div><slot /></div>' },
          Loading: { template: '<div class="loading" />' },
          DashboardWelcome: false
        }
      }
    });
    await flushPromises();
    return wrapper;
  }

  it('shows the welcome card for a signed-in user with no groups', async () => {
    await mountPage();

    expect(mocks.replace).not.toHaveBeenCalled();
    expect(wrapper.find('.dashboard-welcome').exists()).toBe(true);
  });

  it('redirects to /groups when the user belongs to at least one group', async () => {
    mocks.groups = [{ id: 1 }];
    await mountPage();

    expect(mocks.replace).toHaveBeenCalledWith('/groups');
    expect(wrapper.find('.dashboard-welcome').exists()).toBe(false);
  });
});
