import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';
import { voteOption } from '../helpers/polls.mjs';

const spotlight = (selector, padding = 14, radius = 14) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

async function enterSliders(page, optionSelector, scores) {
  const options = page.locator(optionSelector);
  for (let i = 0; i < scores.length; i++) {
    const thumb = options.nth(i).locator('.v-slider [role="slider"]');
    await thumb.press('Home');
    const min = Number(await thumb.getAttribute('aria-valuemin'));
    for (let s = min; s < scores[i]; s++) { await thumb.press('ArrowRight'); }
    await expect(thumb).toHaveAttribute('aria-valuenow', String(scores[i]));
  }
}

// --- 4.8 Choose ---

test('choose_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=poll&mode=form');
  await expect(page.locator('.poll-common-form')).toBeVisible();
  await screenshot.captureElement('polls/choose/form', '.poll-common-form', { width: 1100, height: 2200 });
});

test('choose_voting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=poll&mode=vote');
  const opts = content.manual_polls.choose.options;
  await voteOption(page, opts[0].name).locator('label').click();
  await voteOption(page, opts[1].name).locator('label').click();
  await editor(page.locator('.poll-common-vote-form__reason')).fill(content.manual_polls.choose.votes[0].reason);
  await screenshot.captureRegion('polls/choose/voting', [
    '.poll-common-action-panel h3',
    '.poll-common-vote-form',
    '.poll-common-form-actions'
  ], { width: 1100, height: 2200, padding: 16 });
});

test('choose_results', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=poll&mode=results');
  await expect(page.locator('.poll-common-chart-panel')).toBeVisible();
  await screenshot.captureRegion('polls/choose/results', [
    '.context-panel__heading',
    '.poll-common-chart-panel'
  ], { width: 1100, height: 2200, padding: 16 });
});

// --- 4.9 Score ---

test('score_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=score&mode=form');
  await expect(page.locator('.poll-common-form')).toBeVisible();
  await screenshot.captureElement('polls/score/form', '.poll-common-form', { width: 1100, height: 2200 });
});

test('score_voting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=score&mode=vote');
  await enterSliders(page, '.poll-score-vote-form__option', content.manual_polls.score.votes[0].scores);
  await editor(page.locator('.poll-score-vote-form .poll-common-vote-form__reason')).fill(content.manual_polls.score.votes[0].reason);
  await screenshot.captureRegion('polls/score/voting', [
    '.poll-common-action-panel h3',
    '.poll-score-vote-form',
    '.poll-score-vote-form .poll-common-form-actions'
  ], { width: 1100, height: 2200, padding: 16 });
});

test('score_results', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=score&mode=results');
  await expect(page.locator('.poll-common-chart-panel')).toBeVisible();
  await screenshot.captureRegion('polls/score/results', [
    '.context-panel__heading',
    '.poll-common-chart-panel'
  ], { width: 1100, height: 2200, padding: 16 });
});

// --- 4.10 Allocate (Dot Vote — P5) ---

test('allocate_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=dot_vote&mode=form');
  await expect(page.locator('.poll-common-form')).toBeVisible();
  await screenshot.captureElement('polls/allocate/form', '.poll-common-form', { width: 1100, height: 2400 });
});

test('allocate_voting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=dot_vote&mode=vote');
  // Distribute Jo's 6 points across the 5 fleet priorities (3 Youth scholarships + 3 Rescue RIB)
  await enterSliders(page, '.poll-dot-vote-vote-form__option', [0, 0, 3, 3, 0]);
  await editor(page.locator('.poll-dot-vote-vote-form .poll-common-vote-form__reason')).fill(content.base.polls.equipment_dot_vote.votes[0].reason);
  await screenshot.captureRegion('polls/allocate/voting', [
    '.poll-common-action-panel h3',
    '.poll-dot-vote-vote-form',
    '.poll-dot-vote-vote-form .poll-common-form-actions'
  ], { width: 1100, height: 2400, padding: 16 });
});

test('allocate_results', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=dot_vote&mode=results');
  await expect(page.locator('.poll-common-chart-panel')).toBeVisible();
  await screenshot.captureRegion('polls/allocate/results', [
    '.poll-common-card__title',
    '.poll-common-chart-panel'
  ], { width: 1100, height: 2400, padding: 16 });
});

// --- 4.11 Rank ---

test('rank_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=ranked_choice&mode=form');
  await expect(page.locator('.poll-common-form')).toBeVisible();
  await screenshot.captureElement('polls/rank/form', '.poll-common-form', { width: 1100, height: 2200 });
});

test('rank_voting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=ranked_choice&mode=vote');
  await editor(page.locator('.poll-ranked-choice-vote-form .poll-common-vote-form__reason')).fill(content.manual_polls.rank.votes[0].reason);
  await screenshot.captureRegion('polls/rank/voting', [
    '.poll-common-action-panel h3',
    '.poll-ranked-choice-vote-form',
    '.poll-ranked-choice-vote-form .poll-common-form-actions'
  ], { width: 1100, height: 2200, padding: 16 });
});

test('rank_results', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_type?poll_type=ranked_choice&mode=results');
  await expect(page.locator('.poll-common-chart-panel')).toBeVisible();
  await screenshot.captureRegion('polls/rank/results', [
    '.context-panel__heading',
    '.poll-common-chart-panel'
  ], { width: 1100, height: 2200, padding: 16 });
});

