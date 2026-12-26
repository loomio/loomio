import Session from '@/shared/services/session';
import TopicAbility from '@/shared/abilities/topic_ability';

const canManagePoll = (poll, user) =>
  poll.adminsInclude(user) ||
  (Boolean(user?.id) && poll.authorId === user.id && poll.membersInclude(user));

// Mirrors the server's Ability::Poll using the raw poll state the client
// receives. Each method is a server action with a can prefix, and
// test/contracts/poll_ability_contract_test.rb checks these rules against it.
export default {
  // Starting a standalone poll in a group, before a topic exists.
  canCreateInGroup(group) {
    const user = Session.user();
    return group.isEnabled() && (group.adminsOrModeratorsInclude(user) ||
      (group.membersCanRaiseMotions && group.membersInclude(user)));
  },

  canUpdate(poll) {
    return poll.group().isEnabled() && !poll.topic().lockedAt &&
      !poll.discardedAt && canManagePoll(poll, Session.user()) && !poll.closedAt;
  },

  canDestroy(poll) {
    return poll.group().isEnabled() && !poll.topic().lockedAt &&
      !poll.discardedAt && canManagePoll(poll, Session.user());
  },

  // Closing ends voting early, which a locked thread does not prevent.
  canClose(poll) {
    return poll.group().isEnabled() && poll.isVotable() && canManagePoll(poll, Session.user());
  },

  canReopen(poll) {
    return poll.group().isEnabled() && !poll.topic().lockedAt && !poll.discardedAt && !!poll.closedAt &&
      (poll.pollType !== 'event' || !poll.eventCancelledAt) &&
      poll.hideResults !== 'until_closed' && !poll.anonymous && canManagePoll(poll, Session.user());
  },

  // Anyone who can see the poll, which is every poll the client holds.
  canExport(poll) {
    return !poll.discardedAt && poll.resultsAvailable();
  },

  canExportVoters(poll) {
    const user = Session.user();
    return Boolean(user?.id) && (poll.anonymous || poll.weightedVoting) && !poll.discardedAt && !poll.closedAt && poll.adminsInclude(user);
  },

  // Starting a new poll in the topic.
  canCreate(topic) {
    if (topic.topicableType === 'Poll' || topic.lockedAt) { return false; }
    if (topic.activePollsCount > 0 && topic.pollsOneAtATime) { return false; }
    const user = Session.user();
    const group = topic.group();
    if (!group.isEnabled()) { return false; }
    if (topic.adminsInclude(user)) { return true; }
    return topic.groupId
      ? group.membersCanRaiseMotions && group.membersInclude(user)
      : topic.membersInclude(user);
  },

  canAnnounce(poll) {
    const user = Session.user();
    if (poll.discardedAt || (poll.topicId && poll.topic().lockedAt)) { return false; }
    if (!poll.id && !poll.topicId && typeof poll.topic === 'function' && !poll.topic()) {
      return poll.groupId ? this.canCreateInGroup(poll.group()) : true;
    }
    if (poll.groupId) {
      return poll.group().isEnabled() && (poll.group().adminsOrModeratorsInclude(user) || canManagePoll(poll, user));
    } else {
      return canManagePoll(poll, user) || (!poll.specifiedVotersOnly && poll.membersInclude(user));
    }
  },

  canRemind(poll) {
    return poll.isOpened() && this.canAnnounce(poll);
  },

  canAddVoters(poll) {
    return poll.group().isEnabled() && canManagePoll(poll, Session.user());
  },

  // Poll guests join the poll's thread, so the thread's rule applies.
  canAddGuests(poll) {
    if (poll.topicId && poll.topic()) {
      return TopicAbility.canAddGuests(poll.topic());
    }
    if (poll.groupId) {
      const user = Session.user();
      const group = poll.group();
      return group.isEnabled() && !!group.parentOrSelf().subscription?.allow_guests &&
        (group.adminsOrModeratorsInclude(user) || (group.membersCanAddGuests && group.membersInclude(user)));
    }
    return !poll.id;
  },

  canViewAnonymousVoters(poll) {
    return poll.anonymous && poll.showResults();
  }
};
