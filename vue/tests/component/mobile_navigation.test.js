import { mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { nextTick, ref } from 'vue';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const smAndDown = ref(true);

vi.mock('vuetify', () => ({
  useDisplay: () => ({ smAndDown })
}));

vi.mock('vue-router', () => ({
  useRoute: () => ({ path: '/d/abc', fullPath: '/d/abc' })
}));

vi.mock('@/shared/services/event_bus', () => ({
  default: { $on: vi.fn(), $off: vi.fn(), $emit: vi.fn() }
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    notifications: {
      find: () => [],
      fetchNotifications: vi.fn().mockResolvedValue()
    }
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: { isSignedIn: () => true }
}));

vi.mock('@/shared/services/native_bridge.mjs', () => ({
  default: { available: () => false }
}));

import MobileNavigation from '@/components/common/mobile_navigation.vue';

const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: {
    en: {
      navbar: { open_sidebar: 'Open menu', close_sidebar: 'Close menu', thread_nav: 'Contents' },
      dashboard_page: { dashboard: 'Dashboard' },
      notifications: { header: 'Notifications' }
    }
  }
});

let originalVisualViewport;
let originalInnerHeight;
let originalMatchMedia;

beforeEach(() => {
  originalVisualViewport = window.visualViewport;
  originalInnerHeight = window.innerHeight;
  originalMatchMedia = window.matchMedia;
  Object.defineProperty(window, 'innerHeight', { configurable: true, value: 844 });
  window.matchMedia = vi.fn().mockReturnValue({ matches: false });
});

afterEach(() => {
  Object.defineProperty(window, 'visualViewport', { configurable: true, value: originalVisualViewport });
  Object.defineProperty(window, 'innerHeight', { configurable: true, value: originalInnerHeight });
  window.matchMedia = originalMatchMedia;
  document.body.innerHTML = '';
});

function mountNav() {
  return mount(MobileNavigation, {
    attachTo: document.body,
    global: {
      plugins: [i18n],
      stubs: {
        VBottomNavigation: { template: '<header class="mobile-navigation"><slot /></header>' },
        VBtn: { template: '<button><slot /></button>' },
        VBadge: { template: '<span><slot /></span>' },
        Icon: true,
        'common-icon': true
      }
    }
  });
}

describe('MobileNavigation keyboard visibility', () => {
  it('hides when visualViewport shrinks for a software keyboard and ignores pinch zoom', async () => {
    const listeners = {};
    const viewport = {
      height: 844,
      scale: 1,
      addEventListener: (name, fn) => { listeners[name] = fn; },
      removeEventListener: vi.fn()
    };
    Object.defineProperty(window, 'visualViewport', { configurable: true, value: viewport });

    const wrapper = mountNav();
    try {
      const nav = wrapper.find('.mobile-navigation');
      expect(nav.element.style.display).not.toBe('none');

      // Pinch zoom (2x) halves visualViewport height, but scaled height still equals innerHeight.
      viewport.height = 422;
      viewport.scale = 2;
      listeners.resize();
      await nextTick();
      expect(nav.element.style.display).not.toBe('none');

      // Software keyboard reduces visualViewport height without zoom.
      viewport.height = 500;
      viewport.scale = 1;
      listeners.resize();
      await nextTick();
      expect(nav.element.style.display).toBe('none');

      // Dismissing keyboard restores the bottom bar.
      viewport.height = 844;
      listeners.resize();
      await nextTick();
      expect(nav.element.style.display).not.toBe('none');
    } finally {
      wrapper.unmount();
    }
  });

  it('hides on touch devices while a contenteditable editor is focused, but not for checkboxes', async () => {
    window.matchMedia = vi.fn().mockImplementation(query => ({
      matches: query === '(pointer: coarse)'
    }));

    const wrapper = mountNav();
    const editorEl = document.createElement('div');
    editorEl.setAttribute('contenteditable', 'true');
    editorEl.tabIndex = 0;
    const checkboxEl = document.createElement('input');
    checkboxEl.type = 'checkbox';
    document.body.append(editorEl, checkboxEl);

    try {
      const nav = wrapper.find('.mobile-navigation');
      expect(nav.element.style.display).not.toBe('none');

      checkboxEl.focus();
      checkboxEl.dispatchEvent(new FocusEvent('focusin', { bubbles: true }));
      await nextTick();
      expect(nav.element.style.display).not.toBe('none');

      editorEl.focus();
      editorEl.dispatchEvent(new FocusEvent('focusin', { bubbles: true }));
      await nextTick();
      expect(nav.element.style.display).toBe('none');

      editorEl.blur();
      editorEl.dispatchEvent(new FocusEvent('focusout', { bubbles: true }));
      await new Promise(resolve => setTimeout(resolve, 10));
      await nextTick();
      expect(nav.element.style.display).not.toBe('none');
    } finally {
      wrapper.unmount();
    }
  });
});
