import { mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const routerPush = vi.fn();

vi.mock('vue-router', () => ({
  useRouter: () => ({ push: routerPush })
}));

vi.mock('@/shared/services/records', () => ({
  default: { remote: { post: vi.fn() } }
}));

vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, username: 'alice' }) }
}));

vi.mock('@/shared/services/flash', () => ({
  default: { success: vi.fn() }
}));

vi.mock('@/shared/abilities/task_ability', () => ({
  default: { canUpdate: () => false }
}));

import FormattedText from '@/components/common/formatted_text.vue';

const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: { en: { tasks: { permission_denied: 'Denied' } } }
});

beforeEach(() => {
  routerPush.mockReset();
});

describe('FormattedText internal SPA link navigation', () => {
  const origin = window.location.origin;

  it('intercepts unmodified primary clicks on same-origin thread links', async () => {
    const wrapper = mount(FormattedText, {
      props: {
        model: {
          body: `<p>See <a target="_blank" href="${origin}/d/abc123/annual-budget"><strong>Annual Budget</strong></a></p>`,
          bodyFormat: 'html'
        },
        field: 'body'
      },
      global: { plugins: [i18n] }
    });

    try {
      const strong = wrapper.find('strong');
      const event = new MouseEvent('click', { bubbles: true, cancelable: true, button: 0 });
      strong.element.dispatchEvent(event);

      expect(event.defaultPrevented).toBe(true);
      expect(routerPush).toHaveBeenCalledWith('/d/abc123/annual-budget');
    } finally {
      wrapper.unmount();
    }
  });

  it('does not intercept modified clicks, external links, or export links', async () => {
    const wrapper = mount(FormattedText, {
      props: {
        model: {
          body: `<p>
            <a class="internal" href="${origin}/d/abc123/annual-budget">Internal</a>
            <a class="external" href="https://example.com/d/abc123/annual-budget">External</a>
            <a class="export" href="${origin}/d/abc123/export">Export</a>
          </p>`,
          bodyFormat: 'html'
        },
        field: 'body'
      },
      global: { plugins: [i18n] }
    });

    try {
      const cmdClick = new MouseEvent('click', { bubbles: true, cancelable: true, button: 0, metaKey: true });
      wrapper.find('a.internal').element.dispatchEvent(cmdClick);
      expect(cmdClick.defaultPrevented).toBe(false);

      const extClick = new MouseEvent('click', { bubbles: true, cancelable: true, button: 0 });
      wrapper.find('a.external').element.dispatchEvent(extClick);
      expect(extClick.defaultPrevented).toBe(false);

      const exportClick = new MouseEvent('click', { bubbles: true, cancelable: true, button: 0 });
      wrapper.find('a.export').element.dispatchEvent(exportClick);
      expect(exportClick.defaultPrevented).toBe(false);

      expect(routerPush).not.toHaveBeenCalled();
    } finally {
      wrapper.unmount();
    }
  });

  it('stamps anchor ids matching Rails parameterize on standalone bold-line headings without changing their tags', async () => {
    const wrapper = mount(FormattedText, {
      props: {
        model: {
          body: "<p><strong>Cluid's next actions:</strong></p><p>Send proposal.</p><p><strong>Trailing line</strong></p>",
          bodyFormat: 'html'
        },
        field: 'body'
      },
      global: { plugins: [i18n] }
    });

    try {
      await wrapper.vm.$nextTick();
      const paragraphs = wrapper.findAll('p');
      expect(paragraphs[0].attributes('id')).toBe('cluid-s-next-actions');
      expect(paragraphs[1].attributes('id')).toBeUndefined();
      expect(paragraphs[2].attributes('id')).toBeUndefined();
    } finally {
      wrapper.unmount();
    }
  });
});
