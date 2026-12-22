import { defineComponent, ref } from 'vue';
import { flushPromises, mount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const remoteGetMock = vi.fn();
const sessionState = {
  signedIn: false,
  user: { id: null, emailVerified: false }
};

vi.mock('@/shared/services/records', () => ({
  default: { remote: { get: (...args) => remoteGetMock(...args) } }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => sessionState.signedIn,
    user: () => sessionState.user
  }
}));

import { canMentionFor, useCommonMentioning } from '@/components/lmo_textarea/composables/useMentioning';
import { useMentionSuggestion } from '@/components/lmo_textarea/mention_suggestion';

function stanceFor({ topicMember, groupId = 10, groupDiscarded = false }) {
  const group = {
    id: groupId,
    isDiscarded: () => groupDiscarded,
    isEnabled: () => !groupDiscarded
  };
  const topic = {
    id: 42,
    groupId,
    group: () => group,
    membersInclude: () => topicMember,
    namedId: () => ({ topic_id: 42 })
  };
  return {
    isA: (...types) => types.includes('stance'),
    poll: () => ({ topic: () => topic })
  };
}

function mountComposable(setupFn) {
  const Harness = defineComponent({
    setup() {
      setupFn();
      return () => null;
    }
  });
  return mount(Harness);
}

beforeEach(() => {
  remoteGetMock.mockReset();
  remoteGetMock.mockResolvedValue([]);
  sessionState.signedIn = false;
  sessionState.user = { id: null, emailVerified: false };
});

describe('mention autocomplete access guard', () => {
  it('does not prefetch mentions for signed-out visitors or non-members on public topics', async () => {
    const publicStance = stanceFor({ topicMember: false });
    expect(canMentionFor(publicStance)).toBe(false);

    const w1 = mountComposable(() => useCommonMentioning(ref(publicStance), ref(true)));
    const w2 = mountComposable(() => useMentionSuggestion(ref(publicStance), ref(true)));
    await flushPromises();
    expect(remoteGetMock).not.toHaveBeenCalled();
    w1.unmount();
    w2.unmount();

    // Signed in, verified, but not a member of this public/demo topic
    sessionState.signedIn = true;
    sessionState.user = { id: 1, emailVerified: true };
    expect(canMentionFor(publicStance)).toBe(false);

    const w3 = mountComposable(() => useCommonMentioning(ref(publicStance), ref(true)));
    const w4 = mountComposable(() => useMentionSuggestion(ref(publicStance), ref(true)));
    await flushPromises();
    expect(remoteGetMock).not.toHaveBeenCalled();
    w3.unmount();
    w4.unmount();
  });

  it('prefetches mentions when the signed-in user can autocomplete on the topic', async () => {
    sessionState.signedIn = true;
    sessionState.user = { id: 1, emailVerified: true };
    const memberStance = stanceFor({ topicMember: true });
    expect(canMentionFor(memberStance)).toBe(true);

    const w1 = mountComposable(() => useCommonMentioning(ref(memberStance), ref(true)));
    const w2 = mountComposable(() => useMentionSuggestion(ref(memberStance), ref(true)));
    await flushPromises();
    expect(remoteGetMock).toHaveBeenCalledTimes(2);
    expect(remoteGetMock).toHaveBeenCalledWith('mentions', { topic_id: 42, q: '' });
    w1.unmount();
    w2.unmount();
  });

  it('does not fetch mentions for models without a topic or group context', async () => {
    sessionState.signedIn = true;
    sessionState.user = { id: 1, emailVerified: true };
    const unsavedGroup = {
      id: null,
      isA: (...types) => types.includes('group')
    };
    expect(canMentionFor(unsavedGroup)).toBe(false);

    const w = mountComposable(() => useMentionSuggestion(ref(unsavedGroup), ref(true)));
    await flushPromises();
    expect(remoteGetMock).not.toHaveBeenCalled();
    w.unmount();
  });
});
