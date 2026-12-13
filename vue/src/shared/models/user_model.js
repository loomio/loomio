import BaseModel from '@/shared/record_store/base_model';
import AppConfig from '@/shared/services/app_config';
import { find, filter, flatten, uniq, head, compact, map, truncate  } from 'lodash-es';

import Records from '@/shared/services/records';

export default class UserModel extends BaseModel {
  static singular = 'user';
  static plural = 'users';
  static uniqueIndices = ['id'];

  relationships() {
    return this.hasMany('memberships', {find: {revokedAt: null}});
  }

  defaultValues() {
    return {
      autodetectTimeZone: false,
      shortBio: '',
      shortBioFormat: 'html',
      files: null,
      imageFiles: null,
      attachments: [],
      linkPreviews: [],
      locale: AppConfig.defaultLocale,
      experiences: [],
      dateTimePref: 'day_iso'
    };
  }

  nameOrEmail() {
    return this.name || this.email || this.username || this.placeholderName;
  }

  nameOrUsername() {
    return this.name || this.username;
  }

  simpleBio() {
    return truncate((this.shortBio || '').replace(/<\/?[^>]+(>|$)/g, ""), {length: 70});
  }

  localeName() {
    return (find(AppConfig.locales, h => h.key === this.locale) || {}).name;
  }

  adminMemberships() {
    return Records.memberships.find({userId: this.id, admin: true, revokedAt: null});
  }

  groupIds() {
    return map(this.memberships(), 'groupId');
  }

  groups() {
    return Records.groups.collection.chain().
      find({id: { $in: this.groupIds() }}).
      simplesort('fullName').data().filter(group => !group.isDiscarded());
  }

  parentGroups() {
    return filter(this.groups(), group => !group.parentId);
  }

  inboxGroups() {
    return flatten([this.parentGroups(), this.orphanSubgroups()]);
  }

  allThreads() {
    return flatten(this.groups().map(group => group.discussions())
    );
  }

  orphanSubgroups() {
    return filter(this.groups(), group => {
      return group.parentId && !group.parent().membersInclude(this);
    });
  }

  orphanParents() {
    return uniq(compact(this.orphanSubgroups().map(group => group.parentId && group.parent())));
  }

  membershipFor(group) {
    if (!group) { return; }
    return Records.memberships.find({groupId: group.id, userId: this.id, revokedAt: null})[0];
  }

  // Mirrors User#email_invitations_allowed?: an accepted membership in any
  // enabled organisation whose subscription allows email invitations.
  emailInvitationsAllowed() {
    if (!AppConfig.features?.app?.subscriptions) { return true; }
    return this.memberships().some(membership => {
      if (!membership.acceptedAt) { return false; }
      const group = membership.group();
      if (!group) { return false; }
      const root = group.parentOrSelf() || group;
      return root.isEnabled() && root.subscription?.allow_email_invitations !== false;
    });
  }

  firstName() {
    if (this.name) { return head(this.name.split(' ')); }
  }

  saveVolume(volumeEmail, volumePush, applyToAll) {
    this.processing = true;
    const params = {
      apply_to_all: applyToAll
    };
    if (volumeEmail != null) params.volume_email = volumeEmail;
    if (volumePush != null) params.volume_push = volumePush;
    return Records[this.constructor.plural].remote.post('set_volume', params).then(() => {
      if (!applyToAll) { return; }
      const topicAttributes = {};
      const membershipAttributes = {};
      if (volumeEmail != null) {
        topicAttributes.readerVolumeEmail = null;
        membershipAttributes.volumeEmail = volumeEmail;
      }
      if (volumePush != null) {
        topicAttributes.readerVolumePush = null;
        membershipAttributes.volumePush = volumePush;
      }
      this.allThreads().forEach(thread => thread.topic().update(topicAttributes));
      return this.memberships().forEach(membership => membership.update(membershipAttributes));
    }).finally(() => {
      return this.processing = false;
    });
  }

  hasExperienced(key, group) {
    if (group && this.isMemberOf(group)) {
      return this.membershipFor(group).experiences[key];
    } else {
      return this.experiences[key];
    }
  }

  title(group) {
    return this.titles[group.id] || this.titles[group.parentId];
  }

  nameWithTitle(group) {
    const name = this.nameOrEmail();
    if (!group) { return name; }
    const titles = this.titles || {};
    return compact([name, (titles[group.id] || titles[group.parentId])]).join(' · ');
  }
};
