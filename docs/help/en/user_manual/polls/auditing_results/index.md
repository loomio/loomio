<!-- translation-section: introduction -->

# Auditing poll results

<!-- seo-description: How to verify eligible voters, locked vote weights, participation totals, and results for named, anonymous, weighted, and STV polls in Loomio. -->

An audit helps a group, board, or scrutineer verify that a vote was run fairly and that the published result adds up. In Loomio, an audit answers four practical questions:

- **Eligibility:** Were the right people on the voter roll, and was anyone added after voting opened?
- **Weights:** Did each voter have the right vote weight, and were weights locked once voting started?
- **Reconciliation:** Do issued, cast, and uncast totals (for both voters and vote weight) add up?
- **Count check:** What can you verify yourself in a spreadsheet or STV counter, and what does Loomio withhold to protect voter anonymity?

How far an audit can go depends on whether the poll is named or [anonymous](/en/user_manual/polls/anonymous_voting), whether [weighted voting](/en/user_manual/polls/weighted_voting) is enabled, and whether the poll is an [Election (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Auditing tools

Most audits use two places in Loomio—the **Votes** page and the poll's spreadsheet exports—along with two optional exports for pre-vote review and STV elections:

- **The Votes page (`View votes`):** Shows the issued, cast, and not-voted totals (including vote weight totals on weighted polls), lists every eligible voter with who invited them and when they joined, marks anyone added after voting opened (**Added after opening**), and lets you search or filter by **Voted** and **Not voted**.
- **Spreadsheet exports (`XLSX` and `CSV`):** Available via **Export results** on **View votes** or in the poll's **...** menu after voting closes (or while results are visible on named polls). Each file contains three sections or sheets: **Poll** (settings, opening and closing times, quorum, and issued, cast, and uncast totals), **Options** (the calculated results), and **Votes** (named polls) or **Voters** (closed anonymous polls) so you can check the sums directly in Excel or Google Sheets.
- **Pre-vote voter roll export (`XLSX` and `CSV`):** Available to poll admins via **Export voter roll** in the poll's **...** menu on anonymous or weighted polls before results are open, so a scrutineer or second administrator can review the eligible voters and configured vote weights before voting begins. It never includes whether anyone has voted or any results.
- **BLT ballot export (Election / STV only):** Available via **Export results** on **View votes** or in the poll's **...** menu after an STV election closes. Lists grouped candidate rankings without voter identities so anyone can recount the election in an independent STV counting tool.

![A closed weighted poll card with View votes and Export results in the poll menu highlighted](poll-audit-entry.png)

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
2. Open **Manage voters** to check the eligible voters, adjust any individual vote weights, and confirm the total issued vote weight.
3. Open the poll's **...** menu, select **Export voter roll**, and download the **XLSX** or **CSV** file to save a copy of the eligible voters and their configured weights before voting starts.
4. Have a scrutineer or second administrator review the exported roll and confirm the total issued vote weight.
5. Open voting when the roll is agreed.

![The Export voter roll dialog showing XLSX and CSV download options for pre-vote review](pre-vote-voter-roll.png)

On anonymous polls, anonymity, weighted voting, voter removals, and existing vote weights lock permanently once voting opens. Admins can still add voters while voting is open, and can export the current voter roll at any time before closing; the pre-close voter roll never includes whether anyone has voted or any results.

<!-- translation-section: checking-eligibility-and-weights -->

## Checking eligibility and vote weights

Checking the voter roll works the same way on every poll—named or anonymous, weighted or unweighted.

Open **View votes** or download the closed poll's **XLSX** (or **CSV**) export and review the **Votes** sheet (named polls) or **Voters** sheet (anonymous polls):

- Confirm that every row corresponds to an eligible voter, and check who invited them and when they were added.
- Review anyone marked **Added after opening** (`added_after_open = TRUE` in the export) to confirm late additions were expected.
- On weighted polls, confirm each voter's `vote_weight`. If you exported a pre-vote voter roll before voting opened, compare it against the closed export to confirm existing voters' weights did not change.

![The Votes page on a closed anonymous weighted poll showing issued, cast, and uncast totals, Export results, locked vote weights, and an Added after opening badge](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Reconciling issued, cast, and uncast totals

Reconciling participation works the same way across all poll types. In the **XLSX** or **CSV** export, compare the **Votes** (or **Voters**) sheet against the summary rows on the **Poll** sheet:

- **Voter headcounts (all polls):** Count the rows that voted—rows with a `cast_at` timestamp on named polls, or `vote_cast = TRUE` on closed anonymous polls once the participation threshold is met—and the rows that did not vote. Confirm they match `vote_count_cast` and `vote_count_uncast`, and that `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Vote weights (weighted polls):** Sum `vote_weight` for cast rows and uncast rows, confirm they match `vote_weight_cast` and `vote_weight_uncast`, and confirm `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

For example, if three voters with weights `2`, `1`, and `1` cast votes and one voter with weight `2` does not vote, the voter sheet sums to `4` cast weight and `2` uncast weight (`6` eligible), matching `vote_weight_cast = 4`, `vote_weight_uncast = 2`, and `vote_weight_eligible = 6` on the **Poll** sheet.

<!-- translation-section: checking-the-vote-count -->

## Checking the vote count

How you verify the option totals on the **Options** sheet depends on whether the poll is named, anonymous, or an Election (STV).

### Named polls (unweighted and weighted)

Named polls record each voter's identity alongside their choices, timestamps, and vote weight on the **Votes** sheet. You can recount the entire poll directly in a spreadsheet: recalculate each option's total from the per-option columns on the **Votes** sheet (multiplying each choice by `vote_weight` on weighted polls) and compare your totals against the **Options** sheet.

### Anonymous polls (unweighted and weighted)

Anonymous polls do not include individual ballots in exports. On anonymous unweighted polls, ballots are stored without voter identities, timestamps, or submission order. On anonymous weighted polls, Loomio never stores individual weighted ballots or per-option voter headcounts at all—storing a ballot alongside a distinctive weight (such as `12.375`) or pairing per-option headcounts with weighted totals could reveal how specific voters voted. Instead, each vote is added directly to the weighted totals for the chosen options when submitted.

Rather than recounting individual ballots, reconcile the **Options** sheet against the poll's **cast total**—`vote_count_cast` on unweighted polls, or `vote_weight_cast` on weighted polls (comparing against the weighted `score` column):

- **Proposal and single-choice Multiple choice:** The sum of option totals plus **None of the above** (`vote_weight_none_of_the_above` on weighted polls, if enabled) equals the cast total.
- **Multi-choice Multiple choice:** Each option's total is at most the cast total, and the sum across all options falls between `choice_count_min × cast total` and `choice_count_max × cast total`.
- **Dot vote:** The sum across all options is at most `points_per_voter × cast total`.
- **Rating poll:** Each option's total score lies between `score_min × cast total` and `score_max × cast total` (and on weighted polls, its weighted `average` lies between `score_min` and `score_max`).
- **Ranked choice:** When every voter ranks the same number of options `n`, the sum across all options equals `cast total × n × (n + 1) ÷ 2`.

Continuing the weighted example above, if `vote_weight_cast` is `4` on a Proposal, the weighted votes across Agree, Disagree, and Abstain on the **Options** sheet will sum to `4`.

### Election (STV) polls

[Election (STV)](/en/user_manual/polls/stv) polls are always unweighted and can be independently recounted from exported ballots:

1. Select **Export results** on **View votes** or in the poll's **...** menu and download the **BLT** export. The BLT file lists candidate rankings grouped by identical pattern with ballot counts, without voter identities, ballot IDs, or submission order.
2. Confirm that the sum of ballot counts in the BLT file equals `vote_count_cast` on the **Poll** sheet.
3. Load the BLT file into an independent STV counting tool configured with the same seats, counting method (Scottish STV or Meek STV), and quota (Droop or Hare) to verify the elected candidates and round-by-round transfers.

<!-- translation-section: scope-of-audit -->

## What a Loomio audit proves and does not prove

A Loomio audit lets admins and members independently verify:

- who was eligible to vote, who invited them, and whether anyone was added after opening;
- the exact vote weights locked for each voter;
- that issued, cast, and uncast voter counts and vote weights reconcile;
- that option totals and quorum calculations reconcile with cast participation; and
- for STV elections, that an independent recount of the exported BLT rankings produces the same winners.

On anonymous polls, Loomio provides application-level separation between voter identities and submitted choices. It does not provide cryptographic proofs (such as end-to-end verifiable receipts) that protect against a server operator with direct access to the database, backups, or running code. Organizations with statutory requirements for cryptographic verification need a voting system built specifically for that model.
