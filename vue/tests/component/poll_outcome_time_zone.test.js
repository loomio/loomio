import { reactive } from 'vue';
import { createVuetify } from 'vuetify';
import { flushPromises, mount, shallowMount } from '@vue/test-utils';
import { afterEach, describe, expect, it, vi } from 'vitest';
import { enUS } from 'date-fns/locale';

const user = vi.hoisted(() => ({timeZone: 'America/Vancouver', dateTimePref: 'iso'}));

vi.mock('@/shared/services/app_config', () => ({default: {timeZone: 'America/Los_Angeles'}}));
vi.mock('@/shared/services/session', () => ({default: {
  user: () => user
}}));
vi.mock('@/shared/services/records', () => ({default: {}}));
vi.mock('@/shared/services/flash', () => ({default: {}}));
vi.mock('@/shared/services/event_bus', () => ({default: {}}));
vi.mock('@/components/common/recipients_autocomplete', () => ({default: {render: () => null}}));
vi.mock('@/components/lmo_textarea/lmo_textarea.vue', () => ({default: {render: () => null}}));
vi.mock('@/i18n', () => ({
  I18n: {global: {t: key => key}},
  dateLocale: enUS
}));

import PollModel from '@/shared/models/poll_model';
import OutcomeModal from '@/components/poll/common/outcome_modal.vue';
import MeetingChart from '@/components/poll/common/chart/meeting.vue';
import MeetingTime from '@/components/poll/meeting/time.vue';

describe('time poll outcome options', () => {
  it.each(['America/Vancouver', 'America/Whitehorse'])('matches the voting display in %s across the autumn clock change', timeZone => {
    user.timeZone = timeZone;
    const names = ['2026-10-31T19:00:00.000Z', '2026-11-02T19:00:00.000Z'];
    const options = names.map((name, index) => ({id: index + 1, name, stances: () => []}));
    const poll = {datesAsOptions: () => true, pollOptions: () => options, title: 'Meeting'};
    const outcome = {poll: () => poll};
    const wrapper = shallowMount({...OutcomeModal, render: () => null}, {props: {outcome}});

    expect(wrapper.vm.options.map(option => option.value)).toEqual([
      'common.none', '2026-10-31 12:00', '2026-11-02 12:00'
    ]);
    names.forEach((name, index) => {
      const time = shallowMount(MeetingTime, {props: {name}});
      expect(wrapper.vm.options[index + 1].value).toBe(time.text());
      time.unmount();
    });
    expect(options.map(option => option.name)).toEqual(names);
    wrapper.unmount();
  });
});

describe('meeting time scores in the outcome form', () => {
  let wrapper;

  afterEach(() => {
    wrapper?.unmount();
    user.timeZone = 'America/Vancouver';
    vi.unstubAllGlobals();
  });

  async function openPicker(attributes) {
    vi.stubGlobal('ResizeObserver', class { observe() {} unobserve() {} disconnect() {} });
    vi.stubGlobal('visualViewport', undefined);
    vi.stubGlobal('matchMedia', () => ({matches: false, addEventListener() {}, removeEventListener() {}}));
    user.timeZone = 'UTC';
    const poll = reactive(new PollModel({
      pollType: 'meeting', pollOptionNameFormat: 'iso8601',
      closingAt: new Date('2026-11-01'), closedAt: new Date('2026-11-01'),
      canRespondMaybe: true, ...attributes
    }));
    poll.pollOptions = () => [
      {id: 1, name: '2026-11-02T12:00:00Z', stances: () => []},
      {id: 2, name: '2026-11-02T13:00:00Z', stances: () => []}
    ];
    const outcome = {poll: () => poll, isNew: () => false, pollOptionId: 2, errors: {}};
    wrapper = mount(OutcomeModal, {
      props: {outcome},
      global: {
        plugins: [createVuetify()],
        mocks: {$t: key => key},
        directives: {t: () => {}, submitOnModEnter: () => {}}
      }
    });
    wrapper.findComponent({name: 'VSelect'}).vm.menu = true;
    await flushPromises();
    return {poll, outcome};
  }

  function labels() {
    return Array.from(document.querySelectorAll('.v-overlay .v-list-item'), item => item.textContent.trim());
  }

  it('matches scores by option ID and keeps a previously selected time', async () => {
    const {outcome} = await openPicker({results: [{id: 2, score: 0}, {id: 1, score: 5}]});
    expect(labels()).toEqual(['common.none', '2026-11-02 12:00 (2.5)', '2026-11-02 13:00 (0)']);
    expect(outcome.pollOptionId).toBe(2);
  });

  it('shows tied scores in time order and still halves them when maybe is disabled', async () => {
    const {poll} = await openPicker({canRespondMaybe: false, results: [{id: 1, score: 6}, {id: 2, score: 6}]});
    expect(labels()).toEqual(['common.none', '2026-11-02 12:00 (3)', '2026-11-02 13:00 (3)']);

    poll.votersCast = () => [];
    const chart = shallowMount(MeetingChart, {
      props: {poll},
      global: {directives: {t: () => {}}}
    });
    expect(chart.findAll('tbody td.total').map(cell => cell.text())).toEqual(['3', '3']);
    chart.unmount();
  });

  it.each(['until_vote', 'until_closed'])('respects %s even with cached results', async hideResults => {
    const {poll, outcome} = await openPicker({hideResults, closedAt: null, results: [{id: 2, score: 4}]});
    const dates = ['common.none', '2026-11-02 12:00', '2026-11-02 13:00'];
    expect(labels()).toEqual(dates);

    poll.closedAt = new Date('2026-11-01');
    await flushPromises();
    expect(labels()).toEqual(['common.none', '2026-11-02 12:00', '2026-11-02 13:00 (2)']);
    expect(wrapper.findComponent({name: 'VSelect'}).text()).toContain('13:00 (2)');

    poll.closedAt = null;
    await flushPromises();
    expect(labels()).toEqual(dates);
    expect(wrapper.findComponent({name: 'VSelect'}).text()).not.toContain('13:00 (2)');
    expect(outcome.pollOptionId).toBe(2);
  });
});
