import assert from 'node:assert/strict';
import test from 'node:test';

import {
  MENTION_INITIAL_SECTION_LIMIT,
  extractMdMentionQuery,
  filterThreadTargets,
  formatMarkdownThreadLink,
  formatThreadTargetLinkLabel,
  groupThreadRows,
  isValidMentionQuery,
  mentionItemKey,
  mentionItemsMatching
} from '../../src/shared/helpers/mention_suggestions.mjs';

test('mentionItemKey uniquely identifies people and threads', () => {
  assert.equal(mentionItemKey({ type: 'user', handle: 'alice' }), 'handle:alice');
  assert.equal(mentionItemKey({ type: 'group', handle: 'coop' }), 'handle:coop');
  assert.equal(mentionItemKey({ type: 'group_link', id: 7, key: 'grp7' }), 'group_link:7');
  assert.equal(mentionItemKey({ type: 'thread', id: 42, key: 'abc' }), 'thread:42');
});

test('isValidMentionQuery accepts multi-word queries and rejects leading or double spaces', () => {
  assert.equal(isValidMentionQuery(''), true);
  assert.equal(isValidMentionQuery('annual budget'), true);
  assert.equal(isValidMentionQuery('annual '), true);
  assert.equal(isValidMentionQuery(' 5pm'), false);
  assert.equal(isValidMentionQuery('two  spaces'), false);
  assert.equal(isValidMentionQuery('a'.repeat(61)), false);
});

test('extractMdMentionQuery handles spaces, punctuation boundaries, and ignores emails', () => {
  assert.equal(extractMdMentionQuery('@'), '');
  assert.equal(extractMdMentionQuery('See @annual budget'), 'annual budget');
  assert.equal(extractMdMentionQuery('(see @budget'), 'budget');
  assert.equal(extractMdMentionQuery('Email alice@example.com'), null);
  assert.equal(extractMdMentionQuery('Meet @ 5pm'), null);
  assert.equal(extractMdMentionQuery('Done @foo  bar'), null);
});

test('formatMarkdownThreadLink escapes brackets, backslashes, and newlines', () => {
  assert.equal(
    formatMarkdownThreadLink('[WIP] Budget \\ Q3\nPlan', 'https://loomio.test/d/abc/wip-budget'),
    '[\\[WIP\\] Budget \\\\ Q3 Plan](https://loomio.test/d/abc/wip-budget)'
  );
});

test('mentionItemsMatching caps initial sections when threads exist, without capping direct-thread people', () => {
  const people = Array.from({ length: 8 }, (_, i) => ({
    type: 'user',
    handle: `user${i}`,
    name: `User ${i}`
  }));
  const threads = Array.from({ length: 7 }, (_, i) => ({
    type: 'thread',
    id: i + 1,
    key: `key${i}`,
    name: `Thread ${i}`,
    url: `https://loomio.test/d/key${i}`
  }));

  const onlyPeople = mentionItemsMatching(people, '');
  assert.equal(onlyPeople.length, 8);

  const mixed = mentionItemsMatching([...people, ...threads], '');
  const mixedPeople = mixed.filter(item => item.type !== 'thread');
  const mixedThreads = mixed.filter(item => item.type === 'thread');
  assert.equal(mixedPeople.length, MENTION_INITIAL_SECTION_LIMIT);
  assert.equal(mixedThreads.length, MENTION_INITIAL_SECTION_LIMIT);
});

test('mentionItemsMatching ranks people and threads separately and keeps people before threads', () => {
  const items = [
    { type: 'user', handle: 'jscott', name: 'Jerry Scott' },
    { type: 'user', handle: 'slemmon', name: 'Scott Lemmon' },
    { type: 'thread', id: 1, key: 't1', name: 'Discussing scotland trip', url: 'https://loomio.test/d/t1' },
    { type: 'thread', id: 2, key: 't2', name: 'Scott onboarding checklist', url: 'https://loomio.test/d/t2' },
    { type: 'thread', id: 3, key: 't3', name: 'Mascot design', url: 'https://loomio.test/d/t3' }
  ];

  const matched = mentionItemsMatching(items, 'sco');
  assert.deepEqual(
    matched.map(item => item.name),
    [
      'Scott Lemmon',
      'Jerry Scott',
      'Scott onboarding checklist',
      'Discussing scotland trip',
      'Mascot design'
    ]
  );
});

