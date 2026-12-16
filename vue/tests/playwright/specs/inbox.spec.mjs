import { test, expect } from '../fixtures.mjs';

test('redirects /inbox to /dashboard?unread=1 and shows unread recent threads', async ({ page }) => {
  await page.goto('/dev/setup_inbox');
  await expect(page).toHaveURL(/\/dashboard\?unread=1$/);
  await expect(page.locator('.discussions-panel__unread-toggle')).toHaveAttribute('aria-pressed', 'true');
  const threads = page.locator('.discussions-panel__list');
  await expect(threads).toContainText('Pinned discussion');
  await expect(threads).toContainText('Recent discussion');
  await expect(threads).not.toContainText('Muted discussion');
  await expect(threads).not.toContainText('Old discussion');
});
