import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  appConfig: {
    plausible_site: 'loomio.com',
    plausible_src: 'https://measure.loomio.com/js/script.js'
  },
  automated: false
}));

vi.mock('@/shared/services/app_config', () => ({
  default: mocks.appConfig
}));

vi.mock('@/shared/helpers/automated_browser.mjs', () => ({
  isAutomatedBrowser: () => mocks.automated
}));

import PlausibleService from '@/shared/services/plausible_service';

describe('PlausibleService', () => {
  let originalFetch;

  beforeEach(() => {
    originalFetch = globalThis.fetch;
    globalThis.fetch = vi.fn().mockResolvedValue({ ok: true });
    mocks.appConfig.plausible_site = 'loomio.com';
    mocks.appConfig.plausible_src = 'https://measure.loomio.com/js/script.js';
    mocks.automated = false;
  });

  afterEach(() => {
    globalThis.fetch = originalFetch;
  });

  it('posts pageviews and custom events to Plausible /api/event as text/plain', async () => {
    PlausibleService.boot();
    await PlausibleService.trackPageview();
    await PlausibleService.trackEvent('start_demo', { props: { template: 'board' } });

    expect(globalThis.fetch).toHaveBeenCalledTimes(2);

    const [pageviewUrl, pageviewInit] = globalThis.fetch.mock.calls[0];
    expect(pageviewUrl).toBe('https://measure.loomio.com/api/event');
    expect(pageviewInit.method).toBe('POST');
    expect(pageviewInit.headers).toEqual({ 'Content-Type': 'text/plain' });
    expect(pageviewInit.keepalive).toBe(true);
    expect(JSON.parse(pageviewInit.body)).toMatchObject({
      n: 'pageview',
      d: 'loomio.com'
    });

    const [, eventInit] = globalThis.fetch.mock.calls[1];
    expect(JSON.parse(eventInit.body)).toMatchObject({
      n: 'start_demo',
      d: 'loomio.com',
      p: { template: 'board' }
    });
  });

  it('does not send events in automated browsers', async () => {
    mocks.automated = true;
    PlausibleService.boot();
    await PlausibleService.trackPageview();

    expect(globalThis.fetch).not.toHaveBeenCalled();
  });
});
