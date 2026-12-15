import { test, expect, expectLabel } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';

const spotlight = selector => ({ selector, padding: 12, radius: 12, opacity: 0.4, outlineWidth: 0 });

test('group_calendar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=calendar');
  await expect(page.locator('.group-cards__calendar')).toHaveClass(/group-cards__card--active/);
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  await expect(page.locator('.group-calendar-panel')).toContainText('Monthly cooperative assembly');
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/calendar/group_calendar',
    ['.group-page__name', '.group-cards', '.group-calendar-panel'],
    { width: 1280, height: 1100, padding: 16 }
  );
});

test('group_calendar_year', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=calendar');
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  await page.locator('.group-calendar-view-toggle button', { hasText: 'Year' }).click();
  await expect(page.locator('.group-calendar-year__month')).toHaveCount(12);
  await expect(page.locator('.group-calendar-year__dot').first()).toBeVisible();
  await screenshot.captureElement('groups/calendar/group_calendar_year', '.group-calendar-panel', {
    width: 1280,
    height: 1200
  });
});

test('group_calendar_subscribe', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1280, height: 900 });
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=calendar');
  await expect(page.locator('.group-calendar-menu-btn')).toBeVisible();
  await page.locator('.group-calendar-menu-btn').click();
  await page.locator('.v-overlay--active .group-calendar-subscribe').click();
  await expect(page.locator('.group-calendar-subscription .group-calendar-link input')).toHaveValue(/\/calendar\/group\.ics\?token=/);
  await screenshot.captureElement('groups/calendar/group_calendar_subscribe', '.group-calendar-subscription', {
    width: 1280,
    height: 900
  });
});

test('group_calendar_external', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1280, height: 900 });
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=calendar');
  await expect(page.locator('.group-calendar-menu-btn')).toBeVisible();
  await page.locator('.group-calendar-menu-btn').click();
  await page.locator('.v-overlay--active .group-calendar-external-btn').click();
  await expect(page.locator('.group-calendar-external-dialog')).toContainText("Local farmers' markets");
  await screenshot.captureElement('groups/calendar/group_calendar_external', '.group-calendar-external-dialog', {
    width: 1280,
    height: 900
  });
});

test('dashboard_calendar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=dashboard');
  await expect(page.locator('.dashboard-cards__calendar')).toHaveClass(/dashboard-cards__card--active/);
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  await expect(page.locator('.group-calendar-panel')).toContainText('Bottle washer supplier demo');
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/calendar/dashboard_calendar',
    ['.dashboard-cards', '.group-calendar-panel'],
    { width: 1280, height: 1000, padding: 16 }
  );
});

test('event_attendance', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=event');
  await expectLabel(page.locator('.poll-event-details'), 'Roastery meeting room');
  await expect(page.locator('.poll-common-vote-form__button')).toHaveCount(3);
  await expect(page.locator('.poll-event-attendance__group--agree .v-avatar')).toHaveCount(4);
  await expect(page.locator('.poll-event-attendance__no-response')).toContainText('No response');
  await page.waitForFunction(() => (
    Array.from(document.querySelectorAll('.poll-event-attendance img')).every(img => img.complete && img.naturalWidth > 0)
  ));
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'polls/events/event_attendance',
    ['.context-panel__heading', '.poll-event-details', '.poll-event-attendance', 'form.poll-common-vote-form'],
    { width: 1100, height: 2200, padding: 24 }
  );
});

test('event_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=calendar');
  await expect(page.locator('.group-calendar-create-event')).toBeVisible();
  await page.locator('.group-calendar-create-event').click();
  await expect(page.locator('.poll-event-fields')).toBeVisible();
  await page.locator('.poll-common-form-fields__title input').fill('Quarterly cooperative review');
  await page.locator('.poll-event-location input').fill('Roastery meeting room & https://meet.example.com/oatmilk-review');
  await editor(page.locator('.poll-common-form')).fill('Review returnable bottle metrics from our three partner cafes and confirm the spring delivery schedule.');
  await screenshot.captureElement('polls/events/event_form', '.poll-common-form', {
    width: 1100,
    height: 1400
  });
});

test('group_features', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_oatmilk_calendar?view=features');
  await expect(page.locator('.group-settings-panel__features')).toBeVisible();
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/settings/group_features',
    ['.group-page__name', '.group-cards', '.group-settings-panel__features'],
    { width: 1280, height: 900, padding: 16, spotlight: spotlight('.group-settings-panel__features') }
  );
});
