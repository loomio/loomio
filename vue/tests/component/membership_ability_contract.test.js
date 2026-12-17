import { vi } from 'vitest';
import { abilityContract, clientAttributes } from './support/ability_contract';

vi.mock('@/shared/services/session', async () => ({default: (await import('./support/ability_contract')).session}));
vi.mock('@/shared/services/records', () => ({default: {}}));
vi.mock('@/i18n', () => ({I18n: {global: {t: key => key}}}));

import MembershipAbility from '@/shared/abilities/membership_ability';

abilityContract('membership_abilities', {
  update: membership => MembershipAbility.canUpdate(membership),
  resend: membership => MembershipAbility.canResend(membership),
  destroy: membership => MembershipAbility.canDestroy(membership),
  remove_admin: membership => MembershipAbility.canRemoveAdmin(membership),
  make_moderator: membership => MembershipAbility.canMakeModerator(membership),
  remove_moderator: membership => MembershipAbility.canRemoveModerator(membership)
}, (testCase, roles) => {
  const group = {
    isEnabled: () => true,
    isDemo: () => testCase.group.is_demo,
    moderatorsCanAddMembers: testCase.group.moderators_can_add_members,
    membersCanAddMembers: testCase.group.members_can_add_members,
    adminsInclude: () => roles.group_admin,
    moderatorsInclude: () => roles.group_moderator
  };
  return {...clientAttributes(testCase.membership), group: () => group};
});
