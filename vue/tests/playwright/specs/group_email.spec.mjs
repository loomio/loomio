import { test, expect } from '../fixtures.mjs';

test('approving a held email assigns its sender and releases it', async ({ page }) => {
  await page.goto('/dev/setup_manual_oatmilk_unreleased_email');
  await expect(page).toHaveURL(/\/settings\/email$/);
  const pending = page.locator('.group-emails-panel');
  await expect(pending).toContainText('Returnable bottle collection proposal');

  await page.locator('.group-emails-panel__email').first().click();
  await page.locator('.email-batch-bar__approve').click();
  const modal = page.locator('.member-email-alias-modal');
  await modal.locator('.member-email-alias-modal__search input').fill('Jamie');
  await modal.locator('.member-email-alias-modal__user', { hasText: 'Jamie Chen' }).click();
  await modal.locator('.member-email-alias-modal__confirm').click();
  await expect(modal).toBeHidden();
  await expect(pending).not.toContainText('Returnable bottle collection proposal');

  await page.reload();
  await expect(pending).toBeVisible();
  await expect(pending).not.toContainText('Returnable bottle collection proposal');
});

test('group admin opens Start threads by email from settings and via handle URL', async ({ page }) => {
  await page.goto('/dev/setup_group_with_handle');
  await page.locator('.group-cards__settings').click();
  const emailBtn = page.locator('.group-settings-panel .action-dock__button--email_group');
  await expect(emailBtn).toContainText('Start threads by email');
  await emailBtn.click();

  await expect(page).toHaveURL(/\/settings\/email$/);
  await expect(page.locator('.group-emails-panel__address-input input')).toHaveValue(/^ghostbusters@/);
  await expect(page.locator('.group-emails-panel__help-btn')).toHaveAttribute('href', /user_manual\/groups\/email/);
  await expect(page.locator('.group-emails-panel__profile-link')).toBeVisible();
  await expect(page.locator('.group-emails-panel')).toContainText('Unreleased emails');

  await page.goto('/ghostbusters/settings/email');
  await expect(page.locator('.group-emails-panel__address-input input')).toHaveValue(/^ghostbusters@/);
  await expect(page.locator('.group-emails-panel')).toContainText('Unreleased emails');
});
