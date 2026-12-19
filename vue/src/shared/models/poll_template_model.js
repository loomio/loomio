import BaseModel        from '@/shared/record_store/base_model';
import AppConfig        from '@/shared/services/app_config';
import Session          from '@/shared/services/session';
import { pick, camelCase } from 'lodash-es';
import { startOfHour, addDays } from 'date-fns';
import { I18n }             from '@/i18n';
import Records from '@/shared/services/records';

export default class PollTemplateModel extends BaseModel {
  static singular = 'pollTemplate';
  static plural = 'pollTemplates';
  static uniqueIndices = ['id', 'key'];
  static indices = ['groupId'];

  config() {
    return AppConfig.pollTypes[this.pollType];
  }

  defaultValues() {
    return {
      anonymous: false,
      weightedVoting: false,
      groupId: null,
      title: '',
      details: '',
      detailsFormat: 'html',
      defaultDurationInDays: 7,
      specifiedVotersOnly: false,
      voterAudience: 'group',
      pollType: null,
      chartType: null,
      scoreMin: null,
      scoreMax: null,
      choiceCountMin: null,
      choiceCountMax: null,
      pointsPerVoter: null,
      canRespondMaybe: true,
      meetingDuration: null,
      limitReasonLength: true,
      stanceReasonRequired: 'optional',
      tags: [],
      files: null,
      imageFiles: null,
      attachments: [],
      linkPreviews: [],
      notifyOnClosingSoon: 'voters_uncast',
      reasonPrompt: null,
      processName: null,
      processSubtitle: null,
      processIntroduction: null,
      processIntroductionFormat: 'html',
      processUrl: null,
      pollOptions: [],
      pollOptionNameFormat: 'plain',
      shuffleOptions: false,
      showNoneOfTheAbove: false,
      hideResults: 'off',
      position: 0,
      quorumPct: null,
      quorumOperator: 'gte',
      outcomeStatement: null,
      outcomeStatementFormat: 'html',
      outcomeReviewDueInDays: null,
      example: false,
      allowComments: true,
      allowReactions: true,
      commentLengthMax: null,
      attachmentsAdminOnly: false,
      stvSeats: 1,
      stvMethod: 'scottish',
      stvQuota: 'droop',
      hiddenAt: null,
      discardedAt: null
    };
  }

  collabKeyParams(){
    return [this.groupId, this.key];
  }

  relationships() {
    this.belongsTo('author', {from: 'users'});
    return this.belongsTo('group');
  }

  buildPoll() {
    const poll = Records.polls.build();

    // Options are copied as nested attributes below, and voter_audience stays on the template.
    const settings = AppConfig.templateSettings.poll_template.filter(name => !['poll_options', 'voter_audience'].includes(name));
    const attrs = pick(this, settings.map(camelCase));
    attrs.tags = this.tags.slice();
    attrs.groupId = this.groupId;
    attrs.pollTemplateId = this.id;
    attrs.pollTemplateKey = this.key;
    attrs.authorId = Session.userId;
    attrs.closingAt = startOfHour(addDays(new Date(), this.defaultDurationInDays));
    attrs.pollOptionsAttributes = this.pollOptionsAttributes();

    poll.update(attrs);
    return poll;
  }

  pollOptionsAttributes() {
    return this.pollOptions.map(o => ({
      name: o.name,
      meaning: o.meaning,
      prompt: o.prompt,
      icon: o.icon,
      testOperator: o.test_operator,
      testPercent: o.test_percent,
      testAgainst: o.test_against,
      excludeFromVotesCast: Boolean(o.exclude_from_votes_cast)
    }));
  }

  translatedPollType() {
    return I18n.global.t(`poll_types.${this.pollType}`);
  }
};
