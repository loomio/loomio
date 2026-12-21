import BaseModel  from '@/shared/record_store/base_model';
import RangeSet   from '@/shared/services/range_set';
import Records    from '@/shared/services/records';
import Session    from '@/shared/services/session';
import { head, last, isArray, isEqual, throttle } from 'lodash-es';

export default class TopicModel extends BaseModel {
  static singular = 'topic';
  static plural = 'topics';
  static uniqueIndices = ['id'];
  static indices = ['topicableId'];

  constructor(...args) {
    super(...args);
    this.readRangesPending = [];
    this.updateReadRanges = throttle(function() {
      // Submit only this viewing batch: historical read ranges must not clear
      // new notifications about other items that have not been revisited.
      const ranges = RangeSet.reduce(this.readRangesPending);
      this.readRangesPending = [];
      return Records.topics.remote.patchMember(this.id, 'mark_as_read', {ranges: RangeSet.serialize(ranges)});
    }, 2000);
  }

  defaultValues() {
    return {
      itemsCount: 0,
      usersNotifiedCount: null,
      ranges: [],
      readRanges: [],
      maxDepth: 3,
      newestFirst: false,
      pollsOneAtATime: false,
      allowComments: true,
      allowReactions: true,
      commentLengthMax: null,
      attachmentsAdminOnly: false,
      activePollsCount: 0,
      tasksDoneCount: 0,
      tasksTotalCount: 0,
      lastActivityAt: null,
      topicableId: null,
      topicableType: null,
      recipientAudience: null,
      recipientUserIds: [],
      recipientChatbotIds: [],
      recipientEmails: [],
      tags: [],
      recentParticipantIds: [],
      directMemberIds: [],
      directMembersCount: 0,
      hasTaggedReplies: false,
      selectedTopicItemIds: [],
      discardedAt: null,
      lockedAt: null,
      lockerId: null,
      pinnedAt: null,
      private: this.group().discussionPrivacyOptions !== 'public_only',
      // reader state
      topicReaderId: null,
      readerVolumeEmail: null,
      readerVolumePush: null,
      lastReadAt: null,
      dismissedAt: null,
      readerInviterId: null,
      readerGuest: false,
      readerAdmin: false
    };
  }

  relationships() {
    this.belongsToPolymorphic('topicable');
    this.belongsTo('group');
    this.belongsTo('locker', {from: 'users'});
  }

  discussion() {
    return this.topicableType === 'Discussion' ? Records.discussions.find(this.topicableId) : null
  }

  get title() {
    return this.topicable().title;
  }

  author() { return this.topicable().author(); }

  recentParticipants() {
    return (this.recentParticipantIds || [])
      .map(id => Records.users.find(id))
      .filter(Boolean);
  }

  isDirect() {
    return !this.groupId;
  }

  directMembers() {
    return (this.directMemberIds || [])
      .map(id => Records.users.find(id))
      .filter(Boolean);
  }

  otherDirectMembers() {
    const currentUserId = Session.userId;
    return this.directMembers().filter(user => user.id !== currentUserId);
  }

  otherDirectMembersCount() {
    const others = this.otherDirectMembers();
    if (!this.directMembersCount) { return others.length; }
    const currentUserId = Session.userId;
    const selfIncluded = Boolean(currentUserId) && (
      this.readerGuest ||
      (this.directMemberIds || []).includes(currentUserId)
    );
    return Math.max(others.length, this.directMembersCount - (selfIncluded ? 1 : 0));
  }

  hasUnreadActivity() {
    return this.isUnread() && (this.unreadItemsCount() > 0);
  }

  isDismissed() {
    return this.dismissedAt != null && this.dismissedAt >= this.lastActivityAt;
  }

  createdTopicItem() {
    return this.topicable().createdTopicItem();
  }

  hasRead(id) {
    return RangeSet.includesValue(this.readRanges, id);
  }

  markAsRead(id) {
    // A new reaction can notify us about an item whose content is already read.
    if (this.hasRead(id) && !Records.notifications.unreadForTopicItem(this.id, id).length) { return; }
    if (!this.hasRead(id)) {
      this.readRanges.push([id, id]);
      this.readRanges = RangeSet.reduce(this.readRanges);
    }
    this.readRangesPending.push([id, id]);
    Records.notifications.viewedForTopicItem(this.id, id);
    return this.updateReadRanges();
  }

  update(attributes) {
    if (isArray(this.readRanges) && isArray(attributes.readRanges) && !isEqual(attributes.readRanges, this.readRanges)) {
      attributes.readRanges = RangeSet.reduce(this.readRanges.concat(attributes.readRanges));
    }
    this.baseUpdate(attributes);
    return this.readRanges = RangeSet.intersectRanges(this.readRanges, this.ranges);
  }

