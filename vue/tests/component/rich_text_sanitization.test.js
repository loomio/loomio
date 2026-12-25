import { mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { describe, expect, it, vi } from 'vitest';

vi.mock('vue-router', () => ({
  useRouter: () => ({ push: vi.fn() })
}));

vi.mock('@/shared/services/records', () => ({
  default: { remote: { post: vi.fn() } }
}));

vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, username: 'alice' }) }
}));

vi.mock('@/shared/services/flash', () => ({
  default: { success: vi.fn(), error: vi.fn() }
}));

vi.mock('@/shared/abilities/task_ability', () => ({
  default: { canUpdate: () => false }
}));

import markedDirective from '@/marked_directive';
import FormattedText from '@/components/common/formatted_text.vue';
import RevisionHistoryContent from '@/components/revision_history/content.vue';
import HtmlDiff from '@/components/revision_history/html_diff.vue';
import { renderMarkdown } from '@/shared/helpers/marked';
import { sanitizeHtml } from '@/shared/helpers/sanitize_html';

const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: {
    en: {
      activity_card: { comment: 'Comment' },
      discussion_form: { title_label: 'Title', context_label: 'Context' },
      tasks: { permission_denied: 'Denied' }
    }
  }
});

// Exact payload from GHSA-23qx-fm5r-fc36: valid raw HTML image whose alt value
// contains a blank line followed by Markdown image syntax.
const MARKDOWN_ALT_BREAKOUT_POC = '<p><img src="x" alt="a\n\n![x](onerror=eval(atob(\'YWxlcnQoMSk=\'))//)"></p>';

function mountFormattedText(model, field = 'body') {
  return mount(FormattedText, {
    props: { model, field },
    global: {
      plugins: [i18n],
      directives: { marked: markedDirective }
    }
  });
}

