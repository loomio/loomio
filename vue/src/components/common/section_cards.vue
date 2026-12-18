<script setup lang="js">
import { computed, onBeforeUnmount, onMounted, provide, ref } from 'vue';

const { listClass = '', responsive = true } = defineProps({
  listClass: { type: [String, Array, Object], default: '' },
  responsive: { type: Boolean, default: true }
});

const wrapEl = ref(null);
const containerWidth = ref(1024);
let resizeObserver = null;

provide(Symbol.for('loomio.sectionCards'), {
  containerWidth,
  responsive: computed(() => responsive)
});

onMounted(() => {
  if (!responsive || !wrapEl.value || typeof ResizeObserver === 'undefined') { return; }
  containerWidth.value = wrapEl.value.clientWidth || 1024;
  resizeObserver = new ResizeObserver(entries => {
    containerWidth.value = entries[0]?.contentRect?.width || 1024;
  });
  resizeObserver.observe(wrapEl.value);
});

onBeforeUnmount(() => {
  resizeObserver?.disconnect();
});
</script>

<template lang="pug">
.section-cards-wrap.my-4(ref="wrapEl" :class="{ 'section-cards-wrap--responsive': responsive }")
  .section-cards.d-flex.flex-nowrap.align-stretch.ga-2(:class="listClass")
    slot
</template>

<style scoped>
.section-cards-wrap--responsive {
  container: section-cards / inline-size;
}
</style>
