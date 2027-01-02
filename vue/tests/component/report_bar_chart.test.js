import { mount } from '@vue/test-utils';
import { describe, expect, it, vi } from 'vitest';

vi.mock('vue-chartjs', () => ({
  Bar: {
    name: 'Bar',
    props: ['data', 'options', 'datasetIdKey', 'plugins'],
    template: '<canvas class="mock-bar-canvas" />',
  },
}));

import BarChart from '@/components/report/bar_chart.vue';

describe('Report BarChart', () => {
  const sampleData = {
    labels: ['2026-01-01'],
    datasets: [{ label: 'Threads', data: [306] }],
  };

  it('wraps the bare vue-chartjs canvas in a bounded position:relative container', () => {
    const wrapper = mount(BarChart, {
      props: { chartData: sampleData, chartId: 'tag-chart' },
      attrs: { class: 'report-activity-chart mt-8' },
    });

    const container = wrapper.find('.bar-chart-container');
    expect(container.exists()).toBe(true);
    expect(container.classes()).toContain('report-activity-chart');
    expect(container.classes()).toContain('mt-8');
    expect(container.attributes('style')).toContain('position: relative');
    expect(container.attributes('style')).toContain('height: 400px');

    const canvas = container.find('canvas');
    expect(canvas.exists()).toBe(true);
    expect(canvas.attributes('id')).toBe('tag-chart');
  });

  it('respects custom height, styles, and merges chart options', () => {
    const wrapper = mount(BarChart, {
      props: {
        chartData: sampleData,
        height: 320,
        cssClasses: 'extra-class',
        styles: { maxWidth: '800px' },
        options: { scales: { x: { stacked: true } } },
      },
    });

    const container = wrapper.find('.bar-chart-container');
    expect(container.classes()).toContain('extra-class');
    expect(container.attributes('style')).toContain('height: 320px');
    expect(container.attributes('style')).toContain('max-width: 800px');

    const bar = wrapper.findComponent({ name: 'Bar' });
    expect(bar.props('options')).toEqual({
      responsive: true,
      maintainAspectRatio: false,
      scales: { x: { stacked: true } },
    });
  });
});
