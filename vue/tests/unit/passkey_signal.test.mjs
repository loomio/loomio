import assert from 'node:assert/strict';
import test from 'node:test';
import { syncAcceptedPasskeys } from '../../src/shared/helpers/passkey_signal.mjs';

test('signals all accepted credential IDs including an empty list after deleting the last passkey', async () => {
  const calls = [];
  const credentialClass = {
    async signalAllAcceptedCredentials(payload) {
      calls.push(payload);
    }
  };

  await syncAcceptedPasskeys({
    rpId: 'loomio.example',
    userId: 'dGVzdC11c2VyLTE',
    credentials: [{ external_id: 'dGVzdC1jcmVkLTE' }]
  }, credentialClass);

  await syncAcceptedPasskeys({
    rpId: 'loomio.example',
    userId: 'dGVzdC11c2VyLTE',
    credentials: []
  }, credentialClass);

  assert.deepEqual(calls, [
    { rpId: 'loomio.example', userId: 'dGVzdC11c2VyLTE', allAcceptedCredentialIds: ['dGVzdC1jcmVkLTE'] },
    { rpId: 'loomio.example', userId: 'dGVzdC11c2VyLTE', allAcceptedCredentialIds: [] }
  ]);
});

test('skips syncing when Signal API is unavailable, userId is absent, or IDs are not valid unpadded Base64URL', async () => {
  let called = false;
  const credentialClass = {
    async signalAllAcceptedCredentials() { called = true; }
  };

  await syncAcceptedPasskeys({ rpId: 'loomio.example', userId: 'dGVzdC11c2VyLTE', credentials: [] }, {});
  await syncAcceptedPasskeys({ rpId: 'loomio.example', userId: null, credentials: [] }, credentialClass);
  await syncAcceptedPasskeys({ rpId: 'loomio.example', userId: 'not=valid', credentials: [] }, credentialClass);
  await syncAcceptedPasskeys({
    rpId: 'loomio.example',
    userId: 'dGVzdC11c2VyLTE',
    credentials: [{ external_id: 'a' }]
  }, credentialClass);

  assert.equal(called, false);
});

test('swallows Signal API failures without throwing', async () => {
  const originalWarn = console.warn;
  const warnings = [];
  console.warn = (...args) => warnings.push(args);

  try {
    await syncAcceptedPasskeys(
      { rpId: 'loomio.example', userId: 'dGVzdC11c2VyLTE', credentials: [] },
      { async signalAllAcceptedCredentials() { throw new Error('SecurityError'); } }
    );
  } finally {
    console.warn = originalWarn;
  }

  assert.equal(warnings.length, 1);
});