test('formatThreadTargetLinkLabel formats top, other-thread, and current-thread targets', () => {
  const otherThread = { name: 'Annual Budget', is_current: false };
  const currentThread = { name: 'Annual Budget', is_current: true };

  assert.equal(formatThreadTargetLinkLabel(otherThread, { type: 'top' }), 'Annual Budget');
  assert.equal(formatThreadTargetLinkLabel(otherThread, { type: 'heading', name: 'Timeline' }), 'Annual Budget › Timeline');
  assert.equal(formatThreadTargetLinkLabel(currentThread, { type: 'heading', name: 'Timeline' }), 'Timeline');
  assert.equal(
    formatThreadTargetLinkLabel(otherThread, { type: 'comment', author_name: 'Sarah', name: 'Looks good' }),
    'Annual Budget › Sarah: Looks good'
  );
  assert.equal(
    formatThreadTargetLinkLabel(currentThread, { type: 'comment', author_name: 'Sarah', name: 'Looks good' }),
    'Sarah: Looks good'
  );
});

test('filterThreadTargets matches names and comment authors case-insensitively', () => {
  const targets = [
    { type: 'heading', id: 'timeline', name: 'Timeline' },
    { type: 'comment', id: 5, author_name: 'Sarah Patel', name: 'Check venue costs' }
  ];

  assert.deepEqual(filterThreadTargets(targets, 'time').map(t => t.id), ['timeline']);
  assert.deepEqual(filterThreadTargets(targets, 'sarah').map(t => t.id), [5]);
  assert.equal(filterThreadTargets(targets, '').length, 2);
});

test('mentionItemsMatching clusters threads by group while keeping the top match group first', () => {
  const items = [
    { type: 'thread', id: 1, key: 't1', name: 'Annual budget', group_id: 10, group_name: 'Co-op' },
    { type: 'thread', id: 2, key: 't2', name: 'Budget review', group_id: 20, group_name: 'Operations' },
    { type: 'thread', id: 3, key: 't3', name: 'Q4 budget notes', group_id: 20, group_name: 'Operations' },
    { type: 'thread', id: 4, key: 't4', name: 'Draft budget', group_id: 10, group_name: 'Co-op' }
  ];

  // 'budget' matches 'Budget review' (startsWith, Operations) first, so Operations comes first with both its threads together
  const matched = mentionItemsMatching(items, 'budget');
  assert.deepEqual(
    matched.map(item => [item.group_name, item.name]),
    [
      ['Operations', 'Budget review'],
      ['Operations', 'Q4 budget notes'],
      ['Co-op', 'Annual budget'],
      ['Co-op', 'Draft budget']
    ]
  );

  const grouped = groupThreadRows(matched.map((row, index) => ({ row, index })), 'Threads');
  assert.deepEqual(
    grouped.map(g => ({ label: g.label, ids: g.items.map(i => i.row.id) })),
    [
      { label: 'Operations', ids: [2, 3] },
      { label: 'Co-op', ids: [1, 4] }
    ]
  );
});

test('mentionItemsMatching orders people, then linkable groups, then threads', () => {
  const items = [
    { type: 'user', handle: 'alice', name: 'Alice Ops' },
    { type: 'group_link', id: 2, key: 'ops', name: 'Operations', full_name: 'Co-op - Operations' },
    { type: 'thread', id: 10, key: 't10', name: 'Operations roadmap', group_id: 2, group_name: 'Operations' }
  ];

  const matched = mentionItemsMatching(items, 'ops');
  assert.deepEqual(matched.map(item => item.type), ['user']);

  const matchedFull = mentionItemsMatching(items, 'oper');
  assert.deepEqual(matchedFull.map(item => [item.type, item.name]), [
    ['group_link', 'Operations'],
    ['thread', 'Operations roadmap']
  ]);
});
