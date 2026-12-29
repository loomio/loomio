import assert from 'node:assert/strict';
import test from 'node:test';

import {
  MENTION_INITIAL_SECTION_LIMIT,
  extractMdMentionQuery,
  filterTopicTargets,
  formatMarkdownTopicLink,
  formatTopicTargetLinkLabel,
  isValidMentionQuery,
  mentionItemKey,
  mentionItemsMatching,
  topicTargetKey,
  userHasOtherOrgs
} from '../../src/shared/helpers/mention_suggestions.mjs';

test('mentionItemKey uniquely identifies people and topics', () => {
  assert.equal(mentionItemKey({ type: 'user', handle: 'alice' }), 'handle:alice');
  assert.equal(mentionItemKey({ type: 'group', handle: 'coop' }), 'handle:coop');
  assert.equal(mentionItemKey({ type: 'group_link', id: 7, key: 'grp7' }), 'group_link:7');
  assert.equal(mentionItemKey({ type: 'topic', id: 42, key: 'abc' }), 'topic:42');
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

test('formatMarkdownTopicLink escapes brackets, backslashes, and newlines', () => {
  assert.equal(
    formatMarkdownTopicLink('[WIP] Budget \\ Q3\nPlan', 'https://loomio.test/d/abc/wip-budget'),
    '[\\[WIP\\] Budget \\\\ Q3 Plan](https://loomio.test/d/abc/wip-budget)'
  );
});

test('mentionItemsMatching caps initial sections when topics exist, without capping direct-topic people', () => {
  const people = Array.from({ length: 8 }, (_, i) => ({
    type: 'user',
    handle: `user${i}`,
    name: `User ${i}`
  }));
  const topics = Array.from({ length: 7 }, (_, i) => ({
    type: 'topic',
    id: i + 1,
    key: `key${i}`,
    name: `Topic ${i}`,
    url: `https://loomio.test/d/key${i}`
  }));

  const onlyPeople = mentionItemsMatching(people, '');
  assert.equal(onlyPeople.length, 8);

  const mixed = mentionItemsMatching([...people, ...topics], '');
  const mixedPeople = mixed.filter(item => item.type !== 'topic');
  const mixedTopics = mixed.filter(item => item.type === 'topic');
  assert.equal(mixedPeople.length, MENTION_INITIAL_SECTION_LIMIT);
  assert.equal(mixedTopics.length, MENTION_INITIAL_SECTION_LIMIT);
});

test('mentionItemsMatching ranks people and topics separately and keeps people before topics', () => {
  const items = [
    { type: 'user', handle: 'jscott', name: 'Jerry Scott' },
    { type: 'user', handle: 'slemmon', name: 'Scott Lemmon' },
    { type: 'topic', id: 1, key: 't1', name: 'Discussing scotland trip', url: 'https://loomio.test/d/t1' },
    { type: 'topic', id: 2, key: 't2', name: 'Scott onboarding checklist', url: 'https://loomio.test/d/t2' },
    { type: 'topic', id: 3, key: 't3', name: 'Mascot design', url: 'https://loomio.test/d/t3' }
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

test('formatTopicTargetLinkLabel formats top, other-topic, and current-topic targets', () => {
  const otherTopic = { name: 'Annual Budget', is_current: false };
  const currentTopic = { name: 'Annual Budget', is_current: true };

  assert.equal(formatTopicTargetLinkLabel(otherTopic, { type: 'top' }), 'Annual Budget');
  assert.equal(formatTopicTargetLinkLabel(otherTopic, { type: 'heading', name: 'Timeline' }), 'Annual Budget › Timeline');
  assert.equal(formatTopicTargetLinkLabel(currentTopic, { type: 'heading', name: 'Timeline' }), 'Timeline');
  assert.equal(
    formatTopicTargetLinkLabel(otherTopic, { type: 'comment', author_name: 'Sarah', name: 'Looks good' }),
    'Annual Budget › Sarah: Looks good'
  );
  assert.equal(
    formatTopicTargetLinkLabel(currentTopic, { type: 'comment', author_name: 'Sarah', name: 'Looks good' }),
    'Sarah: Looks good'
  );
});

test('filterTopicTargets matches names and comment authors case-insensitively', () => {
  const targets = [
    { type: 'heading', id: 'timeline', name: 'Timeline' },
    { type: 'comment', id: 5, author_name: 'Sarah Patel', name: 'Check venue costs' }
  ];

  assert.deepEqual(filterTopicTargets(targets, 'time').map(t => t.id), ['timeline']);
  assert.deepEqual(filterTopicTargets(targets, 'sarah').map(t => t.id), [5]);
  assert.equal(filterTopicTargets(targets, '').length, 2);
});

test('mentionItemsMatching orders people, then topics, then linkable groups', () => {
  const items = [
    { type: 'user', handle: 'alice', name: 'Alice Ops' },
    { type: 'group_link', id: 2, key: 'ops', name: 'Operations', full_name: 'Co-op - Operations' },
    { type: 'topic', id: 10, key: 't10', name: 'Operations roadmap', group_id: 2, group_name: 'Operations' }
  ];

  const matched = mentionItemsMatching(items, 'ops');
  assert.deepEqual(matched.map(item => item.type), ['user']);

  const matchedFull = mentionItemsMatching(items, 'oper');
  assert.deepEqual(matchedFull.map(item => [item.type, item.name]), [
    ['topic', 'Operations roadmap'],
    ['group_link', 'Operations']
  ]);
});

test('topicTargetKey distinguishes headings with the same anchor across different topic items', () => {
  assert.equal(topicTargetKey({ type: 'top' }), 'top');
  assert.equal(topicTargetKey({ type: 'heading', id: 'next-steps', sequence_id: 0 }), 'heading:next-steps');
  assert.equal(topicTargetKey({ type: 'heading', id: 'next-steps', sequence_id: 5 }), 'heading:5:next-steps');
  assert.equal(topicTargetKey({ type: 'heading', id: 'next-steps', sequence_id: 9 }), 'heading:9:next-steps');
});

test('userHasOtherOrgs detects whether a user belongs to another enabled organization', () => {
  const orgA = { id: 1, parentId: null };
  const subA = { id: 2, parentId: 1 };
  const orgB = { id: 3, parentId: null };
  const archivedOrgC = { id: 4, parentId: null, archivedAt: '2026-01-01T00:00:00Z' };

  assert.equal(userHasOtherOrgs(null, [orgA, orgB]), false);
  assert.equal(userHasOtherOrgs(orgA, [orgA, subA]), false);
  assert.equal(userHasOtherOrgs(subA, [orgA, subA, archivedOrgC]), false);
  assert.equal(userHasOtherOrgs(orgA, [orgA, orgB]), true);
  assert.equal(userHasOtherOrgs(subA, [subA, orgB]), true);
});
