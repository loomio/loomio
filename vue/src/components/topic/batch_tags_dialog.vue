<script setup lang="js">
import { computed, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import TopicService from '@/shared/services/topic_service';
import TagAbility from '@/shared/abilities/tag_ability';

const { selection, group = null, onApplied = null, close = null } = defineProps({
  selection: { type: Object, required: true },
  group: { type: Object, default: null },
  onApplied: { type: Function, default: null },
  close: { type: Function, default: null }
});

const { t } = useI18n();
const saving = ref(false);
const addingTag = ref(false);
const newTagName = ref('');

// Explicit delta tracking:
// - In loaded-page mode, each tag starts as 'all', 'some', or 'none', and user clicks
//   cycle 'some' -> 'add' -> 'remove' (or 'none' <-> 'add', 'all' <-> 'remove').
// - In selectAllMatching mode, tags are explicitly toggled into addTags or removeTags.
const addTags = ref([]);
const removeTags = ref([]);

function cleanTagName(name) {
  return String(name || '').trim().split(/\s+/).filter(Boolean).join(' ');
}

const resolvedGroups = computed(() => {
  if (group && !group.isNullGroup) { return [group]; }
  const seen = new Map();
  (selection.topics || []).forEach(topic => {
    const g = topic.group?.();
    if (g && !g.isNullGroup && !seen.has(g.id)) {
      seen.set(g.id, g);
    }
  });
  return Array.from(seen.values());
});

const availableTags = computed(() => {
  const byKey = new Map();
  resolvedGroups.value.forEach(g => {
    (g.tags?.() || []).forEach(tag => {
      const key = cleanTagName(tag.name).toLowerCase();
      if (key && !byKey.has(key)) {
        byKey.set(key, { name: tag.name, color: tag.color });
      }
    });
  });

  (selection.topics || []).forEach(topic => {
    (topic.tags || []).forEach(name => {
      const key = cleanTagName(name).toLowerCase();
      if (key && !byKey.has(key)) {
        byKey.set(key, { name, color: null });
      }
    });
  });

  addTags.value.forEach(name => {
    const key = cleanTagName(name).toLowerCase();
    if (key && !byKey.has(key)) {
      byKey.set(key, { name, color: null });
    }
  });

  return Array.from(byKey.values()).sort((a, b) => a.name.localeCompare(b.name));
});

const canCreateTags = computed(() => {
  if (resolvedGroups.value.length === 0) { return true; }
  return resolvedGroups.value.every(g => TagAbility.canCreate(g));
});

function initialPresence(tagName) {
  if (selection.selectAllMatching) { return 'unknown'; }
  const topics = selection.topics || [];
  if (topics.length === 0) { return 'none'; }
  let count = 0;
  topics.forEach(topic => {
    if ((topic.tags || []).includes(tagName)) { count += 1; }
  });
  if (count === 0) { return 'none'; }
  if (count === topics.length) { return 'all'; }
  return 'some';
}

function tagState(tagName) {
  if (addTags.value.includes(tagName)) { return 'add'; }
  if (removeTags.value.includes(tagName)) { return 'remove'; }
  return initialPresence(tagName);
}

function isChecked(tagName) {
  const state = tagState(tagName);
  return state === 'all' || state === 'add';
}

function isIndeterminate(tagName) {
  return tagState(tagName) === 'some';
}

function toggleLoadedTag(tagName) {
  const current = tagState(tagName);
  const initial = initialPresence(tagName);
  addTags.value = addTags.value.filter(name => name !== tagName);
  removeTags.value = removeTags.value.filter(name => name !== tagName);

  if (initial === 'none') {
    if (current !== 'add') { addTags.value.push(tagName); }
  } else if (initial === 'all') {
    if (current !== 'remove') { removeTags.value.push(tagName); }
  } else {
    // 'some' -> 'add' -> 'remove' -> 'some'
    if (current === 'some') {
      addTags.value.push(tagName);
    } else if (current === 'add') {
      removeTags.value.push(tagName);
    }
  }
}

function toggleExplicitAdd(tagName) {
  removeTags.value = removeTags.value.filter(name => name !== tagName);
  if (addTags.value.includes(tagName)) {
    addTags.value = addTags.value.filter(name => name !== tagName);
  } else {
    addTags.value = [...addTags.value, tagName];
  }
}

function toggleExplicitRemove(tagName) {
  addTags.value = addTags.value.filter(name => name !== tagName);
  if (removeTags.value.includes(tagName)) {
    removeTags.value = removeTags.value.filter(name => name !== tagName);
  } else {
    removeTags.value = [...removeTags.value, tagName];
  }
}

function submitNewTag() {
  const name = cleanTagName(newTagName.value);
  if (!name) {
    addingTag.value = false;
    return;
  }
  if (!addTags.value.some(existing => existing.toLowerCase() === name.toLowerCase())) {
    addTags.value = [...addTags.value, name];
  }
  removeTags.value = removeTags.value.filter(existing => existing.toLowerCase() !== name.toLowerCase());
  newTagName.value = '';
  addingTag.value = false;
}

const hasChanges = computed(() => addTags.value.length > 0 || removeTags.value.length > 0);

function apply() {
  if (!hasChanges.value || saving.value) { return; }
  saving.value = true;
  const payload = {
    ...selection.payload,
    add_tags: addTags.value,
    remove_tags: removeTags.value
  };
  TopicService.updateTagsBatch(payload).then(() => {
    onApplied?.();
    EventBus.$emit('closeModal');
  }).catch(() => {}).finally(() => {
    saving.value = false;
  });
}
</script>

<template lang="pug">
v-card.batch-tags-dialog(:title="t('batch_topics.tags_title', { count: selection.count })")
  template(v-slot:append)
    dismiss-modal-button(:close="close")
  v-card-text.pa-0
    v-alert.mx-4.mt-2.mb-2(v-if="selection.selectAllMatching" type="info" variant="tonal" density="compact")
      span {{ t('batch_topics.tags_scope_hint', { count: selection.count, scope: selection.scopeLabel }) }}

    template(v-if="selection.selectAllMatching")
      .px-4.pt-2
        .text-label-large.mb-1 {{ t('batch_topics.add_tags') }}
        .d-flex.flex-wrap.ga-1.mb-3
          v-chip.batch-tags-dialog__add-chip(
            v-for="tag in availableTags"
            :key="'add-' + tag.name"
            :variant="addTags.includes(tag.name) ? 'flat' : 'outlined'"
            :color="addTags.includes(tag.name) ? 'primary' : undefined"
            size="small"
            @click="toggleExplicitAdd(tag.name)"
          ) {{ tag.name }}
        .text-label-large.mb-1 {{ t('batch_topics.remove_tags') }}
        .d-flex.flex-wrap.ga-1.mb-2
          v-chip.batch-tags-dialog__remove-chip(
            v-for="tag in availableTags"
            :key="'rem-' + tag.name"
            :variant="removeTags.includes(tag.name) ? 'flat' : 'outlined'"
            :color="removeTags.includes(tag.name) ? 'warning' : undefined"
            size="small"
            @click="toggleExplicitRemove(tag.name)"
          ) {{ tag.name }}
    template(v-else)
      v-list.batch-tags-dialog__list(density="compact")
        v-list-item.batch-tags-dialog__tag(
          v-for="tag in availableTags"
          :key="tag.name"
          density="compact"
          @click="toggleLoadedTag(tag.name)"
        )
          template(v-slot:prepend)
            v-checkbox-btn(
              :model-value="isChecked(tag.name)"
              :indeterminate="isIndeterminate(tag.name)"
              readonly
            )
          .d-flex.align-center
            .tag-color-dot(:style="tag.color ? { backgroundColor: tag.color } : {}")
            span {{ tag.name }}

    v-list(density="compact")
      v-list-item.batch-tags-dialog__new-tag(
        v-if="canCreateTags && !addingTag"
        density="compact"
        @click="addingTag = true"
      )
        template(v-slot:prepend)
          common-icon.text-medium-emphasis(name="mdi-tag-plus-outline")
        span {{ t('loomio_tags.new_tag') }}
      .px-4.py-2(v-if="addingTag")
        v-text-field.batch-tags-dialog__new-tag-input(
          v-model="newTagName"
          :label="t('loomio_tags.name_label')"
          autofocus
          density="compact"
          hide-details
          variant="outlined"
          @keyup.enter="submitNewTag"
        )
          template(v-slot:append-inner)
            v-btn(icon size="x-small" variant="text" @click="submitNewTag")
              common-icon(name="mdi-check" size="small")
  v-card-actions
    v-spacer
    v-btn.batch-tags-dialog__apply(
      color="primary"
      variant="tonal"
      :disabled="!hasChanges || saving"
      :loading="saving"
      @click="apply"
    ) {{ t('batch_topics.apply') }}
</template>
