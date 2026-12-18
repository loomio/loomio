import { shallowMount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const recordsPost = vi.hoisted(() => vi.fn());
const routerPush = vi.hoisted(() => vi.fn());
const eventEmit = vi.hoisted(() => vi.fn());

vi.mock('@/shared/services/app_config', () => ({
  default: {
    baseUrl: 'https://www.loomio.com',
    features: { app: { demos: true, help_link: true } }
  }
}));
vi.mock('@/shared/services/session', () => ({
  default: { isSignedIn: () => true }
}));
vi.mock('@/shared/services/flash', () => ({
  default: { wait: vi.fn(), success: vi.fn(), serverError: vi.fn() }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    post: recordsPost,
    groups: { find: id => ({ id, handle: `demo-${id}` }) }
  }
}));
vi.mock('@/shared/services/plausible_service', () => ({
  default: { trackEvent: vi.fn() }
}));
vi.mock('@/shared/services/lmo_url_service', () => ({
  default: { route: ({ model }) => `/${model.handle}` }
}));
vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: eventEmit }
}));
vi.mock('vue-router', () => ({
  useRouter: () => ({ push: routerPush }),
  useRoute: () => ({})
}));

import SidebarHelp from '@/components/sidebar/help.vue';
import DashboardWelcome from '@/components/dashboard/welcome.vue';
import DemoVoteModal from '@/components/poll/common/demo_vote_modal.vue';

function createTestI18n() {
  return createI18n({
    legacy: false,
    locale: 'en',
    fallbackLocale: 'en',
    messages: { en: {} },
    missingWarn: false,
    fallbackWarn: false
  });
}

describe('demo clone requests', () => {
  beforeEach(() => {
    recordsPost.mockReset().mockResolvedValue({ groups: [{ id: 42 }] });
    routerPush.mockReset();
    eventEmit.mockReset();
  });

  it('sends selected market in params from SidebarHelp', async () => {
    const wrapper = shallowMount(SidebarHelp, {
      global: {
        plugins: [createTestI18n()],
        stubs: {
          VDialog: { template: '<div><slot /></div>' },
          VCard: { template: '<div><slot /></div>' },
          VCardText: { template: '<div><slot /></div>' },
          VList: { template: '<div><slot /></div>' },
          VListItem: {
            props: ['title'],
            template: '<button class="market-item" @click="$emit(\'click\')">{{ title }}</button>'
          }
        }
      }
    });

    const items = wrapper.findAll('.rounded.border');
    await items[1].trigger('click');

    expect(recordsPost).toHaveBeenCalledWith({
      path: 'demos/clone',
      params: { template: 'member_orgs' }
    });
  });

  it('sends selected market in params from DashboardWelcome', async () => {
    const wrapper = shallowMount(DashboardWelcome, {
      global: {
        plugins: [createTestI18n()],
        stubs: {
          VCard: { template: '<div><slot /></div>' },
          VCardText: { template: '<div><slot /></div>' },
          VRow: { template: '<div><slot /></div>' },
          VCol: { template: '<div><slot /></div>' },
          VList: { template: '<div><slot /></div>' },
          VListItem: {
            props: ['title'],
            template: '<button class="market-item" @click="$emit(\'click\')">{{ title }}</button>'
          }
        }
      }
    });

    const items = wrapper.findAll('.market-item');
    await items[2].trigger('click');

    expect(recordsPost).toHaveBeenCalledWith({
      path: 'demos/clone',
      params: { template: 'unions' }
    });
  });

  it('sends showcase template in params from DemoVoteModal', async () => {
    const poll = {
      group: () => ({ name: 'All Hands Sailing Club', demoGroupTemplate: 'member_orgs' })
    };
    const wrapper = shallowMount(DemoVoteModal, {
      props: { poll },
      global: {
        plugins: [createTestI18n()],
        stubs: {
          VCard: { template: '<div><slot /></div>' },
          VCardText: { template: '<div><slot /></div>' },
          VCardActions: { template: '<div><slot /></div>' },
          VBtn: { template: '<button class="cta" @click="$emit(\'click\')"><slot /></button>' }
        }
      }
    });

    await wrapper.find('.cta').trigger('click');

    expect(recordsPost).toHaveBeenCalledWith({
      path: 'demos/clone',
      params: { template: 'member_orgs' }
    });
  });
});
