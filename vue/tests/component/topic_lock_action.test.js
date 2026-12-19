import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({ lock: vi.fn(() => Promise.resolve()), flashSuccess: vi.fn(), user: { id: 1, hasExperienced: () => true } }));
vi.mock('@/shared/services/session', () => ({ default: { user: () => mocks.user } }));
vi.mock('@/shared/services/flash', () => ({ default: { success: mocks.flashSuccess } }));

import TopicService from '@/shared/services/topic_service';

function buildTopic(overrides = {}) {
  return {
    id: 5,
    lockedAt: null,
    activePollsCount: 0,
    adminsInclude: () => true,
    membersInclude: () => true,
    group: () => ({ membersCanEditDiscussions: false, isEnabled: () => true }),
    lock: mocks.lock,
    ...overrides
  };
}

describe('lock_thread action', () => {
  beforeEach(() => vi.clearAllMocks());

  it('shows as disabled with a reason when open polls exist and ignores perform', () => {
    const action = TopicService.actions(buildTopic({ activePollsCount: 1 })).lock_thread;

    expect(action.canPerform()).toBe(true);
    expect(action.disabled()).toBe(true);
    expect(action.disabledReason).toBe('action_dock.lock_thread_disabled_open_polls');

    action.perform();
    expect(mocks.lock).not.toHaveBeenCalled();
  });

  it('is enabled and locks the thread when no open polls exist', async () => {
    const topic = buildTopic({ activePollsCount: 0 });
    const action = TopicService.actions(topic).lock_thread;

    expect(action.canPerform()).toBe(true);
    expect(action.disabled()).toBe(false);

    await action.perform();
    expect(mocks.lock).toHaveBeenCalledTimes(1);
  });

  it('is hidden when the thread is already locked or the user cannot lock it', () => {
    expect(TopicService.actions(buildTopic({ lockedAt: '2026-12-01T00:00:00Z' })).lock_thread.canPerform()).toBe(false);
    expect(TopicService.actions(buildTopic({ adminsInclude: () => false })).lock_thread.canPerform()).toBe(false);
    expect(TopicService.actions(buildTopic({ group: () => ({ isEnabled: () => false }) })).lock_thread.canPerform()).toBe(false);
  });
});
