import assert from 'node:assert/strict';
import test from 'node:test';

import { isAutomatedBrowser } from '../../src/shared/helpers/automated_browser.mjs';

test('returns false for a regular browser window', () => {
  const win = {
    navigator: {
      webdriver: false,
      userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36'
    }
  };

  assert.equal(isAutomatedBrowser(win), false);
});

test('returns false when window is unavailable', () => {
  assert.equal(isAutomatedBrowser(undefined), false);
  assert.equal(isAutomatedBrowser(null), false);
});

test('detects navigator.webdriver automation', () => {
  assert.equal(isAutomatedBrowser({ navigator: { webdriver: true } }), true);
});

test('detects legacy headless and test-runner globals', () => {
  assert.equal(isAutomatedBrowser({ _phantom: {}, navigator: {} }), true);
  assert.equal(isAutomatedBrowser({ __nightmare: true, navigator: {} }), true);
  assert.equal(isAutomatedBrowser({ Cypress: {}, navigator: {} }), true);
});

test('detects HeadlessChrome user agent', () => {
  const win = {
    navigator: {
      webdriver: false,
      userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/148.0.0.0 Safari/537.36'
    }
  };

  assert.equal(isAutomatedBrowser(win), true);
});
