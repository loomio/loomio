# Proposal: chat-native participation, vote delegation and STAR voting

Status: proposal for discussion, December 2026. Nothing here is accepted or scheduled.

## Executive summary

Loomio's strength is the record it keeps: every discussion, reason, vote and outcome stays together in one thread. Most groups, though, do their day-to-day talking in Slack, Discord, WhatsApp, iMessage, SMS and email. Today Loomio reaches those places in one direction only. It posts notifications into chat through webhooks, and email is the only channel where people can reply. The result is that the conversation that leads to a decision often happens somewhere Loomio cannot see, and people have to switch tools to take part in the decision itself.

This proposal suggests four extensions. Each one builds on Loomio's existing services, notification deliveries and poll types, and each can ship on its own.

### 1. Chat-native participation

Let people start proposals, vote, reply and delegate from the chat tools they already use, while Loomio stays the system of record. Slack and Discord support full interactivity: buttons, modals, slash commands and message shortcuts. On iPhones, a Messages app extension in Loomio's existing iOS app can put interactive proposal cards into any iMessage conversation. Votes go straight to the Loomio server, so anonymous polls stay private. WhatsApp, SMS and email are best suited to invitations, reminders and quick votes on simple proposals, with a link to the web for anything more complex. Incoming chat actions call the same services the web app uses, so permissions and ballot validation work the same everywhere.

Every action is taken as one specific Loomio user, and that user's Loomio account is their single identity across apps:

- A person links each chat account to their Loomio account once. They confirm in the browser, signed in to Loomio, and again from the chat app, so both accounts are proven to belong to them.
- SMS votes need a reply code issued to that person for that poll.
- Email replies already carry a per-user secret.
- The iMessage extension uses the Loomio app's own sign-in.

A linked account is never a way to sign in to Loomio. Someone who votes from Slack and then from WhatsApp changes the same vote. See [Chat platforms](chat-platforms.md) and [Identity: who is acting](identity-linking.md).

### 2. Vote delegation and liquid democracy

Let members choose a proxy who votes for them when they don't vote themselves. It is one feature with a range of settings, chosen per group by a group admin: off (the default), a single proxy for one meeting, as statutory assemblies use, or standing delegations limited to a topic tag, with fallback proxies (liquid democracy). A direct vote always overrides a delegation. Chains are not transitive by default. Delegation is turned off for anonymous polls, matching how vote weights already work. Loomio's existing "delegates" are a different thing, a restricted set of voters, so the new feature is called *vote delegation* and the people who hold votes are *proxies*. See [Vote delegation](vote-delegation.md).

### 3. STAR voting

Add STAR (Score Then Automatic Runoff) as a poll type. People score each option from 0 to 5. The two options with the highest totals go to an automatic runoff, which the option preferred by more voters wins. It reuses the Score ballot and follows the same pattern as Loomio's server-side STV counting. It works with anonymous and weighted polls. See [STAR voting](star-voting.md).

### 4. Features from comparable tools

OpaVote (online elections) and OpenSlides (formal assemblies) serve the same unions, co-ops, parties and associations as Loomio. Loomio already matches them on several points: Scottish and Meek STV, scheduled polls, hidden results, BLT ballot export, vote weights and anonymous voting. The gaps worth closing, in order, are:

1. proxy voting (covered by extension 2);
2. IRV and Condorcet counting with recounts;
3. amendments to proposals;
4. multi-contest ballots;
5. a meeting mode with a presence check and live votes.

See [Competitive landscape](competitive-landscape.md).

### Roadmap

| Phase | Work |
| --- | --- |
| 0 | Discuss with maintainers; decide the architecture and names |
| 1 | STAR poll type |
| 2 | Vote delegation in the web app: a single proxy, then liquid |
| 3 | Linking chat accounts to Loomio accounts; interactive Slack and Discord |
| 4 | Native voting scopes for the mobile protocol; iMessage extension; voting by email |
| 5 | SMS and WhatsApp reminders and quick votes |
| 6 | IRV and Condorcet, recounts, amendments, multi-contest ballots, meeting mode |

Details are in [Roadmap and open questions](roadmap-and-questions.md).

### Main open questions

- Loomio had an interactive Slack app until 2020. What made it costly to maintain, and does the design in [Experience and architecture](experience-and-architecture.md) address that?
- Does liquid delegation fit Loomio's emphasis on deliberation, or should it stay limited to single proxies?
- Who pays for WhatsApp and SMS messages on hosted Loomio, and how do self-hosted installations configure their own providers?

### Prior art

Accord, a Slack-first decision tool built between 2019 and 2021, combined in-chat voting, scoped vote delegation with fallback proxies, and STAR voting in one product. It showed these features working together in chat. This proposal takes those features, not Accord's design, and expresses them in Loomio's own model.

## Documents

- [Current state](current-state.md): what Loomio does today, from the code, including the history of its Slack app
- [Chat platforms](chat-platforms.md): what each platform's API allows, compared with Loomio's integrations
- [Identity: who is acting](identity-linking.md): how each action is tied to one Loomio user, and how people link their accounts across apps
- [Competitive landscape](competitive-landscape.md): OpaVote and OpenSlides compared with Loomio, and the gaps worth closing
- [Vote delegation](vote-delegation.md): extension 2 in detail
- [STAR voting](star-voting.md): extension 3 in detail
- [Experience and architecture](experience-and-architecture.md): user stories and how the extensions fit Loomio's architecture
- [Roadmap and open questions](roadmap-and-questions.md): phases, risks and questions for maintainers
- [Sources](sources.md): research links and repository references
