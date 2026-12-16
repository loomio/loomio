import assert from 'node:assert/strict';
import test from 'node:test';

import { headingSelectorFromHash, internalSpaRoute } from '../../src/shared/helpers/internal_spa_route.mjs';

const ORIGIN = 'https://www.loomio.com';

test('returns SPA path for same-origin discussion, poll, group, and user links', () => {
  assert.equal(
    internalSpaRoute('https://www.loomio.com/d/abc123/annual-budget?comment_id=5#seq', ORIGIN),
    '/d/abc123/annual-budget?comment_id=5#seq'
  );
  assert.equal(
    internalSpaRoute('https://www.loomio.com/p/xyz789/retreat-dates', ORIGIN),
    '/p/xyz789/retreat-dates'
  );
  assert.equal(
    internalSpaRoute('/g/grp123/polls', ORIGIN),
    '/g/grp123/polls'
  );
  assert.equal(
    internalSpaRoute('https://www.loomio.com/u/alice', ORIGIN),
    '/u/alice'
  );
});

test('ignores external, fragment, download/export, and server-handled routes', () => {
  assert.equal(internalSpaRoute('https://example.com/d/abc123/slug', ORIGIN), null);
  assert.equal(internalSpaRoute('http://www.loomio.com/d/abc123/slug', ORIGIN), null);
  assert.equal(internalSpaRoute('#section-2', ORIGIN), null);
  assert.equal(internalSpaRoute('mailto:hello@loomio.com', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/rails/active_storage/blobs/123', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/docs/en/user_manual', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/admin/users', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/d/abc123/export', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/p/xyz789/export/', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/d/abc123.md', ORIGIN), null);
  assert.equal(internalSpaRoute('https://www.loomio.com/p/xyz789.csv', ORIGIN), null);
});

test('headingSelectorFromHash builds a context-first selector and handles empty or encoded hashes', () => {
  assert.equal(headingSelectorFromHash(''), null);
  assert.equal(headingSelectorFromHash('#'), null);
  assert.equal(headingSelectorFromHash('#timeline'), '.sequenceId-0 #timeline, #timeline');
  assert.equal(headingSelectorFromHash('#timeline', 5), '.sequenceId-5 #timeline, #timeline');
  assert.equal(headingSelectorFromHash('#handbook', '.group-page__description'), '.group-page__description #handbook, #handbook');
  assert.equal(headingSelectorFromHash('#next%20steps'), '.sequenceId-0 #next\\ steps, #next\\ steps');
});
