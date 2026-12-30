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
  isSignedIn: true,
  user: { id: 1 },
  openModal: vi.fn(),
  remindPreviewBatch: vi.fn(),
  remindBatch: vi.fn(),
  closeBatch: vi.fn(),
  discardBatch: vi.fn(),
  emit: vi.fn(),
  on: vi.fn(),
  off: vi.fn()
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
vi.mock('@/shared/helpers/open_modal', () => ({ default: mocks.openModal }));
vi.mock('@/shared/services/lmo_url_service', () => ({ default: { route: ({ model }) => `/p/${model.id}` } }));
vi.mock('@/shared/services/poll_service', () => ({
  default: {
    remindPreviewBatch: mocks.remindPreviewBatch,
    remindBatch: mocks.remindBatch,
    closeBatch: mocks.closeBatch,
    discardBatch: mocks.discardBatch
  }
}));

import PollCommonPreview from '@/components/poll/common/preview.vue';
import PollPreviewList from '@/components/poll/preview_list.vue';
import BatchPollRemindForm from '@/components/poll/batch_remind_form.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

function makePoll(overrides = {}) {
  const id = overrides.id || 1;
  const closedAt = overrides.closedAt ?? null;
  const discardedAt = overrides.discardedAt ?? null;
  const isAdmin = overrides.isAdmin ?? true;
  const group = {
    id: 10,
    name: 'Igalia',
    fullName: 'Igalia',
    isEnabled: () => true,
    adminsOrModeratorsInclude: () => isAdmin,
    membersCanAnnounce: false
  };
  return {
    id,
    title: `Poll ${id}`,
    groupId: 10,
    topicId: 100 + id,
    authorId: 2,
    anonymous: false,
    closedAt,
    discardedAt,
    specifiedVotersOnly: false,
    authorName: () => 'Author',
    group: () => group,
    topic: () => ({ id: 100 + id, lockedAt: null, tags: [] }),
    isOpened: () => !closedAt && !discardedAt,
    isVotable: () => !closedAt && !discardedAt,
    isScheduled: () => false,
    isDraft: () => false,
    closingAt: new Date('2027-01-01T00:00:00Z'),
    iCanVote: () => true,
    iHaveVoted: () => false,
    adminsInclude: () => isAdmin,
    membersInclude: () => true,
    pollType: 'poll',
    pieSlices: () => [],
    myStance: () => null,
    ...overrides
  };
}

const stubs = {
  PlainText: { props: ['model', 'field'], template: '<span>{{ model[field] }}</span>' },
  TagsDisplay: true,
  Space: true,
  CommonIcon: true,
  DismissModalButton: true,
  'poll-common-icon-panel': true,
  PollCommonIconPanel: true,
  PollCommonClosingAt: true
};

