<script setup lang="js">
defineProps({
  modelValue: Date,
  open: Boolean,
  target: Object,
  title: String,
});

const emit = defineEmits(['update:open', 'pick']);
</script>

<template lang="pug">
v-menu(
  :model-value="open"
  :target="target"
  :close-on-content-click="false"
  location="bottom start"
  @update:model-value="emit('update:open', $event)"
)
  v-card.iso-date-picker-menu
    .px-4.pt-3.pb-1.text-subtitle-2(v-if="title") {{ title }}
    v-date-picker(
      :model-value="modelValue"
      hide-header
      @update:model-value="emit('pick', $event)"
    )
</template>
