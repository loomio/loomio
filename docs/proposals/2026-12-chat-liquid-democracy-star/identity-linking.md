# Identity: who is acting

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md). See also [Chat platforms](chat-platforms.md) and [Experience and architecture](experience-and-architecture.md).

A vote cast from Slack, a comment sent from WhatsApp and a proxy named from Discord must each be recorded as one specific Loomio user. This page defines how Loomio decides which user that is. It also explains how a person proves that their accounts on different apps belong to them, and what happens when links change.

## The rule

Every action that arrives from outside the Loomio web app is taken as exactly one Loomio user. That user is determined by one of these, and nothing else:

- a linked account record that both the person and the chat platform have confirmed (Slack, Discord, Matrix, WhatsApp);
- a code that Loomio issued to one person (SMS, email voting links);
- a secret that Loomio issued to one person (email reply addresses);
- a credential that Loomio issued to one person (native apps, including the iMessage extension).

Loomio never identifies the actor from a display name, from an email address reported by a chat platform, or from a phone number alone.

The Loomio account is the person's single identity. Someone who uses Slack at work, WhatsApp at home and the Loomio iPhone app links all three to the same Loomio account. Whichever app they use, their vote in a poll is the same vote, recorded as the same `Stance`. Voting again from another app changes that vote, as voting again in the web app does today. One person can't vote twice by using two apps.

## How each channel identifies the person