describe('Rich text and Markdown XSS sanitization', () => {
  it('neutralizes raw HTML attribute breakout across Markdown blocks in v-marked', () => {
    const wrapper = mountFormattedText({
      body: MARKDOWN_ALT_BREAKOUT_POC,
      bodyFormat: 'md'
    });

    try {
      expect(wrapper.find('[onerror]').exists()).toBe(false);
      expect(wrapper.find('script').exists()).toBe(false);
      for (const img of wrapper.findAll('img')) {
        expect(img.attributes('onerror')).toBeUndefined();
      }
    } finally {
      wrapper.unmount();
    }
  });

  it('neutralizes Markdown XSS payloads rendered in revision history diffs', () => {
    const model = {
      constructor: { singular: 'comment' },
      bodyFormat: 'md'
    };
    const version = {
      objectChanges: {
        body: ['Initial safe text', MARKDOWN_ALT_BREAKOUT_POC]
      }
    };

    const wrapper = mount(RevisionHistoryContent, {
      props: { model, version },
      global: {
        plugins: [i18n],
        directives: { t: {} },
        components: { HtmlDiff },
        stubs: { VLabel: { template: '<label><slot /></label>' } }
      }
    });

    try {
      expect(wrapper.find('[onerror]').exists()).toBe(false);
      expect(wrapper.find('script').exists()).toBe(false);
      expect(wrapper.find('del').text()).toContain('Initial safe text');
    } finally {
      wrapper.unmount();
    }
  });

  it('sanitizes HTML format content and translated HTML before rendering v-html', () => {
    const maliciousHtml = [
      '<p>Hello</p>',
      '<img src="x" onerror="alert(1)">',
      '<script>window.pwned = true</script>',
      '<svg onload="alert(1)"></svg>',
      '<iframe src="javascript:alert(1)" srcdoc="<script>alert(1)</script>"></iframe>',
      '<iframe src="data:text/html,<script>alert(1)</script>"></iframe>',
      '<a href="javascript:alert(1)">click</a>'
    ].join('');

    const wrapper = mountFormattedText({
      body: '<p>Original</p>',
      bodyFormat: 'html',
      translationId: 99,
      translation: () => ({ fields: { body: maliciousHtml } })
    });

    try {
      expect(wrapper.text()).toContain('Hello');
      expect(wrapper.find('script').exists()).toBe(false);
      expect(wrapper.find('svg').exists()).toBe(false);
      expect(wrapper.find('[onerror]').exists()).toBe(false);
      expect(wrapper.find('[onload]').exists()).toBe(false);
      expect(wrapper.find('[srcdoc]').exists()).toBe(false);
      for (const iframe of wrapper.findAll('iframe')) {
        expect(iframe.attributes('src')).toBeUndefined();
      }
      const link = wrapper.find('a');
      expect(link.attributes('href')).toBeUndefined();
    } finally {
      wrapper.unmount();
    }
  });

  it('sanitizes HtmlDiff output for both rich-text and plain-text diffs', () => {
    const htmlWrapper = mount(HtmlDiff, {
      props: {
        before: '<p>Safe</p>',
        after: '<p>Safe</p><img src="x" onerror="alert(1)"><script>alert(1)</script>'
      }
    });

    const textWrapper = mount(HtmlDiff, {
      props: {
        before: 'Old title',
        after: 'Old title <img src=x onerror=alert(1)>',
        isText: true
      }
    });

    try {
      expect(htmlWrapper.find('[onerror]').exists()).toBe(false);
      expect(htmlWrapper.find('script').exists()).toBe(false);
      expect(textWrapper.find('img').exists()).toBe(false);
      expect(textWrapper.find('ins').text()).toContain('<img src=x onerror=alert(1)>');
    } finally {
      htmlWrapper.unmount();
      textWrapper.unmount();
    }
  });

  it('preserves legitimate Loomio Markdown and rich-text elements and attributes', () => {
    const markdown = [
      '## Budget Details',
      '',
      'Hello @alice, see [Example](https://example.com).',
      '',
      '- [x] Done',
      '- [ ] Open',
      '- [-] Dismissed',
      '',
      '| Col | Val |',
      '| --- | --- |',
      '| A | 1 |',
      '',
      '<div data-iframe-container="1"><iframe src="https://www.youtube.com/embed/dQw4w9WgXcQ" allowfullscreen="true"></iframe></div>'
    ].join('\n');

    const mdHtml = renderMarkdown(markdown);
    const mdDoc = new DOMParser().parseFromString(mdHtml, 'text/html');

    expect(mdDoc.querySelector('h2')?.getAttribute('id')).toBe('budget-details');
    expect(mdDoc.querySelector('span[data-mention-id="alice"]')?.textContent).toBe('@alice');
    const link = mdDoc.querySelector('a');
    expect(link?.getAttribute('href')).toBe('https://example.com');
    expect(link?.getAttribute('target')).toBe('_blank');
    expect(link?.getAttribute('rel')).toContain('noreferrer');
    expect(mdDoc.querySelectorAll('ul[data-type="taskList"] li[data-type="taskItem"]')).toHaveLength(3);
    expect(mdDoc.querySelector('li[data-dismissed="true"]')).not.toBeNull();
    expect(mdDoc.querySelector('table td')?.textContent).toBe('A');
    const iframe = mdDoc.querySelector('div[data-iframe-container="1"] iframe');
    expect(iframe?.getAttribute('src')).toBe('https://www.youtube.com/embed/dQw4w9WgXcQ');
    expect(iframe?.getAttribute('allowfullscreen')).toBe('true');

    const richHtml = sanitizeHtml(
      '<p data-text-align="center"><mark data-color="yellow">Note</mark></p>' +
      '<video src="/v.mp4" poster="/p.png" controls></video>' +
      '<audio src="/a.mp3" controls></audio>' +
      '<img src="/pic.png" width="400" height="300" alt="Pic">'
    );
    const richDoc = new DOMParser().parseFromString(richHtml, 'text/html');
    expect(richDoc.querySelector('p')?.getAttribute('data-text-align')).toBe('center');
    expect(richDoc.querySelector('mark')?.getAttribute('data-color')).toBe('yellow');
    expect(richDoc.querySelector('video')?.getAttribute('poster')).toBe('/p.png');
    expect(richDoc.querySelector('audio')?.hasAttribute('controls')).toBe(true);
    expect(richDoc.querySelector('img')?.getAttribute('width')).toBe('400');
  });
});
