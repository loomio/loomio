<script lang="js">
import Records from '@/shared/services/records';
import PollTemplateForm from '@/components/poll_template/form';
import EventBus from '@/shared/services/event_bus';
import Session from '@/shared/services/session';
import PollTemplateService from '@/shared/services/poll_template_service';
import { takeImportedTemplate } from '@/shared/helpers/template_file';

export default {
  components: {PollTemplateForm},

  data() {
    return {
      loading: true,
      pollTemplate: null,
      group: null,
      sourceProcessName: null,
      fromPoll: false
    };
  },

  mounted() {
    EventBus.$emit('content-title-visible', false);
    this.updateTitle();
  },

  created() {
    this.loadTemplate();
  },

  watch: {
    '$route.fullPath'() {
      this.updateTitle();
      this.loadTemplate();
    }
  },

  methods: {
    updateTitle() {
      const isEdit = !!this.$route.params.id;
      EventBus.$emit('currentComponent', {
        titleKey: isEdit ? 'poll_common.edit_poll_template' : 'poll_common.new_poll_template',
        page: 'pollTemplateFormPage'
      });
    },

    handleError(error) {
      EventBus.$emit('pageError', error);
      if (error.status === 403 && !Session.isSignedIn()) {
        EventBus.$emit('openAuthModal');
      }
    },

    loadTemplate() {
      this.loading = true;
      this.pollTemplate = null;
      this.group = null;
      this.sourceProcessName = null;
      this.fromPoll = false;

      let pollTemplateId, groupId, importedTemplate, pollId;
      let request;

      if ((pollTemplateId = parseInt(this.$route.params.id))) {
        request = Records.pollTemplates.findOrFetchById(pollTemplateId).then(pollTemplate => {
          this.pollTemplate = pollTemplate.clone();
        });
      } else if ((pollId = parseInt(this.$route.query.poll_id))) {
        request = Records.polls.findOrFetchById(pollId).then(async poll => {
          if (poll.discardedAt || !PollTemplateService.canCreateTemplate(poll.group())) {
            throw Object.assign(new Error('Forbidden'), {status: 403});
          }
          if (!poll.createdTopicItem()) {
            const params = {poll_key: poll.key, kind: 'poll_created', per: 1};
            // Embedded polls use the API's poll-focus path to locate their own item.
            if (!poll.isTopicable()) { params.unread_or_newest = 1; }
            await Records.topicItems.fetch({params});
          }
          this.group = poll.group();
          this.fromPoll = true;
          this.pollTemplate = poll.buildTemplate();
        });
      } else if (
        (groupId = parseInt(this.$route.query.group_id)) &&
        this.$route.query.import_json &&
        (importedTemplate = takeImportedTemplate('poll_template'))
      ) {
        request = Records.groups.findOrFetchById(groupId).then(group => {
          this.group = group;
          this.pollTemplate = Records.pollTemplates.build({
            ...importedTemplate,
            id: null,
            key: null,
            groupId,
            example: false
          });
        });
      } else if ((pollTemplateId = parseInt(this.$route.query.template_id)) && (groupId = parseInt(this.$route.query.group_id))) {
        request = Records.pollTemplates.findOrFetchById(pollTemplateId).then(pollTemplate => {
          this.pollTemplate = pollTemplate.clone();
          this.sourceProcessName = this.pollTemplate.processName;
          this.pollTemplate.id = null;
          this.pollTemplate.processName = null;
          this.pollTemplate.groupId = groupId;
          this.pollTemplate.example = false;
        });
      } else if ((groupId = parseInt(this.$route.query.group_id))) {
        request = Records.groups.findOrFetchById(groupId).then(group => {
          let key;
          this.group = group;

          if ((key = this.$route.query.template_key)) {
            return Records.remote.fetch({path: "poll_templates", params: {group_id: this.group.id} }).then(() => {
              const template = Records.pollTemplates.find(key);
              if (template) {
                this.pollTemplate = template.clone();
                this.sourceProcessName = this.pollTemplate.processName;
                this.pollTemplate.groupId = this.group.id;
                this.pollTemplate.example = false;
              } else {
                this.pollTemplate = Records.pollTemplates.build({pollType: 'proposal', groupId: this.group.id});
              }
            });
          } else {
            this.pollTemplate = Records.pollTemplates.build({pollType: 'proposal', groupId: this.group.id});
          }
        });
      } else {
        this.loading = false;
        EventBus.$emit('pageError', Object.assign(new Error('Not found'), {status: 404}));
        return;
      }

      request.catch(this.handleError).finally(() => {
        this.loading = false;
      });
    }
  }
};

</script>
<template lang="pug">
.poll-form-page
  v-main
    v-container.max-width-800.px-0.px-sm-3
      loading(v-if="loading")
      poll-template-form(
        v-else-if="pollTemplate"
        :poll-template="pollTemplate"
        :source-process-name="sourceProcessName"
        :from-poll="fromPoll"
      )
</template>
