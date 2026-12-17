import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';

test('group_calendar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_calendar?view=calendar');
  await expect(page.locator('.group-cards__calendar')).toHaveClass(/group-cards__card--active/);
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  await expect(page.locator('.group-calendar-panel')).toContainText(content.calendar.events.committee_meeting.title);
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/calendar/group_calendar',
    ['.group-page__name', '.group-cards', '.group-calendar-panel'],
    { width: 1280, height: 1450, padding: 16 }
  );
});

test('group_calendar_year', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_calendar?view=calendar');
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  // Select the Year view button (Month / Year / Upcoming)
  await page.locator('.group-calendar-view-toggle button').nth(1).click();
  await expect(page.locator('.group-calendar-year__month')).toHaveCount(12);
  await expect(page.locator('.group-calendar-year__dot').first()).toBeVisible();
  await screenshot.captureElement('groups/calendar/group_calendar_year', '.group-calendar-panel', {
    width: 1280,
    height: 1200
  });
});

test('group_calendar_subscribe', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1280, height: 900 });
  await page.goto('/dev/setup_manual_all_hands_calendar?view=calendar');
  await page.locator('.group-calendar-menu-btn').click();
  await page.locator('.v-overlay--active .group-calendar-subscribe').click();
  const input = page.locator('.group-calendar-subscription .group-calendar-link input');
  await expect(input).toHaveValue(/\/calendar\/group\.ics\?token=/);
  // Rewrite localhost URL to production loomio.com URL for the manual.
  await input.evaluate((el, url) => {
    el.value = url;
    el.setAttribute('value', url);
  }, content.meta.calendar_subscribe_url);
  await screenshot.captureElement('groups/calendar/group_calendar_subscribe', '.group-calendar-subscription', {
    width: 1280,
    height: 900
  });
});

test('group_calendar_external', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1280, height: 900 });
  await page.goto('/dev/setup_manual_all_hands_calendar?view=calendar');
  await page.locator('.group-calendar-menu-btn').click();
  await page.locator('.v-overlay--active .group-calendar-external-btn').click();
  await expect(page.locator('.group-calendar-external-dialog')).toContainText(content.calendar.external_calendar.name);
  await screenshot.captureElement('groups/calendar/group_calendar_external', '.group-calendar-external-dialog', {
    width: 1280,
    height: 900
  });
});

test('dashboard_calendar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_calendar?view=dashboard');
  await expect(page.locator('.dashboard-cards__calendar')).toHaveClass(/dashboard-cards__card--active/);
  await expect(page.locator('.group-calendar-panel .group-calendar-month')).toBeVisible();
  await expect(page.locator('.group-calendar-panel')).toContainText(content.calendar.events.subgroup_rib_check.title);
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'groups/calendar/dashboard_calendar',
    ['.dashboard-cards', '.group-calendar-panel'],
    { width: 1280, height: 1000, padding: 16 }
  );
});

test('event_attendance', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_calendar?view=event');
  await expect(page.locator('.poll-event-details')).toBeVisible();
  await expect(page.locator('.poll-common-vote-form__button')).toHaveCount(3);
  await expect(page.locator('.poll-event-attendance__group--agree .v-avatar').first()).toBeVisible();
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
  await page.goto('/dev/setup_manual_all_hands_calendar?view=calendar');
  await page.locator('.group-calendar-create-event').click();
  await expect(page.locator('.poll-event-fields')).toBeVisible();
  await page.locator('.poll-common-form-fields__title input').fill(content.playwright_inputs.event_form_title);
  await page.locator('.poll-event-location input').fill(content.playwright_inputs.event_form_location);
  await editor(page.locator('.poll-common-form')).fill(content.playwright_inputs.event_form_details);
  await screenshot.captureElement('polls/events/event_form', '.poll-common-form', {
    width: 1100,
    height: 1400
  });
});

test('participation_report_graph', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_participation_report');
  await expectLabel(page.locator('.report-page'), 'Participation report');
  await expect(page.locator('.report-activity-chart')).toBeVisible();
  await screenshot.captureRegion(
    'groups/participation_report/group_participation_report_graph',
    ['.report-page > h1', '.report-activity-chart'],
    { padding: 12, width: 1100, height: 1300 }
  );
});

test('participation_report_tags', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_participation_report');
  await expect(page.locator('.report-tags-per-interval')).toContainText(content.base.tags.regatta_funding);
  await screenshot.captureElement(
    'groups/participation_report/group_participation_report_tags',
    '.report-tags-per-interval',
    { width: 1100, height: 1100 }
  );
});

test('participation_report_users_and_voting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_participation_report');
  await page.locator('.report-actions-per-user__delegates-only input').check();
  await expect(page.locator('.report-actions-per-user')).toContainText(content.base.people.jo.name);
  await screenshot.captureElement(
    'groups/participation_report/group_participation_report_actions_per_user',
    '.report-actions-per-user',
    { width: 1100, height: 1000 }
  );
  await expectLabel(page.locator('.report-voting-record'), 'Votes issued');
  await screenshot.captureElement(
    'groups/participation_report/group_participation_report_voting_record',
    '.report-voting-record',
    { width: 1100, height: 1000 }
  );
});
