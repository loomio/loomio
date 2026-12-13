import assert from 'node:assert/strict';
import test from 'node:test';

import { createNativeBridge } from '../../src/shared/services/native_bridge.mjs';

test('native bridge is unavailable in an ordinary browser', () => {
  const bridge = createNativeBridge({});
  assert.equal(bridge.available(), false);
  assert.equal(bridge.platform(), null);
  assert.equal(bridge.isIOS(), false);
});

test('native bridge sends only the versioned action envelope', async () => {
  const messages = [];
  const bridge = createNativeBridge({
    webkit: {
      messageHandlers: {
        loomioNative: {
          async postMessage(message) {
            messages.push(message);
            return { version: 1, platform: 'ios', push_registered: true };
          }
        }
      }
    }
  });

  assert.equal(bridge.available(), true);
  assert.equal(bridge.platform(), 'ios');
  assert.equal(bridge.isIOS(), true);
  assert.equal((await bridge.invoke('getCapabilities')).push_registered, true);
  assert.deepEqual(messages, [{ version: 1, action: 'getCapabilities' }]);
});

test('native bridge rejects unexpected native responses', async () => {
  const bridge = createNativeBridge({
    webkit: {
      messageHandlers: {
        loomioNative: { postMessage: async () => ({ version: 2, platform: 'ios' }) }
      }
    }
  });

  await assert.rejects(bridge.invoke('getCapabilities'), /native_bridge_invalid_response/);
});

test('native bridge supports Android WebViewCompat message listener', async () => {
  const sent = [];
  const androidHandler = {
    onmessage: null,
    postMessage(raw) {
      const payload = JSON.parse(raw);
      sent.push(payload);
      queueMicrotask(() => {
        androidHandler.onmessage({
          data: JSON.stringify({
            request_id: payload.request_id,
            version: 1,
            platform: 'android',
            push_registered: true
          })
        });
      });
    }
  };

  const bridge = createNativeBridge({ loomioNative: androidHandler });
  assert.equal(bridge.available(), true);
  assert.equal(bridge.platform(), 'android');
  assert.equal(bridge.isIOS(), false);
  const response = await bridge.invoke('openSettings');
  assert.equal(response.platform, 'android');
  assert.equal(response.push_registered, true);
  assert.equal(sent[0].version, 1);
  assert.equal(sent[0].action, 'openSettings');
});
