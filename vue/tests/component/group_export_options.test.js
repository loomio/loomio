import { mount } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const openModalMock = vi.hoisted(() => vi.fn());

vi.mock('@/shared/helpers/open_modal', () => ({
  default: (...args) => openModalMock(...args)
}));

vi.mock('vue-i18n', () => ({
  useI18n: () => ({ t: (key) => key })
}));

import ExportDataOptions from '@/components/group/export_data_options.vue';

function mountOptions(group) {
  return mount(ExportDataOptions, {
    props: { group },
    global: {
      plugins: [createVuetify()],
      stubs: {
        HelpLink: { template: '<a class="help-link-stub" />' },
        Space: { template: '<span> </span>' }
      }
    }
  });
}

describe('group/export_data_options.vue', () => {
  let wrapper;
  let group;

  beforeEach(() => {
    openModalMock.mockReset();
    group = {
      key: 'abc12345',
      exportMembersCSV: vi.fn(),
      exportPollsCSV: vi.fn(),
      exportXLSX: vi.fn(),
      exportCSV: vi.fn(),
      exportHTML: vi.fn(),
      export: vi.fn()
    };
  });

  afterEach(() => wrapper?.unmount());

  it('opens the confirmation modal for every background group export format', async () => {
    wrapper = mountOptions(group);

    await wrapper.find('.export-data-modal__members-csv').trigger('click');
    openModalMock.mock.calls[0][0].props.confirm.submit();
    expect(group.exportMembersCSV).toHaveBeenCalledTimes(1);

    await wrapper.find('.export-data-modal__polls-csv').trigger('click');
    openModalMock.mock.calls[1][0].props.confirm.submit();
    expect(group.exportPollsCSV).toHaveBeenCalledTimes(1);

    await wrapper.find('.export-data-modal__xlsx').trigger('click');
    openModalMock.mock.calls[2][0].props.confirm.submit();
    expect(group.exportXLSX).toHaveBeenCalledTimes(1);

    await wrapper.find('.export-data-modal__csv').trigger('click');
    openModalMock.mock.calls[3][0].props.confirm.submit();
    expect(group.exportCSV).toHaveBeenCalledTimes(1);

    await wrapper.find('.export-data-modal__html').trigger('click');
    openModalMock.mock.calls[4][0].props.confirm.submit();
    expect(group.exportHTML).toHaveBeenCalledTimes(1);

    await wrapper.find('.export-data-modal__json').trigger('click');
    openModalMock.mock.calls[5][0].props.confirm.submit();
    expect(group.export).toHaveBeenCalledTimes(1);
  });
});
