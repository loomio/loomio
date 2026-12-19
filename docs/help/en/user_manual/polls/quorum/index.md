<!-- translation-section: introduction -->

# Quorum

A quorum is the minimum percentage of eligible voters who must participate for a poll to pass. Use it when your decision process requires a minimum level of turnout.

With [weighted voting](/en/user_manual/polls/weighted_voting), quorum uses vote weights. For example, Mateo has weight `2`, Ryan has weight `1`, and Jo has weight `1`. If only Mateo votes, half the eligible vote weight has participated. If Ryan also votes, participation reaches 75 percent, meeting a 60 percent quorum.

When creating a poll, open **More settings**, choose **At least** or **More than** under **Quorum**, and enter the required percentage. Use **At least** when reaching the exact percentage satisfies quorum (for example, 60 percent or higher), or **More than** when participation must be strictly above the percentage (for example, more than 50 percent for a strict majority). Leave the percentage blank when no quorum is required.

![The Quorum setting with a 60 percent participation quorum](./quorum-section.png)

You can also set a quorum in a [poll template](/en/user_manual/polls/poll_templates/) so polls created from that template use it by default.

If a poll closes without reaching quorum, Loomio shows that the quorum was not met. The poll does not automatically extend or cancel—a thread admin can reopen the poll (if allowed) or share an outcome explaining what happens next.

<!-- translation-section: example-scenario -->

## Example scenario

All Hands Sailing Club is voting on $2,800 from the Club Regatta Reserve for the Regional Coastal Championships.

Mateo selects **Start a vote**, chooses a proposal template, completes the title, details, options, and duration, enters **60** with **At least** in **Quorum** under **More settings**, starts the proposal, and invites the five committee members responsible for regatta funding in **Manage voters**.

Mateo and Ryan agree. The chart updates, but two of five eligible voters is only 40 percent participation, so the quorum is not yet reached.

![Two of five votes cast and the quorum not yet reached](pie-chart-40.png)

Jo then agrees. Three of five eligible voters have participated, reaching the 60 percent quorum. The requirement now shows a green check mark. Mateo can close the poll early or wait for the remaining voters.

![Three of five votes cast and the 60 percent quorum reached](pie-chart-60.png)
