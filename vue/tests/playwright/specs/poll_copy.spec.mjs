import { test, expect } from '../fixtures.mjs';
import { issuePrefilledVoters, openManageVoters } from '../helpers/polls.mjs';

const openingAt = page => page.locator('.poll-common-opening-at-field');
const scheduledNotice = page => page.locator('.poll-common-action-panel__scheduled');

for (const [state, scenario] of [
  ['an open', 'polls/test_poll_scenario?scenario=poll_created&poll_type=proposal'],
  ['a closed', 'polls/test_poll_scenario?scenario=poll_closed&poll_type=proposal'],
  ['a scheduled', 'polls/test_scheduled_poll']
]) {
  test(`copies ${state} proposal and opens voting from Manage voters`, async ({ page }) => {
    await page.goto(`/dev/${scenario}`);
    // The menu now saves templates, but old copy links still work.
    await page.locator('.poll-created .action-menu--btn').click();
    await expect(page.locator('.v-overlay--active .action-dock__button--make_a_copy')).toHaveCount(0);
    const templateHref = await page.locator('.v-overlay--active .action-dock__button--save_as_template').getAttribute('href');
    const pollId = new URL(templateHref, page.url()).searchParams.get('poll_id');
    await page.goto(`/p/new?template_id=${pollId}`);

    await expect(openingAt(page)).toHaveCount(0);
    await page.locator('.poll-common-form-fields__title input').fill(`Copy of ${state} proposal`);
    await page.locator('.poll-common-form__submit').click();
    await issuePrefilledVoters(page);
    await page.reload();

    await expect(page.locator('.context-panel__heading')).toContainText(`Copy of ${state} proposal`);
    await expect(scheduledNotice(page)).toHaveCount(0);
    await expect(page.locator('.poll-common-vote-form__button--agree')).toBeVisible();
    await expect(page.locator('.poll-common-vote-form--preview')).toHaveCount(0);
  });
}

test('opening a scheduled proposal immediately from Open & close', async ({ page }) => {
  await page.goto('/dev/polls/test_scheduled_poll');
  await expect(scheduledNotice(page)).toBeVisible();
  const voters = await openManageVoters(page);
  await expect(voters.locator('.recipients-autocomplete .chip--select-multi')).toBeVisible();
  await voters.locator('.poll-members-form__submit').click();
  await expect(voters.locator('.poll-members-form__list .v-list-item').first()).toBeVisible();
  await voters.locator('.dismiss-modal-button').click();
  await page.locator('.poll-common-action-panel__schedule').click();
  const schedule = page.locator('.poll-schedule-modal');
  await expect(schedule).toBeVisible();
  await schedule.locator('.poll-schedule-modal__open-mode input[value="now"]').check();
  await schedule.locator('.poll-schedule-modal__submit').click();
  await expect(schedule).toHaveCount(0);
  await page.reload();
  await expect(scheduledNotice(page)).toHaveCount(0);
  await expect(page.locator('.poll-common-vote-form__button--agree')).toBeVisible();
  await expect(page.locator('.poll-common-vote-form--preview')).toHaveCount(0);
});
