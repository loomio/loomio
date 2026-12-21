const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');
const vm = require('node:vm');

function imageWithFallbacks(sources, {
  origin = 'https://private.example',
  darkSources = null,
  themePreference = 'light',
  prefersDark = false
} = {}) {
  const listeners = new Map();
  const storage = new Map();
  const windowListeners = new Map();
  const mediaListeners = new Map();
  const buttons = ['light', 'dark', 'system'].map(option => {
    const buttonListeners = new Map();
    const attrs = new Map();
    return {
      dataset: {themeOption: option},
      addEventListener(name, cb) { buttonListeners.set(name, cb); },
      setAttribute(name, val) { attrs.set(name, val); },
      getAttribute(name) { return attrs.get(name); },
      click() { buttonListeners.get('click')?.(); }
    };
  });
  const image = {
    dataset: {
      screenshotSources: JSON.stringify(sources),
      ...(darkSources ? {screenshotDarkSources: JSON.stringify(darkSources)} : {})
    },
    addEventListener(name, callback) { listeners.set(name, callback); },
    removeEventListener(name, callback) {
      if (!callback || listeners.get(name) === callback) listeners.delete(name);
    }
  };
  const documentElement = {dataset: {themePreference}};
  const document = {
    documentElement,
    querySelector() { return null; },
    querySelectorAll(selector) {
      if (selector.includes('data-screenshot-sources')) return [image];
      if (selector === '[data-theme-toggle] [data-theme-option]') return buttons;
      return [];
    },
    addEventListener() {}
  };
  const media = {
    matches: prefersDark,
    addEventListener(name, cb) { mediaListeners.set(name, cb); }
  };
  const windowObj = {
    location: {href: `${origin}/docs/fr/example`},
    localStorage: {
      getItem: key => storage.get(key) ?? null,
      setItem: (key, val) => storage.set(key, val)
    },
    matchMedia: () => media,
    addEventListener(name, cb) { windowListeners.set(name, cb); }
  };
  vm.runInNewContext(fs.readFileSync(path.join(__dirname, '../../docs/help/docs.js'), 'utf8'), {
    document, URL, window: windowObj
  });
  return {
    image,
    documentElement,
    buttons,
    storage,
    fail() { listeners.get('error')?.(); },
    listeners,
    setOsDark(isDark) {
      media.matches = isDark;
      mediaListeners.get('change')?.();
    },
    fireStorage(key, newValue) {
      windowListeners.get('storage')?.({key, newValue});
    }
  };
}

const local = '/docs-screenshots/fr/example.png';
const hosted = 'https://user-manual-screenshots.loomio.com/fr/example.png';
const localDark = '/docs-screenshots/fr/dark/example.png';
const hostedDark = 'https://user-manual-screenshots.loomio.com/fr/dark/example.png';
const englishDark = '/docs-screenshots/en/dark/example.png';
const english = '/docs/en/example.png';

test('tries local, hosted, then English and updates the 2x source at every step', () => {
  const {image, fail, listeners} = imageWithFallbacks([local, hosted, english]);
  assert.equal(image.src, `https://private.example${local}`);
  assert.equal(image.srcset, `${image.src} 2x`);
  fail();
  assert.equal(image.src, hosted);
  assert.equal(image.srcset, `${hosted} 2x`);
  fail();
  assert.equal(image.src, `https://private.example${english}`);
  assert.equal(image.srcset, `${image.src} 2x`);
  fail();
  assert.equal(listeners.size, 0);
});

test('a supplied local image takes priority and successful loads keep that choice', () => {
  const supplied = '/docs/fr/example.png';
  const {image} = imageWithFallbacks([supplied, local, hosted, english]);
  assert.equal(image.src, `https://private.example${supplied}`);
});

test('duplicate image URLs are attempted only once', () => {
  const {image, fail} = imageWithFallbacks([local, `https://www.loomio.com${local}`, english], {origin: 'https://www.loomio.com'});
  assert.equal(image.src, `https://www.loomio.com${local}`);
  fail();
  assert.equal(image.src, `https://www.loomio.com${english}`);
});

test('dark mode tries dark screenshots and falls back to matching language first', () => {
  const {image, fail} = imageWithFallbacks([local, hosted, english], {
    darkSources: [localDark, hostedDark, local, hosted, englishDark, english],
    themePreference: 'dark'
  });
  assert.equal(image.src, `https://private.example${localDark}`);
  fail();
  assert.equal(image.src, hostedDark);
  fail();
  assert.equal(image.src, `https://private.example${local}`);
  fail();
  assert.equal(image.src, hosted);
  fail();
  assert.equal(image.src, `https://private.example${englishDark}`);
  fail();
  assert.equal(image.src, `https://private.example${english}`);
});

test('toggling the theme switch updates document theme, persists preference, and swaps screenshots live', () => {
  const {image, buttons, documentElement, storage} = imageWithFallbacks([local, hosted, english], {
    darkSources: [localDark, hostedDark, local, hosted, english],
    themePreference: 'light'
  });
  assert.equal(documentElement.dataset.theme, 'light');
  assert.equal(image.src, `https://private.example${local}`);

  buttons.find(b => b.dataset.themeOption === 'dark').click();
  assert.equal(documentElement.dataset.theme, 'dark');
  assert.equal(documentElement.dataset.themePreference, 'dark');
  assert.equal(storage.get('loomio-theme'), 'dark');
  assert.equal(image.src, `https://private.example${localDark}`);

  buttons.find(b => b.dataset.themeOption === 'light').click();
  assert.equal(documentElement.dataset.theme, 'light');
  assert.equal(storage.get('loomio-theme'), 'light');
  assert.equal(image.src, `https://private.example${local}`);
});

test('system preference follows OS changes and storage events from the app tab', () => {
  const {image, documentElement, setOsDark, fireStorage} = imageWithFallbacks([local, hosted, english], {
    darkSources: [localDark, hostedDark, local, hosted, english],
    themePreference: 'system',
    prefersDark: false
  });
  assert.equal(documentElement.dataset.theme, 'light');
  setOsDark(true);
  assert.equal(documentElement.dataset.theme, 'dark');
  assert.equal(image.src, `https://private.example${localDark}`);

  fireStorage('loomio-theme', 'light');
  assert.equal(documentElement.dataset.themePreference, 'light');
  assert.equal(documentElement.dataset.theme, 'light');
  assert.equal(image.src, `https://private.example${local}`);
});
