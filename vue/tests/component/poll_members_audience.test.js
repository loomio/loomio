import { reactive } from 'vue';
import { flushPromises, shallowMount } from '@vue/test-utils';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  fetch: vi.fn(),
  post: vi.fn(),
  patch: vi.fn(),
  fetchById: vi.fn(),
  postMember: vi.fn(),
  findTemplate: vi.fn(),
  success: vi.fn(),
  fromServer: vi.fn(),
  emit: vi.fn(),
  canAddVoters: vi.fn(() => true)
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    fetch: mocks.fetch,
    remote: {post: mocks.post, patch: mocks.patch},
    polls: {remote: {fetchById: mocks.fetchById, postMember: mocks.postMember}},
    pollTemplates: {findOrFetchByKeyOrId: mocks.findTemplate},
    users: {findById: () => null},
    stances: {build: attrs => attrs}
  }
}));
vi.mock('@/shared/services/flash', () => ({default: {success: mocks.success, fromServer: mocks.fromServer}}));
vi.mock('@/shared/services/session', () => ({default: {user: () => ({id: 1})}}));
vi.mock('@/shared/services/stance_service', () => ({default: {}}));
vi.mock('@/shared/services/event_bus', () => ({default: {$emit: mocks.emit, $on: vi.fn(), $off: vi.fn()}}));
vi.mock('@/shared/abilities/poll_ability', () => ({default: {
  canAddVoters: mocks.canAddVoters,
  canExportVoters: () => true
}}));
vi.mock('@/components/common/recipients_autocomplete', () => ({default: {name: 'RecipientsAutocomplete', template: '<div />'}}));
vi.mock('vue-i18n', async importOriginal => ({
  ...await importOriginal(),
  useI18n: () => ({t: key => key})
}));

import PollMembers from '@/components/poll/members.vue';
import PollCommonActionPanel from '@/components/poll/common/action_panel.vue';

function buildPoll(overrides = {}) {
  return reactive({
    id: 42,
    key: 'poll-key-42',
    groupId: 8,
    authorId: 1,
    weightedVoting: false,
    anonymous: false,
    closedAt: null,
    openingAt: null,
    openedAt: '2026-12-19T00:00:00Z',
    specifiedVotersOnly: true,
    notifyOnOpen: true,
    notifyRecipients: true,
    voteCountEligible: 0,
    pollTemplateId: 5,
    pollTemplateKey: null,
    recipientAudience: null,
    recipientUserIds: [],
    recipientEmails: [],
    recipientChatbotIds: [],
    adminsInclude: () => true,
    group: () => ({id: 8, name: 'Prachtsaal'}),
    bestNamedId: () => ({poll_id: 42}),
    pollTemplateKeyOrId() { return this.pollTemplateId || this.pollTemplateKey; },
    translatedPollType: () => 'proposal',
    isScheduled() { return Boolean(this.openingAt && !this.openedAt); },
    isDraft() { return !this.openedAt && !this.openingAt && !this.closedAt; },
    isUnopened() { return !this.openedAt && !this.closedAt; },
    isVotable() { return Boolean(this.openedAt && !this.closedAt); },
    isClosed() { return Boolean(this.closedAt); },
    myStance: () => null,
    ...overrides
  });
}

const StubRecipients = {
  name: 'RecipientsAutocomplete',
  props: ['model', 'initialRecipients', 'reset'],
  template: '<div class="stub-recipients" />',
  mounted() {
    const ids = (this.initialRecipients || []).filter(r => r.type === 'audience').map(r => r.id);
    this.model.recipientAudience = ids.length ? ids.join(',') : null;
  },
  watch: {
    reset() {
      const ids = (this.initialRecipients || []).filter(r => r.type === 'audience').map(r => r.id);
      this.model.recipientAudience = ids.length ? ids.join(',') : null;
    }
  }
};

