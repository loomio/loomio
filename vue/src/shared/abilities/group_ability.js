import AppConfig from '@/shared/services/app_config';
import Session from '@/shared/services/session';

// Mirrors the server's Ability::Group, and MembershipRequest :create, using the
// raw state the client receives. test/contracts/group_ability_contract_test.rb
// checks these rules.

export default {
  // Starting a new top-level group.
  canCreate() {
    const user = Session.user();
    return Session.isSignedIn() && !!user.emailVerified && (AppConfig.features.app.create_group || !!user.isAdmin);
  },

  canShow(group) {
    return !group.isDiscarded() && (group.isVisibleToPublic ||
      group.membersInclude(Session.user()) ||
      (group.isVisibleToParentMembers && group.parent().membersInclude(Session.user())));
  },

  canSeePrivateContent(group) {
    return !group.isDiscarded() && (group.privacyIsOpen() || group.membersInclude(Session.user()) ||
      (group.isVisibleToParentMembers && group.parentOrSelf().membersInclude(Session.user())));
  },

  canUpdate(group) {
    return group.isEnabled() && group.adminsInclude(Session.user());
  },

  canDestroy(group) {
    return group.adminsInclude(Session.user());
  },

  canSetVolume(group) {
    return group.membersInclude(Session.user());
  },

  canAddMembers(group) {
    const user = Session.user();
    return !group.isDemo() && group.isEnabled() && (
      group.adminsInclude(user) ||
      (group.moderatorsCanAddMembers && group.moderatorsInclude(user)) ||
      (group.membersInclude(user) && group.membersCanAddMembers)
    );
  },

  canAddGuests(group) {
    const user = Session.user();
    return !group.isDemo() && !!user.emailVerified && group.subscriptionActive() &&
      (group.adminsOrModeratorsInclude(user) || (group.membersCanAddGuests && group.membersInclude(user)));
  },

  canManageMembershipRequests(group) {
    const user = Session.user();
    return !group.isDemo() && group.isEnabled() && (
      group.adminsInclude(user) ||
      (group.moderatorsCanAddMembers && group.moderatorsInclude(user)) ||
      (group.membersCanAddMembers && group.membersInclude(user))
    );
  },

  canNotify(group) {
    const user = Session.user();
    return !group.isDemo() && group.isEnabled() && (
      group.adminsOrModeratorsInclude(user) ||
      (group.membersCanAnnounce && group.membersInclude(user))
    );
  },

  canAddSubgroup(group) {
    return group.isEnabled() && group.isParent() && (group.adminsInclude(Session.user()) ||
      (group.membersInclude(Session.user()) && group.membersCanCreateSubgroups));
  },

  canJoin(group) {
    if (!group.isEnabled() || !this.canShow(group) || !Session.user().emailVerified) { return false; }
    return (group.membershipGrantedUpon === 'request') || (!!group.parentId && group.parent().adminsInclude(Session.user()));
  },

  canRequestMembership(group) {
    return group.isEnabled() && (group.membershipGrantedUpon === 'approval') && this.canShow(group);
  },

  canMembersAutocomplete(group) {
    const user = Session.user();
    return Session.isSignedIn() && group.isEnabled() && !!user.emailVerified && group.membersInclude(user);
  }
};
