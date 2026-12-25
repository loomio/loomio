import BaseModel        from '@/shared/record_store/base_model';
import AppConfig        from '@/shared/services/app_config';
import Session          from '@/shared/services/session';
import { I18n }             from '@/i18n';
import { addDays, startOfHour, differenceInHours } from 'date-fns';
import { snakeCase, camelCase, cloneDeep, mapKeys, pick, compact, head, orderBy, sortBy, map, flatten, slice, uniq, isEqual, shuffle } from 'lodash-es';
import Records from '@/shared/services/records';

export default class PollModel extends BaseModel {
  static singular = 'poll';
  static plural = 'polls';
  static uniqueIndices = ['id', 'key'];
  static indices = ['authorId', 'groupId', 'topicId'];

  collabKeyParams() {
    return [this.groupId, this.sourceTemplateId, this.pollTemplateId, this.pollTemplateKey];
  }

  config() {
    return AppConfig.pollTypes[this.pollType] || {};
  }

  i18n() {
    return AppConfig.pollTypes[this.pollType].i18n;
  }

  pollTypeKey() {
    return `poll_types.${this.pollType}`;
  }

  voteSuccessKey(actionName) {
    if (this.pollType === 'event') return 'calendar.attendance_recorded';
    return `poll_${this.pollType}_vote_form.stance_${actionName}`;
  }

  poll() { return this; }

  defaultValues() {
    return {
      title: '',
      titlePlaceholder: null,
      closingAt: null,
      openingAt: null,
      openNow: false,
      openedAt: null,
      customize: false,
      details: '',
      detailsFormat: 'html',
      voteCountCast: 0,
      voteWeightEligible: null,
      voteWeightCast: null,
      voteWeightUncast: null,
      voteWeightNoneOfTheAbove: null,
      defaultDurationInDays: null,
      specifiedVotersOnly: false,
      pollOptionNames: [],
      pollType: 'proposal',
      chartColumn: null,
      chartType: null,
      scoreMin: null,
      scoreMax: null,
      choiceCountMin: null,
      choiceCountMax: null,
      pointsPerVoter: null,
      canRespondMaybe: true,
      meetingDuration: null,
      timeZone: null,
      eventStartsAt: null,
      eventEndsAt: null,
      eventAllDay: false,
      eventLocation: '',
      eventCancelledAt: null,
      calendarSequence: null,
      sourceOutcomeId: null,
      limitReasonLength: true,
      stanceReasonRequired: 'optional',
      reasonPrompt: null,
      files: null,
      imageFiles: null,
      attachments: [],
      linkPreviews: [],
      notifyOnClosingSoon: 'voters_uncast',
      notifyOnOpen: true,
      results: [],
      meetingDuration: null,
      pollTemplateId: null,
      pollTempalteKey: null,
      pollOptionIds: [],
      pollOptionNameFormat: null,
      recipientMessage: null,
      recipientAudience: null,
      recipientUserIds: [],
      recipientChatbotIds: [],
      recipientEmails: [],
      includeActor: true,
      notifyRecipients: true,
      shuffleOptions: false,
      showNoneOfTheAbove: false,
      tags: [],
      hideResults: 'off',
      legacyAnonymousVoteReasonsCount: 0,
      anonymousVoterEligible: false,
      anonymousBallotSubmitted: false,
      voterHasAccess: false,
      weightedVoting: false,
      quorumPct: null,
      quorumOperator: 'gte',
      scoresByOption: [],
      topicId: null,
      allowComments: true,
      allowReactions: true,
      commentLengthMax: null,
      attachmentsAdminOnly: false,
      stvSeats: 1,
      stvMethod: 'scottish',
      stvQuota: 'droop',
      stvResults: null
    };
  }

  pollTemplateKeyOrId() {
    return this.pollTemplateId || this.pollTemplateKey;
  }

