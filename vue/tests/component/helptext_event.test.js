import { describe, expect, it, vi } from 'vitest';

vi.mock('@/i18n', () => ({ I18n: { global: { t: key => key } } }));

import { eventPollType, eventTitle } from '@/shared/helpers/helptext';

describe('topic item headline helpers', () => {
  it('returns an empty string instead of throwing when the itemable model is missing', () => {
    const missingGroup = { itemableType: 'Group', model: () => undefined };
    const missingMembership = { itemableType: 'Membership', model: () => undefined };
    const missingPoll = { itemableType: 'Poll', model: () => undefined };
    const missingGroupOnMembership = { itemableType: 'Membership', model: () => ({ group: () => undefined }) };

    expect(eventTitle(missingGroup)).toBe('');
    expect(eventTitle(missingMembership)).toBe('');
    expect(eventTitle(missingPoll)).toBe('');
    expect(eventTitle(missingGroupOnMembership)).toBe('');
    expect(eventPollType(missingPoll)).toBe('');
  });

  it('returns titles and poll types when itemable models are loaded', () => {
    expect(eventTitle({ itemableType: 'Group', model: () => ({ group: () => ({ name: 'Enspiral' }) }) })).toBe('Enspiral');
    expect(eventTitle({ itemableType: 'Discussion', model: () => ({ title: 'Budget' }) })).toBe('Budget');
    expect(eventTitle({ itemableType: 'Stance', model: () => ({ poll: () => ({ title: 'Approve?' }) }) })).toBe('Approve?');
    expect(eventPollType({ itemableType: 'Poll', model: () => ({ poll: () => ({ pollType: 'proposal' }) }) })).toBe('poll_types.proposal');
  });
});
