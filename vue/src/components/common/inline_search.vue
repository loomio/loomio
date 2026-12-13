<script setup lang="js">
import { nextTick, onBeforeUnmount, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';

const props = defineProps({
  modelValue: {
    type: String,
    default: ''
  },
  open: {
    type: Boolean,
    default: undefined
  },
  placeholder: {
    type: String,
    default: null
  }
});

const emit = defineEmits(['update:modelValue', 'update:open']);

const { t } = useI18n();
const inputRef = ref(null);
const localValue = ref(props.modelValue || '');
const expanded = ref(props.open ?? Boolean(props.modelValue));
let debounceTimer = null;

function setExpanded(val) {
  if (expanded.value !== val) {
    expanded.value = val;
    emit('update:open', val);
  }
}

watch(() => props.open, (val) => {
  if (typeof val === 'boolean' && val !== expanded.value) {
    expanded.value = val;
  }
});

watch(() => props.modelValue, (val) => {
  const next = val || '';
  if (next !== localValue.value) {
    localValue.value = next;
  }
  if (next) {
    setExpanded(true);
  }
});

function clearTimer() {
  if (debounceTimer) {
    clearTimeout(debounceTimer);
    debounceTimer = null;
  }
}

function openSearch() {
  setExpanded(true);
  nextTick(() => {
    inputRef.value?.focus();
  });
}

function onInput(val) {
  const next = val || '';
  localValue.value = next;
  clearTimer();
  debounceTimer = setTimeout(() => {
    emit('update:modelValue', next.trim());
  }, 300);
}

function submitNow() {
  clearTimer();
  emit('update:modelValue', (localValue.value || '').trim());
}

function clearAndClose() {
  clearTimer();
  localValue.value = '';
  setExpanded(false);
  if (props.modelValue) {
    emit('update:modelValue', '');
  }
}

function onBlur() {
  if (!(localValue.value || '').trim()) {
    setExpanded(false);
  }
}

onBeforeUnmount(clearTimer);
</script>

<template lang="pug">
.inline-search(:class="{ 'inline-search--expanded': expanded }")
  v-text-field.inline-search__input(
    v-if="expanded"
    ref="inputRef"
    :model-value="localValue"
    :placeholder="placeholder || t('common.action.search')"
    :aria-label="placeholder || t('common.action.search')"
    density="compact"
    variant="solo-filled"
    flat
    rounded="pill"
    hide-details
    single-line
    v-submit-on-mod-enter.enter="submitNow"
    @update:model-value="onInput"
    @keydown.esc.prevent="clearAndClose"
    @blur="onBlur"
  )
    template(#prepend-inner)
      common-icon.text-medium-emphasis(name="mdi-magnify" size="small")
    template(#append-inner)
      v-btn.inline-search__close(
        icon
        size="x-small"
        variant="text"
        :aria-label="t('common.action.close')"
        @mousedown.prevent
        @click="clearAndClose"
      )
        common-icon(name="mdi-close" size="small")
  v-tooltip(v-else location="bottom" :text="t('common.action.search')")
    template(#activator="{ props: tooltipProps }")
      v-btn.inline-search__trigger.text-medium-emphasis(
        v-bind="tooltipProps"
        icon
        density="comfortable"
        variant="tonal"
        :aria-label="t('common.action.search')"
        @click="openSearch"
      )
        common-icon(name="mdi-magnify")
</template>

<style scoped>
.inline-search {
  display: inline-flex;
  align-items: center;
}

.inline-search--expanded {
  flex: 1 1 200px;
  min-width: 180px;
}

.inline-search__input {
  width: 100%;
}

.inline-search__input :deep(.v-field) {
  min-height: 36px;
  font-size: 0.875rem;
}

.inline-search__input :deep(.v-field__input) {
  min-height: 36px;
  padding-top: 4px;
  padding-bottom: 4px;
}
</style>