  update(attributes) {
    const previousSequence = this.calendarSequence;
    super.update(attributes);
    // Shared updates cannot carry a member's private current stance. Fetch it
    // again when a calendar revision may have reset attendance confirmations.
    if (this.pollType === 'event' && previousSequence != null && attributes.calendarSequence != null &&
        previousSequence !== attributes.calendarSequence && this.id && AppConfig.currentUserId) {
      Records.polls.remote.fetchById(this.id).catch(() => {});
    }
  }

  clonePoll() {
    const clone = this.clone();
    clone.id = null;
    clone.key = null;
    clone.sourceTemplateId = this.id;
    clone.authorId = Session.userId;
    clone.groupId = null;
    clone.topicId = null;

    clone.template = false;
    clone.closingAt = startOfHour(addDays(new Date(), this.defaultDurationInDays || 7));

    if (this.pollOptionsAttributes) {
      clone.pollOptionsAttributes = this.pollOptionsAttributes;
    } else {
      clone.pollOptionsAttributes = this.pollOptions().map(o => {
          return {
            name: o.name,
            meaning: o.meaning,
            prompt: o.prompt,
            icon: o.icon,
            testOperator: o.testOperator,
            testPercent: o.testPercent,
            testAgainst: o.testAgainst,
            excludeFromVotesCast: Boolean(o.excludeFromVotesCast)
          };
      });
    }

    clone.openingAt = null;
    clone.openedAt = null;
    clone.closedAt = null;
    clone.createdAt = null;
    clone.updatedAt = null;
    if (clone.pollType === 'event') {
      clone.eventStartsAt = null;
      clone.eventEndsAt = null;
      clone.eventCancelledAt = null;
      clone.sourceOutcomeId = null;
    }
    clone.voteCountCast = null;
    clone.voteCountUncast = null;
    clone.voteWeightEligible = null;
    clone.voteWeightCast = null;
    clone.voteWeightUncast = null;
    clone.voteWeightNoneOfTheAbove = null;
    return clone;
  }

  clonePollOptions() {
    return this.pollOptions().map(o => {
      return {
        id: o.id,
        name: o.name,
        meaning: o.meaning,
        prompt: o.prompt,
        icon: o.icon,
        testOperator: o.testOperator,
        testPercent: o.testPercent,
        testAgainst: o.testAgainst,
        excludeFromVotesCast: Boolean(o.excludeFromVotesCast)
      };
    });
  }

  buildTemplate() {
    // Copy reusable configuration only; voting records, results, and lifecycle
    // timestamps belong to the source poll and must never become template data.
    const template = Records.pollTemplates.build();
    const settings = AppConfig.templateSettings.poll_template.filter(name => !['poll_options', 'voter_audience'].includes(name));
    const attrs = cloneDeep(pick(this, settings.map(camelCase)));
    const sourceTemplate = this.pollTemplateKeyOrId() && Records.pollTemplates?.find?.(this.pollTemplateKeyOrId());
    attrs.voterAudience = this.specifiedVotersOnly
      ? (sourceTemplate?.voterAudience === 'delegates' ? 'delegates' : 'none')
      : 'group';
    const topic = this.topic();
    Object.assign(attrs, pick(topic, ['allowComments', 'allowReactions', 'commentLengthMax', 'attachmentsAdminOnly']));
    attrs.tags = this.createdTopicItem().tags.slice();
    attrs.groupId = this.groupId;
    attrs.processName = this.title;
    attrs.title = null;
    attrs.titlePlaceholder = this.title;
    // Polls may leave election settings implicit; templates store their defaults.
    ['stvSeats', 'stvMethod', 'stvQuota'].forEach(name => attrs[name] = this[name] ?? template[name]);
    const openingAt = this.openedAt || this.openingAt;
    attrs.defaultDurationInDays = openingAt && this.closingAt
      ? Math.max(1, Math.ceil(differenceInHours(this.closingAt, openingAt) / 24))
      : 7;
    const optionSettings = AppConfig.templateSettings.poll_option.map(camelCase);
    attrs.pollOptions = this.pollOptions().map(option => mapKeys(pick(option, optionSettings), (_, key) => snakeCase(key)));
    template.update(attrs);
    return template;
  }

