import { describe, expect, it } from 'vitest';
import { extractHeadings, resolvePinnedTitle, suggestPinnedTitle } from '@/shared/helpers/extract_headings.mjs';

describe('extractHeadings', () => {
  it('extracts h1-h3 headings from HTML with normalized depth and deduplicated ids', () => {
    const html = `
      <h2 id="overview">Overview</h2>
      <p>Body</p>
      <h3 id="timeline">Timeline &amp; Dates</h3>
      <h4>Ignored H4</h4>
      <h2 id="overview">Overview</h2>
      <h2>Untitled Fallback</h2>
    `;

    expect(extractHeadings(html, 'html')).toEqual([
      { id: 'overview', text: 'Overview', level: 2, depth: 0 },
      { id: 'timeline', text: 'Timeline & Dates', level: 3, depth: 1 },
      { id: 'untitled-fallback', text: 'Untitled Fallback', level: 2, depth: 0 }
    ]);
  });

  it('extracts h1-h3 headings from Markdown matching marked.js ids', () => {
    const md = '# Proposal\n\n## Budget Details\n\n### Next Steps\n\n#### Deep Note';

    expect(extractHeadings(md, 'md')).toEqual([
      { id: 'proposal', text: 'Proposal', level: 1, depth: 0 },
      { id: 'budget-details', text: 'Budget Details', level: 2, depth: 1 },
      { id: 'next-steps', text: 'Next Steps', level: 3, depth: 2 }
    ]);
  });

  it('returns an empty list for blank content or format none', () => {
    expect(extractHeadings('', 'html')).toEqual([]);
    expect(extractHeadings('# Heading', 'none')).toEqual([]);
  });

  it('falls back to standalone bold-line headings only when there are no real headings', () => {
    const fallbackHtml = `
      <p><strong>Meeting Link</strong></p>
      <p>Join on Zoom at 9pm.</p>
      <p><strong>============================</strong></p>
      <p>Divider content.</p>
      <p><strong>Please vote by Friday.</strong></p>
      <p>Normal text.</p>
      <ul><li><p><strong>Nested bold item</strong></p></li></ul>
      <p><strong>Next Actions:</strong></p>
      <p>Follow up with accounting.</p>
      <p><strong>Mike Strode</strong></p>
      <p><strong>Community Exchange Strategist</strong></p>
      <p>End of email.</p>
      <p><strong>Trailing sign-off</strong></p>
    `;

    expect(extractHeadings(fallbackHtml, 'html')).toEqual([
      { id: 'meeting-link', text: 'Meeting Link', level: 3, depth: 0 },
      { id: 'next-actions', text: 'Next Actions:', level: 3, depth: 0 }
    ]);

    const realHtml = `
      <h3>Official Notes</h3>
      <p><strong>Bold Callout</strong></p>
      <p>Body text.</p>
    `;
    expect(extractHeadings(realHtml, 'html')).toEqual([
      { id: 'official-notes', text: 'Official Notes', level: 3, depth: 0 }
    ]);
  });
});

describe('suggestPinnedTitle', () => {
  it('prefers an h1-h3 heading when present in the comment body', () => {
    expect(suggestPinnedTitle({ body: '<h2>Key Decision</h2><p>Full details here.</p>', bodyFormat: 'html' }, 'Rob Guthrie'))
      .toBe('Key Decision');
  });

  it('falls back to a word-truncated excerpt of the comment body instead of author name', () => {
    expect(suggestPinnedTitle({
      body: '<p>We agreed to migrate the invoicing flow before the end of March next year.</p><p>Second paragraph.</p>',
      bodyFormat: 'html'
    }, 'Rob Guthrie')).toBe('We agreed to migrate the invoicing flow before the end of…');
  });

  it('extracts plain text from Markdown comments and falls back to author name when empty', () => {
    expect(suggestPinnedTitle({
      body: '**Action item:** Follow up with [Xero](https://xero.com) support',
      bodyFormat: 'md'
    }, 'Rob Guthrie')).toBe('Action item: Follow up with Xero support');

    expect(suggestPinnedTitle({ body: '<p><img src="/pic.png"></p>', bodyFormat: 'html' }, 'Rob Guthrie'))
      .toBe('Rob Guthrie');
  });
});

describe('resolvePinnedTitle', () => {
  it('keeps custom pinned titles, ignores legacy author-name defaults, and falls back to heading or excerpt', () => {
    const comment = { body: '<h3>Share surrender docs</h3><p>Details here.</p>', bodyFormat: 'html' };

    expect(resolvePinnedTitle('Custom pin label', comment, 'Rob Guthrie')).toBe('Custom pin label');
    expect(resolvePinnedTitle('Rob Guthrie', comment, 'Rob Guthrie')).toBe('Share surrender docs');
    expect(resolvePinnedTitle('', comment, 'Rob Guthrie')).toBe('Share surrender docs');
    expect(resolvePinnedTitle('Rob Guthrie', { body: '<p><img src="/pic.png"></p>', bodyFormat: 'html' }, 'Rob Guthrie'))
      .toBe('Rob Guthrie');
  });
});
