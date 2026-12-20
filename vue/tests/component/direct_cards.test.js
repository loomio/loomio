import { flushPromises, mount } from '@vue/test-utils';
import { reactive, ref } from 'vue';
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
  route: null,
  push: vi.fn(),
  upcomingCount: 0,
  directTaskIds: null,
  tasksById: {},
  recentlyOnlineCount: null,
  loadPeopleSummary: vi.fn(),
  loadCalendarSummary: vi.fn(),
  loadDirectTasks: vi.fn()
}));

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ push: mocks.push })
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    topics: { collection: { chain: () => ({ find: () => ({ where: () => ({ data: () => [] }) }) }) } },
    polls: { collection: { chain: () => ({ find: () => ({ data: () => [] }) }) } },
    tasks: { find: (ids) => ids.map(id => mocks.tasksById[id]).filter(Boolean) }
  }
}));
vi.mock('@/composables/usePendingPolls', () => ({
  usePendingPolls: () => ({ loadPendingPolls: vi.fn(), findPendingPolls: () => [] })
}));
vi.mock('@/composables/usePeopleSummary', () => ({
  usePeopleSummary: () => ({
    loadPeopleSummary: mocks.loadPeopleSummary,
    recentlyOnlineCount: mocks.recentlyOnlineCount
  })
}));
vi.mock('@/composables/useCalendarSummary', () => ({
  useCalendarSummary: () => ({
    loadCalendarSummary: mocks.loadCalendarSummary,
    getUpcomingCount: () => mocks.upcomingCount
  })
}));
vi.mock('@/composables/useTasks', () => ({
  useTasks: () => ({
    loadDirectTasks: mocks.loadDirectTasks,
    directTaskIds: mocks.directTaskIds
  })
}));

import DirectCards from '@/components/direct/cards.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

const stubs = {
  CommonIcon: true,
  RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' }
};

describe('DirectCards', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.route = reactive({ path: '/direct' });
    mocks.upcomingCount = 0;
    mocks.directTaskIds = ref([]);
    mocks.tasksById = {};
    mocks.recentlyOnlineCount = ref(2);
  });

  afterEach(() => wrapper?.unmount());

  it('always shows Threads, Polls, and People, and hides Calendar and Tasks when empty', async () => {
    wrapper = mount(DirectCards, { global: { plugins: [vuetify, i18n], stubs } });
    await flushPromises();

    expect(wrapper.find('.direct-cards__threads').exists()).toBe(true);
    expect(wrapper.find('.direct-cards__polls').exists()).toBe(true);
    expect(wrapper.find('.direct-cards__people').exists()).toBe(true);
    expect(wrapper.find('.direct-cards__calendar').exists()).toBe(false);
    expect(wrapper.find('.direct-cards__tasks').exists()).toBe(false);

    expect(mocks.loadPeopleSummary).toHaveBeenCalled();
    expect(mocks.loadCalendarSummary).toHaveBeenCalledWith('direct');
    expect(mocks.loadDirectTasks).toHaveBeenCalled();
  });

  it('shows Calendar and Tasks cards when direct events or tasks exist', async () => {
    mocks.upcomingCount = 2;
    mocks.directTaskIds.value = [101];
    mocks.tasksById = { 101: { id: 101, doneAt: null, dismissedAt: null } };

    wrapper = mount(DirectCards, { global: { plugins: [vuetify, i18n], stubs } });
    await flushPromises();

    expect(wrapper.find('.direct-cards__calendar').exists()).toBe(true);
    expect(wrapper.find('.direct-cards__tasks').exists()).toBe(true);
  });

  it('keeps Calendar and Tasks visible when directly visiting their routes even if counts are 0', async () => {
    mocks.route.path = '/direct/calendar';
    wrapper = mount(DirectCards, { global: { plugins: [vuetify, i18n], stubs } });
    await flushPromises();
    expect(wrapper.find('.direct-cards__calendar').exists()).toBe(true);
    expect(wrapper.find('.direct-cards__tasks').exists()).toBe(false);
  });
});
