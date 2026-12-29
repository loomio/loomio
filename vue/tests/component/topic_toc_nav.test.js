import { flushPromises, mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import * as components from 'vuetify/components';
import { reactive, ref } from 'vue';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const remoteGetMock = vi.fn();
const topicItemsFetchMock = vi.fn();
const localTopicItems = ref([]);

vi.mock('vue-router', () => ({
  useRoute: () => reactive({ params: {}, query: {}, hash: '' })
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    remote: { get: (...args) => remoteGetMock(...args) },
    topicItems: {
      fetch: (...args) => topicItemsFetchMock(...args),
      collection: {
        chain: () => ({
          find: ({ topicId }) => ({
            simplesort: () => ({
              data: () => localTopicItems.value.filter(item => item.topicId === topicId)
            })
          })
        })
      }
    }
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => false,
    user: () => ({ id: null, emailCatchUpDay: null })
  }
}));

vi.mock('@/shared/services/topic_service', () => ({
  default: {
    actions: () => ({
      add_comment: { canPerform: () => false },
      start_vote: { canPerform: () => false }
    })
  }
}));

vi.mock('@/shared/services/lmo_url_service', () => ({
  default: {
    route: () => '/d/abc123/annual-budget'
  }
}));

vi.mock('@/shared/services/push_subscription_service', () => ({
  default: {
    hasAnyPush: () => Promise.resolve(false)
  }
}));

vi.mock('@/components/user/avatar.vue', () => ({
  default: { template: '<span />' }
}));

vi.mock('@/components/tags/thread_tags.vue', () => ({
  default: { template: '<div />' }
}));

import TopicTocNav from '@/components/topic/toc_nav.vue';

const vuetify = createVuetify({ components });
const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: {
    en: {
      strand_nav: {
        jump_to: 'Jump to',
        new_to_you: 'New to you',
        latest: 'Latest'
      }
    }
  }
});

function buildTopic(overrides = {}) {
  const topic = reactive({
    id: 42,
    topicableType: 'Discussion',
    itemsCount: 6,
    ranges: [[0, 5]],
    topicable: () => ({
      title: 'Annual Budget',
      description: '<h2>Overview</h2><p>Context.</p>',
      descriptionFormat: 'html',
      author: () => null
    }),
    lastSequenceId: () => {
      const lastRange = topic.ranges[topic.ranges.length - 1];
      return lastRange ? lastRange[1] : 0;
    },
    fetchUsersNotifiedCount: vi.fn(),
    ...overrides
  });
  return topic;
}

const stubs = {
  ThreadTags: { template: '<div />' },
  CommonIcon: { template: '<span />' },
  UserAvatar: { template: '<span />' },
  PollCommonIconPanel: { template: '<span />' },
  VNavigationDrawer: { template: '<nav class="topic-sidebar"><slot /></nav>' }
};

beforeEach(() => {
  remoteGetMock.mockReset();
  topicItemsFetchMock.mockReset();
  localTopicItems.value = [];
});

