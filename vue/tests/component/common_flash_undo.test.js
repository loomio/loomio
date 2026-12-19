import { flushPromises, mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { aliases, mdi } from 'vuetify/iconsets/mdi-svg';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '@/../../config/locales/client.en.yml';

vi.hoisted(() => { window.Loomio = {}; });

import CommonFlash from '@/components/common/flash.vue';
import CommonIcon from '@/components/common/icon.vue';
import Flash from '@/shared/services/flash';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });

describe('CommonFlash undo button', () => {
  let wrapper;

  beforeEach(() => {
    vi.stubGlobal('ResizeObserver', class { observe() {} unobserve() {} disconnect() {} });
    vi.stubGlobal('visualViewport', undefined);
    vi.stubGlobal('matchMedia', () => ({ matches: false, addEventListener() {}, removeEventListener() {} }));
  });

  afterEach(() => {
    wrapper?.unmount();
    document.body.innerHTML = '';
    vi.unstubAllGlobals();
  });

  it('renders an Undo button with an mdi-undo icon and invokes the callback on click', async () => {
    wrapper = mount(CommonFlash, {
      attachTo: document.body,
      global: {
        plugins: [createVuetify({ icons: { defaultSet: 'mdi', aliases, sets: { mdi } } }), i18n],
        components: { CommonIcon }
      }
    });

    const onUndo = vi.fn();
    Flash.undo('batch_topics.dismissed', { count: 3 }, 'common.action.undo', onUndo);
    await flushPromises();

    const message = document.querySelector('.flash-root__message');
    const button = document.querySelector('button.flash-root__action');
    const path = button?.querySelector('svg path');

    expect(message?.textContent).toContain('Marked 3 threads as read');
    expect(button).not.toBeNull();
    expect(button.textContent.trim()).toBe('Undo');
    expect(path?.getAttribute('d')).toBeTruthy();

    button.click();
    await flushPromises();
    expect(onUndo).toHaveBeenCalledTimes(1);
  });
});
