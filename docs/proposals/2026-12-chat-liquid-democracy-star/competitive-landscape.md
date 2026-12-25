# Competitive landscape

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md). See also [Vote delegation](vote-delegation.md) and [STAR voting](star-voting.md).

OpaVote and OpenSlides serve many of the same organizations as Loomio: unions, co-operatives, political parties, associations and boards. Each is strongest at something different:

- **OpaVote** runs online elections with rigorous counting.
- **OpenSlides** runs formal, synchronous assemblies: motions, amendments, speakers lists, elections and proxies.
- **Loomio** is strongest at asynchronous deliberation, where the reasons behind a decision stay with the decision.

If Loomio closes the most important gaps, a group can discuss in its chat tools, decide with election-grade counting, and run its annual meeting in one place.

Sources: the [OpaVote](https://www.opavote.com/methods) and [OpenSlides](https://openslides.com/en/functions/) websites and documentation, checked December 2026. Claims that come only from third-party listings are marked as unverified. Accord, the 2019–2021 Slack-first prototype described in the [summary](README.md#prior-art), appears in the table where it is the relevant prior art.

## Comparison

| Capability | Loomio | OpaVote | OpenSlides | Accord (prior art) |
| --- | --- | --- | --- | --- |
| Asynchronous discussion around decisions | Yes: threads, comments, reactions, outcomes | No | Limited | Inside Slack |
| Choose one or several options | Poll | Plurality, approval | Yes/No/Abstain, elections | Plurality, approval |
| Ranked ballots | Rank (points by position) | IRV, Condorcet, Borda | No | No |
| Proportional elections | STV: Scottish or Meek, Droop or Hare | STV: Scottish, Meek, ERS97, Minneapolis, Cambridge | Elections with several rounds | STV |
| Score and STAR | Score | No | No | Score and STAR |
| Cumulative or allocated votes | Dot vote | No | Cumulative voting in elections | No |
| Consensus with block | Proposal templates | No | No | Yes |
| Several contests on one ballot | No | Yes, mixing methods | No | No |
| Voting without an account | Guest voting through invitation tokens | Emailed voter links | No | No |
| Scheduled start and end | Yes | Yes | Short (live) or long (circulation) votes | Scheduled close |
| Hide results until later | Yes | Yes | Not confirmed | No |
| Ballot export | CSV and BLT (`app/extras/poll_exporter.rb`) | CSV and JSON export, recounts and ballot downloads (unverified, third-party listing) | Minutes and PDF export | No |
| Round-by-round results | STV | STV | Not confirmed | No |
| Secret ballot | Anonymous polls | Yes | Votes can't be traced, even from the database | No |
| Vote weights | Yes | Yes (unverified, third-party listing) | Yes | Through delegation |
| Proxy voting | No | No | Vote transfer between principal and proxy | Scoped delegation with fallback proxies |
| Presence check limits who can vote | No | No | Yes | No |
| Motions with amendments and workflow | No | No | Yes | No |
| Agenda, speakers list and projector view | No | No | Yes | No |
| Voting from chat apps | No (notifications only) | No | No | Slack |

## Where Loomio already matches

Loomio already has several features that are often seen as specialist election-software features:

- Meek and Scottish STV with Droop or Hare quotas (`app/services/stv_count_service.rb`);
- scheduled opening and closing;
- hidden results;
- BLT ballot export, the format used by OpenSTV and OpaVote;
- vote weights, quorum and vote share requirements;
- anonymous ballots.

Groups considering OpaVote for an STV board election can run it in Loomio today.

## Gaps worth closing

In priority order, judged by fit with Loomio's model and by demand from the organizations Loomio serves:

1. **Proxy voting.** OpenSlides offers it because statutory assemblies often require it, and Accord showed the liquid version working in chat. Covered by [Vote delegation](vote-delegation.md), which supports both a single proxy for one meeting and standing liquid delegation.
2. **More counting methods for ranked ballots.** Add instant-runoff voting and a Condorcet method, such as Schulze or ranked pairs, using the existing Rank ballot. Add the ability to recount the same ballots with a different method as an audit tool, and round-by-round result tables for every method. [STAR](star-voting.md) belongs in the same family of work.
3. **Amendments to proposals.** In OpenSlides, members propose changes to specific passages of a motion, and the assembly votes on the amendments before the motion. In Loomio, an amendment could be a child proposal attached to a passage of the parent proposal's text, shown as a change, and closed before the parent. Workflow states (submitted, accepted, rejected, referred) would be stored as timestamps, following Loomio's convention. This suits Loomio's emphasis on deliberation.
4. **Multi-contest ballots.** Annual meetings often vote on several things at once, such as a board election, a budget and a bylaw change. Several polls in one thread could be submitted together on one ballot, each keeping its own voting method.
5. **Meeting mode for assemblies.** This means:
   - an agenda made of threads;
   - a presence check that limits who can vote in live polls and feeds into quorum;
   - short live votes;
   - a full-screen view of the current tally for a projector or shared screen.

   Proxies would come from vote delegation. A speakers list with timers is lower priority.
6. **Voter access and audit.** One-click voter links for people without accounts already partly exist through guest invitations; make them as simple as an emailed ballot link. Offer downloadable anonymized ballots for every ballot-based poll type, building on the BLT export.

Items 2 to 6 are listed in phase 6 of the [roadmap](roadmap-and-questions.md). Each would need its own design discussion.
