import BaseModel from '@/shared/record_store/base_model';
import { I18n } from '@/i18n';
import Records from '@/shared/services/records';
import { extractHeadings, suggestPinnedTitle } from '@/shared/helpers/extract_headings.mjs';

export default class TopicItemModel extends BaseModel {
  static singular = 'topicItem';
  static plural = 'topicItems';
  static indices = ['topicId', 'sequenceId', 'position', 'depth', 'parentId', 'positionKey'];
  static uniqueIndices = ['id'];

  constructor(...args) {
    super(...args);
  }

  relationships() {
    this.belongsTo('parent', { from: 'topicItems' });
    this.belongsTo('replyParent', { from: 'topicItems' });
    this.belongsTo('actor', { from: 'users' });
    this.belongsTo('topic');
  }

  defaultValues() {
    return {
      pinned: false,
      unpinnedAt: null,
      tags: [],
      itemableId: null,
      itemableType: null,
      topicId: null,
      sequenceId: null,
      positition: 0,
      showReplyForm: true
    };
  }

  parentOrSelf() {
    if (this.parentId) {
      return this.parent();
    } else {
      return this;
    }
  }

  isNested() { return this.depth > 1; }
  isSurface() { return this.depth === 1; }
  surfaceOrSelf() { if (this.isNested()) { return this.parent(); } else { return this; } }

  children() {
    return Records.topicItems.find({ parentId: this.id });
  }

  delete() {
    return this.deleted = true;
  }

  actorName() {
    if (this.actor()) {
      return this.actor().nameWithTitle(this.topic().group());
    } else {
      return I18n.global.t('common.anonymous');
    }
  }

  actorUsername() {
    if (this.actor()) { return this.actor().username; }
  }

  model() {
    return Records[BaseModel.itemTypeMap[this.itemableType]].find(this.itemableId);
  }

  isPollTopicItem() {
    return ['Poll', 'Outcome', 'Stance'].includes(this.itemableType);
  }

  isUnread() {
    return !this.topic().hasRead(this.sequenceId);
  }

  markAsRead() {
    return this.topic().markAsRead(this.sequenceId);
  }

  pin(title) {
    return Records.topicItems.remote.patchMember(this.id, 'pin', { pinned_title: title });
  }

  fillPinnedTitle() {
    return this.pinnedTitle = this.suggestedTitle();
  }

  suggestedTitle() {
    return suggestPinnedTitle(this.model(), this.actor()?.name || '');
  }

  unpin() { return Records.topicItems.remote.patchMember(this.id, 'unpin'); }

  headings(maxLevel = 3) {
    const model = this.model();
    if (!model || model.discardedAt) { return []; }
    const field = this.kind === 'new_comment'
      ? 'body'
      : (this.kind === 'poll_created' ? 'details' : (this.kind === 'outcome_created' ? 'statement' : null));
    if (!field) { return []; }
    const format = model[`${field}Format`] || 'html';
    const body = model.translationId ? model.translation()?.fields?.[field] : model[field];
    return extractHeadings(body, format, { maxLevel });
  }

  hasHeadings() {
    return this.headings(3).length > 0;
  }

  inTimeline() {
    const model = this.model();
    if (!model || model.discardedAt || this.unpinnedAt) { return false; }
    return Boolean(this.pinned || this.hasHeadings());
  }

  isSelectedForMove() {
    const topic = this.topic();
    return topic.selectedTopicItemIds && (topic.selectedTopicItemIds.includes(this.id) || this.parentIsSelectedForMove());
  }

  parentIsSelectedForMove() {
    return this.parent() && this.parent().isSelectedForMove();
  }

  moveSelectionDisabled() {
    return this.parentIsSelectedForMove() || (this.parent() && (this.parent().kind === 'poll_created'));
  }
};
