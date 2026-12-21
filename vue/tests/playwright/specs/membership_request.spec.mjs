import { test, expect } from '../fixtures.mjs';

test.describe('responding to membership requests', () => {
  // The scenario has three pending requests from random people. Pin the first
  // by its name, because a request moves down the list once answered.
  let requestName;
  let request;

  test.beforeEach(async ({ page }) => {
    await page.goto('/dev/setup_membership_requests');
    await page.locator('.group-page-members-tab').click();
    await page.locator('.group-page__requests-tab').click();
    const text = await page.locator('.membership-request__name').first().innerText();
    requestName = text.split(/\s*</)[0].trim();
    request = page.locator('.membership-request', { hasText: requestName });
  });

  test('approves a request', async ({ page, flash }) => {
    await request.click();
    await page.locator('.request-batch-bar__approve').click();
    await expect(flash).toContainText('Membership request approved');
    await expect(request.locator('.membership-request__response')).toContainText('Approved by Patrick Swayze');
  });

  test('declines a request with a reason', async ({ page, flash }) => {
    await request.click();
    await page.locator('.request-batch-bar__decline').click();
    await expect(page.locator('.membership-request__decline-help')).toContainText('Decline sends your reason to the applicant by email. They can submit a new request.');
    const submit = page.locator('.membership-request__response-submit');
    await expect(submit).toBeDisabled();
    await page.locator('.membership-request__decline-reason-input textarea').fill('Please answer the join prompt');
    await submit.click();
    await expect(flash).toContainText('Membership request declined');
    await expect(request.locator('.membership-request__response')).toContainText('Declined by Patrick Swayze');
    await expect(request.locator('.membership-request__decline-reason')).toContainText('Please answer the join prompt');
  });

  test('ignores a request and supports undo', async ({ page, flash }) => {
    await request.click();
    await page.locator('.request-batch-bar__ignore').click();
    await expect(flash).toContainText('Membership request ignored');
    await expect(request.locator('.membership-request__response')).toContainText('Declined by Patrick Swayze');

    await page.locator('.flash-root__action').click();
    await expect(flash).toContainText('Action undone');
    await expect(page.locator('.requests-panel__card .membership-request', { hasText: requestName })).toBeVisible();
  });
});
