import { flushPromises, mount } from '@vue/test-utils';
import { ref, computed } from 'vue';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '@/../../config/locales/client.en.yml';

const mocks = vi.hoisted(() => ({
  isSignedIn: true,
  user: { id: 1, groups: () => [{ id: 2, name: 'Council', fullName: 'Council', privacyIsOpen: () => false }] },
  openModal: vi.fn(),
  dismissBatch: vi.fn(),
  pinBatch: vi.fn(),
  lockBatch: vi.fn(),
  updateTagsBatch: vi.fn(),
  moveAccessBatch: vi.fn(),
  moveBatch: vi.fn(),
  emit: vi.fn(),
  on: vi.fn(),
  off: vi.fn(),
  groupsFind: vi.fn()
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => mocks.isSignedIn,
    user: () => mocks.user,
    userId: 1
  }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit, $on: mocks.on, $off: mocks.off }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { find: mocks.groupsFind }
  }
}));
vi.mock('@/shared/helpers/open_modal', () => ({ default: mocks.openModal }));
vi.mock('@/shared/services/lmo_url_service', () => ({ default: { route: ({ model }) => `/d/${model.id}` } }));
vi.mock('@/shared/services/app_config', () => ({
  default: {
    threadDeletionDelayDays: 7,
    theme: { brand_colors: { primary: '#123456' } }
  }
}));
vi.mock('@/shared/abilities/tag_ability', () => ({ default: { canCreate: () => true } }));
vi.mock('@/shared/services/topic_service', () => ({
  default: {
    dismissBatch: mocks.dismissBatch,
    pinBatch: mocks.pinBatch,
    lockBatch: mocks.lockBatch,
    updateTagsBatch: mocks.updateTagsBatch,
    moveAccessBatch: mocks.moveAccessBatch,
    moveBatch: mocks.moveBatch
  }
}));

import { useTopicSelection } from '@/shared/composables/use_topic_selection';
import TopicPreview from '@/components/topic/preview.vue';
import TopicPreviewList from '@/components/topic/preview_list.vue';
import BatchTagsDialog from '@/components/topic/batch_tags_dialog.vue';
import BatchMoveForm from '@/components/topic/batch_move_form.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

function makeTopic(overrides = {}) {
  const id = overrides.id || 1;
  return {
    id,
    groupId: 10,
    topicableType: 'Discussion',
    itemsCount: 3,
    tags: [],
    pinnedAt: null,
    lockedAt: null,
    discardedAt: null,
    activePollsCount: 0,
    hasAnonymousPolls: false,
    lastActivityAt: new Date('2026-12-17T00:00:00Z'),
    author: () => ({ id: 2, name: 'Author', avatarInitials: 'AU', avatarKind: 'initials' }),
    topicable: () => ({ id, title: `Thread ${id}`, authorId: 2 }),
    group: () => ({
      id: 10,
      name: 'Marketing',
      isNullGroup: false,
      isEnabled: () => true,
      membersCanEditDiscussions: false,
      tags: () => [
        { name: 'Urgent', color: '#ff0000' },
        { name: 'Finance', color: '#00ff00' },
        { name: 'Policy', color: '#0000ff' }
      ]
    }),
    isUnread: () => true,
    isDismissed: () => false,
    hasUnreadActivity: () => false,
    unreadItemsCount: () => 0,
    adminsInclude: () => true,
    membersInclude: () => true,
    ...overrides
  };
}

const stubs = {
  UserAvatar: true,
  PlainText: { props: ['model', 'field'], template: '<span>{{ model[field] }}</span>' },
  TagsDisplay: true,
  MidDot: true,
  Space: true,
  ActiveTimeAgo: true,
  CommonIcon: true,
  DismissModalButton: true,
  'poll-common-icon-panel': true,
  PollCommonIconPanel: true,
  'poll-common-closing-at': true,
  PollCommonClosingAt: true
};

