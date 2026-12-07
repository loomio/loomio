# Experience and architecture

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md). See also [Chat platforms](chat-platforms.md), [Identity: who is acting](identity-linking.md), [Vote delegation](vote-delegation.md) and [STAR voting](star-voting.md).

## User stories

These stories describe how the extensions combine. Loomio stays the system of record in every case: each vote, reason and comment ends up on the Loomio thread.

### A proposal from a Slack or Discord message

A member of a food co-op's Slack sees a discussion settling on a supplier change. They use the message shortcut **Make this a Loomio proposal**, or type `/loomio propose Switch to Riverside Dairy`. Loomio creates the thread and proposal in the group linked to the channel, with the member's linked Loomio account as its author, and posts a card. Members click Agree, Abstain, Disagree or Block, and a modal asks for an optional reason. The card shows how many have voted and, if the poll's settings allow, the current results. If the group has turned on mirroring, replies in the Slack thread appear as comments on the Loomio thread, and comments made in Loomio appear in Slack. When the proposal closes, the card shows the outcome.

### Linking an account on first use

Alex clicks **Agree** in Slack for the first time. Loomio records nothing yet. Slack shows Alex a private message: "Link your Loomio account to vote from Slack."

1. Alex follows the link and signs in to Loomio in the browser as Alex Doe.
2. The page asks: "Link Slack account @alex in the Riverside Co-op workspace to your Loomio account Alex Doe?"
3. Alex confirms. Slack then shows Alex a private message: "Actions you take in this workspace will be recorded as Alex Doe on Loomio."
4. Alex confirms again in Slack. Loomio emails Alex that the link was made, and opens the vote modal Alex started from.

From then on, Loomio checks the signature on each Slack request, finds the Loomio user linked to that Slack account, and acts as Alex Doe, with Alex's permissions. Each confirmation says so privately: "Recorded your vote as Alex Doe: Agree." The full flow and its safeguards are in [Identity: who is acting](identity-linking.md).

### One person across several apps

Alex has also linked WhatsApp and signed in to the Loomio iPhone app. Alex votes Agree from Slack at work. That evening Alex reads more in the co-op's iMessage group and changes to Abstain from the card there. Both actions are taken as Alex Doe, so the second replaces the first, as voting again in the web app does. The Loomio thread shows one current vote, "via iMessage", with the earlier vote in its history. A neighbour who forwards Alex a WhatsApp message can't vote as Alex: Loomio acts only on messages from Alex's own linked WhatsApp ID.

### An anonymous poll in chat

For an anonymous poll, the card's buttons open a private Loomio page instead of recording the vote in Slack. Slack would otherwise see who clicked which button.

### An iMessage group chat

A housing co-op's members talk in an iMessage group. One member opens Loomio from the Messages app drawer and shares the proposal about the shared laundry. Neighbours who have the Loomio app vote from the card without leaving Messages, and the card shows "7 of 12 voted". A neighbour without the app taps the link in the caption and votes in the browser.

### Vote delegation in a union local

A union local turns on liquid vote delegation, with a maximum chain length of 1. Many members name their shop steward as proxy for threads tagged "contract". When a proposal on overtime rules opens, the steward's card says "voting for 14 people". One of those members disagrees with the steward's vote and votes directly, which overrides the delegation for that poll only. Members who didn't vote are notified that their steward voted, with a reminder before the poll closes.

### A STAR poll

A community radio station chooses a new logo. Members give each design 0 to 5 stars. The results show the scoring-round totals, the two finalists, and the runoff: how many members preferred each finalist.

### WhatsApp, SMS and email

A member who mainly uses WhatsApp receives a one-to-one message when invited to vote on a proposal, with Agree, Disagree and Abstain buttons. A member without a smartphone receives an SMS: "Reply Y, N or A to vote on proposal 42." A member who uses email clicks Agree in the invitation email and confirms on the page that opens.

## How it fits Loomio's architecture

