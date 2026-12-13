<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';

const props = defineProps({
  modelValue: {
    type: String,
    default: null
  },
  types: {
    type: Array,
    default: () => ['Discussion', 'Comment', 'Poll', 'Stance', 'Outcome']
  }
});

const emit = defineEmits(['update:modelValue']);
const { t } = useI18n();

const labelKeys = {
  Discussion: 'group_page.discussions',
  Comment: 'navbar.search.comments',
  Poll: 'group_page.polls',
  Stance: 'poll_common.votes',
  Outcome: 'poll_common.outcomes'
};

const options = computed(() => [
  { value: null, label: t('search_modal.all_content') },
  ...props.types
    .filter(type => labelKeys[type])
    .map(type => ({ value: type, label: t(labelKeys[type]) }))
]);

const selectedValue = computed(() => (props.types.includes(props.modelValue) ? props.modelValue : null));
const selectedLabel = computed(() => (
  options.value.find(opt => opt.value === selectedValue.value)?.label || t('search_modal.all_content')
));
</script>

<template lang="pug">
v-menu
  template(#activator="{ props: menuProps }")
    v-btn.search-type-filter-menu__trigger(
      v-bind="menuProps"
      variant="tonal"
      :color="selectedValue ? 'primary' : undefined"
      :class="{ 'text-medium-emphasis': !selectedValue }"
    )
      span {{ selectedLabel }}
      common-icon(name="mdi-menu-down")
  v-list(density="compact")
    v-list-item.search-type-filter-menu__option(
      v-for="opt in options"
      :key="opt.value || 'all'"
      :active="selectedValue === opt.value"
      @click="emit('update:modelValue', opt.value)"
    )
      v-list-item-title {{ opt.label }}
</template>
