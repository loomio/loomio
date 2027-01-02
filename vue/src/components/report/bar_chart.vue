<script setup>
import { computed } from 'vue';
import { Bar } from 'vue-chartjs';
import {
  Chart as ChartJS,
  Title,
  Tooltip,
  Legend,
  BarElement,
  CategoryScale,
  LinearScale
} from 'chart.js';

ChartJS.register(Title, Tooltip, Legend, BarElement, CategoryScale, LinearScale);

defineOptions({ name: 'BarChart' });

const {
  chartData,
  chartId = 'bar-chart',
  datasetIdKey = 'label',
  height = 400,
  cssClasses = '',
  styles = {},
  plugins = [],
  options = {},
} = defineProps({
  chartData: {
    type: Object,
    required: true,
  },
  chartId: {
    type: String,
    default: 'bar-chart',
  },
  datasetIdKey: {
    type: String,
    default: 'label',
  },
  height: {
    type: Number,
    default: 400,
  },
  cssClasses: {
    type: String,
    default: '',
  },
  styles: {
    type: Object,
    default: () => ({}),
  },
  plugins: {
    type: Array,
    default: () => [],
  },
  options: {
    type: Object,
    default: () => ({}),
  },
});

const chartOptions = computed(() => ({
  responsive: true,
  maintainAspectRatio: false,
  ...options,
}));

// vue-chartjs v5 renders a bare <canvas> without a wrapper div. Chart.js with
// responsive + maintainAspectRatio: false requires a dedicated position:relative
// container with an explicit height so ResizeObserver does not feedback-loop
// against the surrounding page container.
const containerStyles = computed(() => ({
  position: 'relative',
  height: `${height}px`,
  ...styles,
}));
</script>

<template lang="pug">
.bar-chart-container(:class="cssClasses" :style="containerStyles")
  Bar(
    :options="chartOptions"
    :data="chartData"
    :id="chartId"
    :dataset-id-key="datasetIdKey"
    :plugins="plugins"
  )
</template>

