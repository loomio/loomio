export function isAutomatedBrowser(win = globalThis.window) {
  if (!win) { return false; }

  const nav = win.navigator || {};
  const userAgent = nav.userAgent || '';

  return Boolean(
    win._phantom ||
    win.__nightmare ||
    nav.webdriver ||
    win.Cypress ||
    /HeadlessChrome/i.test(userAgent)
  );
}
