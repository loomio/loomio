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

const mocks = vi.hoisted(() => ({
  routerPush: vi.fn(),
  remoteGet: vi.fn(),
  emit: vi.fn()
}));

vi.mock('vue-router', () => ({
  useRouter: () => ({ push: mocks.routerPush })
}));
vi.mock('@/shared/services/app_config', () => ({
  default: { theme: { brand_colors: { primary: '#123456' } } }
}));
vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, timeZone: 'UTC' }), isSignedIn: () => true }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit }
}));
vi.mock('@/shared/services/lmo_url_service', () => ({
  default: { route: ({ model }) => `/u/${model.username}` }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    remote: { get: (...args) => mocks.remoteGet(...args) }
  }
}));
vi.mock('@/shared/models/user_model', () => ({
  default: class UserModel {
    constructor(attrs) { Object.assign(this, attrs); }
  }
}));
vi.mock('@/components/groups/cards.vue', () => ({
  default: { name: 'GroupsCards', template: '<div class="stub-groups-cards" />' }
}));

import GroupsPeoplePage from '@/components/groups/people_page.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

const stubs = {
  UserAvatar: true,
  TimeAgo: true,
  CommonIcon: true,
  Loading: true,
  RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' }
};

describe('GroupsPeoplePage batch actions and scopes', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.remoteGet.mockResolvedValue({
      users: [
        { id: 10, name: 'Alice', username: 'alice', lastSeenAt: '2026-10-01T00:00:00Z' },
        { id: 20, name: 'Bob', username: 'bob', lastSeenAt: '2026-10-02T00:00:00Z' }
      ],
      total: 2,
      recently_online_count: 1
    });
  });

  afterEach(() => wrapper?.unmount());

  it('links rows to profile, drops per-row buttons, and starts 1:1 or multi-person direct threads via batch bar', async () => {
    wrapper = mount(GroupsPeoplePage, {
      props: { embedded: true },
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.dashboard-people-page__direct').exists()).toBe(false);
    expect(wrapper.find('.dashboard-people-page__profile').exists()).toBe(false);
    expect(wrapper.find('.people-batch-bar').exists()).toBe(false);

    // Rows link directly to user profiles when not in selection mode
    const items = wrapper.findAllComponents({ name: 'VListItem' });
    expect(items[0].props('to')).toBe('/u/alice');
    expect(items[1].props('to')).toBe('/u/bob');

    // Click first avatar -> enters selection mode, disables row :to navigation
    await wrapper.findAll('.dashboard-people-page__prepend')[0].trigger('click');
    expect(wrapper.find('.people-batch-bar').exists()).toBe(true);
    expect(items[0].props('to')).toBeUndefined();

    // Direct thread with 1 person routes to /d/new?user_id=10
    await wrapper.find('.people-batch-bar__direct').trigger('click');
    expect(mocks.routerPush).toHaveBeenCalledWith({ path: '/d/new', query: { user_id: '10' } });

    // Select both people -> Direct thread routes to /d/new?user_ids=10,20
    await wrapper.findAll('.dashboard-people-page__prepend')[0].trigger('click');
    await wrapper.findAll('.dashboard-people-page__prepend')[1].trigger('click');
    await wrapper.find('.people-batch-bar__direct').trigger('click');
    expect(mocks.routerPush).toHaveBeenCalledWith({ path: '/d/new', query: { user_ids: '10,20' } });
  });

  it('passes direct=1 when mounted in direct scope', async () => {
    wrapper = mount(GroupsPeoplePage, {
      props: { embedded: true, scope: 'direct' },
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(mocks.remoteGet).toHaveBeenCalledWith('memberships/people', expect.objectContaining({
      direct: 1,
      offset: 0,
      limit: 30
    }));
  });

  it('handles clearing the search input to null without throwing', async () => {
    vi.useFakeTimers();
    try {
      wrapper = mount(GroupsPeoplePage, {
        props: { embedded: true },
        global: { plugins: [vuetify, i18n], stubs }
      });
      await flushPromises();
      mocks.remoteGet.mockClear();

      const searchField = wrapper.findComponent({ name: 'VTextField' });
      await searchField.vm.$emit('update:modelValue', 'alice');
      vi.advanceTimersByTime(300);
      await flushPromises();

      expect(mocks.remoteGet).toHaveBeenLastCalledWith('memberships/people', expect.objectContaining({
        q: 'alice'
      }));

      await searchField.vm.$emit('update:modelValue', null);
      vi.advanceTimersByTime(300);
      await flushPromises();

      expect(mocks.remoteGet).toHaveBeenLastCalledWith('memberships/people', expect.objectContaining({
        q: undefined
      }));
    } finally {
      vi.useRealTimers();
    }
  });
});
