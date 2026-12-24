<script setup lang="js">
import { computed, onMounted, ref } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { compact } from 'lodash-es';
import Records from '@/shared/services/records';
import PollTemplateService from '@/shared/services/poll_template_service';
import LmoUrlService from '@/shared/services/lmo_url_service';
import EventBus from '@/shared/services/event_bus';
import openModal from '@/shared/helpers/open_modal';
import { importTemplateFile } from '@/shared/helpers/template_file';
import utils from '@/shared/record_store/utils';

const PROPOSAL_TYPES = ['proposal', 'question'];
const POLL_TYPES = ['score', 'poll', 'ranked_choice', 'dot_vote', 'meeting', 'event', 'count', 'stv'];

const { t } = useI18n();
const route = useRoute();
const router = useRouter();

const group = ref(null);
const results = ref([]);
const loading = ref(false);
const importing = ref(false);
const templateFileInput = ref(null);

const groupId = computed(() => {
  const parsed = parseInt(route.query.group_id, 10);
  return Number.isNaN(parsed) ? null : parsed;
});

const discussionId = computed(() => {
  const parsed = parseInt(route.query.discussion_id, 10);
  return Number.isNaN(parsed) ? null : parsed;
});

const breadcrumbs = computed(() => {
  if (!group.value) { return []; }
  return compact([group.value.parentId && group.value.parent(), group.value]).map(g => ({
    title: g.name,
    disabled: false,
    to: LmoUrlService.route({ model: g })
  }));
});

const canCreateTemplates = computed(() => Boolean(group.value && PollTemplateService.canCreateTemplate(group.value)));

const galleryReturnTo = computed(() => {
  const params = new URLSearchParams();
  if (groupId.value) { params.set('group_id', String(groupId.value)); }
  if (discussionId.value) { params.set('discussion_id', String(discussionId.value)); }
  const queryString = params.toString();
  return queryString ? `${route.path}?${queryString}` : route.path;
});

const groupTemplates = computed(() => results.value.filter(r => Boolean(r.id)));
const proposalTemplates = computed(() => results.value.filter(r => !r.id && PROPOSAL_TYPES.includes(r.pollType)));
const pollMethodTemplates = computed(() => results.value.filter(r => !r.id && POLL_TYPES.includes(r.pollType)));

const newTemplateRoute = computed(() => ({
  path: '/poll_templates/new',
  query: {
    group_id: groupId.value,
    return_to: galleryReturnTo.value
  }
}));

function startPollRoute(result) {
  const query = {};
  if (result.id) {
    query.poll_template_id = result.id;
  } else {
    query.template_key = result.key;
  }
  if (groupId.value) { query.group_id = groupId.value; }
  if (discussionId.value) { query.discussion_id = discussionId.value; }
  query.return_to = galleryReturnTo.value;
  return { path: '/p/new', query };
}

function copyTemplateRoute(result) {
  const query = {
    group_id: groupId.value,
    return_to: galleryReturnTo.value
  };
  if (result.id) {
    query.template_id = result.id;
  } else {
    query.template_key = result.key;
  }
  return { path: '/poll_templates/new', query };
}

function isInCurrentGroup(result) {
  return Boolean(result.id && groupId.value && result.groupId === groupId.value);
}

function canEditGroupTemplate(result) {
  return Boolean(group.value && isInCurrentGroup(result) && PollTemplateService.canEditTemplate(result, group.value));
}

function optionNames(result) {
  return (result.pollOptions || []).map(option => option.name).filter(Boolean);
}

function restoreTemplate(result) {
  return Records.remote.post('poll_templates/unhide', { group_id: groupId.value, id: result.id }).then(() => {
    result.inGroup = true;
    result.hidden = false;
  });
}

function deleteTemplate(result) {
  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit() {
          return Records.pollTemplates.remote.destroy(result.id).then(() => {
            results.value = results.value.filter(item => item.id !== result.id);
            EventBus.$emit('closeModal');
          });
        },
        text: {
          title: 'common.are_you_sure',
          helptext: 'poll_common_form.confirm_delete',
          submit: 'common.action.delete'
        }
      }
    }
  });
}

function titleVisible(visible) {
  EventBus.$emit('content-title-visible', visible);
}