describe('useTopicSelection', () => {
  it('supports page selection, gmail select-all-matching, exclusions, and shift range', () => {
    const t1 = makeTopic({ id: 1 });
    const t2 = makeTopic({ id: 2 });
    const t3 = makeTopic({ id: 3 });
    const topics = ref([t1, t2, t3]);
    const total = ref(120);
    const filterParams = ref({ group_id: 10, filter: 'unlocked' });
    const scopeKey = computed(() => JSON.stringify(filterParams.value));

    const sel = useTopicSelection({ topics, total, filterParams, scopeKey });
    expect(sel.selectionMode.value).toBe(false);

    sel.toggle(t1);
    sel.toggle(t3, { shiftKey: true });
    expect(sel.effectiveCount.value).toBe(3);
    expect(sel.allPageSelected.value).toBe(true);
    expect(sel.canSelectAllMatching.value).toBe(true);
    expect(sel.buildPayload()).toEqual({ topic_ids: [1, 2, 3] });

    sel.confirmSelectAllMatching();
    expect(sel.selectAllMatching.value).toBe(true);
    expect(sel.effectiveCount.value).toBe(120);
    sel.toggle(t2);
    expect(sel.effectiveCount.value).toBe(119);
    expect(sel.buildPayload()).toEqual({
      select_all: true,
      filter_params: { group_id: 10, filter: 'unlocked' },
      excluded_topic_ids: [2]
    });
  });
});

