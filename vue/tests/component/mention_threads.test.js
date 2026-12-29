import { Editor } from '@tiptap/core';
import { flushPromises, mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import * as components from 'vuetify/components';
import { nextTick, ref } from 'vue';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const remoteGetMock = vi.fn();

vi.mock('@/shared/services/records', () => ({
  default: { remote: { get: (...args) => remoteGetMock(...args) } }
}));

vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, username: 'alice' }) }
}));

vi.mock('@/components/common/icon.vue', () => ({
  default: {
    props: ['name'],
    template: '<span class="common-icon-stub" :data-icon="name"></span>'
  }
}));

vi.mock('@/components/user/avatar.vue', () => ({
  default: {
    props: ['user', 'size', 'noLink'],
    template: '<span class="user-avatar-stub" :data-avatar-initials="user.avatarInitials" :data-thumb-url="user.thumbUrl || \'\'"></span>'
  }
}));

import { contentExtensions } from '@/components/lmo_textarea/content_extensions';
import { insertMentionSelection } from '@/components/lmo_textarea/mention_suggestion';
import MentionSuggestionList from '@/components/lmo_textarea/mention_suggestion_list.vue';
import SuggestionList from '@/components/lmo_textarea/suggestion_list.vue';
import { useMdMentioning } from '@/components/lmo_textarea/composables/useMentioning';
import { documentToMarkdown } from '@/shared/services/markdown_conversion';

const vuetify = createVuetify({ components });
const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: {
    en: {
      common: {
        people: 'People',
        groups: 'Groups',
        threads: 'Threads',
        you: 'you',
        no_results_found: 'No results found'
      },
      sidebar: {
        direct_threads: 'Direct threads'
      },
      mention_suggestions: {
        notify: 'Notify',
        link_to: 'Link to',
        this_thread: 'This thread',
        top_of_thread: 'Top of thread',
        this_group: 'This group',
        top_of_group: 'Top of group',
        filter_places: 'Filter headings, polls, comments',
        filter_headings: 'Filter headings',
        headings: 'Headings',
        polls_and_pinned: 'Polls and pinned',
        comments: 'Comments',
        back: 'Back',
        show_all_groups_threads: 'Show threads from all your groups'
      }
    }
  }
});

const sampleItems = [
  {
    type: 'user',
    id: 2,
    handle: 'bob',
    name: 'Bob Builder',
    thumb_url: '/avatars/bob.png',
    avatar_kind: 'uploaded',
    avatar_initials: 'BB'
  },
  {
    type: 'thread',
    id: 10,
    key: 'disc10',
    topicable_type: 'Discussion',
    name: 'Annual Budget 2026',
    url: 'https://loomio.test/d/disc10/annual-budget-2026',
    group_id: 1,
    group_name: 'Co-op',
    is_current: false
  },
  {
    type: 'thread',
    id: 11,
    key: 'poll11',
    topicable_type: 'Poll',
    name: 'Pick retreat dates',
    url: 'https://loomio.test/p/poll11/pick-retreat-dates',
    group_id: 2,
    group_name: 'Operations',
    is_current: false
  }
];

const sampleTargets = [
  {
    type: 'heading',
    id: 'timeline',
    level: 2,
    name: 'Timeline',
    url: 'https://loomio.test/d/disc10/annual-budget-2026#timeline'
  },
  {
    type: 'poll',
    id: 30,
    sequence_id: 3,
    name: 'Approve Q3 budget',
    url: 'https://loomio.test/d/disc10/annual-budget-2026/3'
  },
  {
    type: 'comment',
    id: 40,
    sequence_id: 5,
    author_name: 'Sarah',
    name: 'Check venue costs',
    url: 'https://loomio.test/d/disc10/annual-budget-2026/5'
  }
];

const editors = [];
beforeEach(() => {
  remoteGetMock.mockReset();
  remoteGetMock.mockResolvedValue(sampleTargets);
});
afterEach(() => editors.splice(0).forEach(editor => editor.destroy()));

