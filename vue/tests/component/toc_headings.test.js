import { describe, expect, it } from 'vitest';
import { extractHeadings, suggestPinnedTitle } from '@/shared/helpers/extract_headings.mjs';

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
