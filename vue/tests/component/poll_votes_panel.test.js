import { flushPromises, mount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import { nextTick } from 'vue';

const mocks = vi.hoisted(() => ({
  fetch: vi.fn(),
  canViewAnonymousVoters: vi.fn(),
  canExport: vi.fn(),
  openModal: vi.fn(),
  replace: vi.fn(),
  event: vi.fn(),
  routeQuery: {}
}));

vi.mock('@/shared/services/records', () => ({default: {fetch: mocks.fetch}}));
vi.mock('@/shared/abilities/poll_ability', () => ({default: {
  canViewAnonymousVoters: mocks.canViewAnonymousVoters,
  canExport: mocks.canExport
}}));
vi.mock('@/shared/helpers/open_modal', () => ({default: mocks.openModal}));
vi.mock('@/shared/services/event_bus', () => ({default: {$emit: mocks.event}}));
vi.mock('vue-router', () => ({
  useRoute: () => ({query: mocks.routeQuery}),
  useRouter: () => ({replace: mocks.replace})
}));
vi.mock('vue-i18n', async importOriginal => ({
  ...await importOriginal(),
  useI18n: () => ({t: (key, params) => {
    if (key === 'poll_common_form.voter_page_count') return `${params.first}–${params.last} of ${params.total}`;
    if (key === 'poll_common_votes_panel.issued_cast_uncast') return `${params.issued} issued · ${params.cast} cast · ${params.uncast} not voted`;
    if (key === 'poll_common_votes_panel.added_after_open_count') return `${params.count} added after voting opened`;
    return key;
  }})
}));

import VotesPanel from '@/components/poll/common/votes_panel.vue';
import CommonIcon from '@/components/common/icon.vue';

const stubs = {
  VTable: {template: '<table><slot /></table>'},
  VSheet: {template: '<div><slot /></div>'},
  VBtn: {template: '<button type="button" @click="$emit(\'click\')"><slot /></button>'},
  VChip: {template: '<span><slot /></span>'},
  HelpLink: {template: '<a><slot /></a>'},
  VAvatar: {template: '<div><slot /></div>'},
  VSelect: {template: '<select />'},
  VTextField: {template: '<div />'},
  VPagination: {template: '<div />'},
  VIcon: {template: '<span />'},
  Loading: {template: '<div />'}
};

const poll = {
  id: 42,
  anonymous: false,
  weightedVoting: true,
  pollType: 'proposal',
  showResults: () => true,
  pollOptions: () => [{id: 5, optionName: () => 'Agree'}],
  config: () => ({has_options: true}),
  hasVariableScore: () => false
};

function mountPanel(overrides = {}) {
  return mount(VotesPanel, {props: {poll: {...poll, ...overrides}}, global: {stubs}});
}

describe('Poll votes panel', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.routeQuery = {};
  });

  it('renders identified votes from the poll votes endpoint', async () => {
    mocks.fetch.mockResolvedValue({
      voters: [{
        voter_id: 1, voter_name: 'Alex', voter_email: 'alex@example.com',
        vote_cast: true, option_scores: {5: 1}, weight: '3',
        member_since: '2024-01-02', inviter_name: 'Morgan', invited_on: '2026-09-22'
      }],
      meta: {total: 1, show_voter_email: true, show_voter_details: true}
    });

    const wrapper = mountPanel();
    await flushPromises();
    await nextTick();

    expect(mocks.fetch).toHaveBeenCalledWith({path: 'polls/42/votes', params: {limit: 25, offset: 0}});
    expect(wrapper.findAll('tbody tr')).toHaveLength(1);
    expect(wrapper.text()).toContain('Alex');
    expect(wrapper.text()).toContain('Agree');
    expect(wrapper.text()).toContain('3');
    expect(wrapper.text()).toContain('alex@example.com');
    expect(wrapper.text()).toContain('Morgan');
  });

  it('does not show anonymous participation status below the threshold', async () => {
    mocks.canViewAnonymousVoters.mockReturnValue(true);
    mocks.fetch.mockResolvedValue({
      voters: [{voter_id: 1, voter_name: 'Alex', inviter_name: 'Morgan'}],
      meta: {total: 1, show_voter_email: false, show_voter_details: true,
        participation_status_visible: false, participation_status_votes_required: 3}
    });

    const wrapper = mountPanel({anonymous: true, weightedVoting: false});
    await flushPromises();
    await nextTick();

    expect(mocks.fetch).toHaveBeenCalledWith({path: 'polls/42/votes', params: {limit: 25, offset: 0}});
    expect(wrapper.findAll('tbody tr')).toHaveLength(1);
    expect(wrapper.text()).toContain('Morgan');
    expect(wrapper.text()).not.toContain('poll_receipts_page.vote_cast');
  });

  it('does not request anonymous voter records for an unauthorized viewer', () => {
    mocks.canViewAnonymousVoters.mockReturnValue(false);
    const wrapper = mountPanel({anonymous: true});
    expect(mocks.fetch).not.toHaveBeenCalled();
    expect(wrapper.text()).toContain('poll_common_votes_panel.participation_records_restricted');
  });

  it('keeps a new search in the URL when it moves a later page back to the first', async () => {
    mocks.routeQuery = {page: '3', stance_filter: 'cast', tab: 'votes'};
    mocks.fetch.mockResolvedValue({voters: [], meta: {total: 100}});
    const wrapper = mountPanel();
    await flushPromises();

    wrapper.vm.$.setupState.name = 'Alex';
    await nextTick();
    await flushPromises();

    expect(mocks.replace).toHaveBeenLastCalledWith({query: {
      tab: 'votes', page: undefined, name: 'Alex', stance_filter: 'cast', poll_option_id: undefined
    }});
    expect(mocks.fetch).toHaveBeenLastCalledWith({path: 'polls/42/votes', params: {limit: 25, offset: 0, name: 'Alex', stance_filter: 'cast'}});
  });

  it('labels meeting availability instead of showing raw scores', async () => {
    mocks.fetch.mockResolvedValue({
      voters: [{voter_id: 1, voter_name: 'Alex', vote_cast: true, option_scores: {5: 2, 6: 1, 7: 0}}],
      meta: {total: 1}
    });
    const wrapper = mountPanel({
      pollType: 'meeting', weightedVoting: false, hasVariableScore: () => true,
      pollOptions: () => [
        {id: 5, optionName: () => 'Monday'}, {id: 6, optionName: () => 'Tuesday'}, {id: 7, optionName: () => 'Wednesday'}
      ]
    });
    await flushPromises();

    expect(wrapper.text()).toContain('Monday, Tuesday (poll_meeting_vote_form.if_need_be)');
    expect(wrapper.text()).not.toContain('(2)');
    expect(wrapper.text()).not.toContain('Wednesday');
  });

  it('renders SVG check and close icons for anonymous participation status', async () => {
    mocks.canViewAnonymousVoters.mockReturnValue(true);
    mocks.fetch.mockResolvedValue({
      voters: [
        {voter_id: 1, voter_name: 'Alex', vote_cast: true},
        {voter_id: 2, voter_name: 'Sam', vote_cast: false}
      ],
      meta: {total: 2, show_voter_email: false, show_voter_details: false, participation_status_visible: true}
    });

    const wrapper = mountPanel({anonymous: true, weightedVoting: false});
    await flushPromises();
    await nextTick();

    const icons = wrapper.findAllComponents(CommonIcon);
    expect(icons).toHaveLength(2);
    expect(icons[0].props()).toMatchObject({name: 'mdi-check', color: 'success', size: 'small'});
    expect(icons[1].props()).toMatchObject({name: 'mdi-close', color: 'error', size: 'small'});
  });

  it('shows the result range beside pagination', async () => {
    mocks.fetch.mockResolvedValue({voters: [], meta: {total: 50}});

    const wrapper = mountPanel();
    await flushPromises();

    expect(wrapper.text()).toContain('1–25 of 50');
    expect(wrapper.find('.poll-common-votes-panel__pagination').exists()).toBe(true);
  });

  it('shows audit summary totals, cast filter, late voter badge, and export links on closed anonymous weighted polls', async () => {
    mocks.canViewAnonymousVoters.mockReturnValue(true);
    mocks.canExport.mockReturnValue(true);
    mocks.fetch.mockResolvedValue({
      voters: [
        {voter_id: 1, voter_name: 'Alex', vote_cast: true, weight: '3.5', invited_on: '2026-12-20', added_after_open: false},
        {voter_id: 2, voter_name: 'Sam', vote_cast: false, weight: '4', invited_on: '2026-12-21', added_after_open: true}
      ],
      meta: {
        total: 2, show_voter_email: false, show_voter_details: true,
        show_voter_weights: true, participation_status_visible: true,
        vote_count_eligible: 4, vote_count_cast: 3, vote_count_uncast: 1,
        vote_weight_eligible: 11, vote_weight_cast: 7, vote_weight_uncast: 4,
        late_voters_count: 1
      }
    });

    const wrapper = mountPanel({anonymous: true, weightedVoting: true});
    await flushPromises();
    await nextTick();

    expect(wrapper.text()).toContain('4 issued · 3 cast · 1 not voted');
    expect(wrapper.text()).toContain('11 issued · 7 cast · 4 not voted');
    expect(wrapper.text()).toContain('1 added after voting opened');
    expect(wrapper.find('.poll-common-votes-panel__late-badge').exists()).toBe(true);
    expect(wrapper.find('.poll-common-votes-panel__filter').exists()).toBe(true);
    expect(wrapper.find('.poll-common-votes-panel__export').exists()).toBe(true);
    await wrapper.find('.poll-common-votes-panel__export').trigger('click');
    expect(mocks.openModal).toHaveBeenCalledWith({
      component: 'PollExportModal',
      props: { poll: expect.objectContaining({ id: 42 }), mode: 'results' }
    });
    expect(wrapper.find('.poll-common-votes-panel__audit-help').exists()).toBe(true);

    vi.useFakeTimers();
    try {
      wrapper.vm.$.setupState.voteFilter = 'uncast';
      await nextTick();
      vi.advanceTimersByTime(100);
      await flushPromises();
      expect(mocks.fetch).toHaveBeenLastCalledWith({path: 'polls/42/votes', params: {limit: 25, offset: 0, stance_filter: 'uncast'}});
    } finally {
      vi.useRealTimers();
    }
  });

  it('hides the weight column and cast filter for anonymous public visitors without weight access', async () => {
    mocks.canViewAnonymousVoters.mockReturnValue(true);
    mocks.canExport.mockReturnValue(true);
    mocks.fetch.mockResolvedValue({
      voters: [{voter_id: 1, voter_name: 'Alex'}],
      meta: {
        total: 1, show_voter_email: false, show_voter_details: false,
        show_voter_weights: false, participation_status_visible: false,
        participation_status_votes_required: 3
      }
    });

    const wrapper = mountPanel({anonymous: true, weightedVoting: true});
    await flushPromises();
    await nextTick();

    expect(wrapper.find('.poll-common-votes-panel__filter').exists()).toBe(false);
    expect(wrapper.text()).not.toContain('poll_common_votes_panel.vote_weight_column');
    expect(wrapper.text()).toContain('poll_receipts_page.participation_status_and_weights_require_min_votes');
  });
});
