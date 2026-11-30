<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { sortBy } from 'lodash-es';
import { mdiMagnify } from '@mdi/js';

const { groups, selected, showDirect = false } = defineProps({
  groups: { type: Array, default: () => [] },
  selected: { type: [Number, String], default: null },
  showDirect: { type: Boolean, default: false }
});
const emit = defineEmits(['select']);
const { t } = useI18n();
const open = ref(false);
const filter = ref('');

const sortedGroups = computed(() => sortBy(groups, g => (g.fullName || g.name || '').toLowerCase()));
const isDirect = computed(() => showDirect && selected === 'direct');
const selectedGroup = computed(() => (typeof selected === 'number' ? sortedGroups.value.find(g => g.id === selected) : null));
const active = computed(() => isDirect.value || Boolean(selectedGroup.value));
const label = computed(() => {
  if (isDirect.value) { return t('user_page.direct_threads'); }
  if (selectedGroup.value) { return selectedGroup.value.fullName || selectedGroup.value.name; }
  return t('dashboard_cards.all_groups');
});

const filteredGroups = computed(() => {
  const query = filter.value.trim().toLowerCase();
  if (!query) { return sortedGroups.value; }
  return sortedGroups.value.filter(g => (g.fullName || g.name || '').toLowerCase().includes(query));
});

watch(open, isOpen => {
  if (!isOpen) { filter.value = ''; }
});

function selectOption(val) {
  open.value = false;
  emit('select', val);
}
</script>

<template lang="pug">
v-menu(v-if="sortedGroups.length > 0 || showDirect" v-model="open" :close-on-content-click="false")
  template(#activator="{ props }")
    v-btn.user-groups-filter-menu__button(
      v-bind="props"
      variant="tonal"
      :color="active ? 'primary' : undefined"
      :class="{ 'text-medium-emphasis': !active }"
    )
      span.text-truncate(style="max-width: 220px") {{ label }}
      common-icon(name="mdi-menu-down" color="currentColor")
  v-card(min-width="240" max-width="360")
    .pa-2(v-if="sortedGroups.length > 8")
      v-text-field(
        v-model="filter"
        :placeholder="t('group_cards.filter_groups')"
        autofocus
        density="compact"
        hide-details
        :prepend-inner-icon="mdiMagnify"
        variant="outlined"
      )
    v-list(density="compact" max-height="60vh")
      v-list-item.user-groups-filter-menu__direct(
        v-if="showDirect"
        :active="isDirect"
        @click="selectOption('direct')"
      )
        template(#prepend)
          common-icon.mr-2(name="mdi-email-outline" size="20")
        v-list-item-title {{ t('user_page.direct_threads') }}
        template(#append)
          common-icon(v-if="isDirect" name="mdi-check")
      v-list-item.user-groups-filter-menu__all(:active="!active" @click="selectOption(null)")
        v-list-item-title {{ t('dashboard_cards.all_groups') }}
        template(#append)
          common-icon(v-if="!active" name="mdi-check")
      v-divider.my-1(v-if="filteredGroups.length > 0")
      v-list-item.user-groups-filter-menu__group(
        v-for="group in filteredGroups"
        :key="group.id"
        :active="selected === group.id"
        @click="selectOption(group.id)"
      )
        template(#prepend)
          group-avatar.mr-2(:group="group" :size="20")
        v-list-item-title {{ group.fullName || group.name }}
        template(#append)
          common-icon(v-if="selected === group.id" name="mdi-check")
</template>
