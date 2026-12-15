import { flushPromises, shallowMount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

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

import GroupCalendar from '@/components/group/calendar_panel.vue';

describe('group calendar', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.isSignedIn.mockReturnValue(true);
    mocks.membersInclude.mockReturnValue(true);
    mocks.findOrFetch.mockResolvedValue({id: 12, name: 'Our Group', calendarEnabled: true, membersInclude: mocks.membersInclude});
    mocks.get.mockResolvedValue({entries: [{id: 'event-id', name: 'Gathering', kind: 'event', group_name: 'Our Group',
      start: '2026-10-30T00:00:00Z', end: '2026-10-30T01:00:00Z', timed: true, url: 'https://www.loomio.com/p/meeting'}]});
  });

  it('converts timed entries to the member timezone for the calendar UI', async () => {
    const wrapper = shallowMount(GroupCalendar, {global: {stubs: {VCard: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    expect(mocks.get).toHaveBeenCalledWith('groups/12/calendar', expect.objectContaining({start: expect.any(String), end: expect.any(String)}));
    const calendar = wrapper.findComponent({name: 'VCalendar'});
    expect(calendar.props('events')[0].start).toBe('2026-10-30 13:00');
    calendar.vm.$emit('click:event', {}, {event: calendar.props('events')[0]});
    expect(mocks.push).toHaveBeenCalledWith('/p/meeting');
    expect(wrapper.find('.group-calendar-create-event').attributes('to')).toBeDefined();
    wrapper.unmount();
  });

  it('does not fetch calendar details for a reader without group membership', async () => {
    mocks.membersInclude.mockReturnValue(false);
    const wrapper = shallowMount(GroupCalendar, {global: {stubs: {VCard: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    expect(mocks.get).not.toHaveBeenCalled();
    expect(wrapper.findComponent({name: 'VCalendar'}).exists()).toBe(false);
    wrapper.unmount();
  });

  it('fetches cross-group calendar entries in dashboard mode without requiring a group', async () => {
    const wrapper = shallowMount(GroupCalendar, {props: {dashboard: true}});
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
    const wrapper = shallowMount(GroupCalendar, {global: {stubs: {VCard: {template: '<div><slot /></div>'}, VDialog: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    const calendar = wrapper.findComponent({name: 'VCalendar'});
    calendar.vm.$emit('click:event', {}, {event: calendar.props('events')[0]});
    await flushPromises();
    expect(mocks.push).not.toHaveBeenCalled();
    expect(wrapper.find('.group-calendar-external-event-dialog').exists()).toBe(true);
    wrapper.unmount();
  });

  it('renders all 12 months in year view and marks days with events', async () => {
    const wrapper = shallowMount(GroupCalendar, {global: {stubs: {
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

  it('does not re-fetch when selecting another day inside the same month', async () => {
    const wrapper = shallowMount(GroupCalendar, {global: {stubs: {VCard: {template: '<div><slot /></div>'}}}});
    await flushPromises();
    expect(mocks.get).toHaveBeenCalledTimes(1);
    const calendar = wrapper.findComponent({name: 'VCalendar'});
    const today = new Date();
    const otherDay = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-${today.getDate() === 15 ? '16' : '15'}`;
    calendar.vm.$emit('update:modelValue', otherDay);
    await flushPromises();
    expect(mocks.get).toHaveBeenCalledTimes(1);
    wrapper.unmount();
  });
});
