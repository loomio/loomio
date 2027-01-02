import { test, expect } from '../fixtures.mjs';

test('group admin can edit a default template, cancel without mutating it, save a custom copy, and edit the saved copy', async ({ page }) => {
  await page.goto('/dev/setup_group');
  await page.locator('.group-page-polls-tab').click();
  await page.locator('.polls-panel__new-poll-button').click();
  await expect(page).toHaveURL(/\/p\/new\?group_id=\d+/);

  // Open Edit template on the default Proposal template and cancel after typing.
  const proposalRow = page.locator('.decision-tools-card__template--proposal');
  await proposalRow.locator('.action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--edit_default_template').click();

  const form = page.locator('.poll-template-form');
  await expect(form).toBeVisible();
  await form.locator('.poll-template-form-fields__process-name input').fill('Unsaved Draft Name');
  await form.locator('.back-button').click();

  // Canceling must not mutate the live default template in the chooser.
  await expect(page.locator('.decision-tools-card__template--proposal')).toContainText('Proposal');
  await expect(page.locator('.decision-tools-card__poll-type', { hasText: 'Unsaved Draft Name' })).toHaveCount(0);

  // Open Edit template again, customize it, and save.
  await page.locator('.decision-tools-card__template--proposal .action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--edit_default_template').click();
  await expect(form).toBeVisible();
  await form.locator('.poll-template-form-fields__process-name input').fill('Board Delegates Proposal');
  await form.locator('.poll-template-form__submit').click();
  await expect(form).toHaveCount(0);

  // Only one Board Delegates Proposal row appears, and clicking Edit template opens the editor for it.
  const customRow = page.locator('.decision-tools-card__poll-type', { hasText: 'Board Delegates Proposal' });
  await expect(customRow).toHaveCount(1);
  await customRow.locator('.action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--edit_template').click();

  await expect(page).toHaveURL(/\/poll_templates\/\d+\/edit\?return_to=/);
  await expect(form).toBeVisible();
  await expect(form.locator('.poll-template-form-fields__process-name input')).toHaveValue('Board Delegates Proposal');

  // Reloading the edit URL directly loads the form and saving returns cleanly.
  await page.reload();
  await expect(form).toBeVisible();
  await form.locator('.poll-template-form-fields__process-name input').fill('Board Delegates Motion');
  await form.locator('.poll-template-form__submit').click();
  await expect(form).toHaveCount(0);
  await expect(page.locator('.decision-tools-card__poll-type', { hasText: 'Board Delegates Motion' })).toHaveCount(1);
});

test('editing a default template from a thread preserves return_to query parameters', async ({ page }) => {
  await page.goto('/dev/setup_discussion');
  const threadUrl = page.url().split('?')[0].split('#')[0];
  await page.goto(`${threadUrl}?foo=1&current_action=add-poll`);

  const proposalRow = page.locator('.decision-tools-card__template--proposal');
  await expect(proposalRow).toBeVisible();
  await proposalRow.locator('.action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--edit_default_template').click();

  await expect(page).toHaveURL(/\/poll_templates\/new\?/);
  const form = page.locator('.poll-template-form');
  await expect(form).toBeVisible();

  await form.locator('.back-button').click();
  await expect(page).toHaveURL(/\?foo=1&current_action=add-poll$/);
});