describe('MentionSuggestionList (two-step thread target picker)', () => {
  it('opens step 2 on selecting a thread and inserts top of thread on second Enter', async () => {
    const command = vi.fn();
    const editorFocus = vi.fn();
    const wrapper = mount(MentionSuggestionList, {
      props: {
        command,
        editor: { commands: { focus: editorFocus } },
        items: sampleItems,
        loading: false,
        query: ''
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      const headers = wrapper.findAll('.suggestion-list__subheader').map(el => el.text());
      expect(headers).toEqual(['Notify', 'Link to']);

      const avatar = wrapper.find('[data-mention-handle="bob"] .user-avatar-stub');
      expect(avatar.exists()).toBe(true);
      expect(avatar.attributes('data-thumb-url')).toBe('/avatars/bob.png');

      // ArrowDown from Bob (0) -> Annual Budget (1) and press Enter to open step 2
      expect(wrapper.vm.onKeyDown({ event: { key: 'ArrowDown' } })).toBe(true);
      expect(wrapper.vm.onKeyDown({ event: { key: 'Enter' } })).toBe(true);
      await flushPromises();

      expect(command).not.toHaveBeenCalled();
      expect(remoteGetMock).toHaveBeenCalledWith('mentions/thread_targets', {
        target_topic_id: 10,
        q: ''
      });
      expect(wrapper.find('[data-mention-target-type="top"]').text()).toContain('Top of thread');
      expect(wrapper.find('[data-mention-target-type="heading"]').text()).toContain('Timeline');

      // Pressing Enter again inserts Top of thread
      expect(wrapper.vm.onKeyDown({ event: { key: 'Enter' } })).toBe(true);
      expect(command).toHaveBeenCalledWith({
        type: 'thread',
        id: 10,
        key: 'disc10',
        label: 'Annual Budget 2026',
        url: 'https://loomio.test/d/disc10/annual-budget-2026'
      });
    } finally {
      wrapper.unmount();
    }
  });

  it('filters places in step 2, formats heading links, and supports Back', async () => {
    const command = vi.fn();
    const editorFocus = vi.fn();
    const wrapper = mount(MentionSuggestionList, {
      props: {
        command,
        editor: { commands: { focus: editorFocus } },
        items: sampleItems,
        loading: false,
        query: ''
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      await wrapper.find('[data-mention-thread-key="disc10"]').trigger('click');
      await flushPromises();

      // Back returns to step 1 and refocuses editor
      await wrapper.find('[data-mention-back]').trigger('click');
      expect(editorFocus).toHaveBeenCalled();
      expect(wrapper.find('[data-mention-thread-key="disc10"]').exists()).toBe(true);

      // Re-enter step 2, filter for "timeline", and press Enter on the matching heading
      await wrapper.find('[data-mention-thread-key="disc10"]').trigger('click');
      await flushPromises();

      const filterInput = wrapper.find('.suggestion-list__filter');
      await filterInput.setValue('timeline');
      await nextTick();
      expect(wrapper.find('[data-mention-target-type="top"]').exists()).toBe(false);

      await filterInput.trigger('keydown', { key: 'Enter' });
      expect(command).toHaveBeenCalledWith({
        type: 'thread',
        id: 10,
        key: 'disc10',
        label: 'Annual Budget 2026 › Timeline',
        url: 'https://loomio.test/d/disc10/annual-budget-2026#timeline'
      });
    } finally {
      wrapper.unmount();
    }
  });

  it('uses short place labels when linking within the current thread', async () => {
    const command = vi.fn();
    const currentThreadItem = { ...sampleItems[1], is_current: true };
    const wrapper = mount(MentionSuggestionList, {
      props: { command, items: [currentThreadItem], loading: false, query: '' },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      expect(wrapper.text()).toContain('This thread');
      await wrapper.find('[data-mention-thread-key="disc10"]').trigger('click');
      await flushPromises();

      await wrapper.find('[data-mention-target-type="heading"]').trigger('click');
      expect(command).toHaveBeenCalledWith({
        type: 'thread',
        id: 10,
        key: 'disc10',
        label: 'Timeline',
        url: 'https://loomio.test/d/disc10/annual-budget-2026#timeline'
      });
    } finally {
      wrapper.unmount();
    }
  });

  it('does not swallow Enter when no suggestions match', () => {
    const command = vi.fn();
    const wrapper = mount(MentionSuggestionList, {
      props: { command, items: [], loading: false, query: 'nonexistent' },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      expect(wrapper.vm.onKeyDown({ event: { key: 'Enter' } })).toBe(false);
      expect(command).not.toHaveBeenCalled();
      expect(wrapper.find('[data-mention-search-all-groups]').exists()).toBe(false);
    } finally {
      wrapper.unmount();
    }
  });

  it('offers to show threads from all groups when no org results match and triggers on click or Enter', async () => {
    const command = vi.fn();
    const onSearchAllGroups = vi.fn();
    const wrapper = mount(MentionSuggestionList, {
      props: {
        command,
        items: [],
        loading: false,
        query: 'crossorg',
        canSearchAllGroups: true,
        onSearchAllGroups
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      const expandItem = wrapper.find('[data-mention-search-all-groups]');
      expect(expandItem.exists()).toBe(true);
      expect(expandItem.text()).toContain('Show threads from all your groups');

      await expandItem.trigger('click');
      expect(onSearchAllGroups).toHaveBeenCalledTimes(1);

      expect(wrapper.vm.onKeyDown({ event: { key: 'Enter' } })).toBe(true);
      expect(onSearchAllGroups).toHaveBeenCalledTimes(2);
    } finally {
      wrapper.unmount();
    }
  });

  it('shows comment author subtitles on headings extracted from comments', async () => {
    remoteGetMock.mockResolvedValueOnce([
      {
        type: 'heading',
        id: 'overview',
        sequence_id: 0,
        level: 2,
        name: 'Overview',
        url: 'https://loomio.test/d/disc10/annual-budget-2026#overview'
      },
      {
        type: 'heading',
        id: 'next-steps',
        sequence_id: 4,
        level: 2,
        name: 'Next steps',
        author_name: 'Sarah',
        url: 'https://loomio.test/d/disc10/annual-budget-2026/4#next-steps'
      }
    ]);
    const command = vi.fn();
    const wrapper = mount(MentionSuggestionList, {
      props: {
        command,
        editor: { commands: { focus: vi.fn() } },
        items: sampleItems,
        loading: false,
        query: ''
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      await wrapper.find('[data-mention-thread-key="disc10"]').trigger('click');
      await flushPromises();

      const commentHeading = wrapper.find('[data-mention-target-type="heading"][data-mention-target-sequence-id="4"]');
      expect(commentHeading.exists()).toBe(true);
      expect(commentHeading.text()).toContain('Next steps');
      expect(commentHeading.text()).toContain('Sarah');

      await commentHeading.trigger('click');
      expect(command).toHaveBeenCalledWith({
        type: 'thread',
        id: 10,
        key: 'disc10',
        label: 'Annual Budget 2026 › Next steps',
        url: 'https://loomio.test/d/disc10/annual-budget-2026/4#next-steps'
      });
    } finally {
      wrapper.unmount();
    }
  });

  it('opens step 2 for a group link, loads description headings, and inserts a group heading link', async () => {
    remoteGetMock.mockResolvedValueOnce([
      {
        type: 'heading',
        id: 'how-we-decide',
        level: 2,
        name: 'How we decide',
        url: 'https://loomio.test/g/grp1/operations#how-we-decide'
      }
    ]);
    const command = vi.fn();
    const wrapper = mount(MentionSuggestionList, {
      props: {
        command,
        editor: { commands: { focus: vi.fn() } },
        items: [
          {
            type: 'group_link',
            id: 5,
            key: 'grp1',
            name: 'Operations',
            full_name: 'Co-op - Operations',
            url: 'https://loomio.test/g/grp1/operations',
            logo_url: null,
            is_current: false
          }
        ],
        loading: false,
        query: 'oper'
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      expect(wrapper.findAll('.suggestion-list__subheader').map(el => el.text())).toEqual(['Link to']);
      await wrapper.find('[data-mention-group-key="grp1"]').trigger('click');
      await flushPromises();

      expect(remoteGetMock).toHaveBeenCalledWith('mentions/group_targets', {
        target_group_id: 5,
        q: ''
      });
      expect(wrapper.find('[data-mention-target-type="top"]').text()).toContain('Top of group');
      await wrapper.find('[data-mention-target-type="heading"]').trigger('click');

      expect(command).toHaveBeenCalledWith({
        type: 'group_link',
        id: 5,
        key: 'grp1',
        label: 'Operations › How we decide',
        url: 'https://loomio.test/g/grp1/operations#how-we-decide'
      });
    } finally {
      wrapper.unmount();
    }
  });
});

describe('SuggestionList (Markdown two-step picker)', () => {
  it('opens step 2 for a thread and emits a resolved select-row payload', async () => {
    const wrapper = mount(SuggestionList, {
      props: {
        query: '',
        loading: false,
        mentions: sampleItems,
        positionStyles: {},
        navigatedUserIndex: 0,
        showUsername: true
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      await wrapper.find('[data-mention-thread-key="disc10"]').trigger('click');
      await flushPromises();

      await wrapper.find('[data-mention-target-type="comment"]').trigger('click');
      expect(wrapper.emitted('select-row')).toEqual([[{
        type: 'thread',
        name: 'Annual Budget 2026 › Sarah: Check venue costs',
        url: 'https://loomio.test/d/disc10/annual-budget-2026/5',
        resolved: true
      }]]);
    } finally {
      wrapper.unmount();
    }
  });

  it('emits search-all-groups when no org results match and canSearchAllGroups is enabled', async () => {
    const wrapper = mount(SuggestionList, {
      props: {
        query: 'crossorg',
        loading: false,
        mentions: [],
        canSearchAllGroups: true,
        positionStyles: {},
        navigatedUserIndex: 0,
        showUsername: true
      },
      global: { plugins: [vuetify, i18n] }
    });

    try {
      const expandItem = wrapper.find('[data-mention-search-all-groups]');
      expect(expandItem.exists()).toBe(true);
      await expandItem.trigger('click');
      expect(wrapper.emitted('search-all-groups')).toHaveLength(1);
    } finally {
      wrapper.unmount();
    }
  });
});

describe('insertMentionSelection (Tiptap)', () => {
  it('inserts a thread as a plain escaped link and converts cleanly to Markdown', () => {
    const editor = new Editor({
      extensions: contentExtensions(),
      content: '<p>See @budget</p>'
    });
    editors.push(editor);

    insertMentionSelection({
      editor,
      range: { from: 5, to: 12 },
      props: {
        type: 'thread',
        id: 10,
        key: 'disc10',
        label: 'Budget <2026> & Plan',
        url: 'https://loomio.test/d/disc10/budget'
      }
    });

    const html = editor.getHTML();
    expect(html).toContain('<a target="_blank" rel="noopener noreferrer nofollow" href="https://loomio.test/d/disc10/budget">Budget &lt;2026&gt; &amp; Plan</a> ');
    expect(html).not.toContain('data-mention-id');
    expect(documentToMarkdown(editor.getJSON())).toBe('See [Budget &lt;2026&gt; &amp; Plan](https://loomio.test/d/disc10/budget) ');
  });

  it('keeps person mentions as mention nodes', () => {
    const editor = new Editor({
      extensions: contentExtensions(),
      content: '<p>Hi @bob</p>'
    });
    editors.push(editor);

    insertMentionSelection({
      editor,
      range: { from: 4, to: 8 },
      props: {
        type: 'user',
        id: 'bob',
        label: 'Bob Builder'
      }
    });

    expect(editor.getHTML()).toContain('data-mention-id="bob"');
    expect(editor.getHTML()).toContain('@Bob Builder');
  });
});

describe('useMdMentioning', () => {
  it('replaces @query with a Markdown link when selecting a resolved thread target and dismisses on Escape', async () => {
    const model = ref({ body: 'See @annual budget now' });
    const field = ref('body');
    const setSelectionRange = vi.fn();
    const focus = vi.fn();
    const textarea = ref({
      value: model.value.body,
      selectionStart: 18,
      focus,
      setSelectionRange
    });
    const query = ref('annual budget');
    const mentions = ref(sampleItems);
    const navigatedUserIndex = ref(1);
    const suggestionListStyles = ref({});

    const { selectRow, onKeyDown } = useMdMentioning(
      model,
      field,
      textarea,
      query,
      mentions,
      navigatedUserIndex,
      suggestionListStyles,
      vi.fn(),
      vi.fn()
    );

    selectRow({ ...sampleItems[1], resolved: true });
    await nextTick();

    expect(model.value.body).toBe('See [Annual Budget 2026](https://loomio.test/d/disc10/annual-budget-2026)  now');
    expect(query.value).toBeNull();
    expect(focus).toHaveBeenCalled();

    query.value = 'test';
    const preventDefault = vi.fn();
    onKeyDown({ keyCode: 27, preventDefault });
    expect(query.value).toBeNull();
    expect(preventDefault).toHaveBeenCalled();
  });
});