describe('TopicTocNav', () => {
  it('uses first heading as item title, allows pinned_title override, respects unpinnedAt, and merges unloaded headings', async () => {
    localTopicItems.value = [
      {
        id: 101,
        topicId: 42,
        sequenceId: 2,
        positionKey: '00000-00002',
        kind: 'new_comment',
        pinned: true,
        pinnedTitle: 'Executive Summary',
        unpinnedAt: null,
        actor: () => ({ id: 1, name: 'Alice' }),
        model: () => ({
          body: '<h2>Key Decision</h2><p>Summary.</p><h3>Follow-up</h3>',
          bodyFormat: 'html',
          discardedAt: null
        })
      },
      {
        id: 102,
        topicId: 42,
        sequenceId: 3,
        positionKey: '00000-00003',
        kind: 'new_comment',
        pinned: false,
        unpinnedAt: null,
        actor: () => ({ id: 2, name: 'Bob' }),
        model: () => ({
          body: '<h2>Budget Breakdown</h2><p>Details.</p><h3>Venue</h3>',
          bodyFormat: 'html',
          discardedAt: null
        })
      },
      {
        id: 103,
        topicId: 42,
        sequenceId: 4,
        positionKey: '00000-00004',
        kind: 'new_comment',
        pinned: false,
        unpinnedAt: '2026-12-28T00:00:00Z',
        actor: () => ({ id: 3, name: 'Carol' }),
        model: () => ({
          body: '<h2>Hidden By Moderator</h2><p>Unpinned.</p>',
          bodyFormat: 'html',
          discardedAt: null
        })
      }
    ];

    remoteGetMock.mockResolvedValueOnce([
      {
        id: 102,
        position_key: '00000-00003',
        sequence_id: 3,
        itemable_type: 'Comment',
        pinned: false,
        actor: { id: 2, name: 'Bob', avatar_kind: 'initials', avatar_initials: 'BO' },
        headings: [{ id: 'stale-title', text: 'Stale Title', level: 2, depth: 0 }]
      },
      {
        id: 105,
        position_key: '00000-00005',
        sequence_id: 5,
        itemable_type: 'Comment',
        pinned: false,
        actor: { id: 4, name: 'Dan', avatar_kind: 'initials', avatar_initials: 'DA' },
        headings: [
          { id: 'unloaded-section', text: 'Unloaded Section', level: 2, depth: 0 },
          { id: 'unloaded-sub', text: 'Unloaded Sub', level: 3, depth: 1 }
        ]
      }
    ]);

    const topic = buildTopic();
    const wrapper = mount(TopicTocNav, {
      props: {
        topic,
        loader: { firstUnreadSequenceId: () => null, lastSequenceId: () => 5 }
      },
      global: { plugins: [vuetify, i18n], stubs }
    });

    try {
      await flushPromises();

      const items = wrapper.findAll('.topic-nav__heading-title, .topic-nav__pinned .v-list-item-title').map(el => el.text());
      expect(items).toEqual([
        'Overview',
        'Executive Summary',
        'Key Decision',
        'Follow-up',
        'Budget Breakdown',
        'Venue',
        'Unloaded Section',
        'Unloaded Sub'
      ]);
      expect(wrapper.text()).not.toContain('Hidden By Moderator');

      // Primary row for unpinned heading comment uses its first heading, with remaining headings nested
      const pinnedTitles = wrapper.findAll('.topic-nav__pinned .v-list-item-title').map(el => el.text());
      expect(pinnedTitles).toEqual([
        'Executive Summary',
        'Budget Breakdown',
        'Unloaded Section'
      ]);
    } finally {
      wrapper.unmount();
    }
  });

  it('refreshes remote headings when items are moved or destroyed, without re-fetching on single new comments', async () => {
    remoteGetMock
      .mockResolvedValueOnce([
        {
          id: 105,
          position_key: '00000-00005',
          sequence_id: 5,
          itemable_type: 'Comment',
          pinned: false,
          headings: [{ id: 'moved-heading', text: 'Moved Heading', level: 2, depth: 0 }]
        }
      ])
      .mockResolvedValueOnce([]);

    const topic = buildTopic({ itemsCount: 6, ranges: [[0, 5]] });
    const wrapper = mount(TopicTocNav, {
      props: {
        topic,
        loader: { firstUnreadSequenceId: () => null, lastSequenceId: () => 5 }
      },
      global: { plugins: [vuetify, i18n], stubs }
    });

    try {
      await flushPromises();
      expect(remoteGetMock).toHaveBeenCalledTimes(1);
      expect(wrapper.text()).toContain('Moved Heading');

      // Single ordinary new comment appended at the end does NOT trigger a remote headings re-fetch
      topic.itemsCount = 7;
      topic.ranges = [[0, 6]];
      await flushPromises();
      expect(remoteGetMock).toHaveBeenCalledTimes(1);

      // Moving or permanently destroying item 5 removes it from ranges and triggers a refresh
      topic.itemsCount = 6;
      topic.ranges = [[0, 4], [6, 6]];
      await flushPromises();
      expect(remoteGetMock).toHaveBeenCalledTimes(2);
      expect(wrapper.text()).not.toContain('Moved Heading');
    } finally {
      wrapper.unmount();
    }
  });
});