```
Slack / Discord / WhatsApp / SMS / email ──▶ signed webhook endpoint ──▶ ChatInboundService
iMessage extension / Android / desktop ──▶ native voting API (new token scopes)
                                                   │
                                                   ▼
                       existing services: PollService, StanceService, CommentService
                       (permissions, ballot validation, timeline items, counts)
                                                   │
                                                   ▼
                        NotificationDelivery ──▶ chat channel renderers ──▶ post or update card
```

### Incoming actions

- Each provider gets a webhook endpoint that verifies the request signature: Slack's signing secret, Discord's Ed25519 signature, Meta's `X-Hub-Signature-256`, Twilio's request signature.
- A `ChatInboundService` determines the actor:
  - Slack, Discord, Matrix and WhatsApp: the Loomio user of the active `Identity` matching the provider and the signed sender ID.
  - SMS: the user a valid `ReplyCode` in the message was issued to.
  - Email: the user named by the reply-to secret, as today.

  It then calls the existing services with that user as the actor. Chat actions therefore follow the same permissions, validation and timeline behaviour as the web app.
- If no actor can be determined, nothing is recorded. Unlinked senders get a private prompt to link their account.
- Each timeline item created this way records `origin_channel` and `origin_identity_id`, and Loomio shows the channel ("via Slack").
- Replies are idempotent: each provider's event ID is recorded, so a retried delivery does not create a duplicate comment or vote.

### Outgoing messages

- Add a `chat` delivery channel to `NotificationDelivery`, or extend the existing `chatbot` channel.
- It reuses the per-platform renderers in `app/views/chatbot/`, adding interactive elements.
- When a poll changes, linked cards are updated after the database transaction commits, following the rule in `docs/agents/code_style.md` that external side effects happen only after commit.

### New records

| Record | Purpose |
| --- | --- |
| `ChatConnection` | One app installation per workspace or account: provider, workspace ID, bot credentials, installing user. Takes over from today's webhook-based `Chatbot` for interactive providers. |
| `ChatChannelLink` | Links a group (or a single thread) to a provider channel, so commands in that channel know which group they belong to |
| `ChatMessageLink` | Links a poll or timeline item to the provider message that shows it, so cards can be updated in place and replies mapped to the right thread |
| `VoteDelegation` | See [Vote delegation](vote-delegation.md) |
| `Identity` types | New identity types `slack`, `discord`, `matrix`, `whatsapp` and `sms` in the existing `omniauth_identities` table, plus `chat_connection_id`, `linked_at` and `suspended_at` |
| `IdentityLinkTicket` | A link in progress, completed only after confirmation in both the browser and the chat app |
| `ReplyCode` | A per-person, per-poll code that makes an SMS reply count as that person's vote |

### Native voting API

- New, narrowly scoped mobile token scopes, for example `poll:read` and `stance:write`, added to the mobile authentication protocol (`ios/docs/MOBILE_AUTH_PROTOCOL.md`).
- Endpoints return only what native voting needs: the poll, its options, the person's current vote, and results when visible.
- Used by the iMessage extension and by native voting screens in the iOS, Android and desktop apps.

### Security review

AGENTS.md requires a security review and focused regression tests for changes touching voting, permissions, authentication or sessions. These extensions touch all four. The review should cover:

- Account linking: the checks listed in [Identity: who is acting](identity-linking.md#security-review), including two-sided confirmation, one owner per chat account, and linked accounts never starting a web session.
- Spoofed requests: signature verification and replay protection for every provider.
- Anonymous polls and hidden results: chat providers see button clicks and message contents, so anonymous votes and hidden results must never pass through a chat platform.
- Content leaving Loomio: mirrored comments and cards are stored by the chat provider, outside Loomio's retention and deletion controls. Groups must turn mirroring on deliberately.
- New token scopes: what each scope permits, and how revocation works.
- Vote delegation: see [Vote delegation](vote-delegation.md#security-review).
