import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';
import { ensureSidebar } from '../helpers/groups.mjs';

const spotlight = (selector, padding = 14, radius = 14) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

async function openGroup(page, manualDesc = true) {
  await page.goto(`/dev/setup_manual_all_hands_group${manualDesc ? '?manual_desc=1' : ''}`);
  await expect(page.locator('.group-page__name')).toContainText(content.group.name);
}

async function openGroupSettings(page, section = 'profile') {
  await openGroup(page);
  await page.locator('.group-cards__settings').click();
  await expect(page.locator('.group-settings-panel')).toBeVisible();
  await page.locator(`.group-settings-panel .action-dock__button--settings_${section}`).click();
  await expect(page.locator('.group-form')).toBeVisible();
}

test('group_page', async ({ page, manual: screenshot }) => {
  await openGroup(page, true);
  await expect(page.locator('.topic-preview').first()).toBeVisible();
  await page.waitForLoadState('networkidle');
  await screenshot.captureRegion('groups/group_page', [
    '.group-page .v-img',
    '.group-page__name',
    '.discussions-panel'
  ], { width: 1280, height: 1400, padding: 16 });
});

test('group_features', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_calendar?view=features');
  await expect(page.locator('.group-settings-panel__features')).toBeVisible();
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/settings/group_features',
    ['.group-page__name', '.group-cards', '.group-settings-panel__features'],
    { width: 1280, height: 900, padding: 16, spotlight: spotlight('.group-settings-panel__features', 12, 12) }
  );
});

test('group_start_form', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1440, height: 900 });
  await openGroup(page, false);
  await ensureSidebar(page);
  await page.locator('.sidebar-start-group').click();
  const form = page.locator('.group-form');
  await form.locator('.group-form__name input').fill(content.playwright_inputs.new_group_name);
  await form.locator('.group-form__handle input').fill(content.playwright_inputs.new_group_handle);
  await form.locator('.group-form__category-select .v-field').click();
  await page.locator('.v-overlay--active .group-form__category--membership').click().catch(async () => {
    await page.locator('.v-overlay--active .v-list-item').first().click();
  });
  await editor(form.locator('.group-form__group-description')).fill(content.playwright_inputs.new_group_description);
  await screenshot.captureElement('groups/starting_a_group/new_group_start', '.group-form', { height: 1200 });
});

test('group_settings_profile', async ({ page, manual: screenshot }) => {
  await openGroupSettings(page, 'profile');
  await expect(page.locator('.group-form__handle input')).toHaveValue(content.meta.group_handle);
  await screenshot.captureElement('groups/settings/group_profile', '.group-form', { height: 1050 });
});

test('group_settings_privacy', async ({ page, manual: screenshot }) => {
  await openGroupSettings(page, 'privacy');
  await page.locator('.group-form__privacy-closed input').check();
  await page.locator('.group-form__membership-granted-upon-approval input').check().catch(() => {});
  await screenshot.captureElement('groups/settings/group_privacy_settings', '.group-form', { height: 1000 });
});

test('group_follow_updates', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_join_group');
  await expectLabel(page.locator('.group-follow-button'), 'Follow updates');
  await screenshot.captureRegion('groups/settings/group_follow_updates', [
    '.group-page > div:first-child',
    '.group-follow-button'
  ], { width: 1100, height: 1800, padding: 0, spotlight: spotlight('.group-follow-button') });
});

test('group_settings_permissions', async ({ page, manual: screenshot }) => {
  await openGroupSettings(page, 'permissions');
  await expect(page.locator('.group-form__permissions')).toBeVisible();
  await screenshot.captureElement('groups/settings/group_group_settings_permissions', '.group-form', { height: 1400 });
});

test('group_email_address', async ({ page, manual: screenshot }) => {
  await openGroup(page, false);
  await page.locator('.group-cards__settings').click();
  await page.mouse.move(0, 0);
  const btn = page.locator('.group-settings-panel .action-dock__button--email_group');
  await expect(btn).toBeVisible();
  // Show the production loomio.com address rather than @localhost.
  await btn.evaluate((el, addr) => {
    const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT);
    while (walker.nextNode()) {
      if (walker.currentNode.nodeValue.includes('@')) {
        walker.currentNode.nodeValue = walker.currentNode.nodeValue.replace(/\S+@\S+/, addr);
      }
    }
  }, content.meta.group_email);
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/email/email_email_button',
    ['.group-page__name', '.group-settings-panel'],
    { width: 1280, height: 1300, padding: 16, spotlight: spotlight('.group-settings-panel .action-dock__button--email_group') }
  );
});

test('unreleased_email_actions', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_unreleased_email');
  await expect(page.locator('.group-emails-panel')).toContainText(content.core_additions.unreleased_email.subject);
  await page.locator('.group-emails-panel__email').first().click();
  await expect(page.locator('.email-batch-bar')).toBeVisible();
  await screenshot.captureElement('groups/email/email_unreleased_emails', '.group-emails-panel', {
    height: 800,
    spotlight: spotlight(['.email-batch-bar__approve', '.email-batch-bar__block'])
  });
});

test('export_group_data', async ({ page, manual: screenshot }) => {
  await openGroup(page, false);
  await page.locator('.group-cards__settings').click();
  await page.locator('.group-settings-panel .action-dock__button--export_data').click();
  await expect(page.locator('.group-export-page')).toBeVisible();
  await screenshot.captureElement('groups/data_export/group_export_group_data', '.group-export-page', {
    width: 1100,
    height: 900
  });
});

test('delete_group_confirmation', async ({ page, manual: screenshot }) => {
  await openGroup(page, false);
  await page.locator('.group-cards__settings').click();
  await page.locator('.group-settings-panel .action-dock__button--destroy_group').click();
  await expect(page.locator('.confirm-modal')).toBeVisible();
  await page.locator('.confirm-text-field input').fill(content.meta.group_handle);
  await screenshot.captureElement('groups/deleting_your_group/group_delete_group_confirm', '.confirm-modal', { height: 1000 });
});
