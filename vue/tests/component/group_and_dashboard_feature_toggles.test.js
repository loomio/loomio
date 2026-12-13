import { mount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import { ref } from 'vue';

const mocks = vi.hoisted(() => ({
  groups: [],
  loadTasks: vi.fn(),
  push: vi.fn()
}));

vi.mock('vue-i18n', () => ({ useI18n: () => ({ t: key => key }) }));
vi.mock('vue-router', () => ({
  useRoute: () => ({ path: '/dashboard' }),
  useRouter: () => ({ push: mocks.push })
}));
vi.mock('@/shared/services/session', () => ({
  default: {
    userId: 1,
    isSignedIn: () => true,
    user: () => ({ id: 1, groups: () => mocks.groups, emailInvitationsAllowed: () => false })
  }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    topics: { collection: { chain: () => ({ find: () => ({ where: () => ({ data: () => [] }), data: () => [] }) }) } },
    polls: { collection: { chain: () => ({ find: () => ({ data: () => [] }) }) } },
    tasks: { find: () => [] },
    bookmarks: { find: () => [] }
  }
}));
vi.mock('@/shared/abilities/group_ability', () => ({
  default: { canAddMembers: () => false, canUpdate: () => false }
}));
vi.mock('@/composables/usePendingPolls', () => ({
  usePendingPolls: () => ({ loadPendingPolls: vi.fn(), findPendingPolls: () => [] })
}));
vi.mock('@/composables/useBookmarks', () => ({
  useBookmarks: () => ({ loadBookmarks: vi.fn() })
}));
vi.mock('@/composables/useTasks', () => ({
  useTasks: () => ({ loadTasks: mocks.loadTasks, taskIds: ref([]) })
}));
vi.mock('@/composables/usePeopleSummary', () => ({
  usePeopleSummary: () => ({ loadPeopleSummary: vi.fn(), recentlyOnlineCount: ref(0) })
}));
vi.mock('@/composables/useFilesSummary', () => ({
  useFilesSummary: () => ({ loadFilesSummary: vi.fn(), getFilesCount: () => 0 })
}));
vi.mock('@/composables/useCalendarSummary', () => ({
  useCalendarSummary: () => ({ loadCalendarSummary: vi.fn(), getUpcomingCount: () => 3 })
}));

import GroupCards from '@/components/group/cards.vue';
import DashboardCards from '@/components/dashboard/cards.vue';

const stubs = {
  VTooltip: { template: '<div><slot name="activator" :props="{}" /></div>' },
  VCard: { template: '<div class="card-stub"><slot /></div>' },
  VBadge: { template: '<div><slot /></div>' },
  VIcon: { template: '<i />' },
  CommonIcon: { template: '<i />' }
};

describe('group and dashboard calendar/tasks feature toggles', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.groups = [];
  });

  it('hides calendar and tasks cards on a group when disabled', () => {
    const group = {
      id: 1, key: 'abc', handle: 'abc', membershipsCount: 5, activePollsCount: 0,
      calendarEnabled: false, tasksEnabled: false,
      membersInclude: () => true, emailInvitationsAllowed: () => false
    };
    const wrapper = mount(GroupCards, { props: { group }, global: { stubs } });
    expect(wrapper.find('.group-cards__calendar').exists()).toBe(false);
    expect(wrapper.find('.group-cards__tasks').exists()).toBe(false);
    wrapper.unmount();
  });

  it('hides calendar and tasks on dashboard when no group enables them', () => {
    mocks.groups = [
      { id: 1, activePollsCount: 0, calendarEnabled: false, tasksEnabled: false }
    ];
    const wrapper = mount(DashboardCards, { global: { stubs } });
    expect(wrapper.find('.dashboard-cards__calendar').exists()).toBe(false);
    expect(wrapper.find('.dashboard-cards__tasks').exists()).toBe(false);
    expect(mocks.loadTasks).not.toHaveBeenCalled();
    wrapper.unmount();
  });

  it('shows calendar and tasks on dashboard when at least one group enables them', () => {
    mocks.groups = [
      { id: 1, activePollsCount: 0, calendarEnabled: false, tasksEnabled: false },
      { id: 2, activePollsCount: 0, calendarEnabled: true, tasksEnabled: true }
    ];
    const wrapper = mount(DashboardCards, { global: { stubs } });
    expect(wrapper.find('.dashboard-cards__calendar').exists()).toBe(true);
    expect(wrapper.find('.dashboard-cards__tasks').exists()).toBe(true);
    expect(mocks.loadTasks).toHaveBeenCalledTimes(1);
    wrapper.unmount();
  });
});
