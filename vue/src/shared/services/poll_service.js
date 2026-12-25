import Session       from '@/shared/services/session';
import Records       from '@/shared/services/records';
import TranslationAbility from '@/shared/abilities/translation_ability';
import PollAbility from '@/shared/abilities/poll_ability';
import StanceAbility from '@/shared/abilities/stance_ability';
import StanceService from '@/shared/services/stance_service';
import LmoUrlService  from '@/shared/services/lmo_url_service';
import Flash          from '@/shared/services/flash';
import EventBus       from '@/shared/services/event_bus';
import openModal      from '@/shared/helpers/open_modal';
import { I18n }          from '@/i18n';
import { hardReload } from '@/shared/helpers/window';
import BookmarkService from '@/shared/services/bookmark_service';
import PollTemplateService from '@/shared/services/poll_template_service';
import { startOfHour, addDays, format } from 'date-fns';

function openSetOutcomeModal(poll) {
  Records.pollTemplates.findOrFetchByKeyOrId(poll.pollTemplateKeyOrId()).then(template => {
    const pollTemplate = template || {
      outcomeStatement: null,
      outcomeStatementFormat: Session.defaultFormat(),
      outcomeReviewDueInDays: null,
    };
    let reviewOn = null
    if (pollTemplate.outcomeReviewDueInDays) {
      reviewOn = format(startOfHour(addDays(new Date(), pollTemplate.outcomeReviewDueInDays)), 'yyyy-MM-dd')
    }
    openModal({
      component: 'PollCommonOutcomeModal',
      props: {
        outcome: Records.outcomes.build({
          groupId: poll.groupId,
          pollId: poll.id,
          statement: pollTemplate.outcomeStatement,
          statementFormat: pollTemplate.outcomeStatementFormat,
          reviewOn: reviewOn,
        })
      }
    });
  });
}