describe('PollCommonPreview and PollPreviewList', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.isSignedIn = true;
    mocks.closeBatch.mockResolvedValue({ meta: { updated_count: 1 } });
    mocks.discardBatch.mockResolvedValue({ meta: { updated_count: 1 } });
  });

  afterEach(() => wrapper?.unmount());

  it('reveals checkboxes on icon click, supports Gmail select-all, and opens BatchPollRemindForm', async () => {
    const p1 = makePoll({ id: 1 });
    const p2 = makePoll({ id: 2 });

    wrapper = mount(PollPreviewList, {
      props: {
        polls: [p1, p2],
        total: 18,
        filterParams: { group_id: 10, status: 'active' },
        scopeLabel: 'polls in Igalia'
      },
      global: {
        plugins: [vuetify, i18n],
        components: { PollCommonPreview },
        stubs
      }
    });

    expect(wrapper.find('.poll-batch-bar').exists()).toBe(false);

    await wrapper.findAll('.poll-common-preview__prepend')[0].trigger('click');
    expect(wrapper.find('.poll-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.poll-batch-bar__count').text()).toContain('1 selected');
    expect(wrapper.findAll('.poll-common-preview__checkbox').length).toBe(2);

    // Select all on page -> Gmail banner appears for all 18 polls
    await wrapper.find('.poll-batch-bar__select-all').trigger('click');
    expect(wrapper.find('.poll-batch-banner').exists()).toBe(true);
    expect(wrapper.find('.poll-batch-banner__select-all').text()).toContain('18');

    // Confirm select all 18
    await wrapper.find('.poll-batch-banner__select-all').trigger('click');
    expect(wrapper.find('.poll-batch-bar__count').text()).toContain('18 selected');

    // Click Remind -> opens BatchPollRemindForm with select_all payload
    await wrapper.find('.poll-batch-bar__remind').trigger('click');
    expect(mocks.openModal).toHaveBeenCalledWith(expect.objectContaining({
      component: 'BatchPollRemindForm',
      props: expect.objectContaining({
        selection: expect.objectContaining({
          count: 18,
          selectAllMatching: true,
          payload: { select_all: true, filter_params: { group_id: 10, status: 'active' } }
        })
      })
    }));
  });

  it('enforces all-or-nothing action visibility across open, closed, and non-manageable polls', async () => {
    const openPoll = makePoll({ id: 1 });
    const closedPoll = makePoll({ id: 2, closedAt: new Date('2026-12-01T00:00:00Z') });
    const foreignPoll = makePoll({ id: 3, isAdmin: false });

    wrapper = mount(PollPreviewList, {
      props: { polls: [openPoll, closedPoll, foreignPoll], total: 3 },
      global: { plugins: [vuetify, i18n], components: { PollCommonPreview }, stubs }
    });

    await wrapper.findAll('.poll-common-preview__prepend')[0].trigger('click');
    expect(wrapper.find('.poll-batch-bar__remind').exists()).toBe(true);
    expect(wrapper.find('.poll-batch-bar__close').exists()).toBe(true);
    expect(wrapper.find('.poll-batch-bar__discard').exists()).toBe(true);

    // Adding a closed poll hides Remind and Close, keeps Delete
    await wrapper.findAll('.poll-common-preview__prepend')[1].trigger('click');
    expect(wrapper.find('.poll-batch-bar__remind').exists()).toBe(false);
    expect(wrapper.find('.poll-batch-bar__close').exists()).toBe(false);
    expect(wrapper.find('.poll-batch-bar__discard').exists()).toBe(true);

    // Adding a non-manageable poll hides Delete too
    await wrapper.findAll('.poll-common-preview__prepend')[2].trigger('click');
    expect(wrapper.find('.poll-batch-bar__discard').exists()).toBe(false);
  });

  it('opens ConfirmModal and submits batch close and delete', async () => {
    const p1 = makePoll({ id: 1 });

    wrapper = mount(PollPreviewList, {
      props: { polls: [p1], total: 1 },
      global: { plugins: [vuetify, i18n], components: { PollCommonPreview }, stubs }
    });

    await wrapper.find('.poll-common-preview__prepend').trigger('click');

    await wrapper.find('.poll-batch-bar__close').trigger('click');
    let confirmCall = mocks.openModal.mock.calls.at(-1)[0];
    expect(confirmCall.component).toBe('ConfirmModal');
    await confirmCall.props.confirm.submit();
    expect(mocks.closeBatch).toHaveBeenCalledWith(
      { poll_ids: [1] },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );

    await wrapper.find('.poll-batch-bar__discard').trigger('click');
    confirmCall = mocks.openModal.mock.calls.at(-1)[0];
    expect(confirmCall.component).toBe('ConfirmModal');
    await confirmCall.props.confirm.submit();
    expect(mocks.discardBatch).toHaveBeenCalledWith(
      { poll_ids: [1] },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });

  it('shows a Vote chip only for polls that need a vote', () => {
    const unvoted = makePoll({ id: 1, iCanVote: () => true, iHaveVoted: () => false });
    const voted = makePoll({ id: 2, iCanVote: () => true, iHaveVoted: () => true });

    wrapper = mount(PollPreviewList, {
      props: { polls: [unvoted, voted], total: 2 },
      global: { plugins: [vuetify, i18n], components: { PollCommonPreview }, stubs }
    });

    const rows = wrapper.findAll('.poll-common-preview');
    expect(rows[0].find('.poll-common-preview__needs-vote').text()).toContain('Vote');
    expect(rows[1].find('.poll-common-preview__needs-vote').exists()).toBe(false);
  });

  it('supports toggling selection mode externally via v-model:selecting', async () => {
    const p1 = makePoll({ id: 1 });
    const p2 = makePoll({ id: 2 });

    wrapper = mount(PollPreviewList, {
      props: { polls: [p1, p2], total: 2, selecting: true },
      global: { plugins: [vuetify, i18n], components: { PollCommonPreview }, stubs }
    });

    expect(wrapper.find('.poll-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.poll-batch-bar__count').text()).toContain('0 selected');
    expect(wrapper.find('.poll-batch-bar__remind').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.poll-batch-bar__close').attributes('disabled')).toBeDefined();
    expect(wrapper.find('.poll-batch-bar__discard').attributes('disabled')).toBeDefined();
    expect(wrapper.findAll('.poll-common-preview__checkbox').length).toBe(2);

    const rows = wrapper.findAll('.poll-common-preview');
    expect(rows[0].attributes('href')).toBeUndefined();
    await rows[0].trigger('click');
    expect(wrapper.find('.poll-batch-bar__count').text()).toContain('1 selected');
    expect(wrapper.find('.poll-batch-bar__remind').attributes('disabled')).toBeUndefined();

    await wrapper.find('.poll-batch-bar__clear').trigger('click');
    expect(wrapper.emitted('update:selecting')?.at(-1)).toEqual([false]);
  });
});

