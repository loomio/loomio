import { mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { nextTick } from 'vue';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { noticeHash } from '@/shared/helpers/notice_hash.mjs';

const mocks = vi.hoisted(() => ({
  appConfig: {
    version: '3.10.0',
    release: 'release-1',
    systemNotice: '',
    features: { app: { trials: false } }
  },
  signedIn: true,
  experiences: {},
  fetch: vi.fn(),
  saveExperience: vi.fn(),
  listeners: {}
}));

vi.mock('@/shared/services/app_config', () => ({
  default: mocks.appConfig
}));

vi.mock('@/shared/services/event_bus', () => ({
  default: {
    $on: vi.fn((name, fn) => {
      mocks.listeners[name] ||= [];
      mocks.listeners[name].push(fn);
    }),
    $off: vi.fn((name, fn) => {
      mocks.listeners[name] = (mocks.listeners[name] || []).filter(item => item !== fn);
    }),
    $emit: vi.fn((name, payload) => {
      (mocks.listeners[name] || []).forEach(fn => fn(payload));
    })
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => mocks.signedIn,
    user: () => ({
      hasExperienced: key => Boolean(mocks.experiences[key])
    })
  }
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    fetch: (...args) => mocks.fetch(...args),
    users: {
      saveExperience: (...args) => mocks.saveExperience(...args)
    }
  }
}));

import SystemNotice from '@/components/common/system_notice.vue';
import EventBus from '@/shared/services/event_bus';

const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: {
    en: {
      global: {
        messages: {
          app_update: 'A new version of Loomio has been released. Please reload.',
          reload: 'Reload'
        }
      },
      dashboard_page: {
        dismiss: 'Dismiss'
      }
    }
  }
});

let originalResizeObserver;
let resizeCallbacks;

beforeEach(() => {
  vi.useFakeTimers();
  vi.clearAllMocks();
  mocks.appConfig.version = '3.10.0';
  mocks.appConfig.release = 'release-1';
  mocks.appConfig.systemNotice = '';
  mocks.appConfig.features = { app: { trials: false } };
  mocks.signedIn = true;
  mocks.experiences = {};
  mocks.listeners = {};
  mocks.fetch.mockResolvedValue({ version: '3.10.0', release: 'release-1', reload: false, notice: '' });
  mocks.saveExperience.mockImplementation(hash => {
    mocks.experiences[hash] = true;
    return Promise.resolve();
  });

  originalResizeObserver = globalThis.ResizeObserver;
  resizeCallbacks = [];
  globalThis.ResizeObserver = class {
    constructor(cb) {
      this.cb = cb;
      resizeCallbacks.push(cb);
    }
    observe() {}
    disconnect() {
      resizeCallbacks = resizeCallbacks.filter(fn => fn !== this.cb);
    }
  };
});

afterEach(() => {
  vi.useRealTimers();
  globalThis.ResizeObserver = originalResizeObserver;
});

function mountNotice() {
  return mount(SystemNotice, {
    global: {
      plugins: [i18n],
      directives: {
        marked: {
          beforeMount(el, binding) { el.textContent = binding.value || ''; },
          updated(el, binding) { el.textContent = binding.value || ''; }
        }
      },
      stubs: {
        VSystemBar: {
          props: ['height', 'color'],
          template: '<div class="v-system-bar system-notice" :data-height="height"><slot /></div>'
        },
        VBtn: {
          template: '<button class="system-notice__hide" @click="$emit(\'click\')"><slot /></button>'
        }
      }
    }
  });
}