| Channel | External identifier | How Loomio knows the request is genuine | How the person proves the link | Who acts |
| --- | --- | --- | --- | --- |
| Slack | Workspace ID and Slack user ID | Request signed with the app's signing secret, with a timestamp to prevent replays ([Slack](https://docs.slack.dev/authentication/verifying-requests-from-slack)) | Two-sided linking, below | The Loomio user linked to that Slack account |
| Discord | Discord user ID | Interaction signed with Ed25519 ([Discord](https://docs.discord.com/developers/interactions/receiving-and-responding)) | Two-sided linking | The linked Loomio user |
| Matrix | Matrix user ID (`@name:server`) | Event delivered by the person's homeserver | Two-sided linking | The linked Loomio user |
| WhatsApp | WhatsApp ID (`wa_id`) | Webhook signed by Meta (`X-Hub-Signature-256`) ([Meta](https://developers.facebook.com/documentation/business-messaging/whatsapp/webhooks/overview)) | The person sends a one-time code from WhatsApp to Loomio's number | The linked Loomio user |
| SMS | Phone number | The SMS provider signs its webhook, but the sender's number can be spoofed ([NCSC](https://www.ncsc.gov.uk/guidance/business-communications-sms-and-telephone-best-practice)) | Loomio texts a code to the number, and the person enters it while signed in | The Loomio user the reply code was issued to |
| Email reply | Personal reply-to address | The address contains the user ID and a secret only that user's emails carry (`email_api_key`); this exists today | Receiving Loomio's email | The user named in the reply-to address |
| Email to a group | Sender address | The sender address matches the account's email or an alias approved by a group admin, otherwise the message is held; this exists today | Approval by a group admin | The matching member |
| Email voting link | Per-recipient voting token | The token was issued for one person and one poll | Receiving Loomio's email, then confirming on the page | The person the token was issued to |
| iMessage extension and native apps | None; the Messages sender is not used | The device credential from the mobile authentication protocol, obtained by signing in through the system browser | Signing in to the Loomio app | The Loomio user signed in on that device, for that server |

## Linking a Slack, Discord or Matrix account

Linking needs proof from both sides. The person signs in to Loomio, which proves they own the Loomio account. They also confirm from the chat app, which proves they control the chat account. Neither step is enough alone.

1. **The person acts in chat for the first time.** For example, they click **Agree** on a proposal card. Loomio verifies the request signature and looks for a linked account matching the workspace and user ID. If there is none, Loomio records nothing. It replies with a message only that person can see (an ephemeral message in Slack or Discord, a direct message in Matrix) containing a **Link your Loomio account** button.
2. **The button carries a link ticket.** The ticket is:
   - random and single-use;
   - valid for 10 minutes;
   - stored only as a hash;
   - bound to the chat account, the workspace connection, and the action the person was trying to take.
3. **The person signs in to Loomio in their browser.** They can use any method the site allows: password, passkey, emailed code, or single sign-on. On a site that allows only single sign-on, they sign in through the identity provider.
4. **The browser asks them to confirm, naming both accounts:** "Link Slack account @alex in the Riverside Co-op workspace to your Loomio account Alex Doe? Only continue if you clicked this link yourself in Slack." Loomio offers this only if the workspace is connected to a group the person belongs to, or to a thread they were invited to.
5. **The chat app asks them to confirm, naming the Loomio account:** Loomio sends that chat account a private message: "Actions you take in this workspace will be recorded as Alex Doe on Loomio." It has a **Confirm** button. The click arrives as a signed request from the same chat account, and the link is complete.
6. **Loomio emails the account's address:** "Slack account @alex in Riverside Co-op was linked to your Loomio account." The email links to **Connected accounts** in the person's settings, where they can remove it. Loomio then resumes the original action, for example by opening the vote modal.

The two confirmations protect against two mistakes:

- **Someone else completes your link,** for example because you forwarded the link. The confirmation in your chat app shows their Loomio name, not yours, and you decline.
- **Someone tricks you into linking their chat account to your Loomio account,** so that their chat actions are recorded as you. The browser page names the chat account and warns you to continue only if you started the link yourself. The email tells you a link was made, and unlinking takes one click. Every action records the chat account it came from (see [Showing who acted](#showing-who-acted)), so misuse is visible.

Matrix is weaker than Slack and Discord in one respect. A homeserver's administrator can act as any user on that server, so a Matrix link is only as trustworthy as the person's homeserver. Groups can choose not to allow Matrix voting.

## Linking WhatsApp and phone numbers

**WhatsApp.**

1. In **Connected accounts**, the person chooses **Connect WhatsApp**.
2. Loomio shows a one-time code and a link that opens WhatsApp with a message to Loomio's number already filled in.
3. The person sends it. The message arrives as a Meta-signed webhook from their WhatsApp ID, which proves they control that WhatsApp account. Loomio links it to the signed-in user.

Because the person sends the first message, Loomio can reply within the 24-hour service window without paying for a template message. Meta notes that a WhatsApp ID may not match the person's phone number, so Loomio stores and matches the WhatsApp ID, not the number.

**SMS.**

1. In **Connected accounts**, the person enters their number.
2. Loomio texts a code to it.
3. The person enters the code while signed in. This proves they receive messages at that number.

Sender numbers on incoming SMS can be spoofed, so a reply's sender number is never enough to cast a vote. Every SMS invitation to vote includes a **reply code** issued for that person and that poll, for example "Reply Y 7K2 to agree". A vote counts only if the reply includes the code sent to that number. This works like the secret in email reply addresses. Codes are stored as hashes and expire when the poll closes. SMS votes are off by default; a group admin can turn them on per group.

## Rules for linked accounts

- **One owner.** A chat account or phone number links to at most one Loomio user on each Loomio server. A Loomio user can link several. Links belong to one server, such as loomio.com, loomio.eu or a self-hosted installation, and are not shared between servers.
- **Not a way to sign in.** A linked chat account or phone number authorizes actions taken from that app. It can't be used to sign in to Loomio or start a web session. Opening Loomio from a chat card uses the normal sign-in. This keeps single-sign-on-only sites under their identity provider's policy, as `docs/system/authentication.md` requires.
- **No extra permissions.** Each action checks the Loomio user's own permissions, exactly as in the web app. A link doesn't make anyone a member of anything.
- **No guessing.** Loomio never links accounts automatically by matching email addresses or names, even when a chat platform reports a matching email address. This follows the existing rule that a signed-in user must deliberately link a newly seen identity (`app/services/identity_service.rb`).

## Ending and changing links

| Event | Effect |
| --- | --- |
| The person removes the link in **Connected accounts**, or types `/loomio unlink` | The link ends immediately |
| A group admin disconnects a workspace from the group | Actions from that workspace stop for that group; each person's link is kept for other groups |
| The app is uninstalled, or the platform reports the chat account deactivated (for example Slack's `tokens_revoked` and `user_change` events) | Links through that connection are suspended |
| The Loomio account is deactivated | No actions are accepted from its linked accounts |
| The Loomio account is redacted | Linked accounts are deleted, as `RedactUserWorker` already deletes identities |
| Two Loomio accounts are merged | Linked accounts move to the remaining account, as `MigrateUserWorker` already moves identities |

## Showing who acted

- **In chat:** every confirmation names the Loomio user, privately: "Recorded your vote as Alex Doe: Agree." Comments mirrored into chat appear under the author's Loomio name.
- **In Loomio:** each timeline item created from outside the web app records the channel and the linked account it came from, and shows it ("voted via Slack"). Group admins and the person themselves can see which linked account was used.
- **Vote delegation from chat:** `/loomio delegate @sam` resolves the mention to Sam's chat account, then to the Loomio user linked to it. If Sam hasn't linked an account, Loomio replies privately with a list of group members to choose from by their Loomio names. It never matches by display name.

## People without a linked account

- **People who haven't linked an account** can see whatever the chat channel already shows them, but can't vote, comment or delegate from chat until they link.
- **Invited guests** (people invited to a single thread or poll by email) follow their invitation link, which signs them in as the guest account, and then link as above.
- **Members who use only SMS** still need a Loomio account, which today requires an email address. Inviting members by phone number alone would be a separate change (see [Roadmap and open questions](roadmap-and-questions.md)).

## Records

- **Linked accounts** use the existing `Identity` model (table `omniauth_identities`), with new identity types `slack`, `discord`, `matrix`, `whatsapp` and `sms`.
  - The `uid` holds the workspace and user ID, the WhatsApp ID, or the phone number in international format.
  - New columns: `chat_connection_id`, `linked_at` and `suspended_at`.
  - A unique index on identity type and `uid` enforces one owner.
- **`IdentityLinkTicket`** holds a link in progress:
  - token hash, identity type and `uid`, chat connection, pending action;
  - the Loomio user who confirmed in the browser;
  - `browser_confirmed_at`, `chat_confirmed_at` and `expires_at`, as timestamps per Loomio's convention.
- **`ReplyCode`** holds an SMS reply code: code hash, user, poll, phone identity and `expires_at`.
- **Origin of an action:** `origin_channel` and `origin_identity_id` on timeline items created outside the web app.

## Security review

This design touches authentication and voting, so it needs the security review that AGENTS.md requires. The review should test:

- that a ticket is bound to the chat account it was issued for;
- that a ticket can't be reused or used after it expires;
- that both confirmations are required;
- that a chat account can't belong to two Loomio users;
- that linked accounts can't start web sessions;
- that SMS votes without a valid reply code are rejected;
- that suspended links stop being accepted;
- that merging and redaction handle the new identity types.
