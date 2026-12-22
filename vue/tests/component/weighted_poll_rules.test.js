import { shallowMount } from '@vue/test-utils';
import { describe, expect, it, vi } from 'vitest';

vi.mock('@/shared/services/records', () => ({default: {}}));
vi.mock('@/shared/services/session', () => ({default: {isSignedIn: () => false}}));
vi.mock('@/shared/services/event_bus', () => ({default: {$emit: vi.fn()}}));
vi.mock('@/i18n', () => ({I18n: {global: {t: key => key}}}));
vi.mock('vue-i18n', () => ({useI18n: () => ({t: key => key})}));
vi.mock('@/components/poll/common/chart/meeting', () => ({default: {template: '<div />'}}));
vi.mock('@/components/poll/common/chart/table', () => ({default: {template: '<div />'}}));
vi.mock('@/components/poll/stv/chart_panel', () => ({default: {template: '<div />'}}));

import OptionForm from '@/components/poll/common/poll_option_form.vue';
import ChartPanel from '@/components/poll/common/chart/panel.vue';
import CommonIcon from '@/components/common/icon.vue';

const global = {
  mocks: {$t: key => key},
  directives: {t: () => {}},
  stubs: {
    VCard: {template: '<div><slot /></div>'},
    VCardText: {template: '<div><slot /></div>'},
    VSelect: {props: ['items'], template: '<div class="choices">{{ items }}</div>'},
    VAlert: {template: '<div><slot /></div>'}
  }
};

describe('weighted poll rules', () => {
  it.each([false, true])('labels both vote-share bases when weighted voting is %s', weightedVoting => {
    const wrapper = shallowMount(OptionForm, {
      global,
      props: {
        poll: {weightedVoting, pollType: 'proposal', config: () => ({allow_vote_share_requirement: true})},
        pollOption: {name: 'Agree'}, submitFn: vi.fn()
      }
    });

    const choices = wrapper.findAll('.choices').at(-1).text();
    expect(choices).toContain(weightedVoting ? 'poll_option_form.vote_weight_cast' : 'poll_option_form.votes_cast');
    expect(choices).toContain(weightedVoting ? 'poll_option_form.eligible_vote_weight' : 'poll_option_form.eligible_voters');

    const operators = wrapper.findAll('.choices').at(-2).text();
    for (const key of ['at_least', 'more_than', 'no_more_than', 'less_than']) {
      expect(operators).toContain(`poll_option_form.${key}`);
    }
  });

  it('shows Exclude from votes cast only on Abstain options and hides Vote share requirement on Abstain', () => {
    const submitFn = vi.fn();
    const abstainOption = {name: 'Abstain', icon: 'abstain', excludeFromVotesCast: true, testOperator: 'gte', testPercent: 50, testAgainst: 'voter_percent'};
    const abstainWrapper = shallowMount(OptionForm, {
      global,
      props: {
        poll: {weightedVoting: false, pollType: 'proposal', config: () => ({allow_vote_share_requirement: true, has_option_icon: true})},
        pollOption: abstainOption,
        submitFn
      }
    });

    expect(abstainWrapper.find('.poll-option-form__exclude-from-votes-cast').exists()).toBe(true);
    expect(abstainWrapper.find('.poll-option-form__vote-share-heading').exists()).toBe(false);
    expect(abstainWrapper.find('.poll-option-form__vote-share-fields').exists()).toBe(false);

    abstainWrapper.vm.submit();
    expect(submitFn).toHaveBeenCalledWith(expect.objectContaining({
      excludeFromVotesCast: true,
      testOperator: null,
      testPercent: null,
      testAgainst: null
    }));

    const agreeOption = {name: 'Agree', icon: 'agree', excludeFromVotesCast: false};
    const agreeWrapper = shallowMount(OptionForm, {
      global,
      props: {
        poll: {weightedVoting: false, pollType: 'proposal', config: () => ({allow_vote_share_requirement: true, has_option_icon: true})},
        pollOption: agreeOption,
        submitFn: vi.fn()
      }
    });

    expect(agreeWrapper.find('.poll-option-form__exclude-from-votes-cast').exists()).toBe(false);
    expect(agreeWrapper.find('.poll-option-form__vote-share-heading').exists()).toBe(true);
    expect(agreeWrapper.find('.poll-option-form__vote-share-fields').exists()).toBe(true);
  });

  it('appends excluded option names to vote share requirements in the chart panel', () => {
    const wrapper = shallowMount(ChartPanel, {
      global: {
        ...global,
        mocks: {$t: (key, args) => args ? `${key}:${JSON.stringify(args)}` : key}
      },
      props: {poll: {
        id: 1, pollType: 'proposal', weightedVoting: false, quorumPct: null,
        results: [{name: 'Yes', test_operator: 'gt', test_percent: 50, test_result: true,
          test_requirement_key: 'poll_option_form.name_gt_score_percent', test_excluded_names: ['Abstain']}],
        config: () => ({has_options: false}), showResults: () => true, isClosed: () => false
      }}
    });

    expect(wrapper.text()).toContain('poll_option_form.requirement_excluding');
  });

  it('shows weighted quorum, support, and turnout labels and uses the server quorum status', () => {
    const wrapper = shallowMount(ChartPanel, {
      global,
      props: {poll: {
        id: 1, pollType: 'proposal', weightedVoting: true, quorumPct: 60,
        quorumShortfall: 0, quorumReached: false, closingAt: '2026-10-30',
        participationPct: 50, voteCountCast: 1, voteCountEligible: 2,
        results: [{name: 'Agree', test_operator: 'gte', test_percent: 60, test_result: false,
          test_requirement_key: 'poll_option_form.name_gte_eligible_vote_weight'}],
        config: () => ({has_options: false}), showResults: () => true, isClosed: () => false
      }}
    });

    expect(wrapper.text()).toContain('poll_common_percent_voted.pct_of_eligible_vote_weight_must_participate');
    expect(wrapper.text()).toContain('poll_option_form.name_gte_eligible_vote_weight');
    expect(wrapper.text()).toContain('poll_common_percent_voted.pct_vote_weight_participation');
    expect(wrapper.findComponent(CommonIcon).props('name')).toBe('mdiCheckboxBlankOutline');
  });

  it.each([
    [false, 'poll_common_percent_voted.more_than_pct_of_eligible_voters_must_participate'],
    [true, 'poll_common_percent_voted.more_than_pct_of_eligible_vote_weight_must_participate']
  ])('uses the strict more-than quorum label when weighted voting is %s', (weightedVoting, expectedKey) => {
    const wrapper = shallowMount(ChartPanel, {
      global,
      props: {poll: {
        id: 1, pollType: 'proposal', weightedVoting, quorumPct: 50, quorumOperator: 'gt',
        quorumShortfall: 1, quorumReached: false, closingAt: '2026-10-30',
        results: [], config: () => ({has_options: false}), showResults: () => true, isClosed: () => false
      }}
    });

    expect(wrapper.text()).toContain(expectedKey);
  });
});
