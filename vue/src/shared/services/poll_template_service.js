import Session        from '@/shared/services/session';
import Records        from '@/shared/services/records';
import EventBus       from '@/shared/services/event_bus';
import { exportTemplateFile } from '@/shared/helpers/template_file';

export default new class PollTemplateService {
  canCreateTemplate(group) {
    return Session.isSignedIn() && !!group.id && (
      group.adminsOrModeratorsInclude(Session.user()) ||
      (group.membersCanCreateTemplates && group.membersInclude(Session.user()))
    );
  }

  canEditTemplate(pollTemplate, group) {
    // Signed out, Session.userId and an authorless template's authorId are both null.
    return group.adminsOrModeratorsInclude(Session.user()) ||
      (group.membersCanCreateTemplates && Session.isSignedIn() && pollTemplate.authorId === Session.userId);
  }

  actions(pollTemplate, group) {
    const service = this;
    return {
      edit_default_template: {
        name: 'poll_common.edit_template',
        icon: 'mdi-pencil',
        menu: true,
        canPerform() { return !pollTemplate.id && group.adminsInclude(Session.user()); },
        to() {
          return {
            path: '/poll_templates/new',
            query: {
              template_key: pollTemplate.key,
              group_id: group.id,
              return_to: Session.returnTo()
            }
          };
        }
      },

      edit_template: {
        name: 'poll_common.edit_template',
        icon: 'mdi-pencil',
        menu: true,
        canPerform() { return pollTemplate.id && service.canEditTemplate(pollTemplate, group); },
        to() {
          return {
            path: `/poll_templates/${pollTemplate.id}/edit`,
            query: { return_to: Session.returnTo() }
          };
        }
      },

      fork_template: {
        name: 'templates.make_a_copy',
        icon: 'mdi-content-copy',
        menu: true,
        canPerform() { return pollTemplate.id && service.canEditTemplate(pollTemplate, group); },
        to() {
          return {
            path: '/poll_templates/new',
            query: {
              template_id: pollTemplate.id,
              group_id: group.id,
              return_to: Session.returnTo()
            }
          };
        }
      },

      export_json: {
        name: 'common.action.export_json',
        icon: 'mdi-download',
        menu: true,
        canPerform() { return !!(pollTemplate.id || pollTemplate.key) && Boolean(group.id) && group.membersInclude(Session.user()); },
        perform() {
          exportTemplateFile('poll_template', pollTemplate, group.id);
        }
      },

      rearrange: {
        name: 'common.action.rearrange',
        icon: 'mdi-arrow-up-down',
        menu: true,
        canPerform() { return !pollTemplate.hiddenAt && group.adminsInclude(Session.user()); },
        perform() { return EventBus.$emit('sortPollTemplates'); }
      },

      hide_template: {
        icon: 'mdi-close-circle-outline',
        name: 'common.action.remove',
        menu: true,
        canPerform() { return pollTemplate.id && !pollTemplate.hiddenAt && service.canEditTemplate(pollTemplate, group); },
        perform() {
          return Records.remote.post('poll_templates/hide', {group_id: group.id, id: pollTemplate.id});
        }
      },

      hide: {
        icon: 'mdi-close-circle-outline',
        name: 'common.action.remove',
        menu: true,
        canPerform() {
          return !pollTemplate.id && pollTemplate.key && !pollTemplate.hiddenAt && group.adminsInclude(Session.user());
        },
        perform() {
          return Records.remote.post('poll_templates/hide', {group_id: group.id, key: pollTemplate.key});
        }
      }
    };
  }
};
