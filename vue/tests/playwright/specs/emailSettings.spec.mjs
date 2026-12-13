import { test, expect } from '../fixtures.mjs';
import { choose } from '../helpers/vuetify.mjs';
import { ensureSidebar } from '../helpers/groups.mjs';

test('updates the catch-up email schedule from the user menu', async ({ page, flash }) => {
  await page.goto('/dev/setup_group')
  await ensureSidebar(page)
  await page.locator('.sidebar__user-dropdown').click()
  await page.locator('.user-dropdown__list-item-button--email-settings').click()
  await choose(page, '.email-settings-page__digest-card', 'Monday')
  await page.locator('.email-settings-page__update-button').click()
  await expect(flash).toContainText('Email settings updated')
});

test('hides push settings when no device is registered', async ({ page }) => {
  await page.goto('/dev/setup_manual_oatmilk_email_settings')
  await expect(page.locator('.email-settings-page__push-status-loaded')).toBeAttached()
  await expect(page.locator('.email-settings-page__push-column')).toHaveCount(0)
  await expect(page.locator('.email-settings-page__group-notifications-card')).not.toContainText('email and push')
});

test('unsubscribes from an unopened thread and updates catch-up schedule via email link', async ({ page }) => {
  await page.goto('/dev/setup_unopened_thread_unsubscribe')

  const quietRadio = page.locator('.notification-settings-form input[name="volume_email"][value="quiet"]')
  const saveVolume = page.locator('.notification-settings-form input[type="submit"]')
  const flashNotice = page.locator('.flash-notice')

  await quietRadio.check()
  const [volumeRequest] = await Promise.all([
    page.waitForRequest(req => req.url().includes('/email_actions/set_discussion_volume') && req.method() === 'POST'),
    saveVolume.click(),
  ])
  expect(volumeRequest.headers()['origin']).toBe(new URL(page.url()).origin)
  await expect(flashNotice).toContainText('Notification settings updated')
  await expect(quietRadio).toBeChecked()

  await page.locator('.apply-to-group input[name="apply_to_group"]').check()
  await saveVolume.click()
  await expect(flashNotice).toContainText('Notification settings updated')
  await expect(quietRadio).toBeChecked()

  const catchUpSelect = page.locator('.email-action-form select[name="email_catch_up_day"]')
  await catchUpSelect.selectOption('never')
  const [catchUpRequest] = await Promise.all([
    page.waitForRequest(req => req.url().includes('/email_actions/set_catch_up') && req.method() === 'POST'),
    page.locator('.email-action-form input[type="submit"]').click(),
  ])
  expect(catchUpRequest.headers()['origin']).toBe(new URL(page.url()).origin)
  await expect(flashNotice).toContainText('Catch-up email settings updated')
  await expect(catchUpSelect).toHaveValue('never')
});

test('stops catch-up emails from the standalone catch-up unsubscribe link', async ({ page }) => {
  await page.goto('/dev/setup_email_catch_up_unsubscribe')

  const catchUpSelect = page.locator('.email-action-form select[name="email_catch_up_day"]')
  await catchUpSelect.selectOption('never')
  const [catchUpRequest] = await Promise.all([
    page.waitForRequest(req => req.url().includes('/email_actions/set_catch_up') && req.method() === 'POST'),
    page.locator('.email-action-form input[type="submit"]').click(),
  ])
  expect(catchUpRequest.headers()['origin']).toBe(new URL(page.url()).origin)

  await expect(page.locator('.flash-notice')).toContainText('Catch-up email settings updated')
  await expect(catchUpSelect).toHaveValue('never')
});
