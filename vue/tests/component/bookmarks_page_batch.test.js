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
    route: { params: {}, query: {} },
    routerReplace: vi.fn(),
    bookmarks: [],
    destroyBatch: vi.fn(),
    emit: vi.fn()
  };
});

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ replace: mocks.routerReplace })
}));
vi.mock('@/shared/services/session', () => ({
  default: { userId: 1, user: () => ({ id: 1, groupIds: () => [10] }) }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit }
}));
vi.mock('@/composables/useBookmarks', () => ({
  useBookmarks: () => ({ loadBookmarks: () => Promise.resolve() })
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { fuzzyFind: () => null },
    bookmarks: { find: () => mocks.bookmarks }
  }
}));
vi.mock('@/shared/services/bookmark_service', () => ({
  default: { destroyBatch: (...args) => mocks.destroyBatch(...args) }
}));

import BookmarksPage from '@/components/bookmarks/page.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

const stubs = {
  CommonIcon: true,
  Loading: true,
  GroupsCards: true,
  SubgroupsFilterMenu: true,
  RouterLink: { template: '<a><slot /></a>' }
};

function makeBookmark(id, title) {
  return {
    id,
    groupId: 10,
    title,
    url: `/d/abc/${id}`,
    authorName: 'Jo Callaghan',
    createdAt: new Date(`2026-12-0${id}T00:00:00Z`),
    icon: () => 'mdi-comment-outline',
    typeLabel: () => 'Comment'
  };
}

describe('BookmarksPage batch actions', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.bookmarks = [
      makeBookmark(1, 'Winter Safety Protocol'),
      makeBookmark(2, 'Regatta Funding')
    ];
    mocks.destroyBatch.mockResolvedValue({ meta: { updated_count: 2 } });
  });

  afterEach(() => wrapper?.unmount());

  it('removes per-row remove buttons, reveals checkboxes on icon click, and submits batch remove', async () => {
    wrapper = mount(BookmarksPage, {
      props: { embedded: true },
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    expect(wrapper.find('.bookmarks-page__remove').exists()).toBe(false);
    expect(wrapper.find('.bookmark-batch-bar').exists()).toBe(false);

    await wrapper.findAll('.bookmarks-page__prepend')[0].trigger('click');
    expect(wrapper.find('.bookmark-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.bookmark-batch-bar__count').text()).toContain('1 selected');

    await wrapper.find('.bookmark-batch-bar__select-all').trigger('click');
    expect(wrapper.find('.bookmark-batch-bar__count').text()).toContain('2 selected');

    await wrapper.find('.bookmark-batch-bar__remove').trigger('click');
    expect(mocks.destroyBatch).toHaveBeenCalledWith(
      { bookmark_ids: [2, 1] },
      expect.objectContaining({ onComplete: expect.any(Function) })
    );
  });
});
