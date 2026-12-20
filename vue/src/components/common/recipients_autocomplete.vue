<script lang="js">
import Records from '@/shared/services/records';
import AppConfig from '@/shared/services/app_config';
import {map, debounce, filter, uniq, uniqBy, difference, escapeRegExp} from 'lodash-es';
import DiscussionAbility from '@/shared/abilities/discussion_ability';
import GroupAbility from '@/shared/abilities/group_ability';
import PollAbility from '@/shared/abilities/poll_ability';
import TopicAbility from '@/shared/abilities/topic_ability';
import NotificationsCount from './notifications_count';
import Session from '@/shared/services/session';

export default {
  components: {
    NotificationsCount
  },

  props: {
    defaultGroup: false,
    label: String,
    placeholder: String,
    hint: String,
    reset: Boolean,
    model: Object,
    existingOnly: Boolean,
    includeActor: Boolean,
    excludeMembers: Boolean,
    withoutNotification: Boolean,
    hideCount: Boolean,
    hideEmptyMenu: Boolean,
    preserveSearchOnBlur: Boolean,
    excludedAudiences: {
      type: Array,
      default() { return []; }
    },
    excludedUserIds: {
      type: Array,
      default() { return []; }
    },
    initialRecipients: {
      type: Array,
      default() { return []; }
    }
  },

  data() {
    return {
      query: '',
      suggestedUserIds: [],
      suggestions: [],
      availableAudiences: [],
      recipients: [],
      menu: false,
      loading: false,
      currentUserId: Session.userId
    };
  },

  mounted() {
    this.recipients = this.initialRecipients;
    this.newRecipients(this.recipients);
    this.fetchChatbots();
    this.fetchAvailableAudiences();
    this.fetchAndUpdateSuggestions();
  },

  watch: {
    'model.groupId'(groupId) {
      this.suggestedUserIds = [];
      this.recipients = this.initialRecipients;
      this.newRecipients(this.initialRecipients);
      this.fetchChatbots();
      this.fetchAvailableAudiences();
      this.fetchAndUpdateSuggestions();
    },

    reset() {
      this.query = '';
      this.recipients = this.initialRecipients;
      this.newRecipients(this.recipients);
      this.fetchAvailableAudiences();
      this.fetchAndUpdateSuggestions();
    },

    suggestions() { this.syncMenu(); },

    recipients(val, oldVal) {
      if (val.length > (oldVal?.length || 0)) {
        this.menu = false;
      } else {
        this.syncMenu();
      }
      this.newRecipients(val);
      this.$emit('new-recipients', val);
      this.updateSuggestions();
    },

  },

  methods: {
    isDelegate(user) {
      const group = this.model.isA('group') ? this.model : this.model.group();
      return Boolean(user && group && user.delegates && user.delegates[group.id]);
    },
    updateQuery(q) {
      const query = q || '';
      // In multiple mode Vuetify clears search on blur; keep the voter filter until an explicit clear or selection.
      if (this.preserveSearchOnBlur && !query && this.query && !this.recipients.length && document.activeElement !== this.$el.querySelector('input')) return;
      this.query = query;
      this.$emit('update:search', this.query);
      this.fetchAndUpdateSuggestions();
    },
    // With hideEmptyMenu, the menu never opens empty. Search results arrive
    // after a debounced request, and Vuetify's own hide-no-data would leave the
    // menu closed, so open it when results arrive for a query being typed.
    // Otherwise Vuetify opens the menu on focus and click as usual.
    updateMenu(open) {
      this.menu = this.hideEmptyMenu ? (open && this.hasShownSuggestions) : open;
    },
    syncMenu() {
      if (!this.hideEmptyMenu) { return; }
      if (!this.hasShownSuggestions) {
        this.menu = false;
      } else if (this.query && this.$el.contains(document.activeElement)) {
        this.menu = true;
      }
    },
    clearSearch() {
      this.query = '';
      this.$emit('update:search', '');
      this.fetchAndUpdateSuggestions();
    },
    fetchChatbots() {
      if (!this.model.groupId) { return; }
      Records.fetch({
        path: 'chatbots',
        params: {
          group_id: this.model.groupId
        }}).then(data => {
          this.updateSuggestions();
      });
    },

    fetchSuggestions: debounce(function() {
      if (!this.query) { return; }
      const existingOnly = (this.existingOnly && {existing_only: 1}) || {};
      this.loading = true;
      Records.fetch({
        path: 'announcements/search',
        params: {
          exclude_types: 'group inviter',
          q: this.query,
          per: 20,
          include_actor: (this.includeActor && 1) || null,
          exclude_members: (this.excludeMembers && 1) || null,
          ...existingOnly,
          ...this.model.bestNamedId()
        }})
      .then(data => {
        this.suggestedUserIds = uniq(this.suggestedUserIds.concat(data['users'].map(u => u.id)));
        this.updateSuggestions();
    }).finally(() => {
        this.loading = false;
      });
    }
    , 500),

    fetchAndUpdateSuggestions() {
      this.fetchSuggestions();
      this.updateSuggestions();
    },

    fetchAvailableAudiences() {
      const targetParams = this.model.bestNamedId();
      if (!Object.keys(targetParams).length) {
        this.availableAudiences = [];
        this.updateSuggestions();
        return;
      }

      Records.fetch({
        path: 'announcements/available_audiences',
        params: {
          include_actor: (this.includeActor && 1) || null,
          exclude_members: (this.excludeMembers && 1) || null,
          ...targetParams
        }
      }).then(data => {
        this.availableAudiences = data.audiences || [];
        this.updateSuggestions();
      });
    },

    // Multiple selected audiences are joined as a comma-separated string
    // (e.g. "group-10,group-20") on the existing recipientAudience param/field.
    newRecipients(val) {
      const audienceIds = map(filter(val, o => o.type === 'audience'), 'id');
      this.model.recipientAudience = audienceIds.length ? audienceIds.join(',') : null;
      this.model.recipientUserIds = map(filter(val, o => o.type === 'user'), 'id');
      this.model.recipientEmails = map(filter(val, o => o.type === 'email'), 'name');
      this.model.recipientChatbotIds = map(filter(val, o => o.type === 'chatbot'), 'id');
    },

    findUsers() {
      if (!this.query) { return []; }
      let chain = Records.users.collection.chain();

      chain = chain.find({id: {$in: difference(this.suggestedUserIds, this.excludedUserIds)}});

      chain = chain.find({
        $or: [
          {name: {'$regex': [`^${escapeRegExp(this.query)}`, "i"]}},
          {username: {'$regex': [`^${escapeRegExp(this.query)}`, "i"]}},
          {name: {'$regex': [` ${escapeRegExp(this.query)}`, "i"]}}
        ]});

      return chain.data();
    },

    expand(item) {
      const excludeMembers = (this.excludeMembers && {exclude_members: 1}) || {};
      Records.fetch({
        path: 'announcements/audience',
        params: {
          recipient_audience: item.id,
          include_actor: (this.includeActor && 1) || null,
          ...excludeMembers,
          ...this.model.bestNamedId()
        }})
      .then(data => {
        const remaining = filter(this.recipients, r => !((r.id === item.id) && (r.type === item.type)));
        const userIds = (data['users'] || []).map(u => u.id);
        this.suggestedUserIds = uniq(this.suggestedUserIds.concat(userIds));
        const expanded = Records.users.find(userIds).map(u => ({
          id: u.id,
          type: 'user',
          name: u.nameOrEmail(),
          user: u
        }));
        this.recipients = uniqBy(remaining.concat(expanded), r => `${r.type}:${r.id}`);
      });
    },

    remove(item) {
      this.recipients = filter(this.recipients, r => !((r.id === item.id) && (r.type === item.type)));
    },

    emailToRecipient(email) {
      return {
        id: email,
        type: 'email',
        icon: 'mdi-email-outline',
        name: email
      };
    },

    audienceName(audience) {
      switch (audience.kind) {
        case 'group':
          return this.$t('announcement.audiences.group', {name: audience.name});
        case 'delegates':
          return this.$t('announcement.audiences.delegates_of_group', {name: audience.name});
        case 'topic':
          return this.$t('announcement.audiences.topic');
        case 'voters':
          return this.$t('announcement.audiences.voters');
        case 'voters_cast':
          return this.$t('announcement.audiences.everyone_who_voted');
        case 'voters_uncast':
          return this.$t('announcement.audiences.people_who_have_not_voted');
      }
    },

    updateSuggestions() {
      if (this.query && this.canInviteByEmail) {
        // seems like a problem with vuteify when query begins with a space
        if (this.query.trimStart().length < this.query.length){
          this.query = this.query.trimStart();
          return;
        }

        const emails = uniq(this.query.match(/[^\s:,;"`<>]+?@[^\s:,;"`<>]+\.[^\s:,;"`<>]+/g) || []);

        // catch paste of multiple email addresses, or failure to press enter after an email address
        if ((emails.length > 1) || ((emails.length === 1) && [',', ' '].includes(this.query.slice(-1)))) {
          const objs = uniqBy(this.recipients.concat(emails.map(this.emailToRecipient)), 'id');
          this.recipients = objs;
          this.suggestions = objs;
          this.query = '';
          return
        } else if (emails.length === 1) {
          this.suggestions = this.recipients.concat(emails.map(this.emailToRecipient));
          return
        }
      }

      const members = this.findUsers().map(u => ({
        id: u.id,
        type: 'user',
        name: u.nameOrEmail(),
        user: u
      }));

      const audiences = this.audiences.map(a => ({
        id: a.id,
        type: 'audience',
        kind: a.kind,
        icon: 'mdi-account-group',
        name: a.name,
        size: a.size
      }));

      const chatbots = this.model.group().chatbots().map(b => ({
        id: b.id,
        type: 'chatbot',
        icon: 'mdi-robot',
        name: b.name
      }));

      // Order: poll voter audiences, this group and its delegates, chat rooms, then other groups.
      const group = this.model.isA('group') ? this.model : this.model.group();
      const ownGroupIds = group ? ['group', `group-${group.id}`, `delegates-${group.id}`] : [];
      const ownGroupAudienceIds = group ? ['group', `group-${group.id}`] : [];
      const isSelected = (item) => this.recipients.some(r => {
        if (r.type !== item.type) { return false; }
        if (r.id === item.id) { return true; }
        return item.type === 'audience' && ownGroupAudienceIds.includes(r.id) && ownGroupAudienceIds.includes(item.id);
      });
      const unselectedAudiences = audiences.filter(a => !isSelected(a));
      const otherGroups = unselectedAudiences.filter(a => ['group', 'delegates'].includes(a.kind) && !ownGroupIds.includes(a.id));
      const leading = unselectedAudiences.filter(a => !otherGroups.includes(a));

      this.suggestions = this.recipients
        .concat(leading)
        .concat(chatbots.filter(b => !isSelected(b)))
        .concat(otherGroups)
        .concat(members.filter(m => !isSelected(m)));
    }
  },

  computed: {
    canAnnounceDiscussion() { return DiscussionAbility.canAnnounce(this.model) },
    canAddGuests() {
      const model = this.model;
      if (model.isA('group')) { return GroupAbility.canAddMembers(model); }
      if (model.isA('poll')) { return PollAbility.canAddGuests(model); }
      if (model.isA('topic')) { return TopicAbility.canAddGuests(model); }
      return DiscussionAbility.canAddGuests(model);
    },
    canInviteByEmail() {
      if (!this.canAddGuests) { return false; }
      if (!AppConfig.features?.app?.subscriptions) { return true; }
      if (Session.user().emailInvitationsAllowed()) { return true; }
      const group = this.model.isA('group') ? this.model : this.model.group();
      return Boolean(group && !group.isNullGroup && group.emailInvitationsAllowed());
    },
    canNotifyGroup() {
      const model = this.model;
      if (model.isA('group')) { return GroupAbility.canNotify(model); }
      if (model.isA('poll')) { return PollAbility.canAnnounce(model); }
      if (model.isA('topic')) { return TopicAbility.canAnnounce(model); }
      return DiscussionAbility.canAnnounce(model);
    },
    modelName() { return this.model.constructor.singular; },
    // Selected recipients stay in suggestions but hide-selected keeps them out of the menu.
    hasShownSuggestions() {
      return this.suggestions.some(s => !this.recipients.some(r => r.type === s.type && r.id === s.id));
    },

    audiences() {
      return this.availableAudiences.map(audience => ({
        id: audience.id,
        type: 'audience',
        kind: audience.kind,
        icon: 'mdi-account-group',
        name: this.audienceName(audience),
        size: audience.size
      })).filter(a => {
        return !this.excludedAudiences.includes(a.id) &&
        ((this.query && a.name.match(new RegExp(escapeRegExp(this.query), 'i'))) || true);
      });
    }
  }
}

