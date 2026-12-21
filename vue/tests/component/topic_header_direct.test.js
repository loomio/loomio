import { mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '@/../../config/locales/client.en.yml';

const mocks = vi.hoisted(() => ({
  emit: vi.fn(),
  isSignedIn: true,
  canUpdateTags: false
}));

vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit }
}));
vi.mock('@/shared/services/session', () => ({
  default: { isSignedIn: () => mocks.isSignedIn }
}));
vi.mock('@/shared/services/records', () => ({
  default: { users: { build: () => ({}) } }
}));
vi.mock('@/shared/services/app_config', () => ({
  default: {
    theme: {
      brand_colors: { yellow425: '#ff0', blue400: '#00f', blue50: '#eef', grey100: '#eee' }
    }
  }
}));
vi.mock('@/shared/services/lmo_url_service', () => ({
  default: { route: ({ model }) => `/g/${model.id}` }
}));
vi.mock('@/shared/abilities/topic_ability', () => ({
  default: { canUpdateTags: () => mocks.canUpdateTags }
}));
vi.mock('@/components/tags/topic_tags_menu', () => ({
  default: { template: '<div />' }
}));

import TopicHeader from '@/components/topic/header.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

const stubs = {
  PlainText: { props: ['model', 'field'], template: '<span>{{ model[field] }}</span>' },
  TagsDisplay: true,
  CommonIcon: true,
  RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' }
};

let wrapper;

function makeTopicable({ groupId = null, groupName = 'Direct', directMembers = [], directMembersCount = 0 } = {}) {
  const group = {
    id: groupId,
    name: groupName,
    parentsAndSelf: () => [{ id: groupId, name: groupName }]
  };
  const topicable = {
    id: 10,
    title: 'Checking in',
    group: () => group
  };
  const topic = {
    id: 1,
    groupId,
    pinnedAt: null,
    directMemberIds: directMembers.map(u => u.id),
    directMembersCount,
    topicable: () => topicable,
    createdTopicItem: () => ({ tags: [] }),
    otherDirectMembers: () => directMembers,
    otherDirectMembersCount: () => Math.max(directMembers.length, directMembersCount ? directMembersCount - 1 : 0)
  };
  topicable.topic = () => topic;
  return { topicable, topic };
}

beforeEach(() => {
  vi.clearAllMocks();
  mocks.isSignedIn = true;
});

afterEach(() => {
  wrapper?.unmount();
});

describe('TopicHeader direct thread participants', () => {
  it('shows Direct first then avatar and name for a 1:1 direct thread and opens TopicMembersList on click', async () => {
    const delia = { id: 2, name: 'Delia Smith' };
    const { topicable, topic } = makeTopicable({ directMembers: [delia], directMembersCount: 2 });

    wrapper = mount(TopicHeader, {
      props: { topicable },
      global: { plugins: [vuetify, i18n], stubs }
    });

    expect(wrapper.find('.context-panel__breadcrumbs').text()).toContain('Direct');
    expect(wrapper.find('.topic-header__direct-names').text()).toBe('Delia Smith');
    const avatarGroup = wrapper.findComponent({ name: 'VAvatarGroup' });
    expect(avatarGroup.props('items')).toEqual([{ id: 2 }]);

    await wrapper.find('.topic-header__direct-members').trigger('click');
    expect(mocks.emit).toHaveBeenCalledWith('openModal', {
      component: 'TopicMembersList',
      props: { topic }
    });
  });

  it('shows avatars and both names for 2 other direct members', () => {
    const delia = { id: 2, name: 'Delia Smith' };
    const sam = { id: 3, name: 'Sam Jones' };
    const { topicable } = makeTopicable({ directMembers: [delia, sam], directMembersCount: 3 });

    wrapper = mount(TopicHeader, {
      props: { topicable },
      global: { plugins: [vuetify, i18n], stubs }
    });

    expect(wrapper.find('.topic-header__direct-names').text()).toBe('Delia Smith, Sam Jones');
    expect(wrapper.findComponent({ name: 'VAvatarGroup' }).props('items')).toEqual([{ id: 2 }, { id: 3 }]);
  });

  it('shows avatars with overflow count and no inline names for 3+ other direct members', () => {
    const members = [
      { id: 2, name: 'Delia Smith' },
      { id: 3, name: 'Sam Jones' },
      { id: 4, name: 'Alex Lee' },
      { id: 5, name: 'Pat Kim' }
    ];
    const { topicable } = makeTopicable({ directMembers: members, directMembersCount: 7 });

    wrapper = mount(TopicHeader, {
      props: { topicable },
      global: { plugins: [vuetify, i18n], stubs }
    });

    expect(wrapper.find('.topic-header__direct-names').exists()).toBe(false);
    const avatarGroup = wrapper.findComponent({ name: 'VAvatarGroup' });
    expect(avatarGroup.props('items')).toEqual([{ id: 2 }, { id: 3 }, { id: 4 }, { id: 5 }]);
    expect(avatarGroup.props('overflowText')).toBe('+2');
  });

  it('shows Only you for a direct thread with no other members', () => {
    const { topicable } = makeTopicable({ directMembers: [], directMembersCount: 1 });

    wrapper = mount(TopicHeader, {
      props: { topicable },
      global: { plugins: [vuetify, i18n], stubs }
    });

    expect(wrapper.find('.topic-header__direct-only-you').text()).toBe('Only you');
  });

  it('does not render direct members for group threads', () => {
    const { topicable } = makeTopicable({ groupId: 5, groupName: 'Unschooling Admins' });

    wrapper = mount(TopicHeader, {
      props: { topicable },
      global: { plugins: [vuetify, i18n], stubs }
    });

    expect(wrapper.find('.topic-header__direct-members').exists()).toBe(false);
  });
});
