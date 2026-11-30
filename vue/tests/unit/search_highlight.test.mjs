import assert from 'node:assert/strict';
import test from 'node:test';

import { searchHighlightParts } from '../../src/shared/helpers/search_highlight.mjs';

test('splits escaped highlights into plain and bold text segments', () => {
  assert.deepEqual(
    searchHighlightParts('&lt;img src=x onerror=&quot;alert(1)&quot; <b>budget</b> review'),
    [
      { text: '<img src=x onerror="alert(1)" ', bold: false },
      { text: 'budget', bold: true },
      { text: ' review', bold: false }
    ]
  );
});

test('decodes entities once without double-decoding', () => {
  assert.deepEqual(
    searchHighlightParts('A &amp; B &amp;lt;tag&amp;gt; &#39;quoted&#39;'),
    [
      { text: "A & B &lt;tag&gt; 'quoted'", bold: false }
    ]
  );
});

test('returns an empty list for blank highlights', () => {
  assert.deepEqual(searchHighlightParts(null), []);
  assert.deepEqual(searchHighlightParts(''), []);
});
