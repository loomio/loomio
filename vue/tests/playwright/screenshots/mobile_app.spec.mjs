import { test, expect, content } from '../screenshotFixtures.mjs';

// App Store (APP_IPHONE_61: 1206x2622) & Google Play phone-ready captures:
// 402x874 CSS viewport at 3x deviceScaleFactor = 1206x2622 opaque PNGs.
const MOBILE = { width: 402, height: 874 };

test.use({
  viewport: MOBILE,
  deviceScaleFactor: 3,
  isMobile: true,
  hasTouch: true,
});

async function setupNativeMobile(page) {
  await page.addInitScript(() => {
    window.webkit = {
      messageHandlers: {
        loomioNative: {
          postMessage: async () => ({ platform: 'ios', pushSupported: true })
        }
      }
    };
  });
}

async function hideMobileChromeNoise(page) {
  await page.evaluate(() => {
    for (const sel of ['.group-plan-banner', '.demo-banner', '.demo-cta-banner', '.v-snackbar']) {
      document.querySelectorAll(sel).forEach(el => { el.style.display = 'none'; });
    }
    // Hide floating "Latest" jump pill so thread text & polls read cleanly
    document.querySelectorAll('a, button').forEach(el => {
      const txt = (el.textContent || '').trim();
      if (/^Latest$/i.test(txt)) {
        el.style.display = 'none';
      }
    });
  });
}

async function enterSliders(page, optionSelector, scores) {
  const options = page.locator(optionSelector);
  for (let i = 0; i < scores.length; i++) {
    const thumb = options.nth(i).locator('.v-slider [role="slider"]');
    await thumb.press('Home');
    const min = Number(await thumb.getAttribute('aria-valuemin'));
    for (let s = min; s < scores[i]; s++) { await thumb.press('ArrowRight'); }
    await expect(thumb).toHaveAttribute('aria-valuenow', String(scores[i]));
  }
}

test('mobile_01_group_home', async ({ page, manual: screenshot }) => {
  await setupNativeMobile(page);
  await page.goto('/dev/setup_manual_all_hands_group');
  await expect(page.locator('.group-page__name')).toContainText(content.group.name);
  await expect(page.locator('.topic-preview').first()).toBeVisible();
  await hideMobileChromeNoise(page);
  await screenshot.capture('users/mobile_app/mobile_01_group_home', MOBILE);
});

test('mobile_02_discussion', async ({ page, manual: screenshot }) => {
  await setupNativeMobile(page);
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await expect(page.locator('.context-panel__heading')).toBeVisible();
  await expect(page.locator('.topic-item__new-comment').first()).toBeVisible();
  await hideMobileChromeNoise(page);
  await screenshot.capture('users/mobile_app/mobile_02_discussion', MOBILE);
});

test('mobile_03_proposal_vote', async ({ page, manual: screenshot }) => {
  await setupNativeMobile(page);
  await page.goto('/dev/setup_manual_all_hands_poll?poll=nationals_funding_vote&uncast_jo=1');
  await expect(page.locator('form.poll-common-vote-form')).toBeVisible();
  await hideMobileChromeNoise(page);
  await screenshot.capture('users/mobile_app/mobile_03_proposal_vote', {
    ...MOBILE,
    scrollSelector: '.poll-common-action-panel',
    scrollBlock: 'center'
  });
});

test('mobile_04_allocate_priorities', async ({ page, manual: screenshot }) => {
  await setupNativeMobile(page);
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=dot_vote&mode=vote');
  await expect(page.locator('.poll-dot-vote-vote-form')).toBeVisible();
  await enterSliders(page, '.poll-dot-vote-vote-form__option', [1, 0, 2, 3, 0]);
  await hideMobileChromeNoise(page);
  // Cancel TopicPage's scrollToSettled anchor lock before scrolling to the sliders.
  await page.mouse.wheel(0, 200);
  await page.waitForTimeout(200);
  await screenshot.capture('users/mobile_app/mobile_04_allocate_priorities', {
    ...MOBILE,
    clearSelection: true,
    scrollSelector: '.poll-dot-vote-vote-form__dots-remaining',
    scrollBlock: 'start'
  });
});

test('mobile_05_outcome', async ({ page, manual: screenshot }) => {
  await setupNativeMobile(page);
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&outcome=1');
  await expect(page.locator('.poll-common-outcome-panel')).toBeVisible();
  await hideMobileChromeNoise(page);
  await screenshot.capture('users/mobile_app/mobile_05_outcome', {
    ...MOBILE,
    scrollSelector: '.poll-created',
    scrollBlock: 'start'
  });
});
