import { reactive } from 'vue';
import { flushPromises, shallowMount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  postMember: vi.fn(),
  patch: vi.fn(),
  fetch: vi.fn(),
  fetchById: vi.fn(),
  success: vi.fn(),
  fromServer: vi.fn(),
  emit: vi.fn(),
  remindPerform: vi.fn(),
  remindCanPerform: vi.fn(() => true)
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    remote: { patch: mocks.patch, fetch: mocks.fetch },
    polls: { remote: { postMember: mocks.postMember, fetchById: mocks.fetchById } }
  }
}));
vi.mock('@/shared/services/flash', () => ({ default: { success: mocks.success, fromServer: mocks.fromServer } }));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: mocks.emit } }));
vi.mock('@/shared/services/poll_service', () => ({
  default: {
    actions: () => ({
      remind_poll: { canPerform: mocks.remindCanPerform, perform: mocks.remindPerform }
    })
  }
}));
vi.mock('@/shared/helpers/format_time', () => ({ exact: value => String(value) }));
vi.mock('vue-i18n', async importOriginal => ({
  ...await importOriginal(),
  useI18n: () => ({ t: (key, args) => (args?.notified != null ? `${key}:${args.notified}` : key) })
}));

import PollScheduleModal from '@/components/poll/common/schedule_modal.vue';

function buildPoll(overrides = {}) {
  return reactive({
    id: 42,
    key: 'poll-key-42',
    pollType: 'proposal',
    anonymous: false,
    weightedVoting: false,
    openedAt: null,
    openingAt: null,
    closingAt: null,
    closedAt: null,
    defaultDurationInDays: 7,
    voteCountEligible: 12,
    notifyOnOpen: true,
    notifyOnClosingSoon: 'voters_uncast',
    translatedPollType: () => 'proposal',
    translatedPollTypeCaps: () => 'Proposal',
    reopen: vi.fn(() => Promise.resolve()),
    ...overrides
  });
}

function mountModal(poll, extraProps = {}) {
  return shallowMount(PollScheduleModal, {
    props: { poll, ...extraProps },
    global: {
      stubs: {
        'v-card': { template: '<div class="poll-schedule-modal"><slot /></div>' },
        'v-card-text': { template: '<div><slot /></div>' },
        'v-card-actions': { template: '<div><slot /></div>' },
        'v-alert': { template: '<div class="v-alert-stub"><slot /></div>' },
        'v-btn': { props: ['disabled'], template: '<button :disabled="disabled"><slot /></button>' },
        'v-checkbox': true,
        'v-textarea': true,
        'v-select': true,
        'v-radio': true,
        'v-radio-group': true,
        'v-divider': true,
        'v-spacer': true,
        'help-btn': true,
        'dismiss-modal-button': true,
        'poll-common-wizard-steps': true,
        'poll-common-opening-at-field': true,
        'poll-common-closing-at-field': true
      }
    }
  });
}