  defaulted(attr) {
    if (this[attr] === null) {
      return AppConfig.pollTypes[this.pollType].defaults[snakeCase(attr)];
    } else {
      return this[attr];
    }
  }

  audienceValues() {
    return {name: this.group().name};
  }

  relationships() {
    this.belongsTo('author', {from: 'users'});
    this.belongsTo('discussion');
    this.belongsTo('group');
    this.belongsTo('translation');
    this.hasMany('stances');
    this.hasMany('versions');
  }

  pieSlices() {
    let slices = [];
    if ((this.pollType === 'count') && this.results.find(r => r.icon === 'agree')) {
      const agree = this.results.find(r => r.icon === 'agree');
      if (agree.score < this.agreeTarget) {
        const pct = (parseFloat(agree.score) / parseFloat(this.agreeTarget)) * 100;
        slices.push({
          value: pct,
          color: agree.color
        });
        slices.push({
          value: 100 - pct,
          color: "#ddd"
        });
      } else {
        slices.push({
          value: 100,
          color: agree.color
        });
      }
    } else {
      slices = this.results.filter(r => r[this.chartColumn]).map(r => {
        return {
          value: r[this.chartColumn],
          color: r.color
        };
      });
    }
    return slices;
  }

  pollOptions() {
    const options = (Records.pollOptions.collection.chain().find({pollId: this.id, id: {$in: this.pollOptionIds}}).data());
    return orderBy(options, 'priority');
  }

  showOptionThreshold() {
    return this.pollOptions().some((o) => o.thresholdPct)
  }

  pollOptionsForVoting() {
    if (this.shuffleOptions) {
      return shuffle(this.pollOptions());
    } else {
      return this.pollOptions();
    }
  }

  bestNamedId() {
    if (this.id) { return { poll_id: this.id }; }
    if (this.discussionId) { return { discussion_id: this.discussionId }; }
    if (this.topicId) { return { topic_id: this.topicId }; }
    if (this.groupId) { return { group_id: this.groupId }; }
    return {};
  }

  voters() {
    return this.latestStances().map(stance => stance.participant());
  }

  members() {
    return ((this.group() && this.group().members()) || []).concat(this.voters());
  }

  adminsInclude(user) {
    return this.topic().adminsInclude(user);
  }

  // Thread members, as on the server. Voting rights come from stances.
  membersInclude(user) {
    return this.topic().membersInclude(user);
  }

  stanceFor(user) {
    if (user.id === Session.userId) {
      return this.myStance();
    } else {
      return head(orderBy(Records.stances.find({pollId: this.id, participantId: user.id, latest: true, revokedAt: null}), 'createdAt', 'desc'));
    }
  }

  myStance() {
    return Records.stances.find({id: this.myStanceId, revokedAt: null})[0];
  }

  iHaveVoted() {
    if (this.anonymous) {
      return this.anonymousBallotSubmitted;
    }
    return this.myStanceId && this.myStance() && this.myStance().castAt;
  }

  // Matches the server's Poll#results_available?: until-closed polls hide
  // results from everyone until they close.
  resultsAvailable() {
    return this.hideResults !== 'until_closed' || !!this.closedAt;
  }

  // Until-vote polls also wait for this user's vote.
  showResults() {
    return !!this.closingAt && this.resultsAvailable() &&
      (this.hideResults !== 'until_vote' || !!this.closedAt || !!this.iHaveVoted());
  }

  optionsDiffer(options) {
    return !isEqual( sortBy( this.pollOptionIds ), sortBy( options.map((o) => o.id) ) )
  }

  iCanVote() {
    if (!this.voterHasAccess) { return false; }
    if (this.anonymous) {
      return this.isVotable() && this.anonymousVoterEligible && !this.anonymousBallotSubmitted;
    }
    return this.isVotable() && !!this.myStance();
  }

  isBlank() {
    return (this.details === '') || (this.details === null) || (this.details === '<p></p>');
  }

