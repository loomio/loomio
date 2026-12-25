import { reactive, ref } from 'vue';
import { mount, flushPromises } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import * as components from 'vuetify/components';
import * as directives from 'vuetify/directives';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '../../../config/locales/client.en.yml';

const routeState = reactive({ params: {}, query: {} });
const routerReplace = vi.fn(({ query }) => {
  routeState.query = { ...query };
});
const routerPush = vi.fn();

const tasksStore = new Map();
const fetchTasks = vi.fn();
const loadTasks = vi.fn();
const sharedTaskIds = ref([]);
const fuzzyFindGroup = vi.fn();

vi.mock('vue-router', () => ({
  useRoute: () => routeState,
  useRouter: () => ({ replace: routerReplace, push: routerPush })
}));

vi.mock('@/composables/useTasks', () => ({
  useTasks: () => ({ loadTasks, taskIds: sharedTaskIds })
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { fuzzyFind: (...args) => fuzzyFindGroup(...args) },
    tasks: {
      fetch: (...args) => fetchTasks(...args),
      find: ids => ids.map(id => tasksStore.get(id)).filter(Boolean)
    },
    memberships: { fetch: vi.fn().mockResolvedValue({ users: [] }) },
    topics: { find: () => null },
    users: { find: () => null }
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    userId: 7,
    user: () => ({ id: 7, username: 'alice', groups: () => [] })
  }
}));

vi.mock('@/shared/services/flash', () => ({
  default: { serverError: vi.fn() }
}));

vi.mock('@/shared/services/lmo_url_service', () => ({
  default: { route: ({ model }) => `/d/${model.key}` }
}));

vi.mock('@/shared/abilities/task_ability', () => ({
  default: {
    canUpdate: () => true,
    canUpdateRecord: () => true
  }
}));

import TasksPage from '@/components/tasks/page.vue';

function makeTask({ id, name, recordId = 100, assigneeIds = [] }) {
  const record = {
    id: recordId,
    key: `disc-${recordId}`,
    title: `Thread ${recordId}`,
    isA: type => type === 'discussion',
    topic: () => ({ tags: [], group: () => ({ id: 1, name: 'GPWA' }) })
  };
  const task = {
    id,
    name,
    recordType: 'Discussion',
    recordId,
    doneAt: null,
    dismissedAt: null,
    assigneeIds,
    processing: false,
    record: () => record,
    toggleDone: vi.fn().mockResolvedValue({}),
    dismiss: vi.fn().mockResolvedValue({})
  };
  tasksStore.set(id, task);
  return task;
}

const vuetify = createVuetify({ components, directives });
const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });

const mountOptions = {
  global: {
    plugins: [vuetify, i18n],
    stubs: {
      VMain: { template: '<main><slot /></main>' },
      GroupsCards: true,
      SubgroupsFilterMenu: true,
      TagsFilterMenu: true,
      Loading: true,
      CommonIcon: true,
      UserAvatar: true,
      RouterLink: { template: '<a><slot /></a>' }
    }
  }
};

beforeEach(() => {
  routeState.params = {};
  routeState.query = {};
  routerReplace.mockClear();
  routerPush.mockClear();
  tasksStore.clear();
  sharedTaskIds.value = [];
  fetchTasks.mockReset().mockResolvedValue({ tasks: [] });
  loadTasks.mockReset().mockResolvedValue({ tasks: [] });
  fuzzyFindGroup.mockReset().mockReturnValue(null);
});