describe('TopicPreview and TopicPreviewList', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.isSignedIn = true;
    mocks.dismissBatch.mockResolvedValue({ meta: { updated_count: 1 } });
    mocks.groupsFind.mockReturnValue({ id: 2, name: 'Council' });
  });

  afterEach(() => wrapper?.unmount());

  it('removes the row action menu and reveals checkboxes on avatar click', async () => {
    const t1 = makeTopic({ id: 1 });
    const t2 = makeTopic({ id: 2 });

    wrapper = mount(TopicPreviewList, {
      props: {
        topics: [t1, t2],
        total: 42,
        groupPage: true,
        filterParams: { group_id: 10, filter: 'unlocked' },
        scopeLabel: 'threads in Marketing'
      },
      global: {
        plugins: [vuetify, i18n],
        components: { TopicPreview },
        stubs
      }
    });

    expect(wrapper.find('.action-menu--btn').exists()).toBe(false);
    expect(wrapper.find('.action-dock').exists()).toBe(false);
    expect(wrapper.find('.topic-batch-bar').exists()).toBe(false);

    // Click first row avatar -> enters selection mode with checkboxes on all rows
    await wrapper.findAll('.topic-preview__prepend')[0].trigger('click');
    expect(wrapper.find('.topic-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.topic-batch-bar__count').text()).toContain('1 selected');
    expect(wrapper.findAll('.topic-preview__checkbox').length).toBe(2);

    // Select all on page -> Gmail banner appears offering all 42 threads
    await wrapper.find('.topic-batch-bar__select-all').trigger('click');
    expect(wrapper.find('.topic-batch-banner').exists()).toBe(true);
    expect(wrapper.find('.topic-batch-banner__select-all').text()).toContain('42');

    // Confirm select all 42
    await wrapper.find('.topic-batch-banner__select-all').trigger('click');
    expect(wrapper.find('.topic-batch-bar__count').text()).toContain('42 selected');

    // Clicking Move opens BatchMoveForm with select_all payload
    await wrapper.find('.topic-batch-bar__move').trigger('click');
    expect(mocks.openModal).toHaveBeenCalledWith(expect.objectContaining({
      component: 'BatchMoveForm',
      props: expect.objectContaining({
        selection: expect.objectContaining({
          count: 42,
          selectAllMatching: true,
          payload: { select_all: true, filter_params: { group_id: 10, filter: 'unlocked' } }
        })
      })
    }));
  });

  it('hides admin batch actions when any selected thread is not administrable', async () => {
    const adminTopic = makeTopic({ id: 1, adminsInclude: () => true });
    const memberTopic = makeTopic({ id: 2, adminsInclude: () => false });

    wrapper = mount(TopicPreviewList, {
      props: { topics: [adminTopic, memberTopic], total: 2, groupPage: true },
      global: { plugins: [vuetify, i18n], components: { TopicPreview }, stubs }
    });

    await wrapper.findAll('.topic-preview__prepend')[0].trigger('click');
    expect(wrapper.find('.topic-batch-bar__move').exists()).toBe(true);
    expect(wrapper.find('.topic-batch-bar__lock').exists()).toBe(true);

    // Selecting the second (non-admin) thread hides admin actions (all-or-nothing)
    await wrapper.findAll('.topic-preview__prepend')[1].trigger('click');
    expect(wrapper.find('.topic-batch-bar__move').exists()).toBe(false);
    expect(wrapper.find('.topic-batch-bar__lock').exists()).toBe(false);
    expect(wrapper.find('.topic-batch-bar__dismiss').exists()).toBe(true);
  });

  it('renders recent participants avatar group for multi-participant threads and unread/status badges', () => {
    const soloTopic = makeTopic({
      id: 1,
      itemsCount: 1,
      recentParticipants: () => [{ id: 2, name: 'Author' }],
      isMuted: () => false
    });
    const activeTopic = makeTopic({
      id: 2,
      itemsCount: 5,
      activePollsCount: 2,
      hasUnreadActivity: () => true,
      unreadItemsCount: () => 3,
      isMuted: () => true,
      recentParticipants: () => [
        { id: 3, name: 'Bob' },
        { id: 2, name: 'Author' }
      ]
    });

    wrapper = mount(TopicPreviewList, {
      props: { topics: [soloTopic, activeTopic], total: 2 },
      global: { plugins: [vuetify, i18n], components: { TopicPreview }, stubs }
    });

    const rows = wrapper.findAll('.topic-preview');
    expect(rows[0].find('.topic-preview__items-count').text()).toBe('1 item');
    expect(rows[0].find('.topic-preview__participants').exists()).toBe(false);
    expect(rows[0].find('.topic-preview__title').classes()).toContain('topic-preview__title--unread');
    expect(rows[0].find('.topic-preview__unread-count').exists()).toBe(false);

    expect(rows[1].find('.topic-preview__items-count').text()).toBe('5 items');
    expect(rows[1].find('.topic-preview__participants').exists()).toBe(true);
    expect(rows[1].find('.topic-preview__unread-count').text()).toContain('3 unread');
    expect(rows[1].find('.topic-preview__status-pill').exists()).toBe(true);
    expect(rows[1].find('.topic-preview__muted-icon').exists()).toBe(true);
  });

  it('shows direct thread members cleanly for solo, 1:1, 2-person, and 3+ person direct threads', () => {
    const kaitlin = { id: 1, name: 'Kaitlin' };
    const delia = { id: 2, name: 'Delia Smith' };
    const sam = { id: 3, name: 'Sam Jones' };
    const alex = { id: 4, name: 'Alex Lee' };
    const pat = { id: 5, name: 'Pat Kim' };

    const makeDirectTopic = (overrides) => makeTopic({
      groupId: null,
      itemsCount: 1,
      author: () => kaitlin,
      group: () => ({ id: null, name: 'Direct', isNullGroup: true }),
      recentParticipants: () => [kaitlin],
      ...overrides
    });

    const soloDirect = makeDirectTopic({
      id: 10,
      directMemberIds: [1],
      directMembersCount: 1,
      otherDirectMembers: () => [],
      otherDirectMembersCount: () => 0
    });
    const oneToOne = makeDirectTopic({
      id: 11,
      directMemberIds: [1, 2],
      directMembersCount: 2,
      otherDirectMembers: () => [delia],
      otherDirectMembersCount: () => 1
    });
    const twoOthers = makeDirectTopic({
      id: 12,
      directMemberIds: [1, 2, 3],
      directMembersCount: 3,
      otherDirectMembers: () => [delia, sam],
      otherDirectMembersCount: () => 2
    });
    const sixOthers = makeDirectTopic({
      id: 13,
      directMemberIds: [1, 2, 3, 4, 5],
      directMembersCount: 7,
      otherDirectMembers: () => [delia, sam, alex, pat],
      otherDirectMembersCount: () => 6
    });

    wrapper = mount(TopicPreviewList, {
      props: { topics: [soloDirect, oneToOne, twoOthers, sixOthers], total: 4, showGroupName: false },
      global: { plugins: [vuetify, i18n], components: { TopicPreview }, stubs }
    });

    const rows = wrapper.findAll('.topic-preview');

    // Solo direct thread: "Only you", no right-hand avatar group
    expect(rows[0].find('.topic-preview__direct-members').text()).toBe('Only you');
    expect(rows[0].find('.topic-preview__direct-members').classes()).not.toContain('d-sm-none');
    expect(rows[0].find('.topic-preview__participants').exists()).toBe(false);

    // 1:1 direct thread: author avatar stays on the left, Delia's name in subtitle, Delia's avatar on the right
    expect(rows[1].find('.topic-preview__avatar-wrap .v-avatar').attributes('title')).toBe('Kaitlin');
    expect(rows[1].find('.topic-preview__direct-members').text()).toBe('Delia Smith');
    expect(rows[1].find('.topic-preview__direct-members').classes()).not.toContain('d-sm-none');
    const oneToOneGroup = rows[1].findComponent({ name: 'VAvatarGroup' });
    expect(oneToOneGroup.exists()).toBe(true);
    expect(oneToOneGroup.props('items')).toEqual([{ id: 2 }]);
    expect(oneToOneGroup.props('overflowText')).toBe('');

    // 2 other members: author avatar on left, both names in subtitle, right-hand avatar group with both
    expect(rows[2].find('.topic-preview__avatar-wrap .v-avatar').attributes('title')).toBe('Kaitlin');
    expect(rows[2].find('.topic-preview__direct-members').text()).toBe('Delia Smith, Sam Jones');
    expect(rows[2].find('.topic-preview__direct-members').classes()).not.toContain('d-sm-none');
    const twoGroup = rows[2].findComponent({ name: 'VAvatarGroup' });
    expect(twoGroup.exists()).toBe(true);
    expect(twoGroup.props('items')).toEqual([{ id: 2 }, { id: 3 }]);
    expect(twoGroup.props('overflowText')).toBe('');

    // 6 other members: mobile-only text summary in subtitle, desktop avatar group with +2 overflow
    expect(rows[3].find('.topic-preview__direct-members').text()).toBe('Delia Smith, Sam Jones +4');
    expect(rows[3].find('.topic-preview__direct-members').classes()).toContain('d-sm-none');
    const sixGroup = rows[3].findComponent({ name: 'VAvatarGroup' });
    expect(sixGroup.exists()).toBe(true);
    expect(sixGroup.props('items')).toEqual([{ id: 2 }, { id: 3 }, { id: 4 }, { id: 5 }]);
    expect(sixGroup.props('overflowText')).toBe('+2');
  });

  it('keeps Direct first when showGroupName is true on aggregate lists', () => {
    const delia = { id: 2, name: 'Delia Smith' };
    const oneToOne = makeTopic({
      id: 20,
      groupId: null,
      itemsCount: 1,
      group: () => ({ id: null, name: 'Direct', isNullGroup: true }),
      directMemberIds: [1, 2],
      directMembersCount: 2,
      otherDirectMembers: () => [delia],
      otherDirectMembersCount: () => 1
    });

    wrapper = mount(TopicPreviewList, {
      props: { topics: [oneToOne], total: 1, showGroupName: true },
      global: { plugins: [vuetify, i18n], components: { TopicPreview }, stubs }
    });

    const row = wrapper.find('.topic-preview');
    expect(row.find('.topic-preview__group-name').text()).toBe('Direct');
    expect(row.find('.topic-preview__direct-members').text()).toBe('Delia Smith');
  });

  it('shows a Vote chip and closing time in the meta row for standalone polls that need a vote', () => {
    const makePollTopicable = (overrides = {}) => ({
      id: 1,
      title: 'Standalone poll',
      authorId: 2,
      pollType: 'poll',
      closingAt: new Date('2027-01-01T00:00:00Z'),
      closedAt: null,
      isOpened: () => true,
      isVotable: () => true,
      isScheduled: () => false,
      isDraft: () => false,
      pieSlices: () => [],
      myStance: () => null,
      iCanVote: () => true,
      iHaveVoted: () => false,
      ...overrides
    });
    const unvotedPollTopic = makeTopic({
      id: 1,
      topicableType: 'Poll',
      isUnread: () => false,
      topicable: () => makePollTopicable({ id: 1, iHaveVoted: () => false })
    });
    const votedPollTopic = makeTopic({
      id: 2,
      topicableType: 'Poll',
      isUnread: () => false,
      topicable: () => makePollTopicable({ id: 2, title: 'Voted poll', iHaveVoted: () => true })
    });

    wrapper = mount(TopicPreviewList, {
      props: { topics: [unvotedPollTopic, votedPollTopic], total: 2 },
      global: { plugins: [vuetify, i18n], components: { TopicPreview }, stubs }
    });

    const rows = wrapper.findAll('.topic-preview');
    expect(rows[0].find('.topic-preview__needs-vote').text()).toContain('Vote');
    expect(rows[0].find('.topic-preview__poll-closing').exists()).toBe(true);
    expect(rows[1].find('.topic-preview__needs-vote').exists()).toBe(false);
  });

  it('supports toggling selection mode externally via v-model:selecting', async () => {
    const t1 = makeTopic({ id: 1 });
    const t2 = makeTopic({ id: 2 });

    wrapper = mount(TopicPreviewList, {
      props: { topics: [t1, t2], total: 2, groupPage: true, selecting: true },
      global: { plugins: [vuetify, i18n], components: { TopicPreview }, stubs }
    });

    expect(wrapper.find('.topic-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.topic-batch-bar__count').text()).toContain('0 selected');
    expect(wrapper.find('.topic-batch-bar__dismiss').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.topic-batch-bar__pin').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.topic-batch-bar__discard').attributes('disabled')).toBeDefined();
    expect(wrapper.findAll('.topic-preview__checkbox').length).toBe(2);

    // Clicking anywhere on a row while selecting toggles its selection instead of navigating
    const rows = wrapper.findAll('.topic-preview');
    expect(rows[0].attributes('href')).toBeUndefined();
    await rows[0].trigger('click');
    expect(wrapper.find('.topic-batch-bar__count').text()).toContain('1 selected');
    expect(wrapper.find('.topic-batch-bar__dismiss').attributes('disabled')).toBeUndefined();

    await wrapper.find('.topic-batch-bar__clear').trigger('click');
    expect(wrapper.emitted('update:selecting')?.at(-1)).toEqual([false]);
  });
});

