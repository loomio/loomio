import { test, expect } from '../fixtures.mjs';
import { issuePrefilledVoters } from '../helpers/polls.mjs';

test('records event attendance and preserves it on reload', async ({ page }) => {
  await page.goto('/dev/polls/event_calendar');
  await expect(page.locator('.poll-event-details')).toContainText('Town hall');
  await expect(page.locator('.poll-event-attendance')).toBeVisible();
  await expect(page.locator('.poll-event-attendance__no-response')).toContainText('No response');
  await expect(page.locator('.poll-event-attendance__group')).toHaveCount(3);

  await page.locator('.poll-common-vote-form__button', { hasText: 'Going' }).click();
  await page.locator('.poll-common-vote-form__submit').click();

  await expect(page.locator('.poll-common-vote-form')).toHaveCount(0);
  await expect(page.locator('.poll-common-current-vote')).toContainText('Going');
  await expect(page.locator('.poll-event-attendance__group--agree .v-avatar')).toHaveCount(1);

  await page.reload();
  await expect(page.locator('.poll-common-current-vote')).toContainText('Going');
});

test('shows the group calendar, provides a working subscription, and lets members create an event from the calendar', async ({ page }) => {
  await page.goto('/dev/polls/event_calendar?view=calendar&admin=1');
  await expect(page.locator('.group-cards__calendar')).toHaveClass(/group-cards__card--active/);
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();

  await page.locator('.group-calendar-view-toggle button', { hasText: 'Upcoming' }).click();
  await expect(page.locator('.group-calendar-panel')).toContainText('Community gathering');

  await page.locator('.group-calendar-menu-btn').click();
  await page.locator('.v-overlay--active .group-calendar-subscribe').click();
  const linkInput = page.locator('.group-calendar-subscription .group-calendar-link input');
  await expect(linkInput).toHaveValue(/\/calendar\/group\.ics\?token=/);
  const feedUrl = await linkInput.inputValue();
  const feedResponse = await page.request.get(feedUrl);
  expect(feedResponse.status()).toBe(200);
  const feedBody = await feedResponse.text();
  expect(feedBody).toContain('BEGIN:VCALENDAR');
  expect(feedBody).toContain('SUMMARY:Community gathering');
  expect(feedBody).not.toContain('ATTENDEE');
  await page.locator('.group-calendar-subscription button', { hasText: 'Close' }).click();

  await page.locator('.group-calendar-create-event').click();
  await expect(page.locator('.poll-event-fields')).toBeVisible();
  await page.locator('.poll-common-form-fields__title input').fill('Planning workshop');
  await page.locator('.poll-event-location input').fill('Workshop room');
  await page.locator('.poll-common-form__submit').click();

  await expect(page.locator('.poll-common-form__submit')).toHaveCount(0, { timeout: 10000 });
  await issuePrefilledVoters(page);
  await expect(page.locator('.poll-event-details')).toContainText('Workshop room');
  await expect(page.locator('.poll-common-vote-form__button')).toHaveCount(3);
  await expect(page.locator('form.poll-common-vote-form')).toContainText('Going');
  await expect(page.locator('form.poll-common-vote-form')).toContainText('Maybe');
  await expect(page.locator('form.poll-common-vote-form')).toContainText('Not attending');
});

test('shows events across groups on the dashboard calendar', async ({ page }) => {
  await page.goto('/dev/polls/event_calendar?view=calendar');
  await page.goto('/dashboard/calendar');
  await expect(page.locator('.dashboard-cards__calendar')).toHaveClass(/dashboard-cards__card--active/);
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  await expect(page.locator('.group-calendar-create-event')).toBeVisible();
});

test('creates a linked event from a time poll outcome', async ({ page }) => {
  await page.goto('/dev/polls/event_calendar?source=1');
  await page.locator('.action-dock__button--create_event').click();
  await expect(page.locator('.poll-event-fields')).toBeVisible();
  await expect(page.locator('.poll-common-form-fields__title input')).toHaveValue('Community gathering');
  await expect(page.locator('.poll-event-location input')).toHaveValue('Town hall');
  await page.locator('.poll-common-form__submit').click();

  await expect(page.locator('.poll-common-form__submit')).toHaveCount(0, { timeout: 10000 });
  await issuePrefilledVoters(page);
  await expect(page.locator('.poll-event-details')).toContainText('Town hall');
  await expect(page.locator('form.poll-common-vote-form')).toContainText('Going');
});
