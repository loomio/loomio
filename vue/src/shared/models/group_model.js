import BaseModel    from '@/shared/record_store/base_model';
import AppConfig from '@/shared/services/app_config';
import Records from '@/shared/services/records';
import {filter, some, map, compact, sortBy} from 'lodash-es';

export default class GroupModel extends BaseModel {
  static singular = 'group';
  static plural = 'groups';
  static uniqueIndices = ['id', 'key'];
  static indices = ['parentId'];

  defaultValues() {
    return {
      parentId: null,
      name: '',
      description: '',
      descriptionFormat: 'html',
      groupPrivacy: 'secret',
      handle: null,
      discussionPrivacyOptions: 'private_only',
      membershipGrantedUpon: 'approval',
      membersCanAnnounce: true,
      membersCanAddMembers: true,
      moderatorsCanAddMembers: false,
      membersCanEditDiscussions: true,
      membersCanEditComments: true,
      membersCanDeleteComments: true,
      membersCanRaiseMotions: true,
      membersCanStartDiscussions: true,
      nonMembersCanStartDiscussions: false,
      membersCanCreateSubgroups: false,
      membersCanCreateTags: true,
      motionsCanBeEdited: false,
      parentMembersCanSeeDiscussions: false,
      category: null,
      files: null,
      imageFiles: null,
      attachments: [],
      linkPreviews: [],
      subscription: {},
      specifiedVotersOnly: false,
      recipientMessage: null,
      recipientAudience: null,
      recipientUserIds: [],
      recipientChatbotIds: [],
      recipientEmails: [],
      notifyRecipients: true,
      isMember: false,
      isAdmin: false,
      calendarEnabled: false,
      tasksEnabled: true
    };
  }

  relationships() {
    this.hasMany('topics', {find: {discardedAt: null}});
    this.hasMany('discussions', {find: {discardedAt: null}});
    this.hasMany('polls', {find: {discardedAt: null}});
    this.hasMany('membershipRequests');
    this.hasMany('memberships', {find: {revokedAt: null}});
    this.hasMany('chatbots');
    this.hasMany('subgroups', {from: 'groups', with: 'parentId', of: 'id', orderBy: 'name'});
    this.belongsTo('parent', {from: 'groups'});
    this.belongsTo('translation');
    return this.belongsTo('creator', {from: 'users'});
  }

  author() { return this.creator(); }

  isDemo() {
    return this.parentOrSelf().subscription?.plan === 'demo';
  }

  isBlank() {
    return (this.description === '') || (this.description === null) || (this.description === '<p></p>');
  }

  tags() {
    return Records.tags.collection.chain().find({groupId: this.parentOrSelf().id}).data().sort((a, b) => a.name.localeCompare(b.name));
  }

  tagsByName() {
    return this.tags();
  }

  tagNames() {
    return this.tags().map(t => t.name);
  }

  parentOrSelf() {
    if (this.parentId) { return this.parent(); } else { return this; }
  }

  group() { return this; }

  fetchToken() {
    return Records.groups.remote.getMember(this.id, 'token')
    .then(() => this.token);
  }

  resetToken() {
    return Records.groups.remote.postMember(this.id, 'reset_token')
    .then(() => this.token);
  }

  pendingMembershipRequests() {
    return filter(this.membershipRequests(), membershipRequest => membershipRequest.isPending());
  }

  hasPendingMembershipRequests() {
    return some(this.pendingMembershipRequests());
  }

  hasPendingMembershipRequestFrom(user) {
    return some(this.pendingMembershipRequests(), request => request.requestorId === user.id);
  }

  previousMembershipRequests() {
    return filter(this.membershipRequests(), membershipRequest => !membershipRequest.isPending());
  }

  hasPreviousMembershipRequests() {
    return some(this.previousMembershipRequests());
  }

  pendingInvitations() {
    return filter(this.invitations(), invitation => invitation.isPending() && invitation.singleUse);
  }

  hasPendingInvitations() {
    return some(this.pendingInvitations());
  }

  hasSubgroups() {
    return this.isParent() && this.subgroups().length;
  }

  publicOrganisationIds() {
    return map(filter(this.subgroups().concat(this), group => group.groupPrivacy === 'open'), 'id');
  }

  organisationIds() {
    return map(this.subgroups(), 'id').concat(this.id);
  }

  selfAndSubgroups() {
    return Records.groups.find(this.selfAndSubgroupIds());
  }

  selfAndSubgroupIds() {
    return [this.id].concat(sortBy(Records.groups.find({parentId: this.id}), 'name').map(g => g.id));
  }

  membershipFor(user) {
    return Records.memberships.find({groupId: this.id, userId: user.id, revokedAt: null})[0];
  }