describe('BatchPollRemindForm', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.remindBatch.mockResolvedValue({ meta: { updated_count: 2, recipients_count: 5 } });
  });

  afterEach(() => wrapper?.unmount());

  it('previews counts, defaults to uncast voters, and submits reminder batch', async () => {
    mocks.remindPreviewBatch.mockResolvedValue({
      polls_count: 2,
      anonymous_polls_count: 0,
      inactive_polls_count: 0,
      voters_count: 12,
      uncast_voters_count: 5
    });
    const onReminded = vi.fn();

    wrapper = mount(BatchPollRemindForm, {
      props: {
        selection: {
          payload: { poll_ids: [1, 2] },
          count: 2,
          items: [makePoll({ id: 1 }), makePoll({ id: 2 })],
          selectAllMatching: false,
          scopeLabel: 'polls in Igalia'
        },
        onReminded
      },
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(mocks.remindPreviewBatch).toHaveBeenCalledWith({ poll_ids: [1, 2] });
    expect(wrapper.find('.batch-poll-remind-form__audience-uncast').text()).toContain('5');
    expect(wrapper.find('.batch-poll-remind-form__audience-all').text()).toContain('12');
    expect(wrapper.find('.batch-poll-remind-form__anonymous-note').exists()).toBe(false);

    const textarea = wrapper.find('textarea');
    await textarea.setValue('Please vote before Friday');
    await wrapper.find('.batch-poll-remind-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.remindBatch).toHaveBeenCalledWith({
      poll_ids: [1, 2],
      recipient_audience: 'voters_uncast',
      recipient_message: 'Please vote before Friday'
    });
    expect(onReminded).toHaveBeenCalled();
    expect(mocks.emit).toHaveBeenCalledWith('closeModal');
  });

  it('disables uncast option and auto-selects all voters when any selected poll is anonymous', async () => {
    mocks.remindPreviewBatch.mockResolvedValue({
      polls_count: 2,
      anonymous_polls_count: 1,
      inactive_polls_count: 0,
      voters_count: 9,
      uncast_voters_count: null
    });

    wrapper = mount(BatchPollRemindForm, {
      props: {
        selection: {
          payload: { poll_ids: [1, 2] },
          count: 2,
          items: [makePoll({ id: 1 }), makePoll({ id: 2, anonymous: true })],
          selectAllMatching: false,
          scopeLabel: 'polls in Igalia'
        }
      },
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.batch-poll-remind-form__anonymous-note').exists()).toBe(true);
    const uncastRadio = wrapper.findComponent('.batch-poll-remind-form__audience-uncast');
    expect(uncastRadio.props('disabled')).toBe(true);

    await wrapper.find('.batch-poll-remind-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.remindBatch).toHaveBeenCalledWith({
      poll_ids: [1, 2],
      recipient_audience: 'voters',
      recipient_message: ''
    });
  });

  it('blocks submission when select-all preview includes inactive polls', async () => {
    mocks.remindPreviewBatch.mockResolvedValue({
      polls_count: 5,
      anonymous_polls_count: 0,
      inactive_polls_count: 2,
      voters_count: 10,
      uncast_voters_count: 4
    });

    wrapper = mount(BatchPollRemindForm, {
      props: {
        selection: {
          payload: { select_all: true, filter_params: { group_id: 10 } },
          count: 5,
          items: [makePoll({ id: 1 })],
          selectAllMatching: true,
          scopeLabel: 'polls in Igalia'
        }
      },
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.batch-poll-remind-form__inactive-warning').exists()).toBe(true);
    expect(wrapper.find('.batch-poll-remind-form__submit').attributes('disabled')).toBeDefined();
  });
});
