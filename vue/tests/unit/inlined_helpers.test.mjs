import test from 'node:test';
import assert from 'node:assert/strict';

import { formatBytes } from '../../src/shared/helpers/format_bytes.mjs';
import { noticeHash } from '../../src/shared/helpers/notice_hash.mjs';
import EventBus from '../../src/shared/services/event_bus.js';

test('formatBytes formats decimal SI byte counts cleanly', () => {
  assert.equal(formatBytes(0), '0 B');
  assert.equal(formatBytes(999), '999 B');
  assert.equal(formatBytes(1000), '1 kB');
  assert.equal(formatBytes(1536), '1.54 kB');
  assert.equal(formatBytes(2_500_000), '2.5 MB');
  assert.equal(formatBytes(1_250_000_000), '1.25 GB');
  assert.equal(formatBytes(-42), '-42 B');
  assert.throws(() => formatBytes(NaN), TypeError);
});

test('noticeHash is deterministic and distinguishes different strings', () => {
  assert.equal(noticeHash('Maintenance window'), noticeHash('Maintenance window'));
  assert.match(noticeHash('Maintenance window'), /^[0-9a-f]{16}$/);
  assert.notEqual(noticeHash('Notice A'), noticeHash('Notice B'));
});

test('EventBus supports $on, $once, $off, and $emit', () => {
  const seen = [];
  const onHandler = value => seen.push(`on:${value}`);
  const onceHandler = value => seen.push(`once:${value}`);

  EventBus.$on('evt', onHandler);
  EventBus.$once('evt', onceHandler);

  EventBus.$emit('evt', 1);
  EventBus.$emit('evt', 2);
  EventBus.$off('evt', onHandler);
  EventBus.$emit('evt', 3);

  assert.deepEqual(seen, ['on:1', 'once:1', 'on:2']);

  const extra = [];
  EventBus.$on('clear', v => extra.push(v));
  EventBus.$off('clear');
  EventBus.$emit('clear', 'ignored');
  assert.deepEqual(extra, []);
});
