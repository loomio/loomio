<script setup lang="js">
const {
  prefix,
  selected = false,
  selectionMode = false,
  label = '',
  title = undefined
} = defineProps({
  prefix: { type: String, required: true },
  selected: { type: Boolean, default: false },
  selectionMode: { type: Boolean, default: false },
  label: { type: String, default: '' },
  title: { type: String, default: undefined }
});

const emit = defineEmits(['toggle']);
</script>

<template lang="pug">
.batch-row-toggle(
  :class="`${prefix}__prepend`"
  role="button"
  tabindex="0"
  :title="!selectionMode ? title : undefined"
  :aria-label="label"
  :aria-pressed="selected"
  @click.prevent.stop="emit('toggle', $event)"
  @keydown.enter.prevent.stop="emit('toggle', $event)"
  @keydown.space.prevent.stop="emit('toggle', $event)"
)
  v-checkbox-btn.batch-row-toggle__checkbox(
    v-if="selectionMode"
    :class="`${prefix}__checkbox`"
    inline
    density="comfortable"
    :model-value="selected"
    readonly
    tabindex="-1"
  )
  template(v-else)
    .batch-row-toggle__default(:class="[`${prefix}__avatar-wrap`, `${prefix}__icon-wrap`]")
      slot
    .batch-row-toggle__hover-check(:class="`${prefix}__hover-check`" aria-hidden="true")
      v-checkbox-btn(inline density="comfortable" :model-value="false" readonly tabindex="-1")
</template>

<style>
.batch-row {
  border-bottom: 1px solid rgba(var(--v-border-color), 0.08);
  padding-top: 10px !important;
  padding-bottom: 10px !important;
}

.batch-row:last-child {
  border-bottom: none;
}

.batch-row .v-list-item__prepend {
  align-self: flex-start;
  padding-top: 2px;
}

.batch-row .v-list-item__prepend > .v-list-item__spacer {
  width: 16px;
}

.batch-row--selected {
  background-color: rgba(var(--v-theme-primary), 0.08);
}

.batch-row--selecting a {
  pointer-events: none;
}

@media (max-width: 599.98px) {
  .batch-row {
    padding-inline: 12px !important;
  }

  .batch-row .v-list-item__prepend > .v-list-item__spacer {
    width: 12px;
  }
}

.batch-row-toggle {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  cursor: pointer;
}

.batch-row-toggle__hover-check {
  display: none;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

@media (hover: hover) {
  .batch-row-toggle:hover .batch-row-toggle__default,
  .batch-row-toggle:focus-visible .batch-row-toggle__default {
    display: none;
  }

  .batch-row-toggle:hover .batch-row-toggle__hover-check,
  .batch-row-toggle:focus-visible .batch-row-toggle__hover-check {
    display: flex;
  }
}
</style>