function importTemplate() {
  templateFileInput.value?.click();
}

async function templateFileSelected(event) {
  const file = event.target.files[0];
  if (!file) { return; }

  importing.value = true;
  try {
    if (await importTemplateFile('poll_template', file)) {
      await router.push({
        path: '/poll_templates/new',
        query: {
          group_id: group.value.id,
          import_json: '1',
          return_to: route.fullPath
        }
      });
    }
  } finally {
    importing.value = false;
    event.target.value = '';
  }
}

function fetchTemplates() {
  loading.value = true;
  Records.remote.get('poll_templates/browse', { group_id: route.query.group_id }).then(data => {
    results.value = data.map(utils.parseJSON);
    loading.value = false;
  });
}

onMounted(() => {
  EventBus.$emit('content-title-visible', false);
  EventBus.$emit('currentComponent', { titleKey: 'poll_common.poll_template_gallery', page: 'pollTemplateBrowsePage' });
  fetchTemplates();
  if (groupId.value) {
    Records.groups.findOrFetchById(groupId.value).then(found => {
      group.value = found;
    });
  }
});
</script>

<template lang="pug">
.poll-templates-browse-page
  v-main
    v-container.max-width-800
      v-breadcrumbs(v-if="breadcrumbs.length" color="anchor" :items="breadcrumbs")
        template(v-slot:divider)
          common-icon(name="mdi-chevron-right")
      v-card
        template(v-slot:title)
          span(v-intersect="{handler: titleVisible}") {{ t('poll_common.poll_template_gallery') }}
        template(v-slot:append)
          .d-flex.align-center.ga-2
            v-btn.poll-templates-browse-page__new-template(
              v-if="canCreateTemplates"
              variant="tonal"
              color="primary"
              size="small"
              :to="newTemplateRoute"
            )
              common-icon.mr-1(size="small" name="mdi-plus")
              span {{ t('discussion_form.new_template') }}
            v-btn(
              v-if="route.query.return_to"
              icon
              variant="text"
              :to="route.query.return_to"
              :aria-label="t('common.action.back')"
            )
              common-icon(name="mdi-close")

        p.text-body-medium.text-medium-emphasis.px-4.pt-1.pb-2.mb-0
          | {{ canCreateTemplates ? t('poll_common.poll_template_gallery_hint') : t('poll_common.poll_template_gallery_use_hint') }}

        v-list(lines="two" density="comfortable")
          .poll-templates-browse-page__group-templates(v-if="groupTemplates.length")
            v-list-subheader.poll-templates-browse-page__subheader
              common-icon.mr-2(size="small" name="mdi-account-group-outline")
              span {{ t('poll_common.custom_templates') }}
            p.text-body-small.text-medium-emphasis.px-4.pb-1.mb-0
              | {{ canCreateTemplates ? t('poll_common.custom_templates_hint') : t('poll_common.custom_templates_use_hint') }}
            v-list-item.poll-templates-browse-page__item(
              v-for="result in groupTemplates"
              :key="'group-' + result.id"
              :to="startPollRoute(result)"
            )
              v-list-item-title
                span {{ result.processName }}
                v-chip.ml-2(v-if="result.groupName && !isInCurrentGroup(result)" size="x-small" variant="tonal") {{ result.groupName }}
              v-list-item-subtitle
                div {{ result.processSubtitle }}
                .poll-templates-browse-page__options.text-caption.text-medium-emphasis.mt-1(v-if="optionNames(result).length")
                  | {{ optionNames(result).join(' · ') }}
              template(v-slot:append)
                .d-flex.align-center.ga-1
                  template(v-if="isInCurrentGroup(result) && !result.inGroup")
                    v-btn.poll-templates-browse-page__restore-btn(
                      v-if="canEditGroupTemplate(result)"
                      variant="text"
                      size="small"
                      color="primary"
                      @click.stop.prevent="restoreTemplate(result)"
                    ) {{ t('poll_common.add_to_group') }}
                    v-btn.poll-templates-browse-page__delete-btn(
                      v-if="canEditGroupTemplate(result)"
                      icon
                      variant="text"
                      size="small"
                      :title="t('common.action.delete')"
                      :aria-label="t('common.action.delete')"
                      @click.stop.prevent="deleteTemplate(result)"
                    )
                      common-icon(name="mdi-delete-outline" size="small")
                  template(v-else)
                    v-chip.poll-templates-browse-page__in-group(
                      v-if="result.inGroup"
                      size="small"
                      variant="tonal"
                    ) {{ t('poll_common.in_your_group') }}
                    v-btn.poll-templates-browse-page__copy-btn(
                      v-if="canCreateTemplates && !result.inGroup"
                      variant="text"
                      size="small"
                      color="primary"
                      :to="copyTemplateRoute(result)"
                      @click.stop
                    ) {{ t('poll_common.add_to_group') }}
            v-divider.my-2

          .poll-templates-browse-page__proposals(v-if="proposalTemplates.length")
            v-list-subheader.poll-templates-browse-page__subheader
              common-icon.mr-2(size="small" name="mdi-thumbs-up-down")
              span {{ t('dashboard_page.filtering.proposals') }}
            v-list-item.poll-templates-browse-page__item(
              v-for="result in proposalTemplates"
              :key="result.key"
              :class="'poll-templates-browse-page__template--' + result.key"
              :to="startPollRoute(result)"
            )
              v-list-item-title {{ result.processName }}
              v-list-item-subtitle
                div {{ result.processSubtitle }}
                .poll-templates-browse-page__options.text-caption.text-medium-emphasis.mt-1(v-if="optionNames(result).length")
                  | {{ optionNames(result).join(' · ') }}
              template(v-slot:append)
                v-chip.poll-templates-browse-page__in-group(
                  v-if="result.inGroup"
                  size="small"
                  variant="tonal"
                ) {{ t('poll_common.in_your_group') }}
                v-btn.poll-templates-browse-page__copy-btn(
                  v-else-if="canCreateTemplates"
                  variant="text"
                  size="small"
                  color="primary"
                  :to="copyTemplateRoute(result)"
                  @click.stop
                ) {{ t('poll_common.add_to_group') }}

          v-divider.my-2(v-if="proposalTemplates.length && pollMethodTemplates.length")

          .poll-templates-browse-page__polls(v-if="pollMethodTemplates.length")
            v-list-subheader.poll-templates-browse-page__subheader
              common-icon.mr-2(size="small" name="mdi-poll")
              span {{ t('group_page.polls') }}
            v-list-item.poll-templates-browse-page__item(
              v-for="result in pollMethodTemplates"
              :key="result.key"
              :class="'poll-templates-browse-page__template--' + result.key"
              :to="startPollRoute(result)"
            )
              v-list-item-title {{ result.processName }}
              v-list-item-subtitle
                div {{ result.processSubtitle }}
                .poll-templates-browse-page__options.text-caption.text-medium-emphasis.mt-1(v-if="optionNames(result).length")
                  | {{ optionNames(result).join(' · ') }}
              template(v-slot:append)
                v-chip.poll-templates-browse-page__in-group(
                  v-if="result.inGroup"
                  size="small"
                  variant="tonal"
                ) {{ t('poll_common.in_your_group') }}
                v-btn.poll-templates-browse-page__copy-btn(
                  v-else-if="canCreateTemplates"
                  variant="text"
                  size="small"
                  color="primary"
                  :to="copyTemplateRoute(result)"
                  @click.stop
                ) {{ t('poll_common.add_to_group') }}

        v-divider
        v-card-actions.px-4.py-3
          help-btn.poll-templates-browse-page__help-btn(path="user_manual/polls/poll_templates")
          v-spacer
          input.d-none(ref="templateFileInput" type="file" accept="application/json,.json" @change="templateFileSelected")
          v-btn.poll-templates-browse-page__import-btn(
            v-if="canCreateTemplates"
            variant="text"
            size="small"
            :loading="importing"
            @click="importTemplate"
          )
            common-icon.mr-1(size="small" name="mdi-upload")
            span {{ t('common.action.import_json') }}
</template>

<style scoped>
.poll-templates-browse-page__subheader :deep(.v-list-subheader__text) {
  display: inline-flex;
  align-items: center;
  font-weight: 600;
}
</style>
