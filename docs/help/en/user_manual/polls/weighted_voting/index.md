<!-- translation-section: introduction -->

# Weighted voting

Weighted voting lets some votes count more than others by assigning each voter a vote weight. For example:

- A housing community gives each property one vote. A member representing three properties has a vote weight of `3`.
- A worker cooperative grants voting rights after a set period of membership. Newer members receive a vote weight of `0`, so they can join the discussion and try voting without affecting the result.
- A company gives shareholders votes according to their ownership stake. Someone who owns 12.5% of the shares has a vote weight of `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Set members' vote weights

A group admin can open the group's **Members** tab, select **Actions**, and choose **Edit vote weights**. Enter weights (`0` or higher, up to three decimal places) beside each member and select **Save vote weights**. You can search by name or email to find someone, or select **Set all vote weights** to set the default vote weight for everyone in the group.

![Vote weights for group members](member-weights.png)

A member's vote weight is copied into each poll when they are added. Changing it later does not affect existing polls.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Use weighted voting in a poll

In the poll form, select **Use weighted voting**. On named polls, you can turn weighted voting on or off after voting opens (on anonymous polls, it locks when voting opens). Turning it off resets every vote weight in the poll to `1`, and any custom weights for that poll are lost.

If your group uses weighted voting for a regular process, enable **Use weighted voting** in a [poll template](/en/user_manual/polls/poll_templates). Polls started from that template will use weighted voting by default.

![The Use weighted voting setting in a poll](poll-setting.png)

Weighted voting works with these poll types: [Proposal](/en/user_manual/polls/proposals), [Multiple choice](/en/user_manual/polls/choose), [Dot vote](/en/user_manual/polls/allocate), [Rating poll](/en/user_manual/polls/score), and [Ranked choice](/en/user_manual/polls/rank).

You can combine weighted voting with [anonymous voting](/en/user_manual/polls/anonymous_voting) in those same poll types. When both settings are enabled, set up the poll as follows:

1. In step 1 (**Details**), enable both **Votes are anonymous** and **Use weighted voting**.
2. In step 2 (**Voters**), choose who will vote.
3. In step 3 (**Open & close**), select **Save as draft (open later)** if you need to adjust individual vote weights beyond your group's defaults.
4. Open **Manage voters** on the draft poll to adjust individual weights, remove voters, or export the voter roll for review before voting starts, then select **Open voting**.

Once voting opens, vote weights lock permanently and each vote is added straight into the weighted totals rather than stored as an individual ballot. Results show weighted totals only, without per-option voter counts.

You can still add voters in **Manage voters** while an anonymous weighted poll is open. Each voter added after opening receives their current group vote weight (or `1` if they are not a group member), and that weight cannot be changed on the poll afterwards. If someone joins the group after voting opens and needs a custom weight, set their weight on the group's **Members** page before adding them to the poll, and leave **Also issue votes to people who join this group later** unchecked so they are not automatically added with a weight of `1`.

Select **Manage voters**, then select the weight beside someone's name to change one voter's weight, or select **Set all vote weights** to change everyone's. You can copy each member's weight from the group or give everyone the same value. Voters who are not group members receive a weight of `1`. On anonymous weighted polls, vote weights can only be changed before voting opens.

![Voters in a poll with individual vote weights](poll-voter-weights.png)

<!-- translation-section: results -->

## Results

For named polls, results show plain totals and weighted totals side by side:

- Proposal and Multiple choice polls show **Votes** and **Weighted votes**.
- Dot vote, Rating poll, and Ranked choice polls show **Points** and **Weighted points**.

For anonymous weighted polls, results show only the weighted totals and percentages, so per-option voter counts cannot be combined with weighted totals to identify individual voters. Dot vote and Ranked choice polls also omit per-option averages; Rating polls retain weighted averages.

The chart displays the weighted result. Select a column heading to chart that column instead. On named polls, anyone who can see the votes can see each voter's weight. On closed anonymous weighted polls, once enough distinct voters have participated, every group member, poll voter, and poll admin sees every voter's locked weight so anyone can audit the totals; below that threshold, each voter sees only their own weight. See [Auditing poll results](/en/user_manual/polls/auditing_results) for how to verify issued, cast, and uncast vote weights.

For Proposal and Multiple choice polls, **Not voted** shows the remaining voter count under **Votes** and the remaining weight under **Weighted votes**. Those columns and **% of eligible vote weight** include people who have not voted in the chart. **% of vote weight cast** leaves **Not voted** blank and excludes it from the chart.

Vote weights also apply to [quorum](/en/user_manual/polls/quorum) and [vote share requirements](/en/user_manual/polls/vote_share_requirements).

In the example below, Mateo votes **Agree** with weight `2`. Three people vote **Disagree**, with weights `1`, `0`, and `0`. Two people, with weights `2` and `1`, have not voted.

Agree has one of the four votes cast, but two-thirds of the vote weight cast. Half the eligible vote weight has participated, so the 60 percent quorum has not been reached.

![A proposal result with votes and weighted votes](weighted-proposal-result.png)
