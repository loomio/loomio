import { flushPromises, mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '@/../../config/locales/client.en.yml';

if (typeof globalThis.ResizeObserver === 'undefined') {
  globalThis.ResizeObserver = class ResizeObserver {
    observe() {}
    unobserve() {}
    disconnect() {}
  };
}

const mocks = vi.hoisted(() => {
  window.Loomio = {};
  return {
    route: { params: { key: 'all-hands' }, query: {} },
    routerReplace: vi.fn(),
    canUpdate: true,
    group: null,
    attachmentsById: {},
    pageIds: [],
    total: 2,
    destroyBatch: vi.fn(),
    emit: vi.fn()
  };
});

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ replace: mocks.routerReplace })
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit }
}));
vi.mock('@/shared/services/app_config', () => ({
  default: { theme: { brand_colors: { primary: '#123456' } } }
}));
vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, timeZone: 'UTC', dateFormat: 'relative' }), userId: 1, isSignedIn: () => true }
}));
vi.mock('@/shared/abilities/group_ability', () => ({
  default: { canUpdate: () => mocks.canUpdate }
}));
vi.mock('@/composables/useFilesSummary', () => ({
  useFilesSummary: () => ({ setFilesCount: vi.fn() })
}));
vi.mock('@/shared/services/page_loader', () => ({
  default: class PageLoader {
    constructor() {
      this.loading = false;
      this.err = false;
      this.total = mocks.total;
      this.pageIds = { 1: mocks.pageIds };
    }
    fetch() { return Promise.resolve(); }
  }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { fuzzyFind: () => mocks.group },
    attachments: { findById: (id) => mocks.attachmentsById[id] }
  }
}));
vi.mock('@/shared/services/attachment_service', () => ({
  default: { destroyBatch: (...args) => mocks.destroyBatch(...args) }
}));

import FilesPanel from '@/components/panels/files_panel.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

const stubs = {
  UserAvatar: true,
  TimeAgo: true,
  CommonIcon: true,
  Loading: true,
  SubgroupsFilterMenu: true,
  ListPagination: true
};

function makeAttachment(id, filename) {
  return {
    id,
    filename,
    icon: 'file-pdf-box',
    downloadUrl: `/blobs/${id}/${filename}`,
    createdAt: new Date('2026-12-10T00:00:00Z'),
    author: () => ({ id: 1, name: 'Jo Callaghan' })
  };
}

describe('FilesPanel batch actions', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.canUpdate = true;
    mocks.route.query = {};
    mocks.group = {
      id: 10,
      name: 'All Hands Sailing Club',
      subgroupsCount: 0,
      parentOrSelf: function() { return this; }
    };
    mocks.attachmentsById = {
      101: makeAttachment(101, 'budget.pdf'),
      102: makeAttachment(102, 'safety.pdf')
    };
    mocks.pageIds = [101, 102];
    mocks.total = 40;
    mocks.destroyBatch.mockResolvedValue({ meta: { updated_count: 40, deleted_attachment_ids: [101, 102] } });
  });

  afterEach(() => wrapper?.unmount());

  it('reveals checkboxes on icon click, supports Gmail select-all, and confirms batch delete', async () => {
    wrapper = mount(FilesPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.file-batch-bar').exists()).toBe(false);

    await wrapper.findAll('.files-panel__prepend')[0].trigger('click');
    expect(wrapper.find('.file-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.file-batch-bar__count').text()).toContain('1 selected');

    await wrapper.find('.file-batch-bar__select-all').trigger('click');
    expect(wrapper.find('.file-batch-banner__select-all').text()).toContain('40');

    await wrapper.find('.file-batch-banner__select-all').trigger('click');
    expect(wrapper.find('.file-batch-bar__count').text()).toContain('40 selected');

    await wrapper.find('.file-batch-bar__delete').trigger('click');
    const confirmCall = mocks.emit.mock.calls.find(([event]) => event === 'openModal');
    expect(confirmCall).toBeTruthy();
    expect(confirmCall[1].component).toBe('ConfirmModal');

    await confirmCall[1].props.confirm.submit();
    expect(mocks.destroyBatch).toHaveBeenCalledWith(
      { select_all: true, filter_params: { group_id: 10 } },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });

  it('shows a labeled Actions button and previews disabled Delete at 0 selected', async () => {
    wrapper = mount(FilesPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    const selectBtn = wrapper.find('.list-toolbar__select-toggle');
    expect(selectBtn.text()).toContain('Actions');

    await selectBtn.trigger('click');
    expect(wrapper.find('.file-batch-bar__count').text()).toContain('0 selected');
    expect(wrapper.find('.file-batch-bar__delete').attributes('disabled')).toBeDefined();
  });

  it('hides selection controls for non-admin members', async () => {
    mocks.canUpdate = false;
    wrapper = mount(FilesPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.list-toolbar__select-toggle').exists()).toBe(false);
    expect(wrapper.find('.files-panel__prepend').exists()).toBe(false);
    expect(wrapper.findAll('.files-panel__icon-static').length).toBe(2);
  });
});
