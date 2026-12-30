# Test instructions

## Running Tests

**Run Rails tests outside any restricted filesystem sandbox on the first attempt.** The local PostgreSQL test database is unreachable from inside a sandbox, so avoid a predictable connection failure before running with database access enabled.

**Worktree test databases:** Linked worktrees derive their own database name through `TestDatabaseUrl` (set up with `bin/worktree-setup`) unless `DATABASE_URL` or `TEST_DATABASE_URL` overrides it.

**Documentation tool tests:** Run `bundle exec ruby -Itest -e 'Dir["test/docs/*_test.rb"].sort.each { |file| require_relative file }'` and `node --test test/docs/screenshot_fallback_test.cjs` when changing help-site tooling under `docs/help/`.

**Do not add tests that only restate documented Rails behaviour.** These tests do not establish the correctness of Loomio's application behaviour. Test the Loomio-specific invariant, integration, or user-visible outcome instead.

**Never run Rails tests and E2E tests in parallel.** Both use the `loomio_test` database (via `RAILS_ENV=test`) and will corrupt each other's data if run concurrently. Run one suite at a time.

For database migrations, prioritize focused regression tests and realistic-data rehearsals of query plans, concurrent reads and writes, transaction rollback, and restart behavior.

## Running E2E Tests

E2E tests use Playwright and headless Chromium against a local Rails server.

**Don't run the full E2E suite locally.** It takes too long to be worth it. Run single specs locally when they help. For the full suite, push the branch, open a pull request, and let GitHub Actions run it. Check on the run with `gh pr checks` and move on to the next task while it runs.

### Prerequisites
- Install the browser once with `(cd vue && npx playwright install chromium)`.
- If you get schema related errors it might help to run `dropdb loomio_test; RAILS_ENV=test rake db:setup`

### Using `bin/e2e`

```bash
bin/e2e                                  # run all specs
bin/e2e notifications                    # run spec files whose path matches "notifications"
bin/e2e poll -g "can_vote_on_a_proposal" # run tests whose title matches
bin/e2e --headed poll                    # watch the browser
bin/e2e --skip-build poll                # reuse the existing Vue build
```

The script handles: Vue build, db:prepare, starting and stopping the Rails server (which also serves collaborative editing), and running Playwright. Other arguments are passed to `playwright test`.

Always let `bin/e2e` build Vue assets unless you have just built them. Running against freshly built assets avoids stale-client failures.

### How it works

1. Dev scenarios in `app/controllers/dev/` and `app/helpers/dev/` set up test data
2. Specs in `vue/tests/playwright/specs/` drive the browser with plain Playwright: `test('name', async ({ page }) => { await page.goto('/dev/setup_group') })`
3. `page.goto('/dev/scenario_name')` loads the scenario from `http://localhost:3001`
4. The Rails server runs in test mode with `RAILS_ENV=test`

### Writing specs

Write specs with plain Playwright, so each test reads as what a person does and sees.

- **Select elements by CSS class.** Use Loomio's BEM classes, such as `.poll-common-form__submit`, rather than text, roles, or labels. When an element has no suitable class, add a BEM class to the component as a test hook. Match text only where Vuetify internals make a class impractical, such as the options of a select.
- **Avoid Vuetify internals and position.** Do not select by Vuetify implementation classes (`.v-selection-control__wrapper`, `.v-field__input`), DOM position (`:first-child`, `:nth-child`), or element order. To pick one item of a list rendered in a loop, give the repeated element a class and filter by its text: `page.locator('.members-panel .v-list-item', { hasText: 'Emilio Estevez' })`. Do not add per-item classes or ids for this.
- **Make each locator match one element.** Locators are strict. Use a more specific class or a `{ hasText }` filter. Use `.first()` only when any match will do, such as checking that a list shows at least one item.
- **Let Playwright wait.** Actions and web-first assertions wait for their element, so never add pauses, `waitForTimeout`, or a visibility check before acting on the same element. Assert the outcome a person would see, not intermediate states. Pass a `timeout` only when something legitimately takes longer than the 8-second default.
- **Assert with web-first assertions.** Use `await expect(locator).toContainText(...)`, `toHaveCount(0)` for absence, `toBeChecked`, `toHaveValue`, and `toHaveAttribute`. Check layout with `boundingBox()` (see `helpers/layout.mjs`) rather than measuring in `page.evaluate`.
- **Use Playwright APIs, not page scripts.** Click and fill with locators, open other tabs with `page.context().newPage()`, and call dev endpoints with `page.request`. Use `page.evaluate` only for browser state that has no Playwright API, such as a WebSocket probe.
- **Keep it DRY.** Put sequences that several specs repeat in plain functions under `vue/tests/playwright/helpers/`, grouped by area: `accounts.mjs` (sign-up and sign-in), `threads.mjs` (comments and item menus), `polls.mjs`, `groups.mjs`, `members.mjs`, `recipients.mjs`, `editor.mjs` (rich text), `passkeys.mjs`, and `vuetify.mjs` (selects and autocompletes). Give repeated elements a named `const` within a test. Do not wrap the page in a general-purpose helper object.
- **Use the fixtures.** Import `test` and `expect` from `vue/tests/playwright/fixtures.mjs`. Its `page` accepts `window.confirm()` dialogs, and `flash` is the snackbar that reports an action's result: `await expect(flash).toContainText('Comment added')`.
- **Name tests for behaviour.** Titles describe what the user can do or see, such as `'a member can remove their own vote'`.

### Fixing test failures

- **"Timed out waiting for .app-is-booted"**: The dev scenario errored. Check `log/test.log` for the exception (e.g., `NoMethodError`, `Deadlocked`).
- **"Expected substring ... Received string"**: The dev scenario isn't producing the expected data, or the UI changed. Check the scenario in `app/helpers/dev/ninties_movies_helper.rb` or `app/helpers/dev/scenarios_helper.rb`.
- Failed tests keep a trace with DOM snapshots, network requests, and console output. Open the report with `(cd vue && npx playwright show-report tests/playwright/report)`. In CI, download the `playwright-report` artifact and open it the same way.

### Key files

- `bin/e2e` — test runner script
- `vue/playwright.config.mjs` — Playwright configuration
- `vue/tests/playwright/specs/` — test specs
- `vue/tests/playwright/fixtures.mjs` — the `test` fixture
- `vue/tests/playwright/helpers/accounts.mjs` — shared sign-up and sign-in flows
- `app/controllers/dev/` — dev scenario routes
- `app/helpers/dev/ninties_movies_helper.rb` — main scenario data builder
- `app/helpers/dev/scenarios_helper.rb` — additional scenario helpers