describe('SystemNotice', () => {
  const migrationNotice = 'Loomio is moving to EU hosting on 19 Dec at 19:00 UTC (~15–30 min downtime).';

  it('shows the app update prompt instead of a dismissed system notice when a deploy triggers reload', async () => {
    mocks.appConfig.systemNotice = migrationNotice;
    mocks.experiences[noticeHash(migrationNotice)] = true;

    const wrapper = mountNotice();
    try {
      expect(wrapper.find('.system-notice').exists()).toBe(false);

      mocks.fetch.mockResolvedValueOnce({
        version: '3.10.0',
        release: 'release-2',
        reload: true,
        notice: migrationNotice
      });
      await vi.advanceTimersByTimeAsync(1000 * 60 * 5);
      await nextTick();

      expect(wrapper.find('.system-notice').exists()).toBe(true);
      expect(wrapper.find('.system-notice__message').text()).toBe(
        'A new version of Loomio has been released. Please reload.'
      );
      expect(wrapper.find('.system-notice__message').text()).not.toContain('EU hosting');
      expect(wrapper.find('.system-notice__hide').text()).toBe('Reload');

      await wrapper.find('.system-notice__hide').trigger('click');
      expect(mocks.saveExperience).not.toHaveBeenCalled();
    } finally {
      wrapper.unmount();
    }
  });

  it('persists dismissal for signed-in users and does not dismiss an unread notice when reloading', async () => {
    mocks.appConfig.systemNotice = migrationNotice;

    const wrapper = mountNotice();
    try {
      expect(wrapper.find('.system-notice__message').text()).toBe(migrationNotice);
      expect(wrapper.find('.system-notice__hide').text()).toBe('Dismiss');

      EventBus.$emit('systemNotice', {
        version: '3.10.0',
        reload: true,
        notice: migrationNotice
      });
      await nextTick();

      expect(wrapper.find('.system-notice__message').text()).toBe(
        'A new version of Loomio has been released. Please reload.'
      );
      expect(wrapper.find('.system-notice__hide').text()).toBe('Reload');

      await wrapper.find('.system-notice__hide').trigger('click');
      expect(mocks.saveExperience).not.toHaveBeenCalled();
      expect(mocks.experiences[noticeHash(migrationNotice)]).toBeUndefined();
    } finally {
      wrapper.unmount();
    }
  });

  it('saves experience on dismiss for signed-in users and hides the notice', async () => {
    mocks.appConfig.systemNotice = migrationNotice;

    const wrapper = mountNotice();
    try {
      await wrapper.find('.system-notice__hide').trigger('click');
      await nextTick();

      expect(wrapper.find('.system-notice').exists()).toBe(false);
      expect(mocks.saveExperience).toHaveBeenCalledWith(noticeHash(migrationNotice));
    } finally {
      wrapper.unmount();
    }
  });

  it('keeps a dismissed notice hidden across polls for signed-out users without calling saveExperience', async () => {
    mocks.signedIn = false;
    mocks.appConfig.systemNotice = migrationNotice;

    const wrapper = mountNotice();
    try {
      expect(wrapper.find('.system-notice').exists()).toBe(true);
      await wrapper.find('.system-notice__hide').trigger('click');
      await nextTick();

      expect(wrapper.find('.system-notice').exists()).toBe(false);
      expect(mocks.saveExperience).not.toHaveBeenCalled();

      mocks.fetch.mockResolvedValueOnce({
        version: '3.10.0',
        release: 'release-1',
        reload: false,
        notice: migrationNotice
      });
      await vi.advanceTimersByTimeAsync(1000 * 60 * 5);
      await nextTick();

      expect(wrapper.find('.system-notice').exists()).toBe(false);
    } finally {
      wrapper.unmount();
    }
  });

  it('grows the system bar height when wrapped content exceeds 40px and stays at least 40px', async () => {
    mocks.appConfig.systemNotice = migrationNotice;

    const wrapper = mountNotice();
    try {
      await nextTick();
      const content = wrapper.find('.system-notice__content').element;

      content.getBoundingClientRect = () => ({ height: 83.2 });
      resizeCallbacks.forEach(cb => cb());
      await nextTick();
      expect(wrapper.find('.system-notice').attributes('data-height')).toBe('84');

      content.getBoundingClientRect = () => ({ height: 28 });
      resizeCallbacks.forEach(cb => cb());
      await nextTick();
      expect(wrapper.find('.system-notice').attributes('data-height')).toBe('40');
    } finally {
      wrapper.unmount();
    }
  });

  it('does not show a fallback notice to signed-out visitors when there is no system notice', () => {
    mocks.signedIn = false;
    mocks.appConfig.features = { app: { trials: true } };

    const wrapper = mountNotice();
    try {
      expect(wrapper.find('.system-notice').exists()).toBe(false);
    } finally {
      wrapper.unmount();
    }
  });
});