// --- 4.12 Time poll ---

test('time_poll_options', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_time_poll?mode=form');
  await expect(page.locator('.poll-common-form')).toBeVisible();
  await screenshot.captureElement('polls/meeting_polls/timepoll_options', '.poll-common-form', {
    width: 1100,
    height: 1800
  });
});

test('time_poll_vote', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_time_poll?mode=vote');
  await expect(page.locator('.poll-meeting-vote-form')).toBeVisible();
  await screenshot.captureRegion('polls/meeting_polls/timepoll_vote', [
    '.poll-created .poll-common-chart-panel',
    '.poll-meeting-vote-form'
  ], { padding: 12, width: 1200, height: 1500 });
});

test('time_poll_outcome', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_time_poll?mode=closed');
  await page.locator('.poll-common-set-outcome-panel__submit').click();
  const form = page.locator('.poll-common-outcome-form');
  await editor(form.locator('.poll-common-outcome-form__statement')).fill(content.manual_polls.time_poll.outcome_statement);
  await form.locator('.poll-common-calendar-invite__summary input').fill(content.manual_polls.time_poll.meeting_name);
  await form.locator('.poll-common-calendar-invite__location input').fill(content.manual_polls.time_poll.meeting_location);
  await screenshot.captureElement('polls/meeting_polls/timepoll_outcome', '.poll-common-outcome-form', {
    width: 1200,
    height: 1300
  });
});

test('time_poll_calendar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_time_poll?mode=outcome');
  await expect(page.locator('.poll-common-outcome-panel')).toBeVisible();
  await screenshot.captureElement('polls/meeting_polls/timepoll_calendar', '.poll-common-outcome-panel', {
    width: 1100,
    height: 1000
  });
});

// --- 4.14 STV Elections (P1) ---

test('stv_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_stv?mode=form');
  await expect(page.locator('.poll-common-form')).toBeVisible();
  await screenshot.captureElement('polls/stv/form', '.poll-common-form', { width: 1100, height: 2600 });
});

test('stv_vote_in_progress', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_stv?mode=vote');
  const topThree = [
    content.base.polls.committee_stv_election.options[0],
    content.base.polls.committee_stv_election.options[2],
    content.base.polls.committee_stv_election.options[4]
  ];
  await page.locator('.poll-stv-vote-form').evaluate((form, names) => {
    const divider = form.querySelector('.poll-stv-vote-form__divider');
    const list = divider.parentElement;
    names.forEach((name, index) => {
      const option = Array.from(form.querySelectorAll('.poll-stv-vote-form__option'))
        .find(el => el.textContent.includes(name));
      if (!option) return;
      option.classList.remove('poll-stv-vote-form__option--unranked');
      const append = option.querySelector('.v-list-item__append');
      if (append) {
        append.innerHTML = `<span class="text-medium-emphasis" style="font-size: 1.2rem"># ${index + 1}</span>`;
      }
      list.insertBefore(option, divider);
    });
    form.scrollIntoView({ block: 'center' });
  }, topThree);
  await screenshot.captureElement('polls/stv/stv-vote-in-progress', '.poll-stv-vote-form', {
    width: 1100,
    height: 1400
  });
});

test('stv_results_summary', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_stv?mode=results');
  await expectLabel(page.locator('.poll-stv-chart-panel'), 'Scottish STV');
  await screenshot.captureElement('polls/stv/stv-results-summary', '.poll-stv-chart-panel', {
    width: 1200,
    height: 1000
  });
});

test('stv_round_details', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_stv?mode=results');
  const chart = page.locator('.poll-stv-chart-panel');
  await chart.locator('.v-expansion-panel-title').click();
  await expect(chart.locator('.v-expansion-panel-text')).toBeVisible();
  await screenshot.captureElement('polls/stv/stv-results', '.poll-stv-chart-panel', {
    width: 1400,
    height: 1400
  });
});

// --- 4.21 Anonymous voting (NEW — P1 as anonymous STV) ---

test('anonymous_setting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_anonymous_stv?mode=setting');
  await page.locator('.poll-common-form__more-settings').click();
  await expect(page.locator('.poll-settings-anonymous')).toBeVisible();
  await screenshot.captureRegion(
    'polls/anonymous_voting/anonymous_setting',
    ['.poll-common-form__more-settings', '.poll-settings-anonymous'],
    {
      width: 1100,
      height: 1500,
      padding: 20,
      scrollSelector: '.poll-settings-anonymous',
      spotlight: spotlight(['.poll-common-form__anonymous-voting-title', '.poll-settings-anonymous'])
    }
  );
});

test('anonymous_vote_recorded', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_anonymous_stv?mode=recorded');
  await expect(page.locator('.poll-common-action-panel__anonymous-message')).toBeVisible();
  await screenshot.captureRegion(
    'polls/anonymous_voting/anonymous_vote_recorded',
    ['.context-panel__heading', '.poll-common-action-panel'],
    { width: 1100, height: 1500, padding: 20, scrollSelector: '.context-panel__heading' }
  );
});

test('anonymous_view_votes', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_anonymous_stv?mode=closed');
  await page.locator('.action-dock__button--view_votes').click();
  await expect(page.locator('.poll-common-votes-panel tbody tr').first()).toBeVisible();
  await screenshot.captureElement('polls/anonymous_voting/anonymous_view_votes', '.poll-common-votes-panel', {
    width: 1100,
    height: 1200
  });
});
