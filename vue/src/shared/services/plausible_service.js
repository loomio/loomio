import AppConfig from '@/shared/services/app_config';
import { isAutomatedBrowser } from '@/shared/helpers/automated_browser.mjs';

let config = null;

function sendEvent(name, options = {}) {
  if (!config || typeof fetch !== 'function') return;

  const payload = {
    n: name,
    u: window.location.href,
    d: config.domain,
    r: document.referrer || null,
    w: window.innerWidth
  };
  if (options.props) {
    payload.p = options.props;
  }

  return fetch(`${config.apiHost}/api/event`, {
    method: 'POST',
    // text/plain avoids CORS preflight requests against Plausible's /api/event endpoint.
    headers: { 'Content-Type': 'text/plain' },
    body: JSON.stringify(payload),
    keepalive: true
  }).then(
    () => options.callback?.(),
    () => options.callback?.()
  );
}

export default new class PlausibleService {
  boot() {
    if (AppConfig.plausible_site && !isAutomatedBrowser()) {
      const u = new URL(AppConfig.plausible_src);
      config = {
        domain: AppConfig.plausible_site,
        apiHost: u.origin
      };
      return config;
    }
    config = null;
  }

  trackPageview(options) {
    return sendEvent('pageview', options);
  }

  trackEvent(name, options) {
    return sendEvent(name, options);
  }
};
