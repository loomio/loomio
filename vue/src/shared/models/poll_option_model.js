import BaseModel  from  '@/shared/record_store/base_model';
import { exact } from '@/shared/helpers/format_time';
import { parseISO } from 'date-fns';
import { I18n } from '@/i18n';

export default class PollOptionModel extends BaseModel {
  static singular = 'pollOption';
  static plural = 'pollOptions';
  static indices = ['pollId'];
  static uniqueIndices = ['id'];
  static serializableAttributes = ['id', 'name', 'icon', 'priority', 'meaning', 'prompt', 'testOperator', 'testPercent', 'testAgainst', 'excludeFromVotesCast'];

  defaultValues() {
    return {
      scoresByVoter: {},
      name: null,
      icon: null,
      meaning: null,
      prompt: null,
      priority: null,
      testOperator: null,
      testPercent: null,
      testAgainst: null,
      excludeFromVotesCast: false,
      _destroy: null
    };
  }

  relationships() {
    this.belongsTo('poll');
    this.belongsTo('translation');
  }

  stances() {
    return this.poll().latestStances().filter(s => s.pollOptionIds().includes(this.id));
  }

  beforeRemove() {
    return this.stances().forEach(stance => stance.remove());
  }

  optionName() {
    const poll = this.poll();
    switch (poll.pollOptionNameFormat) {
      case 'plain': return this.translationId ? this.translation().fields.name : this.name;
      case 'i18n': return I18n.global.t('poll_' + poll.pollType + '_options.' + this.name);
      case 'iso8601': return exact(parseISO(this.name));
      default:
        return console.error('unsupported option format', poll.pollOptionNameFormat);
    }
  }
};
