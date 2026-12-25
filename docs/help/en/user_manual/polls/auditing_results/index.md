<!-- translation-section: introduction -->

# Auditing poll results

<!-- seo-description: How to verify eligible voters, locked vote weights, participation totals, and results for named, anonymous, weighted, and STV polls in Loomio. -->

Loomio gives members and administrators built-in tools to check who was eligible to vote, confirm that issued, cast, and uncast totals add up, and verify published results.

How far an audit can go depends on whether the poll is named or [anonymous](/en/user_manual/polls/anonymous_voting), whether [weighted voting](/en/user_manual/polls/weighted_voting) is enabled, and whether the poll is an [Election (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Auditing tools

Most audits use two places in Loomio—the **Votes** page and the poll's spreadsheet exports—along with two optional exports for pre-vote review and STV elections:

- **The Votes page (`View votes`):** Shows the issued, cast, and not-voted totals (including vote weight totals on weighted polls), lists every eligible voter with who invited them and when they joined, marks anyone added after voting opened (**Added after opening**), and lets you search or filter by **Voted** and **Not voted**.
- **Spreadsheet exports (`XLSX` and `CSV`):** Available from **View votes** or the poll menu after voting closes (or while results are visible on named polls). Each file contains three sections or sheets: **Poll** (settings, opening and closing times, quorum, and issued, cast, and uncast totals), **Options** (the calculated results), and **Votes** (named polls) or **Voters** (closed anonymous polls) so you can check the sums directly in Excel or Google Sheets.
- **Pre-vote voter roll export (`XLSX` and `CSV`):** Available to poll admins in **Manage voters** before a poll closes, so a scrutineer or second administrator can review the eligible voters and configured vote weights before voting begins. It never includes whether anyone has voted or any results.
- **BLT ballot export (Election / STV only):** Available from **View votes** or the poll menu after an STV election closes. Lists grouped candidate rankings without voter identities so anyone can recount the election in an independent STV counting tool.

<!-- translation-section: who-can-audit -->

## Who can audit

Anyone who can view a closed poll's results can open **View votes** and download its **XLSX** or **CSV** export (and **BLT** export for STV elections).

- **Participation status (who voted):** On anonymous polls, whether each person voted (`vote_cast`) is shown only once enough distinct people have participated: at least the poll's quorum (measured in voters), otherwise at least half of eligible voters, and never fewer than three voters.
- **Individual vote weights:** On named weighted polls, everyone who can view the votes sees each voter's weight. On closed anonymous weighted polls, admins and members have the same access to results and audit data: once the participation threshold is reached, every group member, poll voter, and poll admin sees every voter's locked weight so anyone can act as a scrutineer and verify the weighted sums. Below that threshold, each voter sees only their own weight. Visitors who are neither group members nor voters on a public poll see names only.
- **Email addresses:** Shown only to group admins, to distinguish people with the same name.

<!-- translation-section: before-voting-opens -->

## Before voting opens

For formal votes, committees, or annual general meetings, prepare and save the voter roll before voting begins:

1. Create the poll and choose **Save as draft (open later)** or schedule a future opening time in step 3 (**Open & close**).
2. Open **Manage voters** to check the eligible voters and adjust any individual vote weights.
3. Select **Export voter roll (XLSX)** or **Export voter roll (CSV)** to save a copy of the eligible voters and their configured weights before voting starts.
4. Have a scrutineer or second administrator review the exported roll and confirm the total issued vote weight.
5. Open voting when the roll is agreed.

On anonymous polls, anonymity, weighted voting, voter removals, and existing vote weights lock permanently once voting opens. Admins can still add voters while voting is open, and can export the current voter roll at any time before closing; the pre-close voter roll never includes whether anyone has voted or any results.

<!-- translation-section: named-polls -->

## Auditing named polls

Named polls record each voter's identity alongside their choices, timestamps, and vote weight.

1. Download the **XLSX** (or **CSV**) export after the poll closes.
2. On the **Votes** sheet, confirm that every row corresponds to an eligible voter and check their `vote_weight` (for weighted polls).
3. Count rows with a `cast_at` timestamp and confirm the total matches `vote_count_cast` on the **Poll** sheet. For weighted polls, sum `vote_weight` for cast and uncast rows and confirm they match `vote_weight_cast` and `vote_weight_uncast`.
4. Recalculate each option's total directly from the per-option columns on the **Votes** sheet (multiplying each choice by `vote_weight` for weighted polls) and compare against the **Options** sheet.

<!-- translation-section: anonymous-unweighted-polls -->

## Auditing anonymous unweighted polls

Anonymous unweighted polls store detached ballots without voter identities, timestamps, or submission order. Exports include the participation roll and aggregate option totals, without individual ballots.

1. Download the **XLSX** (or **CSV**) export after the poll closes.
2. On the **Voters** sheet, confirm the eligible electorate and check any voters marked `added_after_open`.
3. When the participation threshold is met, count `vote_cast = TRUE` and `vote_cast = FALSE` rows and verify they match `vote_count_cast`, `vote_count_uncast`, and `vote_count_eligible` on the **Poll** sheet.
4. On the **Options** sheet, reconcile option totals against `vote_count_cast`:
   - **Proposal** and **single-choice Multiple choice:** The sum of option vote counts plus **None of the above** (if enabled) equals `vote_count_cast`.
   - **Multi-choice Multiple choice:** Each option's count is at most `vote_count_cast`, and total selections fall within the poll's minimum and maximum choice limits multiplied by `vote_count_cast`.
   - **Dot vote:** Total points across all options are at most `points_per_voter × vote_count_cast`.
   - **Rating poll:** Each option's total score lies between `score_min × vote_count_cast` and `score_max × vote_count_cast`.
   - **Ranked choice:** When every voter ranks the same number of options `n`, total points across all options equal `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Auditing anonymous weighted polls

On anonymous weighted polls, Loomio never stores individual weighted ballots or per-option voter headcounts. Storing a ballot alongside a distinctive weight (such as `12.375`) or pairing per-option headcounts with weighted totals could reveal how specific voters voted. Instead, each vote is added directly to the weighted totals for the chosen options when submitted.

1. Compare the pre-open voter roll (if exported before voting opened) against the **Voters** sheet in the closed **XLSX** or **CSV** export to confirm existing weights did not change and identify any late-added voters (`added_after_open = TRUE`).
2. On the **Voters** sheet, verify both headcount and weight sums:
   - Count `vote_cast = TRUE` and `vote_cast = FALSE` rows against `vote_count_cast` and `vote_count_uncast` on the **Poll** sheet.
   - Sum `vote_weight` where `vote_cast = TRUE` and confirm it equals `vote_weight_cast`.
   - Sum `vote_weight` where `vote_cast = FALSE` and confirm it equals `vote_weight_uncast`.
   - Confirm `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. On the **Options** sheet, reconcile the weighted `score` column against `vote_weight_cast`:
   - **Proposal** and **single-choice Multiple choice:** The sum of weighted option scores plus `vote_weight_none_of_the_above` (if enabled) equals `vote_weight_cast`.
   - **Multi-choice Multiple choice:** Each option's weighted score is at most `vote_weight_cast`, and the sum of weighted option scores falls within `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Dot vote:** The sum of weighted option scores is at most `points_per_voter × vote_weight_cast`.
   - **Rating poll:** Each option's weighted `average` lies between `score_min` and `score_max`, and its weighted `score` lies between `score_min × vote_weight_cast` and `score_max × vote_weight_cast`.
   - **Ranked choice:** When every voter ranks the same number of options `n`, the sum of weighted option scores equals `vote_weight_cast × n × (n + 1) ÷ 2`.

For example, if three voters with weights `2`, `1`, and `1` vote on a Proposal (and one voter with weight `2` does not vote), the **Voters** sheet sums to `4` cast weight and `2` uncast weight (`6` eligible), and the **Options** sheet's weighted votes across Agree, Disagree, and Abstain sum to `4`.

<!-- translation-section: stv-elections -->

## Auditing Election (STV) polls

[Election (STV)](/en/user_manual/polls/stv) polls are always unweighted and can be audited in two steps: verify the electorate roll, then independently recount the ballots.

1. Download the **XLSX** (or **CSV**) export and check the **Voters** sheet (or **Votes** sheet for named elections) to confirm eligibility and verify `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Download the **BLT** export from **View votes** or the poll menu. The BLT file lists candidate rankings grouped by identical pattern with ballot counts, without voter identities, ballot IDs, or submission order.
3. Confirm that the sum of ballot counts in the BLT file equals `vote_count_cast` on the **Poll** sheet.
4. Load the BLT file into an independent STV counting tool configured with the same seats, counting method (Scottish STV or Meek STV), and quota (Droop or Hare) to verify the elected candidates and round-by-round transfers.

<!-- translation-section: scope-of-audit -->

## What a Loomio audit proves and does not prove

A Loomio audit lets admins and members independently verify:

- who was eligible to vote, who invited them, and whether anyone was added after opening;
- the exact vote weights locked for each voter;
- that issued, cast, and uncast voter counts and vote weights reconcile;
- that option totals and quorum calculations reconcile with cast participation; and
- for STV elections, that an independent recount of the exported BLT rankings produces the same winners.

On anonymous polls, Loomio provides application-level separation between voter identities and submitted choices. It does not provide cryptographic proofs (such as end-to-end verifiable receipts) that protect against a server operator with direct access to the database, backups, or running code. Organizations with statutory requirements for cryptographic verification need a voting system built specifically for that model.