describe('TasksPage personal scope filter and helper copy', () => {
  it('defaults to Assigned to me with helper copy and fetches authored/all scopes without changing shared taskIds', async () => {
    const assignedTask = makeTask({ id: 1, name: 'Assigned item', recordId: 101, assigneeIds: [7] });
    const authoredTask = makeTask({ id: 2, name: 'Authored unmentioned item', recordId: 102, assigneeIds: [] });

    sharedTaskIds.value = [assignedTask.id];
    fetchTasks.mockImplementation(({ params }) => {
      if (params?.scope === 'authored') {
        return Promise.resolve({ tasks: [{ id: authoredTask.id }] });
      }
      if (params?.scope === 'all') {
        return Promise.resolve({ tasks: [{ id: assignedTask.id }, { id: authoredTask.id }] });
      }
      return Promise.resolve({ tasks: [] });
    });

    const wrapper = mount(TasksPage, mountOptions);
    try {
      await flushPromises();

      expect(wrapper.find('.tasks-page__scope-filter').text()).toContain('Assigned to me');
      expect(wrapper.find('.tasks-page__scope-hint').text()).toContain('@mentioned');
      expect(wrapper.find('.tasks-page__scope-hint').text()).toContain("group's Checklists tab");
      expect(wrapper.text()).toContain('Assigned item');
      expect(wrapper.text()).not.toContain('Authored unmentioned item');

      routeState.query = { scope: 'authored' };
      await flushPromises();

      expect(fetchTasks).toHaveBeenCalledWith({ params: { scope: 'authored' } });
      expect(wrapper.find('.tasks-page__scope-filter').text()).toContain('From my posts');
      expect(wrapper.find('.tasks-page__scope-hint').text()).toContain('posts you created');
      expect(wrapper.text()).toContain('Authored unmentioned item');
      expect(wrapper.text()).not.toContain('Assigned item');
      expect(sharedTaskIds.value).toEqual([assignedTask.id]);

      routeState.query = { scope: 'all' };
      await flushPromises();

      expect(fetchTasks).toHaveBeenCalledWith({ params: { scope: 'all' } });
      expect(wrapper.find('.tasks-page__scope-filter').text()).toContain('Assigned or from my posts');
      expect(wrapper.text()).toContain('Assigned item');
      expect(wrapper.text()).toContain('Authored unmentioned item');
      expect(sharedTaskIds.value).toEqual([assignedTask.id]);
    } finally {
      wrapper.unmount();
    }
  });

  it('shows scope-specific empty state messages on All groups Checklists', async () => {
    const wrapper = mount(TasksPage, mountOptions);
    try {
      await flushPromises();
      expect(wrapper.text()).toContain('There are no checklist items assigned to you');

      routeState.query = { scope: 'authored' };
      await flushPromises();
      expect(wrapper.text()).toContain('There are no checklist items in posts you created');

      routeState.query = { scope: 'all' };
      await flushPromises();
      expect(wrapper.text()).toContain('There are no checklist items assigned to you or in posts you created');
    } finally {
      wrapper.unmount();
    }
  });

  it('hides the personal scope filter and hint on a group Checklists page', async () => {
    routeState.params = { key: 'gpwa' };
    fuzzyFindGroup.mockReturnValue({ id: 55, name: 'GPWA', subgroupsCount: 0 });
    fetchTasks.mockResolvedValue({ tasks: [] });

    const wrapper = mount(TasksPage, mountOptions);
    try {
      await flushPromises();
      expect(wrapper.find('.tasks-page__scope-filter').exists()).toBe(false);
      expect(wrapper.find('.tasks-page__scope-hint').exists()).toBe(false);
      expect(fetchTasks).toHaveBeenCalledWith({ params: { group_id: 55 } });
    } finally {
      wrapper.unmount();
    }
  });

  it('handles clearing the search input to null without throwing', async () => {
    const task = makeTask({ id: 1, name: 'Review proposal', recordId: 101, assigneeIds: [7] });
    sharedTaskIds.value = [task.id];

    const wrapper = mount(TasksPage, mountOptions);
    try {
      await flushPromises();
      expect(wrapper.text()).toContain('Review proposal');

      const searchField = wrapper.findComponent('.tasks-page__search');
      await searchField.vm.$emit('update:modelValue', 'unmatched');
      await flushPromises();
      expect(wrapper.text()).not.toContain('Review proposal');

      await searchField.vm.$emit('update:modelValue', null);
      await flushPromises();
      expect(wrapper.text()).toContain('Review proposal');
    } finally {
      wrapper.unmount();
    }
  });
});
