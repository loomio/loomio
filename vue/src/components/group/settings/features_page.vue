<script setup lang="js">
import { computed, onMounted, ref } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';

const route = useRoute();
const { t } = useI18n();

const group = computed(() => Records.groups.fuzzyFind(route.params.key));
const canUpdate = computed(() => Boolean(group.value && GroupAbility.canUpdate(group.value)));

const savingFeature = ref(null);

onMounted(() => {
  if (group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value
    });
  }
});

async function toggleFeature(field, value) {
  if (!group.value || savingFeature.value) { return; }
  savingFeature.value = field;
  try {
    const clone = group.value.clone();
    clone[field] = Boolean(value);
    await clone.save();
  } catch (error) {
    Flash.serverError(error);
  } finally {
    savingFeature.value = null;
  }
}
</script>

<template lang="pug">
.group-settings-features.pt-4
  loading(v-if="!group")
  v-alert(v-else-if="!canUpdate" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-card.group-settings-panel__features(v-else variant="flat")
    v-card-title.px-5.pt-4 {{ t('group_settings_panel.features') }}
    v-list.px-2.pb-4(lines="two")
      v-list-item.group-settings-panel__feature-calendar
        template(#prepend)
          common-icon.mr-3(name="mdi-calendar")
        v-list-item-title {{ t('calendar.calendar') }}
        v-list-item-subtitle.text-wrap {{ t('group_settings_panel.calendar_feature_description') }}
        template(#append)
          v-switch(
            :model-value="Boolean(group.calendarEnabled)"
            color="primary"
            hide-details
            inset
            :loading="savingFeature === 'calendarEnabled'"
            :disabled="Boolean(savingFeature)"
            :aria-label="t('calendar.calendar')"
            @update:model-value="val => toggleFeature('calendarEnabled', val)"
          )
      v-list-item.group-settings-panel__feature-tasks
        template(#prepend)
          common-icon.mr-3(name="mdi-checkbox-marked-outline")
        v-list-item-title {{ t('tasks.tasks') }}
        v-list-item-subtitle.text-wrap {{ t('group_settings_panel.tasks_feature_description') }}
        template(#append)
          v-switch(
            :model-value="group.tasksEnabled !== false"
            color="primary"
            hide-details
            inset
            :loading="savingFeature === 'tasksEnabled'"
            :disabled="Boolean(savingFeature)"
            :aria-label="t('tasks.tasks')"
            @update:model-value="val => toggleFeature('tasksEnabled', val)"
          )
</template>
