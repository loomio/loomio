<script lang="js">
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import Session from '@/shared/services/session';
import Flash  from '@/shared/services/flash';
import PollCommonForm from '@/components/poll/common/form';
import PollCommonChooseTemplate from '@/components/poll/common/choose_template';
import { compact } from 'lodash-es';
import UrlFor from '@/mixins/url_for';
import { eventScheduleFromOutcome } from '@/shared/helpers/event_schedule';

export default {
  mixins: [UrlFor],
  components: {PollCommonForm, PollCommonChooseTemplate},

  data() {
    return {
      loading: false,
      poll: null,
      group: Records.groups.nullModel(),
      topic: null
    }
  },

  created() {
    if (this.$route.query.source_poll) {
      this.loading = true;
      Records.polls.findOrFetchById(this.$route.query.source_poll).then(async source => {
        const outcome = source.outcome();
        const template = await Records.pollTemplates.findOrFetchByKeyOrId('event');
        const schedule = eventScheduleFromOutcome(source, outcome, Session.user().timeZone);
        this.poll = template.buildPoll();
        Object.assign(this.poll, {
          groupId: source.groupId,
          topicId: source.topic().discussion() ? source.topicId : null,
          sourceOutcomeId: outcome.id,
          title: outcome.eventSummary || source.title,
          details: source.details,
          detailsFormat: source.detailsFormat,
          ...schedule, eventLocation: outcome.eventLocation || '', closingAt: schedule.eventStartsAt
        });
        this.group = source.group();
      }).catch(error => EventBus.$emit('pageError', error)).finally(() => { this.loading = false; });
      return;
    }
    // Sorry everyone, template_id is a poll_id in this case.
    // After the first release of poll_templates we can start to modify this stuff
    let discussionId, groupId, templateId;
    if (templateId = parseInt(this.$route.query.template_id)) {
      this.loading = true;
      Records.polls.findOrFetchById(templateId).then(poll => {
        this.poll = poll.clonePoll();
        if (Session.user().groupIds().includes(poll.groupId)) {
          this.poll.groupId = poll.groupId;
          this.group = this.poll.group();
        }
        this.loading = false;
      });
    }

    const templateKey = this.$route.query.template_key;
    const pollTemplateId = parseInt(this.$route.query.poll_template_id, 10);
    const templateRef = Number.isNaN(pollTemplateId) ? templateKey : pollTemplateId;

    if (discussionId = parseInt(this.$route.query.discussion_id)) {
      this.loading = true;
      Records.discussions.findOrFetchById(discussionId).then(async discussion => {
        this.topic = discussion.topic();
        this.group = discussion.group();
        if (templateRef) {
          const template = await Records.pollTemplates.findOrFetchByKeyOrId(templateRef);
          if (template) {
            this.poll = template.buildPoll();
            this.poll.topicId = discussion.topicId;
            this.poll.groupId = discussion.groupId;
          }
        }
      }).catch(error => EventBus.$emit('pageError', error)).finally(() => { this.loading = false; });
    } else if (groupId = parseInt(this.$route.query.group_id)) {
      this.loading = true;
      Records.groups.findOrFetchById(groupId).then(async group => {
        this.group = group;
        if (templateRef) {
          const template = await Records.pollTemplates.findOrFetchByKeyOrId(templateRef);
          if (template) {
            this.poll = template.buildPoll();
            this.poll.groupId = groupId;
          }
        }
      }).catch(error => EventBus.$emit('pageError', error)).finally(() => { this.loading = false; });
    } else if (templateRef) {
      this.loading = true;
      Records.pollTemplates.findOrFetchByKeyOrId(templateRef).then(template => {
        if (template) {
          this.poll = template.buildPoll();
        }
      }).catch(error => EventBus.$emit('pageError', error)).finally(() => { this.loading = false; });
    }

    if (this.$route.params.key) {
      this.loading = true;
      Records.polls.findOrFetchById(this.$route.params.key).then(poll => {
        this.poll = poll.clone();
        EventBus.$emit('currentComponent', {
          group: poll.group(),
          poll,
          title: poll.title,
          page: 'pollFormPage'
        });
        this.loading = false;
      }).catch(function(error) {
        EventBus.$emit('pageError', error);
        if ((error.status === 403) && !Session.isSignedIn()) {
          EventBus.$emit('openAuthModal');
        }
      });
    }
  },

  methods: {
    titleVisible(visible) { EventBus.$emit('content-title-visible', visible); },
    setPoll(poll) {
      return this.poll = poll;
    }
  },

  computed: {
    isLoggedIn() {
      return Session.isSignedIn();
    },
    breadcrumbs() {
      return compact([this.group.parentId && this.group.parent(), this.group]).map(g => {
        return {
          title: g.name,
          disabled: false,
          to: this.urlFor(g)
        };
      });
    }
  }
};

</script>
<template lang="pug">
v-main.poll-form-page
  loading(:until="!loading")
    v-container.max-width-800
      v-breadcrumbs.py-4(v-if="group.id" color="primary" :items="breadcrumbs")
        template(v-slot:divider)
          common-icon(name="mdi-chevron-right")
      v-card.poll-common-form-card(v-if="poll")
        poll-common-form.px-4(
          v-if="poll"
          :poll="poll"
          @setPoll="setPoll"
          redirect-on-save
        )
      v-card.poll-common-choose-template(v-if="!poll")
        template(v-slot:title)
          span(v-intersect="{handler: titleVisible}") {{ $t('poll_common.start_a_poll') }}
        poll-common-choose-template(
          v-if="!poll"
          @setPoll="setPoll"
          :topic="topic"
          :group="group"
        )
</template>
