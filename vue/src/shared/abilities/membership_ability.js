import Session from '@/shared/services/session';

// Mirrors the server's Ability::Membership using the raw state the client
// receives. test/contracts/membership_ability_contract_test.rb checks these rules.
export default {
  canUpdate(membership) {
    return membership.group().isEnabled() &&
      ((membership.userId === Session.userId) || membership.group().adminsInclude(Session.user()));
  },

  canResend(membership) {
    return membership.group().isEnabled() && !membership.acceptedAt && membership.group().adminsInclude(Session.user());
  },

  // Members can leave, admins can remove anyone, inviters can cancel a
  // pending invitation they sent, and moderators who can add members can remove
  // regular members and pending invitations.
  canDestroy(membership) {
    const user = Session.user();
    const group = membership.group();
    return (membership.userId === Session.userId) ||
      group.adminsInclude(user) ||
      (membership.inviterId === Session.userId && !membership.acceptedAt) ||
      (!membership.admin &&
        !membership.moderator &&
        !group.isDemo() &&
        (group.moderatorsCanAddMembers || group.membersCanAddMembers) &&
        group.moderatorsInclude(user));
  },

  canMakeAdmin(membership) {
    const user = Session.user();
    const group = membership.group();
    return group.isEnabled() && (
      group.adminsInclude(user) ||
      (group.membersInclude(user) && membership.userId === user.id && group.adminMembershipsCount === 0) ||
      (!!group.parentId && group.parent().adminsInclude(user) && membership.userId === user.id)
    );
  },

  canRemoveAdmin(membership) {
    return (membership.userId === Session.userId) || membership.group().adminsInclude(Session.user());
  },

  canMakeModerator(membership) {
    return membership.group().isEnabled() && membership.group().adminsInclude(Session.user());
  },

  canRemoveModerator(membership) {
    return (membership.userId === Session.userId) || membership.group().adminsInclude(Session.user());
  },

  availableRoles(membership) {
    const group = membership.group();
    if (!group.isEnabled()) { return []; }

    const user = Session.user();
    if (group.adminsInclude(user)) {
      return ['member', 'moderator', 'admin'];
    }

    if (membership.userId !== user.id) { return []; }

    const roles = new Set([membership.role()]);
    if (this.canMakeAdmin(membership)) { roles.add('admin'); }
    if (membership.admin && this.canRemoveAdmin(membership)) { roles.add('member'); }
    if (membership.moderator && this.canRemoveModerator(membership)) { roles.add('member'); }

    const ordered = ['member', 'moderator', 'admin'].filter(role => roles.has(role));
    return ordered.length > 1 ? ordered : [];
  },

  canSetRole(membership) {
    return this.availableRoles(membership).length > 1;
  }
};
