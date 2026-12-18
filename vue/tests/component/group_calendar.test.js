import { flushPromises, shallowMount } from '@vue/test-utils';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  findOrFetch: vi.fn(), get: vi.fn(), post: vi.fn(), push: vi.fn(), membersInclude: vi.fn(), isSignedIn: vi.fn()
}));
vi.mock('vue-i18n', () => ({useI18n: () => ({t: key => key, locale: {value: 'en'}})}));
vi.mock('vue-router', () => ({useRoute: () => ({params: {key: 'our-group'}}), useRouter: () => ({push: mocks.push})}));
vi.mock('vuetify', () => ({useDisplay: () => ({smAndDown: {value: false}})}));
vi.mock('@/shared/services/session', () => ({default: {
  isSignedIn: mocks.isSignedIn,
  user: () => ({id: 1, timeZone: 'Pacific/Auckland'})
}}));
vi.mock('@/shared/services/records', () => ({default: {
  groups: {findOrFetch: mocks.findOrFetch},
  remote: {get: mocks.get, post: mocks.post}
}}));
vi.mock('@/shared/abilities/group_ability', () => ({default: {canUpdate: () => true}}));
vi.mock('@/shared/abilities/poll_ability', () => ({default: {canCreateInGroup: () => true}}));
vi.mock('@/shared/services/flash', () => ({default: {serverError: vi.fn()}}));

import CalendarPanel from '@/components/panels/calendar_panel.vue';

describe('group calendar', () => {
  beforeEach(() => {
    vi.useFakeTimers();
    vi.setSystemTime(new Date('2026-10-15T00:00:00Z'));
    vi.clearAllMocks();
    mocks.isSignedIn.mockReturnValue(true);
    mocks.membersInclude.mockReturnValue(true);
    mocks.findOrFetch.mockResolvedValue({id: 12, name: 'Our Group', calendarEnabled: true, membersInclude: mocks.membersInclude});
    mocks.get.mockResolvedValue({entries: [{id: 'event-id', name: 'Gathering', kind: 'event', group_name: 'Our Group',
      start: '2026-10-30T00:00:00Z', end: '2026-10-30T01:00:00Z', timed: true, url: 'https://www.loomio.com/p/meeting'}]});
  });

  afterEach(() => {
    vi.useRealTimers();
  });

  it('converts timed entries to the member timezone for the calendar UI', async () => {
    const wrapper = shallowMount(CalendarPanel, {global: {stubs: {VCard: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    expect(mocks.get).toHaveBeenCalledWith('groups/12/calendar', expect.objectContaining({start: expect.any(String), end: expect.any(String)}));
    const event = wrapper.find('.group-calendar-month__event');
    expect(event.exists()).toBe(true);
    expect(event.text()).toContain('1 PM');
    expect(event.text()).toContain('Gathering');
    await event.trigger('click');
    expect(mocks.push).toHaveBeenCalledWith('/p/meeting');
    expect(wrapper.find('.group-calendar-create-event').attributes('to')).toBeDefined();
    wrapper.unmount();
  });

  it('does not fetch calendar details for a reader without group membership', async () => {
    mocks.membersInclude.mockReturnValue(false);
    const wrapper = shallowMount(CalendarPanel, {global: {stubs: {VCard: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    expect(mocks.get).not.toHaveBeenCalled();
    expect(wrapper.find('.group-calendar-month').exists()).toBe(false);
    wrapper.unmount();
  });

  it('fetches cross-group calendar entries in dashboard mode without requiring a group', async () => {
    const wrapper = shallowMount(CalendarPanel, {props: {scope: 'all_groups'}});
    await flushPromises();
    expect(mocks.findOrFetch).not.toHaveBeenCalled();
    expect(mocks.get).toHaveBeenCalledWith('groups/calendar', expect.objectContaining({start: expect.any(String), end: expect.any(String)}));
    expect(wrapper.find('.group-calendar-subscribe').exists()).toBe(false);
    expect(wrapper.find('.group-calendar-create-event').exists()).toBe(true);
    wrapper.unmount();
  });

  it('opens a details dialog instead of navigating when clicking an external calendar event', async () => {
    mocks.get.mockResolvedValue({entries: [{id: 'ext-1', name: 'Board sync', kind: 'external', calendar_name: 'Board schedule',
      color: 'purple', location: 'Room B', start: '2026-10-30T00:00:00Z', end: '2026-10-30T01:00:00Z', timed: true}]});
    const wrapper = shallowMount(CalendarPanel, {global: {stubs: {VCard: {template: '<div><slot /></div>'}, VDialog: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    const event = wrapper.find('.group-calendar-month__event');
    expect(event.attributes('style')).toContain('background-color: rgb(126, 87, 194)');
    await event.trigger('click');
    await flushPromises();
    expect(mocks.push).not.toHaveBeenCalled();
    expect(wrapper.find('.group-calendar-external-event-dialog').exists()).toBe(true);
    wrapper.unmount();
  });

  it('renders multi-day closed polls as connected spanning bars across week boundaries', async () => {
    mocks.get.mockResolvedValue({entries: [{id: 'poll-1', name: 'Move loomio.com to Hetzner in Germany', kind: 'closed_poll',
      group_name: 'Our Group', start: '2026-10-22T00:00:00Z', end: '2026-10-26T00:00:00Z', timed: true,
      url: 'https://www.loomio.com/p/hetzner'}]});
    const wrapper = shallowMount(CalendarPanel, {global: {stubs: {VCard: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    const segments = wrapper.findAll('.group-calendar-month__event');
    expect(segments).toHaveLength(2);
    expect(segments[0].classes()).toContain('group-calendar-month__event--multi');
    expect(segments[0].classes()).toContain('group-calendar-month__event--cont-after');
    expect(segments[0].classes()).not.toContain('group-calendar-month__event--cont-before');
    expect(segments[0].element.style.gridColumn).toBe('5 / span 3');
    expect(segments[0].attributes('style')).toContain('background-color: rgb(84, 110, 122)');
    expect(segments[0].find('.group-calendar-month__event-time').exists()).toBe(false);
    expect(segments[1].classes()).toContain('group-calendar-month__event--cont-before');
    expect(segments[1].classes()).not.toContain('group-calendar-month__event--cont-after');
    expect(segments[1].element.style.gridColumn).toBe('1 / span 2');
    wrapper.unmount();
  });

  it('renders all 12 months in year view and marks days with events', async () => {
    const wrapper = shallowMount(CalendarPanel, {global: {stubs: {
      VCard: {template: '<div><slot /></div>'},
      VTooltip: {template: '<div><slot name="activator" :props="{}" /></div>'}
    }}});
    await flushPromises();
    wrapper.findComponent({name: 'VBtnToggle'}).vm.$emit('update:modelValue', 'year');
    await flushPromises();
    expect(wrapper.findAll('.group-calendar-year__month')).toHaveLength(12);
    expect(wrapper.findAll('.group-calendar-year__day--has-events').length).toBeGreaterThan(0);
    wrapper.unmount();
  });
});