export default new class PollService {

  openSetOutcomeModal(poll) { openSetOutcomeModal(poll) }

  remindPreviewBatch(payload) {
    return Records.polls.remote.post('remind_preview', payload);
  }

  remindBatch(payload, { onComplete } = {}) {
    return Records.polls.remote.post('remind', payload).then(response => {
      const meta = response?.meta || {};
      Flash.success('batch_polls.reminded', {
        count: meta.updated_count ?? 0,
        users: meta.notified_users_count ?? 0
      });
      onComplete?.(response);
      return response;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }

  closeBatch(payload, { onComplete } = {}) {
    return Records.polls.remote.post('close', payload).then(response => {
      const meta = response?.meta || {};
      if (meta.refresh) { EventBus.$emit('refreshPollList'); }
      Flash.success('batch_polls.closed', { count: meta.updated_count ?? 0 });
      onComplete?.(response);
      return response;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }

  discardBatch(payload, { onComplete } = {}) {
    return Records.polls.remote.delete('discard', payload).then(response => {
      const meta = response?.meta || {};
      if (meta.refresh) { EventBus.$emit('refreshPollList'); }
      const args = { count: meta.updated_count ?? 0 };
      if (meta.undo) {
        Flash.undo('batch_polls.discarded', args, 'common.action.undo', () => this.performUndo(meta.undo, onComplete));
      } else {
        Flash.success('batch_polls.discarded', args);
      }
      onComplete?.(response);
      return response;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }

  performUndo(undo, onComplete) {
    if (!undo || !undo.method || !undo.path) { return Promise.resolve(); }
    return Records.polls.remote[undo.method](undo.path, undo.params).then(response => {
      const meta = response?.meta || {};
      EventBus.$emit('refreshPollList');
      const key = undo.path === 'undiscard' ? 'batch_polls.undiscarded' : 'batch_topics.undone';
      Flash.success(key, { count: meta.updated_count ?? 0 });
      onComplete?.(response);
      return response;
    }).catch(error => {
      Flash.serverError(error);
      throw error;
    });
  }

  actions(poll, vm, topic_item) {
    if (!poll || !poll.config()) { return {}; }
    return {
      ...BookmarkService.actions(poll),

      cancel_event: {
        name: 'calendar.cancel_event',
        icon: 'mdi-calendar-remove',
        menu: true,
        canPerform() { return poll.pollType === 'event' && !poll.eventCancelledAt && PollAbility.canDestroy(poll); },
        perform() {
          return openModal({ component: 'ConfirmModal', props: { confirm: {
            submit: () => Records.polls.remote.postMember(poll.keyOrId(), 'cancel_event', {}),
            text: { title: 'calendar.cancel_event', helptext: 'calendar.cancel_event_confirm', flash: 'calendar.cancelled' }
          } } });
        }
      },

      translate_poll: {
        icon: 'mdi-translate',
        name: 'common.action.translate',
        dock: 3,
        canPerform() { return TranslationAbility.canTranslate(poll); },
        perform() {
          poll.pollOptions().forEach((po) => Records.translations.addTo(po, Session.user().locale));
          return Records.translations.addTo(poll, Session.user().locale);
        }
      },

      untranslate_poll: {
        icon: 'mdi-translate',
        name: 'common.action.original',
        dock: 3,
        canPerform() { return TranslationAbility.canUntranslate(poll); },
        perform() { poll.translationId = null;  poll.pollOptions().forEach((po) => po.translationId = null)}
      },

      edit_stance: {
        name: (poll.config().has_options && 'poll_common.change_vote') || 'poll_common.change_response',
        icon: 'mdi-pencil',
        dock: 2,
        canPerform() { return StanceAbility.canUpdate(poll.myStance()) && !!poll.iHaveVoted(); },
        perform() { return StanceService.updateStance(poll.myStance()); }
      },

      uncast_stance: {
        name: (poll.config().has_options && 'poll_common.remove_your_vote') || 'poll_common.remove_your_response',
        icon: 'mdi-cancel',
        menu: true,
        canPerform() { return StanceAbility.canUncast(poll.myStance()); },
        perform: () => StanceService.uncastStance(poll.myStance())
      },

      edit_poll: {
        name: 'action_dock.edit_poll_type',
        ...(poll.isDraft() ? { dock: 2 } : { menu: true }),
        nameArgs() { return {pollType: poll.translatedPollType()}; },
        icon: 'mdi-pencil',
        canPerform() { return PollAbility.canUpdate(poll); },
        to() { return `/p/${poll.key}/edit`; }
      },

      add_to_discussion: {
        icon: 'mdi-comment-plus-outline',
        name: 'action_dock.add_to_discussion',
        menu: true,
        canPerform() {
          const topic = poll.topic();
          return topic_item &&
                 poll.isTopicable() &&
                 topic &&
                 !topic.lockedAt &&
                 topic.adminsInclude(Session.user());
        },
        perform() {
          return openModal({
            component: 'PollCommonAddToDiscussionModal',
            props: { poll }
          });
        }
      },

      save_as_template: {
        icon: 'mdi-content-save-outline',
        name: 'common.action.save_as_template',
        ...((poll.closedAt && poll.outcome() && !poll.pollTemplateId) ? { dock: 2 } : { menu: true }),
        canPerform() { return !poll.discardedAt && PollTemplateService.canCreateTemplate(poll.group()); },
        to() { return {path: '/poll_templates/new', query: {poll_id: poll.id, return_to: Session.returnTo()}}; }
      },

      view_votes: {
        icon: 'mdi-eye-outline',
        name: 'poll_common.view_votes',
        dock: 2,
        canPerform() {
          return !poll.discardedAt && (poll.anonymous
            ? PollAbility.canViewAnonymousVoters(poll)
            : poll.voteCountCast > 0);
        },
        to() { return `/p/${poll.key}/votes`; }
      },

      announce_poll: {
        icon: 'mdi-account-multiple-plus',
        name: 'poll_common_form.manage_voters',
        dock: 2,
        canPerform() {
          if (poll.discardedAt || poll.closedAt) { return false; }
          return PollAbility.canAddVoters(poll);
        },
        perform() {
          return openModal({
            component: 'PollMembers',
            persistent: false,
            props: { poll }
          });
        }
      },

      remind_poll: {
        icon: 'mdi-send',
        name: 'common.action.remind',
        dock: 2,
        canPerform() {
          if (poll.discardedAt || poll.closedAt || !poll.openedAt || (poll.voteCountEligible < 2)) { return false; }
          return PollAbility.canRemind(poll);
        },
        perform() {
          return openModal({
            component: 'PollReminderForm',
            props: {
              poll: poll.clone()
            }
          });
        }
      },

      close_poll: {
        icon: 'mdi-close-circle-outline',
        name: 'poll_common.close_early',
        dock: 2,
        canPerform() {
          return PollAbility.canClose(poll);
        },
        perform() {

          return openModal({
            component: 'ConfirmModal',
            props: {
              confirm: {
                submit() { return poll.close(); },
                successCallback() {
                  openSetOutcomeModal(poll);
                },
                text: {
                  title: 'poll_common.close_poll_type',
                  helptext: 'poll_common_close_form.helptext',
                  flash: 'poll_common_close_form.poll_type_closed'
                },
                textArgs: {
                  poll_type: poll.translatedPollType(),
                  pollType: poll.translatedPollType()
                }
              }
            }
          });
        }
      },

      schedule_poll: {
        icon: 'mdi-calendar-clock',
        name: (poll.openedAt ? 'poll_common_form.change_closing_time' : 'poll_common_form.open_and_close'),
        menu: true,
        canPerform() {
          return !poll.discardedAt && !poll.closedAt && PollAbility.canUpdate(poll);
        },
        perform() {
          if (!poll.openedAt && poll.voteCountEligible === 0) {
            return openModal({
              component: 'PollMembers',
              persistent: false,
              props: { poll }
            });
          }
          return openModal({
            component: 'PollScheduleModal',
            persistent: false,
            props: { poll }
          });
        }
      },

      reopen_poll: {
        icon: 'mdi-refresh',
        name: 'common.action.reopen',
        dock: 3,
        canPerform() {
          return PollAbility.canReopen(poll);
        },
        perform() {
          return openModal({
            component: 'PollScheduleModal',
            props: { poll }});
        }
      },

      show_history: {
        icon: 'mdi-history',
        name: 'action_dock.show_edits',
        menu: true,
        canPerform() { return !poll.discardedAt && poll.edited(); },
        perform() {
          return openModal({
            component: 'RevisionHistoryModal',
            props: {
              model: poll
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
              model: poll
            }
          });
        },
        canPerform() {
          return !poll.discardedAt &&
                 poll.topic().membersInclude(Session.user());
        }
      },


      print_poll: {
        name: 'common.action.print',
        icon: 'mdi-printer-outline',
        menu: true,
        canPerform() {
          return !poll.discardedAt;
        },
        perform() {
          return hardReload(LmoUrlService.poll(poll, {print: 1}, {absolute: true}));
        }
      },

      export_poll_xlsx: {
        name: 'poll_common.export_xlsx',
        icon: 'mdi-file-excel-outline',
        menu: true,
        canPerform() {
          return PollAbility.canExport(poll);
        },
        perform() {
          return hardReload(LmoUrlService.poll(poll, {export: 1}, {action: 'export', ext: 'xlsx', absolute: true}));
        }
      },

      export_poll: {
        name: 'poll_common.export_csv',
        icon: 'mdi-database-arrow-right-outline',
        menu: true,
        canPerform() {
          return PollAbility.canExport(poll);
        },
        perform() {
          return hardReload(LmoUrlService.poll(poll, {export: 1}, {action: 'export', ext: 'csv', absolute: true}));
        }
      },

      export_poll_blt: {
        name: 'poll_common.export_blt',
        icon: 'mdi-database-export',
        menu: true,
        canPerform() {
          return PollAbility.canExport(poll) && poll.pollType === 'stv';
        },
        perform() {
          return hardReload(LmoUrlService.poll(poll, {export: 1}, {action: 'export', ext: 'blt', absolute: true}));
        }
      },

      // delete_poll:
      //   name: 'common.action.delete'
      //   canPerform: ->
      //     PollAbility.canDestroy(poll)
      //   perform: ->
      //     openModal
      //       component: 'ConfirmModal'
      //       props:
      //         confirm:
      //           submit: -> poll.destroy()
      //           text:
      //             title: 'poll_common_delete_modal.title'
      //             confirm: 'poll_common_delete_modal.question'
      //             flash: 'poll_common_delete_modal.success'
      //

      discard_poll: {
        name: 'poll_common.delete_poll',
        menu: true,
        icon: 'mdi-delete',
        canPerform() {
          return !poll.isTopicable() && PollAbility.canDestroy(poll);
        },
        perform() {
          return openModal({
            component: 'ConfirmModal',
            props: {
              confirm: {
                submit() { return poll.discard(); },
                text: {
                  raw_title: I18n.global.t('poll_common_delete_modal.title', {pollType: I18n.global.t(poll.pollTypeKey())}),
                  helptext: 'poll_common_delete_modal.question',
                  flash: 'poll_common_delete_modal.success'
                }
              }
            }
          });
        }
      }
    };
  }
};