</script>

<template lang="pug">
div.recipients-autocomplete
  v-autocomplete.announcement-form__input(
    :disabled="model.isA('discussion') && !canAnnounceDiscussion"
    multiple
    return-object
    hide-selected
    clearable
    auto-select-first
    clear-on-select
    v-model='recipients'
    :search="query"
    :menu="menu"
    :menu-props="{ location: 'bottom', maxHeight: 240 }"
    @update:search="updateQuery"
    @update:menu="updateMenu"
    @click:clear="clearSearch"
    item-title='name'
    item-value='id'
    :loading="loading"
    :label="label"
    :placeholder="placeholder"
    :items='suggestions'
    :hide-no-data="hideEmptyMenu || (recipients.length > 0 && !query)"
    autocomplete='off'
  )
    template(v-slot:details)
      notifications-count(
        v-if="!hideCount && recipients.length"
        :model="model"
        :exclude-members="excludeMembers"
        :include-actor="includeActor"
        :without-notification="withoutNotification")
    template(v-slot:no-data)
      v-list-item.recipients-autocomplete__no-data
        template(v-slot:prepend)
          common-icon(v-if="!query" name="mdi-account-search")
          common-icon(v-if="query" name="mdi-information-outline")
        v-list-item-title
          span(v-if="query") {{ $t('common.no_results_found') }}
          span(v-else)
            span(v-if="canInviteByEmail") {{ $t('announcement.search_by_name_or_email') }}
            span(v-else) {{ $t('announcement.search_by_name') }}
        v-list-item-subtitle
          span(v-if="!canAddGuests && !canNotifyGroup") {{ $t('announcement.only_admins_or_moderators_can_announce_or_invite') }}
          span(v-if="!canAddGuests && canNotifyGroup") {{ $t('announcement.only_admins_or_moderators_can_invite') }}
          span(v-if="canAddGuests && !canNotifyGroup") {{ $t('announcement.only_admins_or_moderators_can_announce') }}
    template(v-slot:chip='{ props, internalItem }')
      v-chip.chip--select-multi(
        v-if="internalItem.raw.type =='audience'"
        v-bind="props"
        :value='internalItem.selected'
        closable
        @click:close='remove(internalItem.raw)'
        @click='expand(internalItem.raw)')
        span
          common-icon.mr-1(color="info" :name="internalItem.raw.icon")
        span {{ internalItem.title }}
      v-chip.chip--select-multi(
        v-else
        v-bind="props"
        :value='internalItem.selected'
        closable
        @click:close='remove(internalItem.raw)')
        span
          user-avatar.mr-2(
            v-if="internalItem.raw.type == 'user'"
            :user="internalItem.raw.user"
            :size="24" no-link)
          common-icon.mr-2(v-else size="small" :name="internalItem.raw.icon")
        span {{ internalItem.title }}
        v-chip.ml-2(
          v-if="internalItem.raw.type == 'user' && isDelegate(internalItem.raw.user)"
          variant="tonal"
          size="x-small"
          label
          :title="$t('members_panel.delegate_popover')")
          | {{ $t('members_panel.delegate') }}
        span(v-if="internalItem.raw.type == 'user' && currentUserId == internalItem.value")
          space
          span ({{ $t('common.you') }})
    template(v-slot:item='{props, internalItem}')
      v-list-item.recipients-autocomplete-suggestion(v-bind="props" :class="internalItem.raw.kind && 'recipients-autocomplete-suggestion--' + internalItem.raw.kind" lines="two")
        template(v-slot:prepend)
          user-avatar.mr-2(v-if="internalItem.raw.type == 'user'" :user="internalItem.raw.user" no-link)
          common-icon.mr-2(v-else size="small" :name="internalItem.raw.icon")
        template(v-slot:append)
          v-chip(
            v-if="internalItem.raw.type == 'user' && isDelegate(internalItem.raw.user)"
            variant="tonal"
            size="x-small"
            label
            :title="$t('members_panel.delegate_popover')")
            | {{ $t('members_panel.delegate') }}
        //- v-list-item-title
        //-   span {{props}}
        //-   span {{internalItem.raw.name}}
        //-   span(v-if="internalItem.raw.type == 'user' && currentUserId == internalItem.raw.id")
        //-     space
        //-     span ({{ $t('common.you') }})
        v-list-item-subtitle(v-if="internalItem.raw.user && internalItem.raw.user.email && (internalItem.raw.user.email != internalItem.raw.user.name)")
          span {{internalItem.raw.user.email}}
</template>
