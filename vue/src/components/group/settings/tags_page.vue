<script setup lang="js">
import { computed, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';

const route = useRoute();
const { t } = useI18n();

const group = computed(() => Records.groups.fuzzyFind(route.params.key));
const canUpdate = computed(() => Boolean(group.value && GroupAbility.canUpdate(group.value)));
const canAdminTags = computed(() => Boolean(group.value && group.value.parentOrSelf().adminsInclude(Session.user())));

const allTags = computed(() => {
  if (!group.value) { return []; }
  const seen = {};
  return group.value.tags().filter(tag => {
    const name = tag.name.toLowerCase();
    if (seen[name]) { return false; }
    seen[name] = true;
    return true;
  }).sort((a, b) => a.name.localeCompare(b.name));
});

onMounted(() => {
  if (group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value
    });
  }
});

function openNewTagModal() {
  EventBus.$emit('openModal', {
    component: 'TagsModal',
    props: {
      tag: Records.tags.build({ groupId: group.value.parentOrSelf().id })
    }
  });
}

function openEditTagModal(tag) {
  EventBus.$emit('openModal', {
    component: 'TagsModal',
    props: {
      tag: tag.clone()
    }
  });
}

function openMergeTagModal(tag) {
  EventBus.$emit('openModal', {
    component: 'TagsMergeModal',
    props: {
      tag,
      group: group.value
    }
  });
}

function deleteTag(tag) {
  EventBus.$emit('openModal', {
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => tag.destroy(),
        text: {
          title: 'loomio_tags.destroy_tag',
          helptext: 'loomio_tags.destroy_helptext',
          submit: 'common.action.delete',
          flash: 'loomio_tags.tag_destroyed'
        }
      }
    }
  });
}

function tagDotStyle(tag) {
  return tag.color ? { backgroundColor: tag.color } : {};
}
</script>

<template lang="pug">
.group-settings-tags.pt-4
  loading(v-if="!group")
  v-alert(v-else-if="!canUpdate" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-card.tags-modal(v-else variant="flat")
    v-card-title.px-5.pt-4 {{ t('loomio_tags.card_title') }}
    .px-5.pb-2
      p.text-medium-emphasis
        span(v-if="canAdminTags") {{ t('loomio_tags.helptext') }}
        span(v-else) {{ t('loomio_tags.only_admins_can_edit_tags', { group: group.parentOrSelf().name }) }}
    div(v-if="canAdminTags")
      .px-5.py-4(v-if="allTags.length === 0")
        p.text-medium-emphasis {{ t('loomio_tags.no_tags_in_group') }}
      v-list.px-2.pb-2
        v-list-item(v-for="tag in allTags" :key="tag.id")
          template(#prepend)
            .tag-color-dot(:style="tagDotStyle(tag)")
          v-list-item-title {{ tag.name }}
          template(#append)
            v-btn.tag-form__edit-tag(icon size="small" variant="text" :title="t('common.action.edit')" @click="openEditTagModal(tag)")
              common-icon.text-medium-emphasis(name="mdi-pencil")
            v-btn.tag-form__merge-tag(icon size="small" variant="text" :title="t('loomio_tags.merge')" @click="openMergeTagModal(tag)" :disabled="allTags.length < 2")
              common-icon.text-medium-emphasis(name="mdi-merge")
            v-btn.tag-form__delete(icon size="small" variant="text" :title="t('common.action.delete')" @click="deleteTag(tag)")
              common-icon.text-medium-emphasis(name="mdi-delete")
        v-list-item.tag-form__new-tag.mb-2(@click="openNewTagModal")
          template(#prepend)
            common-icon.text-medium-emphasis.mr-3(name="mdi-tag-plus-outline")
          span {{ t('loomio_tags.new_tag') }}
</template>

<style scoped>
.tag-color-dot {
  border-radius: 50%;
  height: 16px;
  margin-right: 12px;
  width: 16px;
}
</style>