  firstSequenceId() {
    return (head(this.ranges) || [])[0];
  }

  lastSequenceId() {
    return (last(this.ranges) || [])[1];
  }

  unreadRanges() {
    return RangeSet.subtractRanges(this.ranges, this.readRanges);
  }

  readItemsCount() {
    return RangeSet.length(this.readRanges);
  }

  unreadItemsCount() {
    return this.itemsCount - this.readItemsCount();
  }

  isUnread() {
    return !this.isDismissed() && ((this.lastReadAt == null) || (this.unreadItemsCount() > 0));
  }

  volume() {
    const rank = { quiet: 1, normal: 2, loud: 3 };
    const volume = rank[this.readerVolumePush] > rank[this.readerVolumeEmail]
      ? this.readerVolumePush
      : this.readerVolumeEmail;
    return volume;
  }

  notificationVolumeState(emailCatchUpEnabled = false, deviceNotificationsAvailable = true) {
    const emailEnabled = ['normal', 'loud'].includes(this.readerVolumeEmail);
    const deviceEnabled = deviceNotificationsAvailable && ['normal', 'loud'].includes(this.readerVolumePush);
    const allActivity = this.readerVolumeEmail === 'loud' || (deviceNotificationsAvailable && this.readerVolumePush === 'loud');

    if (emailEnabled && deviceEnabled) return allActivity ? 'email_and_device_all_activity' : 'email_and_device';
    if (emailEnabled) return allActivity ? 'email_all_activity' : 'email';
    if (deviceEnabled) return allActivity ? 'device_all_activity' : 'device';
    return emailCatchUpEnabled ? 'catch_up' : 'none';
  }

  membersInclude(user) {
    if (this.readerGuest && Session.userId === user.id) { return true; }
    const group = this.group();
    return group && group.membersInclude(user);
  }

  adminsInclude(user) {
    if (this.readerAdmin && Session.userId === user.id) { return true; }
    const group = this.group();
    return group && group.adminsOrModeratorsInclude(user);
  }

  membership() {
    return Records.memberships.find({userId: Session.userId, groupId: this.groupId, revokedAt: null})[0];
  }

  savePin() {
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'pin').finally(() => { this.processing = false; });
  }

  saveUnpin() {
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'unpin').finally(() => { this.processing = false; });
  }

  lock() {
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'lock').finally(() => { this.processing = false; });
  }

  unlock() {
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'unlock').finally(() => { this.processing = false; });
  }

  dismiss() {
    this.update({dismissedAt: new Date});
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'dismiss').finally(() => { this.processing = false; });
  }

  recall() {
    this.update({dismissedAt: null});
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'recall').finally(() => { this.processing = false; });
  }

  saveVolume(volumeEmail, volumePush, applyToAll) {
    if (applyToAll == null) { applyToAll = false; }
    this.processing = true;
    if (applyToAll) {
      return this.membership().saveVolume(volumeEmail, volumePush).finally(() => { this.processing = false; });
    } else {
      const attributes = {};
      const params = {};
      if (volumeEmail != null) {
        attributes.readerVolumeEmail = volumeEmail;
        params.volume_email = volumeEmail;
      }
      if (volumePush != null) {
        attributes.readerVolumePush = volumePush;
        params.volume_push = volumePush;
      }
      this.update(attributes);
      return Records.topics.remote.patchMember(this.id, 'set_volume', params).finally(() => {
        this.processing = false;
      });
    }
  }

  markAllAsRead() {
    this.readRanges = this.ranges.slice();
    return Records.topics.remote.patchMember(this.id, 'mark_as_read', {ranges: RangeSet.serialize(this.readRanges)});
  }

  markAsSeen() {
    if (this.lastReadAt) { return; }
    Records.topics.remote.patchMember(this.id, 'mark_as_seen');
    return this.update({lastReadAt: new Date});
  }

  fetchUsersNotifiedCount() {
    return Records.fetch({
      path: 'announcements/users_notified_count',
      params: {topic_id: this.id}
    }).then(data => {
      this.usersNotifiedCount = data.count;
    });
  }

  isMuted() {
    return this.readerVolumeEmail === 'quiet' && this.readerVolumePush === 'quiet';
  }

  moveComments(selectedTopicItemIds) {
    this.processing = true;
    return Records.topics.remote.patchMember(this.id, 'move_comments', { selected_topic_item_ids: selectedTopicItemIds }).finally(() => { this.processing = false; });
  }

  discard() {
    this.processing = true;
    return Records.topics.remote.discard(this.id).finally(() => { this.processing = false; });
  }
};