  members() {
    return Records.users.collection.find({id: {$in: this.memberIds()}});
  }

  parentsAndSelf() {
    return this.selfAndParents().reverse();
  }

  selfAndParents() {
    return compact([this].concat(this.parentId && this.parent().parentsAndSelf()));
  }

  parentAndSelfMemberships() {
    return Records.memberships.collection.find({groupId: {$in: this.parentOrSelf().selfAndSubgroupIds()}, revokedAt: null});
  }

  parentAndSelfMembershipIds() {
    return this.parentAndSelfMemberships().map(u => u.id);
  }

  parentAndSelfMembers() {
    return Records.users.collection.find({id: {$in: this.parentAndSelfMemberships().map(m => m.userId)}});
  }

  parentAndSelfMemberIds() {
    return this.parentAndSelfMembers().map(u => u.id);
  }

  membersInclude(user) {
    return !!this.membershipFor(user) || false;
  }

  adminsInclude(user) {
    return !!Records.memberships.find({groupId: this.id, userId: user.id, admin: true, revokedAt: null})[0] || false;
  }

  moderatorsInclude(user) {
    return !!Records.memberships.find({groupId: this.id, userId: user.id, moderator: true, revokedAt: null})[0] || false;
  }

  adminsOrModeratorsInclude(user) {
    return this.adminsInclude(user) || this.moderatorsInclude(user);
  }

  adminMemberships() {
    return Records.memberships.find({groupId: this.id, admin: true, revokedAt: null});
  }

  moderatorMemberships() {
    return Records.memberships.find({groupId: this.id, moderator: true, revokedAt: null});
  }

  admins() {
    return Records.users.find({id: {$in: this.adminIds()}});
  }

  moderators() {
    return Records.users.find({id: {$in: map(this.moderatorMemberships(), 'userId')}});
  }

  memberIds() {
    return map(this.memberships(), 'userId');
  }

  adminIds() {
    return map(this.adminMemberships(), 'userId');
  }

  parentName() {
    if (this.parent() != null) { return this.parent().name; }
  }

  privacyIsOpen() {
    return this.groupPrivacy === 'open';
  }

  privacyIsClosed() {
    return this.groupPrivacy === 'closed';
  }

  privacyIsParentMembers() {
    return this.groupPrivacy === 'parent_members';
  }

  privacyIsSecret() {
    return this.groupPrivacy === 'secret';
  }

  isDiscarded() {
    return (this.discardedAt != null);
  }

  // Mirrors Group#enabled? from the raw subscription state, so a subscription
  // that expires while the page is open disables the group without a reload.
  isEnabled() {
    return !this.discardedAt && this.subscriptionActive();
  }

  // Mirrors Subscription#is_active?. Subgroups receive their organisation's
  // subscription, and a group with none receives the active free tier.
  subscriptionActive() {
    const {state, expires_at} = this.subscription || {};
    return ['active', 'pending'].includes(state) && (!expires_at || new Date(expires_at) > new Date());
  }

  isParent() {
    return (this.parentId == null);
  }

  export() {
    return Records.groups.remote.postMember(this.id, 'export');
  }

  exportCSV() {
    return Records.groups.remote.postMember(this.id, 'export_csv');
  }

  exportXLSX() {
    return Records.groups.remote.postMember(this.id, 'export_xlsx');
  }

  exportMembersCSV() {
    return Records.groups.remote.postMember(this.id, 'export_members_csv');
  }

  exportPollsCSV() {
    return Records.groups.remote.postMember(this.id, 'export_polls_csv');
  }

  exportHTML() {
    return Records.groups.remote.postMember(this.id, 'export_html');
  }

  uploadLogo(file) {
    return Records.groups.remote.upload(`${this.key}/upload_photo/logo`, file, {}, function() {});
  }

  uploadCover(file) {
    return Records.groups.remote.upload(`${this.key}/upload_photo/cover_photo`, file, {}, function() {});
  }

  hasSubscription() {
    return (this.subscriptionKind != null);
  }

  isSubgroupOfSecretParent() {
    return this.parent() && this.parent().privacyIsSecret();
  }

  isTrialOrDemo() {
    const plan = (this.parentOrSelf() || this).subscription?.plan;
    return ['trial', 'demo'].includes(plan);
  }

  // Mirrors Subscription#email_invitations_allowed?.
  emailInvitationsAllowed() {
    if (!AppConfig.features?.app?.subscriptions) { return true; }
    const sub = (this.parentOrSelf() || this).subscription;
    return sub?.allow_email_invitations !== false || sub?.plan === 'trial';
  }
};