  authorName() {
    return this.author().nameWithTitle(this.group());
  }

  reactions() {
    return Records.reactions.find({reactableId: this.id, reactableType: "Poll"});
  }

  votersCastIds() {
    return uniq(flatten(this.results.map(o => o.voter_ids)));
  }

  // who's voted?
  votersCast() {
    return Records.users.find(this.votersCastIds());
  }

  outcome() {
    return Records.outcomes.find({pollId: this.id, latest: true})[0];
  }

  createdTopicItem() {
    return Records.topicItems.find({itemableId: this.id, kind: 'poll_created'})[0];
  }

  latestStances(order, limit) {
    if (order == null) { order = '-createdAt'; }
    return slice(sortBy(Records.stances.find({pollId: this.id, latest: true, revokedAt: null}), order), 0, limit);
  }

  latestCastStances() {
    return Records.stances.collection.chain().find({
      pollId: this.id,
      latest: true,
      revokedAt: null,
      castAt: {$ne: null}
    }).data();
  }

  isOpened() {
    return !!this.openedAt;
  }

  // Matches the server's Poll#scheduled?.
  isScheduled() {
    return !!this.openingAt && !this.isOpened();
  }

  // Matches the server's Poll#draft?.
  isDraft() {
    return !this.isOpened() && !this.isScheduled() && !this.isClosed();
  }

  isUnopened() {
    return !this.isOpened() && !this.isClosed();
  }

  // Match the server's Poll#active?: voting ends at closingAt, even before the
  // expiry job sets closedAt.
  isVotable() {
    return !this.discardedAt && !!this.closingAt && (this.closingAt > new Date()) &&
      (this.closedAt == null) && this.isOpened();
  }

  isClosed() {
    return (this.closedAt != null);
  }

  open(params = {}) {
    this.processing = true;
    return Records.polls.remote.postMember(this.key, 'open', params)
      .finally(() => { return this.processing = false; });
  }

  close() {
    this.processing = true;
    return Records.polls.remote.postMember(this.key, 'close')
    .finally(() => { return this.processing = false; });
  }

  reopen() {
    this.processing = true;
    return Records.polls.remote.postMember(this.key, 'reopen', {
      poll: {
        closing_at: this.closingAt,
        opening_at: this.openingAt,
        notify_on_closing_soon: this.notifyOnClosingSoon
      }
    }).finally(() => { return this.processing = false; });
  }

  notifyAction() {
    if (this.isNew()) {
      return 'publish';
    } else {
      return 'edit';
    }
  }

  translatedPollType() {
    return I18n.global.t(`poll_types.${this.pollType}`);
  }

  translatedPollTypeCaps() {
    if (this.pollType === 'poll') {
      return I18n.global.t('poll_common_form.voting_methods.choose');
    }
    return I18n.global.t(`decision_tools_card.${this.pollType}_title`);
  }

  addOption(option) {
    if (this.pollOptionNames.includes(option) || !option) { return false; }
    this.pollOptionNames.push(option);
    if (this.pollType === "meeting") { this.pollOptionNames.sort(); }
    return option;
  }

  hasVariableScore() {
    return this.defaulted('scoreMin') !== this.defaulted('scoreMax');
  }

  singleChoice() {
    let middle;
    return this.defaulted('choiceCountMin') === (middle = this.defaulted('choiceCountMax')) && middle === 1;
  }

  hasOptionIcon() {
    return this.config().has_option_icon;
  }

  datesAsOptions() {
    return this.pollOptionNameFormat === 'iso8601';
  }

  removeOrphanOptions() {
    return this.pollOptions().forEach(option => {
      if (!this.pollOptionNames.includes(option.name)) { return option.remove(); }
    });
  }

  topic() {
    if (this.topicId) { return Records.topics.find(this.topicId); }
  }

  isTopicable() {
    const topic = this.topic();
    return Boolean(topic && topic.topicableType === 'Poll' && topic.topicableId === this.id);
  }

  maxDepth() {
    return this.topic().maxDepth;
  }
};
