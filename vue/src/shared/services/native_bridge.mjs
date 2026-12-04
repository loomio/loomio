const VERSION = 1;
const HANDLER_NAME = 'loomioNative';
const SUPPORTED_PLATFORMS = new Set(['ios', 'android']);

export function createNativeBridge(browserWindow = globalThis.window) {
  const iosHandler = browserWindow?.webkit?.messageHandlers?.[HANDLER_NAME];
  const androidHandler = browserWindow?.[HANDLER_NAME];
  let requestCounter = 0;
  const pending = new Map();

  if (typeof androidHandler?.postMessage === 'function' && !iosHandler) {
    const previousOnMessage = androidHandler.onmessage;
    androidHandler.onmessage = (event) => {
      if (typeof previousOnMessage === 'function') previousOnMessage(event);
      try {
        const data = typeof event?.data === 'string' ? JSON.parse(event.data) : event?.data;
        const entry = data?.request_id != null ? pending.get(data.request_id) : null;
        if (!entry) return;
        pending.delete(data.request_id);
        if (data.error) {
          entry.reject(new Error(data.error));
        } else {
          entry.resolve(data);
        }
      } catch (_error) {
        // Ignore malformed bridge messages.
      }
    };
  }

  return {
    available() {
      return typeof iosHandler?.postMessage === 'function' ||
        typeof androidHandler?.postMessage === 'function';
    },

    platform() {
      if (typeof iosHandler?.postMessage === 'function') return 'ios';
      if (typeof androidHandler?.postMessage === 'function') return 'android';
      return null;
    },

    isIOS() {
      return this.platform() === 'ios';
    },

    async invoke(action) {
      if (!this.available()) throw new Error('native_bridge_unavailable');

      let response;
      if (typeof iosHandler?.postMessage === 'function') {
        response = await iosHandler.postMessage({ version: VERSION, action });
      } else {
        const requestId = ++requestCounter;
        response = await new Promise((resolve, reject) => {
          pending.set(requestId, { resolve, reject });
          androidHandler.postMessage(JSON.stringify({ version: VERSION, action, request_id: requestId }));
        });
      }

      if (response?.version !== VERSION || !SUPPORTED_PLATFORMS.has(response?.platform)) {
        throw new Error('native_bridge_invalid_response');
      }
      return response;
    }
  };
}

export default createNativeBridge();
