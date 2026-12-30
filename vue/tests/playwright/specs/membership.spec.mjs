import { test, expect } from '../fixtures.mjs';
import { member, memberAction, openMembers } from '../helpers/members.mjs';

test.describe('as a group admin', () => {
  test('opens Actions mode with disabled actions and enables them on selection', async ({ page }) => {
    await page.goto('/dev/setup_group');
    await openMembers(page);

    const actionsButton = page.locator('.members-panel__select-toggle');
    await expect(actionsButton).toContainText('Actions');

    // Hovering a member's avatar reveals its checkbox without showing it on general row hover.
    const emilio = member(page, 'Emilio Estevez');
    await emilio.locator('.v-list-item-title').hover();
    await expect(emilio.locator('.members-panel__hover-check')).toBeHidden();
    await emilio.locator('.members-panel__prepend').hover();
    await expect(emilio.locator('.members-panel__hover-check')).toBeVisible();

    await actionsButton.click();
    const bar = page.locator('.member-batch-bar');
    await expect(bar).toBeVisible();
    await expect(bar.locator('.member-batch-bar__count')).toContainText('0 selected');
    await expect(bar.locator('.member-batch-bar__role')).toBeDisabled();
    await expect(bar.locator('.member-batch-bar__remove')).toBeDisabled();
    await expect(bar.locator('.member-batch-bar__more')).toBeDisabled();
    await expect(bar.locator('.members-panel__edit-weights')).toBeEnabled();

    await emilio.click();
    await expect(bar.locator('.member-batch-bar__count')).toContainText('1 selected');
    await expect(bar.locator('.member-batch-bar__role')).toBeEnabled();
    await expect(bar.locator('.member-batch-bar__set-title')).toBeEnabled();
    await expect(bar.locator('.member-batch-bar__make-delegate')).toBeEnabled();
    await expect(bar.locator('.member-batch-bar__remove')).toBeEnabled();
    await expect(bar.locator('.member-batch-bar__more')).toHaveCount(0);
    await expect(bar.locator('.members-panel__edit-weights')).toHaveCount(0);
  });

  test('removes a member', async ({ page, flash }) => {
    await page.goto('/dev/setup_group');
    await openMembers(page);
    await memberAction(page, 'Emilio Estevez', 'remove');
    await expect(page.locator('.confirm-modal')).toContainText('Remove 1 member');
    await page.locator('.confirm-modal__submit').click();
    await expect(flash).toContainText('Removed 1 member');
    await expect(member(page, 'Emilio Estevez')).toHaveCount(0);
  });

  test('sets a member\'s title', async ({ page, flash }) => {
    await page.goto('/dev/setup_group');
    await openMembers(page);
    await memberAction(page, 'Emilio Estevez', 'set-title');
    await page.locator('.membership-form__title-input input').fill('Suzerain');
    await page.locator('.membership-form__submit').click();
    await expect(flash).toContainText('Updated title for 1 member');
    await expect(member(page, 'Emilio Estevez')).toContainText('Suzerain');
  });

  test('changes another admin\'s role to member', async ({ page, flash }) => {
    await page.goto('/dev/setup_group_with_multiple_coordinators');
    await openMembers(page);
    await memberAction(page, 'Emilio Estevez', 'role--member');
    await expect(flash).toContainText('Updated role for 1 member');
  });

  test('assigns a moderator role and filters moderators', async ({ page, flash }) => {
    await page.goto('/dev/setup_group');
    await openMembers(page);
    await expect(page.locator('.members-panel__help')).toHaveAttribute('href', /user_manual\/groups\/member_management/);
    await memberAction(page, 'Emilio Estevez', 'role--moderator');
    await expect(flash).toContainText('Updated role for 1 member');
    await expect(member(page, 'Emilio Estevez')).toContainText('Moderator');

    await page.locator('.members-panel__filters').click();
    await page.locator('.members-panel__filters-moderators').click();
    await expect(member(page, 'Emilio Estevez')).toBeVisible();
  });

  test('edits vote weights', async ({ page, flash }) => {
    await page.goto('/dev/setup_group_with_vote_weights');
    await openMembers(page);
    await expect(page.locator('.members-panel__edit-weights')).toHaveCount(0);
    await page.locator('.members-panel__select-toggle').click();
    await page.locator('.members-panel__edit-weights').click();
    const rows = page.locator('.members-panel__member');
    const emilio = rows.filter({ hasText: 'emilio@example.com' });
    const weight = emilio.locator('.members-panel__weight-input input');
    await expect(rows).toHaveCount(3);
    for (const text of ['Emilio', 'Treasurer', 'Delegate']) { await expect(emilio).toContainText(text); }

    await weight.fill('2.5');
    await page.locator('.members-panel__weights-save').click();
    await expect(flash).toContainText('Vote weights updated');
    await page.reload();
    await expect(weight).toHaveValue('2.5');

    await page.locator('.members-panel__weights-set-all').click();
    await expect(page.locator('.members-panel__reset-weights-note')).toContainText('everyone in');
    await page.locator('.members-panel__reset-weight-input input').fill('0.75');
    await page.locator('.members-panel__reset-weight-save').click();
    await expect(flash).toContainText('Vote weights updated');
    await page.reload();
    await expect(weight).toHaveValue('0.75');

    await page.locator('.members-panel__search-button').click();
    await page.locator('.members-panel__search-input input').fill('emilio');
    await expect(rows).toHaveCount(1);
    await expect(emilio).toBeVisible();

    await page.locator('.members-panel__weights-cancel').click();
    await expect(emilio.locator('.members-panel__weight-chip')).toContainText('Vote weight 0.75');
  });
});

test.describe('as a member', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/dev/setup_group_as_member');
    await openMembers(page);
  });

  test('cannot invite people by default', async ({ page }) => {
    await expect(member(page, 'Jennifer Grey')).toBeVisible();
    await expect(page.locator('.membership-card__invite')).toHaveCount(0);
  });

  test('cannot make themselves an admin', async ({ page }) => {
    await member(page, 'Jennifer Grey').locator('.members-panel__prepend').click();
    await expect(page.locator('.member-batch-bar')).toBeVisible();
    await expect(page.locator('.member-batch-bar__role')).toHaveCount(0);
  });
});
