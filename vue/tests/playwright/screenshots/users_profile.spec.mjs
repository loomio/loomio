import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';

const profileCard = '.profile-page > div > .v-card:first-of-type';
const spotlight = (selector, padding = 14, radius = 14) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

// --- 5.1 Your profile ---

test('user_profile', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_profile');
  await expect(page.locator('.profile-page')).toBeVisible();
  await screenshot.captureElement('users/user_profile/user_profile', profileCard, { width: 1100, height: 2200 });
});

// --- 5.2 Signing in ---

test('sign_in_email', async ({ page, manual: screenshot }) => {
  await page.emulateMedia({ colorScheme: 'light' });
  await page.goto('/dev/setup_manual_all_hands_signed_out');
  await expect(page.locator('.auth-form')).toBeVisible();
  await page.locator('.auth-email-form__email input').pressSequentially(content.base.people.jo.email);
  await screenshot.captureElement('users/signing_in/sign_in_email', '.auth-form', { width: 1100, height: 1200 });
});

// --- 5.3 Bookmarks ---

test('save_bookmark', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=nationals_regatta_funding');
  const first = page.locator('.new-comment').first();
  await first.locator('.action-menu--btn').click();
  await expect(page.locator('.v-overlay--active .action-dock__button--save_bookmark')).toBeVisible();
  await first.evaluate(el => el.classList.add('manual-bookmark-comment'));
  await screenshot.captureRegion(
    'users/bookmarks/save_bookmark',
    ['.manual-bookmark-comment', '.v-overlay--active .v-list'],
    { width: 1100, height: 1500, padding: 16, spotlight: spotlight('.v-overlay--active .action-dock__button--save_bookmark', 16, 16) }
  );
});

test('bookmarks_page', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_bookmarks');
  await page.goto('/groups/bookmarks');
  await expect(page.locator('.bookmarks-page__bookmark').first()).toBeVisible();
  await screenshot.captureRegion('users/bookmarks/bookmarks_page', [
    '.dashboard-page h1',
    '.dashboard-cards',
    '.bookmarks-page'
  ], { width: 1280, height: 1200, padding: 16 });
});

// --- 5.4 Notifications ---

test('digest_email_example', async ({ page, manual: screenshot }) => {
  await page.emulateMedia({ colorScheme: 'light' });
  await page.goto('/dev/setup_manual_all_hands_digest_email');
  await expectLabel(page.locator('main'), 'Notifications');
  await screenshot.captureElement('users/email_settings/digest_email_example', 'main', { width: 1100, height: 2600 });
});

test('digest_email_setting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_email_settings');
  await expect(page.locator('.email-settings-page')).toBeVisible();
  await page.locator('.email-settings-page__digest-card .v-select .v-field').click();
  await expect(page.locator('.v-overlay--active .v-list')).toBeVisible();
  await screenshot.captureRegion(
    'users/email_settings/digest_email_setting',
    ['.email-settings-page__digest-card', '.email-settings-page__group-notifications-card', '.v-overlay--active .v-list'],
    { width: 1100, height: 1600, padding: 16 }
  );
});

test('group_notification_settings', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_subgroups');
  await page.locator('.group-cards__settings').click();
  await page.locator('.group-settings-panel .action-dock__button--change_volume').click();
  await expect(page.locator('.change-volume-form')).toBeVisible();
  await screenshot.captureElement('users/email_settings/group_notification_settings', '.change-volume-form', {
    width: 1100,
    height: 1400
  });
});

test('thread_subscribe', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await expect(page.locator('.topic-sidebar__notification-settings')).toBeVisible();
  await screenshot.captureRegion(
    'users/email_settings/thread_subscribe',
    ['.topic-sidebar__notification-settings', '.topic-sidebar .action-dock__button--seen_by'],
    { width: 1100, height: 900, padding: 20, spotlight: spotlight('.topic-sidebar__notification-settings', 10, 12) }
  );
});