describe('PollScheduleModal', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.postMember.mockResolvedValue({});
    mocks.patch.mockResolvedValue({});
    mocks.fetch.mockResolvedValue({ count: 8 });
    mocks.fetchById.mockResolvedValue({});
  });

  it('opens a draft poll immediately with closing_at, notifications, and chatbot ids', async () => {
    const poll = buildPoll({ anonymous: true, weightedVoting: true, anonymousVoterEligible: true });
    const wrapper = mountModal(poll, { wizard: true, recipientChatbotIds: [9] });
    const state = wrapper.vm.$.setupState;
    state.message = 'Please cast your vote';

    // 12 eligible - 1 actor + 1 chatbot = 12 notifications
    expect(wrapper.find('.poll-schedule-modal__notification-count').text()).toBe('announcement.form.multiple_notifications:12');

    await wrapper.find('.poll-schedule-modal__submit').trigger('click');
    await flushPromises();

    expect(mocks.postMember).toHaveBeenCalledWith('poll-key-42', 'open', expect.objectContaining({
      closing_at: state.scheduleState.closingAt,
      notify_recipients: true,
      recipient_message: 'Please cast your vote',
      recipient_chatbot_ids: [9]
    }));
    expect(mocks.success).toHaveBeenCalledWith('poll_common_form.voting_opened');
    expect(mocks.emit).toHaveBeenCalledWith('closeModal');
  });

  it('schedules a draft poll when schedule mode is selected', async () => {
    const poll = buildPoll();
    const wrapper = mountModal(poll, { wizard: true });
    const state = wrapper.vm.$.setupState;
    state.openMode = 'schedule';
    state.scheduleState.openingAt = new Date('2026-12-26T10:00:00Z');
    state.notifyOnOpen = false;
    await flushPromises();

    await wrapper.find('.poll-schedule-modal__submit').trigger('click');
    await flushPromises();

    expect(mocks.postMember).toHaveBeenCalledWith('poll-key-42', 'open', expect.objectContaining({
      opening_at: state.scheduleState.openingAt,
      closing_at: state.scheduleState.closingAt,
      notify_on_open: false
    }));
    expect(mocks.success).toHaveBeenCalledWith('poll_common_form.voting_scheduled');
  });

  it('returns to Manage voters when Back is clicked in wizard mode', async () => {
    const poll = buildPoll();
    const wrapper = mountModal(poll, { wizard: true });

    await wrapper.find('.poll-schedule-modal__back').trigger('click');

    expect(mocks.emit).toHaveBeenCalledWith('openModal', expect.objectContaining({
      component: 'PollMembers',
      props: { poll, wizard: true }
    }));
  });

  it('updates closing_at on an already-open poll', async () => {
    const poll = buildPoll({
      openedAt: '2026-12-20T00:00:00Z',
      closingAt: '2026-12-27T00:00:00Z'
    });
    const wrapper = mountModal(poll);
    const state = wrapper.vm.$.setupState;

    await wrapper.find('.poll-schedule-modal__submit').trigger('click');
    await flushPromises();

    expect(mocks.patch).toHaveBeenCalledWith('polls/42', {
      poll: {
        closing_at: state.scheduleState.closingAt
      }
    });
    expect(mocks.fetchById).toHaveBeenCalledWith(42);
    expect(mocks.success).toHaveBeenCalledWith('poll_common_form.poll_type_updated', { poll_type: 'Proposal' });
  });

  it('reopens a closed poll and launches Remind voters', async () => {
    const poll = buildPoll({
      openedAt: '2026-12-10T00:00:00Z',
      closedAt: '2026-12-17T00:00:00Z'
    });
    const wrapper = mountModal(poll);

    await wrapper.find('.poll-schedule-modal__submit').trigger('click');
    await flushPromises();

    expect(poll.reopen).toHaveBeenCalled();
    expect(mocks.success).toHaveBeenCalledWith('poll_common_reopen_form.success', { poll_type: 'proposal' });
    expect(mocks.remindPerform).toHaveBeenCalled();
  });

  it('emits submit payload for a new unsaved poll in inline wizard mode (open now, schedule, draft)', async () => {
    const poll = buildPoll({ id: null, key: null });
    const wrapper = mountModal(poll, { inline: true, wizard: true, hasVoters: true });
    const state = wrapper.vm.$.setupState;
    state.message = 'Welcome voters';

    await wrapper.find('.poll-schedule-modal__submit').trigger('click');
    expect(wrapper.emitted('submit')[0][0]).toEqual({
      openMode: 'now',
      openingAt: null,
      closingAt: state.scheduleState.closingAt,
      notifyRecipients: true,
      notifyOnOpen: true,
      message: 'Welcome voters'
    });
    expect(mocks.postMember).not.toHaveBeenCalled();

    state.openMode = 'draft';
    await flushPromises();
    await wrapper.find('.poll-schedule-modal__submit').trigger('click');
    expect(wrapper.emitted('submit')[1][0]).toEqual({
      openMode: 'draft',
      openingAt: null,
      closingAt: null,
      notifyRecipients: true,
      notifyOnOpen: true,
      message: 'Welcome voters'
    });

    await wrapper.find('.poll-schedule-modal__back').trigger('click');
    expect(wrapper.emitted('back')).toHaveLength(1);
  });

  it('defaults a new poll with no voters to draft mode and switches back to now once voters are added', async () => {
    const poll = buildPoll({ id: null, key: null });
    const wrapper = mountModal(poll, { inline: true, wizard: true, hasVoters: false });
    const state = wrapper.vm.$.setupState;

    expect(state.openMode).toBe('draft');
    expect(wrapper.find('.poll-schedule-modal__submit').attributes('disabled')).toBeUndefined();

    await wrapper.setProps({ hasVoters: true });
    await flushPromises();
    expect(state.openMode).toBe('now');
  });
});