function mountMembers(poll) {
  return shallowMount(PollMembers, {
    props: {poll},
    global: {
      stubs: {
        'v-card': {template: '<div class="poll-members-form"><slot /></div>'},
        'v-alert': {template: '<div><slot /></div>'},
        'v-btn': {props: ['disabled'], template: '<button :disabled="disabled" @click="$emit(\'click\')"><slot /></button>'},
        'v-checkbox': true,
        'v-textarea': true,
        'v-list': true,
        'v-dialog': true,
        'v-divider': true,
        'v-radio': true,
        'v-radio-group': true,
        'v-spacer': true,
        'v-pagination': true,
        'poll-common-wizard-steps': true,
        'help-btn': true,
        'dismiss-modal-button': true,
        RecipientsAutocomplete: StubRecipients
      }
    }
  });
}

describe('PollMembers voter audience prefill and controls', () => {
  beforeEach(() => {
    vi.useFakeTimers();
    vi.clearAllMocks();
    mocks.fetchById.mockResolvedValue({});
    mocks.postMember.mockResolvedValue({});
    mocks.post.mockResolvedValue({stances: [{id: 101}]});
    mocks.patch.mockResolvedValue({});
    mocks.findTemplate.mockResolvedValue({voterAudience: 'group'});
    mocks.fetch.mockImplementation(({path}) => {
      if (path === 'announcements/available_audiences') {
        return Promise.resolve({
          audiences: [
            {id: 'group-8', kind: 'group', name: 'Prachtsaal', size: 17},
            {id: 'delegates-8', kind: 'delegates', name: 'Prachtsaal', size: 5}
          ]
        });
      }
      return Promise.resolve({
        users: [],
        meta: {total: 0, guest_ids: [], group_admin_ids: [], topic_admin_ids: []}
      });
    });
  });

  afterEach(() => vi.useRealTimers());

  it('prefills delegates from template without showing the new-members toggle', async () => {
    mocks.findTemplate.mockResolvedValue({voterAudience: 'delegates'});
    const poll = buildPoll();
    const wrapper = mountMembers(poll);
    vi.advanceTimersByTime(300);
    await flushPromises();

    expect(wrapper.vm.$.setupState.initialRecipients).toEqual([
      expect.objectContaining({id: 'delegates-8', kind: 'delegates', size: 5})
    ]);
    expect(poll.recipientAudience).toBe('delegates-8');
    expect(wrapper.find('.poll-members-form__issue-to-new-members').exists()).toBe(false);

    await wrapper.find('.poll-members-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.post).toHaveBeenCalledWith('announcements', expect.objectContaining({
      poll_id: 42,
      recipient_audience: 'delegates-8',
      include_actor: true,
      notify_recipients: true,
      issue_votes_to_new_members: false
    }));
    expect(poll.specifiedVotersOnly).toBe(true);
    expect(mocks.fetchById).toHaveBeenCalledWith(42);
  });

  it('shows a helpful hint when a delegates template has no delegates in the group', async () => {
    mocks.findTemplate.mockResolvedValue({voterAudience: 'delegates'});
    mocks.fetch.mockImplementation(({path}) => {
      if (path === 'announcements/available_audiences') {
        return Promise.resolve({audiences: [{id: 'group-8', kind: 'group', name: 'Prachtsaal', size: 17}]});
      }
      return Promise.resolve({users: [], meta: {total: 0, guest_ids: [], group_admin_ids: [], topic_admin_ids: []}});
    });

    const wrapper = mountMembers(buildPoll());
    vi.advanceTimersByTime(300);
    await flushPromises();

    expect(wrapper.vm.$.setupState.initialRecipients).toEqual([]);
    expect(wrapper.find('.poll-members-form__no-delegates-hint').exists()).toBe(true);
  });

  it('prefills own group and enables issuing votes to new members by default', async () => {
    const poll = buildPoll();
    const wrapper = mountMembers(poll);
    vi.advanceTimersByTime(300);
    await flushPromises();

    expect(poll.recipientAudience).toBe('group-8');
    expect(wrapper.find('.poll-members-form__issue-to-new-members').exists()).toBe(true);

    await wrapper.find('.poll-members-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.post).toHaveBeenCalledWith('announcements', expect.objectContaining({
      recipient_audience: 'group-8',
      issue_votes_to_new_members: true
    }));
    expect(poll.specifiedVotersOnly).toBe(false);
    expect(wrapper.vm.$.setupState.initialRecipients).toEqual([]);
    expect(wrapper.find('.poll-members-form__auto-issue-toggle').exists()).toBe(true);
  });

  it('leaves recipients empty when template voter audience is none', async () => {
    mocks.findTemplate.mockResolvedValue({voterAudience: 'none'});
    const poll = buildPoll();
    const wrapper = mountMembers(poll);
    vi.advanceTimersByTime(300);
    await flushPromises();

    expect(wrapper.vm.$.setupState.initialRecipients).toEqual([]);
    expect(poll.recipientAudience).toBeNull();
  });

  it('adds voters silently on unopened polls without immediate notifications or wizard footer', async () => {
    const poll = buildPoll({openedAt: null, openingAt: '2026-12-25T00:00:00Z'});
    const wrapper = mountMembers(poll);
    vi.advanceTimersByTime(300);
    await flushPromises();

    expect(poll.notifyRecipients).toBe(false);
    expect(wrapper.find('.poll-members-form__notify-invitees').exists()).toBe(false);
    expect(wrapper.find('.poll-members-form__wizard-footer').exists()).toBe(false);
    await wrapper.find('.poll-members-form__submit').trigger('click');
    await flushPromises();

    expect(mocks.post).toHaveBeenCalledWith('announcements', expect.objectContaining({
      notify_recipients: false
    }));
  });

  it('shows a Manage voters prompt on the action panel when an open poll has zero voters', () => {
    const poll = buildPoll({voteCountEligible: 0});
    const wrapper = shallowMount(PollCommonActionPanel, {
      props: {poll},
      global: {
        mocks: {$route: {query: {}, params: {}}, $t: key => key},
        directives: {t: () => {}}
      }
    });

    expect(wrapper.find('.poll-common-action-panel__no-voters').exists()).toBe(true);
    expect(wrapper.find('.poll-common-unable-to-vote').exists()).toBe(false);

    wrapper.vm.openManageVoters();
    expect(mocks.emit).toHaveBeenCalledWith('openModal', expect.objectContaining({
      component: 'PollMembers',
      props: {poll}
    }));
  });

  it('shows Add voters when a draft has 0 voters and Open voting when it has voters', () => {
    const emptyDraft = buildPoll({openedAt: null, openingAt: null, voteCountEligible: 0});
    const emptyWrapper = shallowMount(PollCommonActionPanel, {
      props: {poll: emptyDraft},
      global: {
        mocks: {$route: {query: {}, params: {}}, $t: key => key},
        directives: {t: () => {}},
        stubs: {'v-alert': {template: '<div><slot /></div>'}}
      }
    });

    expect(emptyWrapper.find('.poll-common-action-panel__draft').exists()).toBe(true);
    expect(emptyWrapper.find('.poll-common-action-panel__add-voters').exists()).toBe(true);
    expect(emptyWrapper.find('.poll-common-action-panel__open-voting').exists()).toBe(false);

    const readyDraft = buildPoll({openedAt: null, openingAt: null, voteCountEligible: 3});
    const readyWrapper = shallowMount(PollCommonActionPanel, {
      props: {poll: readyDraft},
      global: {
        mocks: {$route: {query: {}, params: {}}, $t: key => key},
        directives: {t: () => {}},
        stubs: {'v-alert': {template: '<div><slot /></div>'}}
      }
    });

    expect(readyWrapper.find('.poll-common-action-panel__add-voters').exists()).toBe(false);
    expect(readyWrapper.find('.poll-common-action-panel__open-voting').exists()).toBe(true);
  });
});