test('proposal_invitation_email', async ({ page, manual: screenshot }) => {
  await page.emulateMedia({ colorScheme: 'light' });
  await page.goto('/dev/setup_manual_all_hands_proposal_invitation_email');
  await expect(page.locator('main:not(:has(main))')).toContainText(content.base.polls.nationals_funding_vote.title);
  await screenshot.captureElement('users/email_settings/proposal_invitation_email', 'main:not(:has(main))', { width: 1100, height: 2600 });
});

test('push_notification_settings', async ({ page, manual: screenshot }) => {
  await page.addInitScript(() => Object.defineProperty(Notification, 'permission', { get: () => 'default' }));
  await page.goto('/dev/setup_manual_all_hands_email_settings?push=1');
  await expect(page.locator('.push-notifications-settings-card--loaded')).toBeVisible();
  await expect(page.locator('.email-settings-page__push-column').first()).toBeVisible();
  await screenshot.captureElement('users/email_settings/push_notification_settings', '.push-notifications-settings-card', {
    width: 1100,
    height: 1400
  });
});

// --- 5.6 Merge accounts ---

test('merge_accounts_email', async ({ page, manual: screenshot }) => {
  await page.emulateMedia({ colorScheme: 'light' });
  await page.goto('/dev/setup_manual_all_hands_merge_accounts?view=email');
  await expect(page.locator('.email-button')).toBeVisible();
  await screenshot.captureRegion(
    'users/merge_accounts/merge_accounts_email',
    ['.email-header', '.email-button'],
    { width: 1100, height: 1200, padding: 24, spotlight: spotlight('.email-button') }
  );
});

test('merge_accounts_confirm', async ({ page, manual: screenshot }) => {
  await page.emulateMedia({ colorScheme: 'light' });
  await page.goto('/dev/setup_manual_all_hands_merge_accounts?view=email');
  await page.locator('.email-button').click();
  await expect(page.locator('main.sistema')).toBeVisible();
  await screenshot.captureElement('users/merge_accounts/merge_accounts_confirm', 'main.sistema', {
    width: 1100,
    height: 1000,
    spotlight: spotlight('.btn--accent--raised')
  });
});

// --- 5.7 Language and translation ---

test('change_language_and_auto_translate', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_profile');
  await expect(page.locator('.profile-page__auto-translate')).toBeVisible();
  await screenshot.captureRegion(
    'users/translation/change_language',
    ['#user-locale-field', '.profile-page__auto-translate'],
    {
      width: 1100,
      height: 1400,
      padding: 24,
      scrollSelector: '#user-locale-field',
      spotlight: spotlight(['#user-locale-field', '.profile-page__auto-translate'], 12, 12)
    }
  );
});

test('content_translation_pair', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_translated_comment');
  const target = page.locator('.topic-item__new-comment').last();
  await expect(target.locator('.action-dock__button--translate_comment')).toBeVisible();
  await target.evaluate(el => el.classList.add('manual-translate-target'));
  await screenshot.captureRegion(
    'users/translation/content_translation',
    ['.manual-translate-target'],
    { width: 1100, height: 1200, padding: 12, includeThreadGutters: true, scrollSelector: '.manual-translate-target', spotlight: spotlight('.manual-translate-target .action-dock__button--translate_comment', 10, 12) }
  );
  await target.locator('.action-dock__button--translate_comment').click();
  await expect(target).toContainText(content.translation_example.translated_body);
  await screenshot.captureRegion(
    'users/translation/content_translated',
    ['.manual-translate-target'],
    { width: 1100, height: 1200, padding: 12, includeThreadGutters: true, scrollSelector: '.manual-translate-target' }
  );
});

// --- 5.8 Deleting your account ---

test('delete_user', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_profile?view=settings');
  await expect(page.locator('.user-page__redact_user')).toBeVisible();
  await screenshot.captureElement('users/deleting_your_account/delete_user', '.v-card:has(.user-page__redact_user)', {
    width: 1100,
    height: 900,
    spotlight: spotlight('.user-page__redact_user')
  });
});

test('permanently_delete_account', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_profile?view=settings');
  await page.locator('.user-page__redact_user').click();
  await expect(page.locator('.confirm-modal')).toBeVisible();
  await screenshot.captureElement('users/deleting_your_account/permanently_delete_account', '.confirm-modal', {
    width: 1100,
    height: 1400
  });
});
