import openModal from '@/shared/helpers/open_modal';
import TranslationAbility from '@/shared/abilities/translation_ability';
import OutcomeAbility from '@/shared/abilities/outcome_ability';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import BookmarkService from '@/shared/services/bookmark_service';

export default new class OutcomeService {
  actions(outcome) {
    const poll = outcome.poll();
    const user = Session.user();

    return {
      ...BookmarkService.actions(outcome),

      create_event: {
        name: 'calendar.create_event',
        icon: 'mdi-calendar-check',
        dock: 2,
        canPerform() {
          return poll.pollType === 'availability' && !!outcome.pollOptionId && outcome.latest && OutcomeAbility.canCreate(poll);
        },
        to() { return {path: '/p/new', query: {source_poll: poll.key}}; }
      },

      translate_outcome: {
        name: 'common.action.translate',
        icon: 'mdi-translate',
        dock: 3,
        canPerform() {
          return TranslationAbility.canTranslate(outcome);
        },
        perform() {
          return Records.translations.addTo(outcome, Session.user().locale)
        }
      },

      untranslate_outcome: {
        name: 'common.action.original',
        icon: 'mdi-translate',
        dock: 3,
        canPerform() {
          return TranslationAbility.canUntranslate(outcome);
        },
        perform() {
          return outcome.translationId = null;
        }
      },

      react: {
        dock: 1,
        canPerform() {
          const topic = poll.topic();
          return poll.membersInclude(user) && (!topic || topic.allowReactions);
        }
      },

      edit_outcome: {
        name: 'common.action.edit',
        icon: 'mdi-pencil',
        dock: 1,
        canPerform() { return OutcomeAbility.canCreate(poll); },
        perform() {
          return openModal({
            component: 'PollCommonOutcomeModal',
            props: {
              outcome: outcome.clone()
            }
          });
        }
      },

      show_history: {
        icon: 'mdi-history',
        name: 'action_dock.show_edits',
        dock: 1,
        canPerform() { return outcome.edited(); },
        perform() {
          return openModal({
            component: 'RevisionHistoryModal',
            props: {
              model: outcome
            }
          });
        }
      },

      notification_history: {
        name: 'action_dock.notification_history',
        icon: 'mdi-alarm-check',
        menu: true,
        perform() {
          return openModal({
            component: 'AnnouncementHistory',
            props: {
              model: outcome
            }
          });
        },
        canPerform() { return poll.topic().membersInclude(user); }
      }
    };
  }
};
