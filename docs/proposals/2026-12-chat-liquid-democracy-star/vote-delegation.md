# Vote delegation

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md). See also [Competitive landscape](competitive-landscape.md) and [Experience and architecture](experience-and-architecture.md).

## What it does

A member chooses a proxy. If the member doesn't vote in a poll, the proxy's vote counts for them. If the member votes, their own vote counts and the delegation is ignored for that poll.

This one feature covers a range of practices, and the group admin chooses where each group sits:

| Setting | Typical use |
| --- | --- |
| Off (default) | Most groups |
| Single proxy | Statutory assemblies where a member who can't attend names a proxy for a meeting, as OpenSlides supports |
| Liquid | Standing delegations, optionally limited to a topic, with fallback proxies: liquid democracy, as in LiquidFeedback and Accord |

## Naming

Loomio already uses *delegates* for a restricted set of voters (`docs/help/en/user_manual/groups/delegated_voters`). A poll limited to delegates lets only those members vote. No one votes on anyone else's behalf. To avoid confusion:

- the new feature is **vote delegation**;
- the member who delegates is the **delegator**;
- the member who holds the vote is the **proxy**.

`config/locales/glossary.yml` should record these terms so translations keep the two features apart.

## Model

A new `VoteDelegation` record:

| Field | Meaning |
| --- | --- |
| `user_id` | The delegator |
| `proxy_id` | The proxy |
| `group_id` | The group the delegation applies in |
| `tag_id` (optional) | Limits the delegation to threads with this tag (Loomio's existing `Tag`) |
| `poll_id` (optional) | Limits the delegation to one poll, for example one meeting's vote |
| `precedence` | Order among a delegator's delegations in the same scope, for fallback |
| `starts_at`, `expires_at` | When the delegation applies |
| `revoked_at`, `revoker_id` | When and by whom it was ended |

Following Loomio's convention, the state is stored as timestamps, not a status column. A check constraint rules out a delegation to oneself.

Group settings, controlled by a group admin:

- **Vote delegation:** off, single proxy, or liquid.
- **Maximum chain length:** default 1. With 1, if A delegates to B and B delegates to C, A's vote goes to B only and does not continue to C. Research on liquid democracy notes that transitive chains can concentrate power ([Grossi and Nitsche, 2025](https://arxiv.org/abs/2506.09789); [LiquidFeedback](https://en.wikipedia.org/wiki/LiquidFeedback)), so longer chains should be a deliberate choice.
- **Maximum votes per proxy** (optional): caps how many delegators one proxy can represent.

## How delegated votes are counted

When results are calculated:

1. For each eligible voter who hasn't voted, find their delegations that apply to this poll: the poll's group, the thread's tags, or the poll itself. Ignore delegations that haven't started, have expired or have been revoked.
2. Try the proxies in precedence order. Use the first proxy who has voted, following chains up to the maximum chain length. Each person is visited once, so a cycle stops the chain.
3. Count the proxy's choices for the delegator, using the delegator's own vote weight.
4. If no proxy has voted, the delegator counts as not having voted.

This runs on the server, alongside the existing count services. It works for every poll type, because the delegator's vote copies the proxy's choices. Following Loomio's rule of sending raw state and letting the client interpret it, delegation records are serialized to clients so the interface can show who represents whom. Any client-side rule that mirrors a server rule gets a contract test in `test/contracts/`.

A design decision for maintainers: should delegated votes be calculated each time results are needed, or recorded as stances when the poll closes? Calculating each time keeps a member's direct vote authoritative while the poll is open. Recording at close gives a fixed audit record. A likely answer is to calculate while the poll is open and record at close.

## Restrictions

- **Anonymous polls:** delegation is off. The proxy's vote can't be linked to them, and a delegator's vote can't be derived without that link. This matches vote weights, which are also unavailable for anonymous polls (`Poll.weighted_voting_available?`).
- **Polls limited to selected people or to delegates:** only people eligible to vote can be proxies, and only eligible voters' delegations count.
- **Hidden results:** a delegator can see their proxy's vote only when results are visible to them.
- **Group membership:** a delegation ends when either person leaves the group.

## Transparency and notifications

- A delegator can see how their proxy voted in each poll, so they can judge whether to keep the delegation.
- A proxy sees how many people they are voting for in each poll.
- A delegator is notified when their proxy votes, and before the poll closes if they haven't voted themselves, so they can vote directly instead.
- Group admins can see all delegations in the group. Within the group, delegations are visible to members, as in LiquidFeedback.

## Interfaces

- **Web:** set and review delegations on the group page and in the member's profile. Poll cards show "voting for 3 people" for proxies and "your proxy voted" for delegators.
- **Chat:** `/loomio delegate @name` in Slack or Discord. The command is taken as the sender's linked Loomio account. The mention is resolved to the Loomio user linked to that chat account, never by matching display names. If the person mentioned hasn't linked an account, Loomio replies privately with a list of group members to choose from by their Loomio names (see [Identity: who is acting](identity-linking.md#showing-who-acted)). A Slack home tab lists the member's proxies and delegators.
- **Native apps:** the same information through the native voting API described in [Experience and architecture](experience-and-architecture.md).

## Security review

Vote delegation changes how votes are counted, so AGENTS.md requires a security review and focused regression tests. The review should cover:

- cycles and chain limits;
- revoking or changing a delegation while a poll is open;
- the interaction with weights, quorum and vote share requirements;
- members leaving the group;
- the audit trail for closed polls.
