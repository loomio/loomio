<script setup lang="js">
import { ref, computed, watch, onMounted, onUnmounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { compact } from 'lodash-es';

import Records       from '@/shared/services/records';
import Session       from '@/shared/services/session';
import LmoUrlService from '@/shared/services/lmo_url_service';
import EventBus      from '@/shared/services/event_bus';
import DiscussionTemplateService from '@/shared/services/discussion_template_service';
import { useCurrentUserGroups } from '@/composables/useCurrentUserGroups';

const route = useRoute();
const router = useRouter();
const { t } = useI18n();
const { loadGroups } = useCurrentUserGroups();

// Data
const templates = ref([]);
const directLoaded = ref(false);
const returnTo = Session.returnTo();
const isSorting = ref(false);
const showHidden = ref(false);
const showHiddenDirect = ref(false);
const hiddenAlert = ref(Session.user().hasExperienced('dismissDiscussionTemplatesAlert'));

const dismissAlert = () => {
  hiddenAlert.value = true;
  Records.users.saveExperience('dismissDiscussionTemplatesAlert');
};

// UrlFor replacement
const urlFor = (model, action, params) => {
  return LmoUrlService.route({ model, action, params });
};

const groupId = computed(() => {
  return parseInt(route.query.group_id);
});

const group = computed(() => {
  if (!groupId.value) { return null; }
  return Records.groups.findById(groupId.value);
});

const userIsAdmin = computed(() => {
  return group.value && group.value.adminsInclude(Session.user());
});

const canCreateTemplates = computed(() => {
  return userIsAdmin.value || (group.value && group.value.membersCanCreateTemplates && group.value.membersInclude(Session.user()));
});

const breadcrumbs = computed(() => {
  if (!group.value) { return []; }
  return compact([group.value.parentId && group.value.parent(), group.value]).map(g => {
    return {
      title: g.name,
      disabled: false,
      to: urlFor(g)
    };
  });
});


const directNewRoute = computed(() => (
  returnTo ? { path: '/d/new', query: { return_to: returnTo } } : '/d/new'
));

const directTemplateRecords = computed(() => {
  const userGroupIds = new Set(Session.user().groupIds());
  return Records.discussionTemplates.collection.chain()
    .find({ discardedAt: null })
    .where(template => template.defaultToDirectDiscussion && userGroupIds.has(template.groupId))
    .simplesort('position')
    .data();
});

const directTemplates = computed(() => {
  const blank = Records.discussionTemplates.collection.chain()
    .find({ key: 'blank', discardedAt: null })
    .where(template => !template.groupId)
    .data();
  const visibleDirect = directTemplateRecords.value.filter(template => !template.hiddenAt);
  return [...blank, ...visibleDirect];
});

const hiddenDirectTemplates = computed(() => (
  directTemplateRecords.value.filter(template => template.hiddenAt && template.group().adminsInclude(Session.user()))
));

const hasCustomDirectTemplates = computed(() => (
  directTemplateRecords.value.some(template => !template.hiddenAt || template.group().adminsInclude(Session.user()))
));

const canManageDirectTemplate = (template) => (
  Boolean(template.id && template.groupId && template.group().adminsInclude(Session.user()))
);

const directTemplateActions = (template) => DiscussionTemplateService.actions(template, template.group());

const visibleTemplates = computed(() => {
  if (!group.value) { return []; }
  return Records.discussionTemplates.collection.chain()
    .find({ groupId: groupId.value, hiddenAt: null, discardedAt: null })
    .simplesort('position')
    .data();
});

// templates is reordered locally by the sortable list, so it stays a ref.
watch(visibleTemplates, (value) => { templates.value = value; }, { immediate: true });

const hiddenTemplates = computed(() => {
  if (!group.value) { return []; }
  return Records.discussionTemplates.collection.chain()
    .find({ groupId: groupId.value, hiddenAt: { $ne: null }, discardedAt: null })
    .simplesort('position')
    .data();
});

const hasHiddenTemplates = computed(() => hiddenTemplates.value.length > 0);

const actions = computed(() => {
  return templates.value.map(template => DiscussionTemplateService.actions(template, group.value));
});

const hiddenActions = computed(() => {
  return hiddenTemplates.value.map(template => DiscussionTemplateService.actions(template, group.value));
});

const sortEnded = () => {
  isSorting.value = false;
  setTimeout(() => {
    const ids = templates.value.map(p => p.id);
    Records.remote.post('discussion_templates/positions', {group_id: group.value.id, ids});
  });
};

// EventBus listeners
EventBus.$on('sortDiscussionTemplates', () => { isSorting.value = true; });

onUnmounted(() => {
  EventBus.$off('sortDiscussionTemplates');
});

const titleVisible = (visible) => EventBus.$emit('content-title-visible', visible);

// Mounted
onMounted(() => {
  EventBus.$emit('content-title-visible', false);
  EventBus.$emit('currentComponent', { titleKey: 'discussion_template.start_discussion', page: 'discussionTemplatesPage' });
  const groupsLoaded = loadGroups();

  if (route.query.group_id) {
    groupsLoaded.then(() => Records.groups.findOrFetchById(groupId.value)).then(() => {
      return Records.discussionTemplates.fetch({
        params: {
          group_id: route.query.group_id,
          per: 50
        }
      });
    });
  } else {
    Promise.all([
      groupsLoaded,
      Records.discussionTemplates.fetch({ params: { per: 50 } })
    ]).then(() => {
      if (!hasCustomDirectTemplates.value) {
        router.replace(directNewRoute.value);
        return;
      }
      directLoaded.value = true;
    });
  }
});

watch(() => route.query.group_id, () => {
  if (!route.query.group_id) { return }
  Records.discussionTemplates.fetch({
    params: {
      group_id: route.query.group_id,
      per: 50
    }
  });
});
</script>
<template lang="pug">
.discussion-templates-page
  v-main
    v-container.max-width-800.px-0.px-sm-3
      //- Direct thread templates: shown when no group_id and custom direct templates exist
      template(v-if="!groupId")
        loading(v-if="!directLoaded")
        v-card(v-else)
          template(v-slot:title)
            span(v-intersect="{handler: titleVisible}") {{ t('discussion_template.start_a_direct_thread') }}
          v-alert.mx-4(type="info" variant="tonal")
            span {{ t('discussion_form.direct_thread_hint') }}
          v-list(lines="three")
            v-list-item.discussion-templates--direct-discussion(
              v-for="template in directTemplates"
              :key="template.id || template.key"
              :to="template.id ? '/d/new?template_id=' + template.id + '&return_to=' + returnTo : directNewRoute"
            )
              v-list-item-title {{template.processName || template.title}}
              v-list-item-subtitle
                div {{template.processSubtitle}}
                div(v-if="template.group() && template.group().name") {{template.group().name}}
              template(v-slot:append v-if="canManageDirectTemplate(template)")
                action-menu(:actions="directTemplateActions(template)" size="small" icon :name="t('action_dock.more_actions')")

            .d-flex.justify-center.my-2(v-if="hiddenDirectTemplates.length && !showHiddenDirect")
              v-btn.text-medium-emphasis(variant="text" size="small" @click="showHiddenDirect = true")
                span {{ t('discussion_template.show_hidden_templates') }}

            template(v-if="hiddenDirectTemplates.length && showHiddenDirect")
              v-list-subheader {{ t('discussion_template.hidden_templates') }}
              v-list-item.discussion-templates--direct-discussion(
                v-for="template in hiddenDirectTemplates"
                :key="template.id"
                :to="'/d/new?template_id=' + template.id + '&return_to=' + returnTo"
              )
                v-list-item-title {{template.processName || template.title}}
                v-list-item-subtitle
                  div {{template.processSubtitle}}
                  div(v-if="template.group() && template.group().name") {{template.group().name}}
                template(v-slot:append)
                  action-menu(:actions="directTemplateActions(template)" size="small" icon :name="t('action_dock.more_actions')")
              .d-flex.justify-center.my-2
                v-btn.text-medium-emphasis(variant="text" size="small" @click="showHiddenDirect = false")
                  span {{ t('discussion_template.show_fewer') }}

      //- Template list: shown when group_id is present
      template(v-if="groupId")
        v-breadcrumbs.py-4(color="anchor" :items="breadcrumbs")
          template(v-slot:divider)
            common-icon(name="mdi-chevron-right")
        v-card
          template(v-slot:title)
            span(v-intersect="{handler: titleVisible}") {{ $t('discussion_template.start_discussion') }}
          v-alert.mx-4(v-if="userIsAdmin && !hiddenAlert" type="info" variant="tonal" closable @click:close="dismissAlert")
            span(v-t="'discussion_template.these_are_templates'")
            |
            span(v-t="'common.templates_admin_hint'")

          v-list.append-sort-here(lines="two")
            template(v-if="isSorting")
              sortable-list(v-model:list="templates"  @sort-end="sortEnded" append-to=".append-sort-here"  lock-axis="y" axis="y")
                sortable-item(v-for="(template, index) in templates" :index="index" :key="template.id")
                  v-list-item(:key="template.id")
                    v-list-item-title {{template.processName || template.title}}
                    v-list-item-subtitle {{template.processSubtitle}}
                    template(v-slot:append)
                      div.handle(style="cursor: grab")
                        common-icon(name="mdi-drag-vertical")

            template(v-if="!isSorting")
              .d-flex.justify-space-between.align-center
                v-list-subheader(v-t="'group_page.discussion_templates'")
                span.mr-4(v-if="canCreateTemplates")
                  v-btn(variant="tonal" size="small" :to="'/discussion_templates/browse?group_id='+$route.query.group_id+'&return_to='+returnTo")
                    span.text-medium-emphasis(v-t="'discussion_form.new_template'")
              v-list-item.discussion-templates--template(
                v-for="(template, i) in templates"
                :class="template.key && 'discussion-templates--template-' + template.key"
                :key="template.id"
                :to="'/d/new?template_id='+template.id+'&group_id='+ $route.query.group_id + '&return_to='+returnTo"
              )
                v-list-item-title {{template.processName || template.title}}
                v-list-item-subtitle {{template.processSubtitle}}
                template(v-slot:append)
                  action-menu(:actions='actions[i]' size="small" icon :name="$t('action_dock.more_actions')")

            .d-flex.justify-center.my-2(v-if="userIsAdmin && hasHiddenTemplates && !showHidden")
              v-btn.text-medium-emphasis(variant="text" size="small" @click="showHidden = true" )
                span(v-t="'discussion_template.show_hidden_templates'")

            template(v-if="userIsAdmin && showHidden")
              v-list-subheader(v-t="'discussion_template.hidden_templates'")
              v-list-item.discussion-templates--template(
                v-for="(template, i) in hiddenTemplates"
                :class="template.key && 'discussion-templates--template-' + template.key"
                :key="template.id"
                :to="'/d/new?template_id='+template.id+'&group_id='+ $route.query.group_id + '&return_to='+returnTo"
              )
                v-list-item-title {{template.processName || template.title}}
                v-list-item-subtitle {{template.processSubtitle}}
                template(v-slot:append)
                  action-menu(:actions='hiddenActions[i]' size="small" icon :name="$t('action_dock.more_actions')")
              .d-flex.justify-center.my-2
                v-btn.text-medium-emphasis(variant="text" size="small" @click="showHidden = false")
                  span(v-t="'discussion_template.show_fewer'")
</template>