describe('BatchTagsDialog and BatchMoveForm', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.updateTagsBatch.mockResolvedValue({ meta: { updated_count: 2 } });
    mocks.moveAccessBatch.mockResolvedValue({
      topics_count: 2,
      members_losing_access_count: 4,
      can_retain_members_as_guests: true,
      anonymous_poll_topics_count: 0,
      private_to_public_count: 2
    });
    mocks.moveBatch.mockResolvedValue({ meta: { updated_count: 2 } });
    mocks.groupsFind.mockReturnValue({ id: 2, name: 'Council' });
  });

  afterEach(() => wrapper?.unmount());

  it('BatchTagsDialog computes tri-state checkboxes and submits explicit add/remove deltas', async () => {
    const t1 = makeTopic({ id: 1, tags: ['Urgent', 'Policy'] });
    const t2 = makeTopic({ id: 2, tags: ['Urgent'] });

    wrapper = mount(BatchTagsDialog, {
      props: {
        selection: {
          payload: { topic_ids: [1, 2] },
          count: 2,
          topics: [t1, t2],
          selectAllMatching: false,
          scopeLabel: 'threads in Marketing'
        }
      },
      global: { plugins: [vuetify, i18n], stubs }
    });

    const items = wrapper.findAll('.batch-tags-dialog__tag');
    // Alphabetical: Finance (none), Policy (some/indeterminate), Urgent (all)
    const checkboxes = wrapper.findAllComponents({ name: 'VCheckboxBtn' });
    expect(checkboxes[0].props('indeterminate')).toBe(false);
    expect(checkboxes[0].props('modelValue')).toBe(false);
    expect(checkboxes[1].props('indeterminate')).toBe(true);
    expect(checkboxes[2].props('modelValue')).toBe(true);

    // Click Finance (none -> add), click Urgent (all -> remove)
    await items[0].trigger('click');
    await items[2].trigger('click');
    await wrapper.find('.batch-tags-dialog__apply').trigger('click');
    await flushPromises();

    expect(mocks.updateTagsBatch).toHaveBeenCalledWith({
      topic_ids: [1, 2],
      add_tags: ['Finance'],
      remove_tags: ['Urgent']
    });
  });

  it('BatchMoveForm previews move_access and submits batch move', async () => {
    wrapper = mount(BatchMoveForm, {
      props: {
        selection: {
          payload: { select_all: true, filter_params: { group_id: 10 } },
          count: 50,
          topics: [makeTopic({ id: 1 })],
          selectAllMatching: true,
          scopeLabel: 'threads in Marketing',
          sameGroupId: 10
        }
      },
      global: { plugins: [vuetify, i18n], stubs }
    });

    wrapper.findComponent('.batch-move-form__group-dropdown').vm.$emit('update:modelValue', 2);
    await flushPromises();

    expect(mocks.moveAccessBatch).toHaveBeenCalledWith({
      select_all: true,
      filter_params: { group_id: 10 },
      group_id: 2
    });
    expect(wrapper.find('.batch-move-form__access-warning').exists()).toBe(true);
    expect(wrapper.find('.batch-move-form__privacy-warning').exists()).toBe(true);

    await wrapper.find('.batch-move-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.moveBatch).toHaveBeenCalledWith({
      select_all: true,
      filter_params: { group_id: 10 },
      group_id: 2,
      retain_members_as_guests: false
    });
  });
});
