import { mount } from '@vue/test-utils';
import { describe, expect, it, vi } from 'vitest';

vi.mock('@/shared/services/lmo_url_service', () => ({
  default: {
    poll: (_poll, _params, opts) => `/p/abc/${opts.action}.${opts.ext}`
  }
}));

vi.mock('vue-i18n', async importOriginal => ({
  ...await importOriginal(),
  useI18n: () => ({ t: key => key })
}));

import PollExportModal from '@/components/poll/common/export_modal.vue';

const stubs = {
  VCard: { template: '<div class="v-card"><slot /><slot name="append" /></div>' },
  VCardText: { template: '<div class="v-card-text"><slot /></div>' },
  VBtn: { template: '<a :href="$attrs.href"><slot /></a>' },
  VDivider: { template: '<hr />' },
  VAlert: { template: '<div class="v-alert"><slot /></div>' },
  VIcon: { template: '<span />' },
  'dismiss-modal-button': { template: '<button />' },
  'help-link': { template: '<a><slot /></a>' },
  space: { template: '<span> </span>' }
};

const globalConfig = { stubs, mocks: { $t: key => key } };

describe('PollExportModal', () => {
  it('renders XLSX and CSV results downloads without BLT for non-STV polls', () => {
    const wrapper = mount(PollExportModal, {
      props: { poll: { id: 1, pollType: 'proposal' }, mode: 'results' },
      global: globalConfig
    });

    expect(wrapper.find('.poll-export-modal__results-xlsx').attributes('href')).toBe('/p/abc/export.xlsx');
    expect(wrapper.find('.poll-export-modal__results-csv').attributes('href')).toBe('/p/abc/export.csv');
    expect(wrapper.find('.poll-export-modal__results-blt').exists()).toBe(false);
    expect(wrapper.find('.poll-export-modal__voters-xlsx').exists()).toBe(false);
  });

  it('includes BLT ballot download for STV elections', () => {
    const wrapper = mount(PollExportModal, {
      props: { poll: { id: 1, pollType: 'stv' }, mode: 'results' },
      global: globalConfig
    });

    expect(wrapper.find('.poll-export-modal__results-blt').attributes('href')).toBe('/p/abc/export.blt');
  });

  it('renders pre-close voter roll downloads in voters mode', () => {
    const wrapper = mount(PollExportModal, {
      props: { poll: { id: 1, pollType: 'proposal', anonymous: true }, mode: 'voters' },
      global: globalConfig
    });

    expect(wrapper.find('.poll-export-modal__voters-xlsx').attributes('href')).toBe('/p/abc/export_voters.xlsx');
    expect(wrapper.find('.poll-export-modal__voters-csv').attributes('href')).toBe('/p/abc/export_voters.csv');
    expect(wrapper.find('.poll-export-modal__results-xlsx').exists()).toBe(false);
  });
});
