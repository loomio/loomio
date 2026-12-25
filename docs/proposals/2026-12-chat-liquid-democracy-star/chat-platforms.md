# Chat platforms

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md). See also [Current state](current-state.md) and [Experience and architecture](experience-and-architecture.md).

This page compares what each platform's API allows with what Loomio does today, and recommends a scope for each. Platform details were checked in December 2026. Platforms change their terms often, so check each point again before building.

## Summary

| Channel | Loomio today | What the platform allows | Main constraints | How the acting Loomio user is identified | Recommended scope |
| --- | --- | --- | --- | --- | --- |
| Slack | Incoming webhook; posts with link buttons | Interactive messages, modals, slash commands, message shortcuts, Events API, home tab | Lower rate limits for apps distributed outside the Slack Marketplace | Linked Slack account, confirmed in the browser and in Slack | Full interactivity |
| Discord | Incoming webhook; posts with link buttons | Slash commands, buttons, select menus and modals, delivered to an HTTP endpoint | Modals hold only text inputs; native polls are not usable by apps | Linked Discord account, confirmed in the browser and in Discord | Full interactivity using message components |
| WhatsApp | None | Reply buttons and lists in one-to-one chats; templates; a Groups API | Paid templates outside the 24-hour window; groups limited to 8 people, with no interactive messages | Linked WhatsApp ID, proven by sending Loomio a one-time code | One-to-one invitations, reminders and quick votes |
| SMS | None | Two-way text with keyword replies | US A2P 10DLC registration and carrier fees | Verified phone number plus a reply code issued for each person and poll | Reminders and simple votes |
| iMessage | None | Messages app extensions inside an installed app | No server-side bot; a person must share each card | The Loomio app's own sign-in on that device; not the Messages sender | Messages extension in Loomio's iOS app |
| Email | Two-way: replies become comments, and email to a group starts a thread | Standard mail | Link scanners open links automatically | Per-user secret in the reply-to address (exists today); voting tokens for each recipient | Add voting by email through a confirmation page |
| Matrix | Bot posts messages | Full client-server API; bridges to other networks | Running bridges is significant operational work | Linked Matrix account, confirmed in the browser and in Matrix | Keep; bridges as an option for self-hosting |

## Slack

Slack apps can post messages built from Block Kit blocks: up to 50 blocks per message, and 100 in modals and the app's home tab. They can receive button clicks, open modals, respond to slash commands and message shortcuts, and subscribe to workspace events. The Events API delivers up to 30,000 events per workspace per app per hour, and sends an `app_rate_limited` event when that is exceeded ([Slack changelog](https://api.slack.com/changelog/2020-09-15-events-api-rate-limits)). Slack applies lower Web API rate limits to existing installations of distributed apps that are not listed in the Slack Marketplace, starting 3 March 2026 ([Slack rate limits](https://docs.slack.dev/apis/web-api/rate-limits), [deprecations](https://api.slack.com/changelog/deprecations)). A Marketplace listing is therefore part of the cost of a Slack app.

Recommended scope:

- slash command and message shortcut to start a proposal or poll;
- interactive poll cards with vote buttons and a reason modal;
- live updates to the card as votes arrive;
- optional two-way mirroring of thread replies as comments;
- a home tab showing open polls and the person's proxies.

Loomio did most of this before (see [Current state](current-state.md#history-loomios-interactive-slack-app)).

**Who acts:** each Slack request is signed by Slack and names a workspace and user ID. Loomio acts as the Loomio user linked to that Slack account. Until someone links their account, by confirming once in the browser and once in Slack, Loomio records nothing and replies only with a private prompt to link. See [Identity: who is acting](identity-linking.md#linking-a-slack-discord-or-matrix-account).

## Discord

Discord apps receive *interactions* (slash commands, message commands, button clicks, select menus and modal submissions) either through the gateway or at an HTTP "interactions endpoint URL". Modals can contain only text inputs, and can be opened only in response to a command or a component interaction ([Discord interactions](https://docs.discord.com/developers/interactions/receiving-and-responding)).

Discord has native polls, but they don't fit Loomio's needs. They are created as part of a message, can't be edited after creation, always expire, and apps are not allowed to vote in them ([Discord poll resource](https://docs.discord.com/developers/resources/poll)). Loomio should use its own buttons and select menus instead, so that votes are recorded in Loomio.

Recommended scope: the same as Slack, using message components. Discord identifies the sender by Discord user ID, and accounts are linked the same way as Slack's. Prompts and confirmations use ephemeral responses that only the person can see.

## WhatsApp

The WhatsApp Business Platform (Cloud API) supports interactive messages in one-to-one chats, such as reply buttons (up to three) and lists. Outside the 24-hour customer-service window that opens when a person messages the business, a business can send only template messages, which are charged per message. Meta resumed per-message charges for service messages on 1 October 2026 ([WhatsApp pricing](https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing)).

The Groups API is limited ([WhatsApp Groups API](https://developers.facebook.com/documentation/business-messaging/whatsapp/groups/)):

- a group can have at most 8 participants;
- participants join through an invite link and can't be added directly;
- groups support text, media and template messages, but not interactive ones.

A group's existing WhatsApp chat therefore can't be the place where it votes.

Recommended scope:

- a one-to-one invitation when a person is asked to vote, with reply buttons for proposals (for example Agree, Disagree, Abstain);
- a reminder before the poll closes;
- a link to the web ballot for other poll types.

**Who acts:** a person links WhatsApp by sending a one-time code from WhatsApp to Loomio's number, which proves they control that WhatsApp ID. Messages from that WhatsApp ID then act as their Loomio account. Messages from WhatsApp IDs that haven't been linked are not attributed to anyone. See [Identity: who is acting](identity-linking.md#linking-whatsapp-and-phone-numbers).

Costs and provider setup differ for hosted and self-hosted installations (see [Roadmap and open questions](roadmap-and-questions.md)).

## SMS

SMS reaches people without smartphones or data plans, which matters for some unions and community groups. In the United States, every application sending SMS over standard 10-digit numbers must register a brand and a campaign under A2P 10DLC. Carriers treat all messages sent through a platform such as Twilio as application-to-person, even when the use is person-to-person in practice. Registration fees and carrier fees apply ([Twilio A2P 10DLC](https://www.twilio.com/docs/messaging/compliance/a2p-10dlc)).

Recommended scope:

- invitations and reminders with keyword replies that include a reply code issued for that person and that poll, such as "Reply Y 7K2 to agree";
- a link to the web ballot for anything more complex.

**Who acts:** a person adds their phone number to their Loomio account by entering a code that Loomio texts to it. Sender numbers on incoming SMS can be spoofed ([NCSC](https://www.ncsc.gov.uk/guidance/business-communications-sms-and-telephone-best-practice)), so the sender's number alone never casts a vote. A reply counts only if it contains the reply code that was sent to that number for that poll, which ties the vote to the Loomio user the code was issued to. See [Identity: who is acting](identity-linking.md#linking-whatsapp-and-phone-numbers).

## iMessage

Apple offers no bot API for iMessage, but there is a supported way in: **Messages app extensions**. Third-party polling apps in iMessage work this way, and it is the recommended path for Loomio.

### How Messages extensions work

An app can include an iMessage extension, built on `MSMessagesAppViewController`, that appears in the Messages app drawer ([Messages framework](https://developer.apple.com/documentation/messages), [MSMessagesAppViewController](https://developer.apple.com/documentation/messages/msmessagesappviewcontroller)). The extension can insert interactive message bubbles (`MSMessage`) into any one-to-one or group conversation ([MSMessage](https://developer.apple.com/documentation/messages/msmessage)). A bubble carries:

- a URL with the extension's own data, such as a poll key;
- a layout: either a template layout with an image and captions, or a live layout that the extension draws itself;
- summary text.

Messages that share an `MSSession` are updatable. When a newer message in the same session arrives, the earlier bubble is replaced: the new one appears at the bottom of the conversation, and a summary is left in the earlier position ([MSSession](https://developer.apple.com/documentation/messages/mssession)). An extension is told only about messages created by its own extension.

### What Loomio could do with one

The Loomio iOS app (`ios/LoomioMobile`) could include a Messages extension:

1. A member opens Loomio from the Messages app drawer, picks an open proposal from one of their groups (or starts one), and sends a card into the conversation.
2. Recipients who have the Loomio app tap the card. The extension opens and they vote natively, adding a reason if they want to.
3. The vote goes directly to the Loomio server, not into the conversation, so anonymous polls stay anonymous and hidden results stay hidden. The vote is recorded as the Loomio user signed in to the Loomio app on that iPhone, for the server the card came from. Who sent the card, or the Apple ID that opened it, plays no part. A recipient who isn't signed in to that server in the app is asked to connect first.
4. A live layout can fetch current tallies from Loomio whenever the bubble is drawn, for example "7 of 12 voted", respecting the poll's results visibility.
5. Everything is recorded on the Loomio thread, where the outcome is published.

The iOS app already has what this needs: a separate extension target (`LoomioNotificationService`), credentials in the Keychain and support for several servers. The Messages extension would share credentials through an App Group and a shared Keychain access group.

### Server work it needs

Mobile tokens can't vote today. Their scopes are limited to activity, push registration, starting a web session and revoking the device (`ios/docs/MOBILE_AUTH_PROTOCOL.md`). Native voting needs narrowly scoped additions, for example `poll:read` and `stance:write`, or a new protocol version, with a security review. The same scopes would let the Android and desktop apps offer native voting.

### Constraints

- Loomio's server can't post into an iMessage conversation. A member must share the card, and reminders reach iPhone users through Loomio's own push notifications.
- People without the Loomio app see the card as a static bubble and are offered the app in the App Store. Put a web link in the card's caption as a fallback, and confirm Apple's exact fallback behaviour during implementation.
- An updated card reaches the conversation only when a participant sends one. A live layout reduces how often that matters, because it fetches current state whenever it is displayed.

### Options that don't fit

- **Native polls in Messages (iOS 26):** Messages added built-in polls in iOS 26 ([TechCrunch](https://techcrunch.com/2025/06/09/apple-is-bringing-polls-to-imessage/), [MacRumors](https://www.macrumors.com/how-to/ios-create-polls-messages-app/)). There is no developer API to create them or read their results, and they don't work in conversations that include non-iMessage participants. They are not suitable for decisions that need a record. They do show that iPhone users now expect to vote inside a conversation.
- **Apple Messages for Business:** available only through approved messaging service providers, the customer must start the conversation, it doesn't support group conversations, and it requires a way to reach a human agent ([Apple FAQ](https://register.apple.com/resources/messages/messaging-documentation/faq), [Twilio](https://www.twilio.com/en-us/messaging/channels/apple-messages-for-business)).
- **Unofficial iMessage bridges** such as mautrix-imessage: they need a Mac running Messages and rely on unsupported access ([mautrix-imessage docs](https://docs.mau.fi/bridges/go/imessage/index.html)). They are not suitable for a hosted service.
- **RCS Business Messaging** reaches iPhones on iOS 18.1 and later through supporting carriers, with suggested-reply buttons ([Apple support](https://support.apple.com/is-is/122195), [Twilio](https://www.twilio.com/en-us/blog/insights/trends/rcs-business-messaging-apple-update)). It is a possible successor to SMS for people without the Loomio app, not a replacement for the extension.

## Email

Email is already Loomio's most complete channel. The gap is voting.

Recommended scope: proposal invitation emails carry one button per option. Each button holds a voting token issued for that recipient and that poll, so the vote is recorded as the person the email was sent to. Each button leads to a confirmation page with an optional reason field. The vote is cast only when the person confirms. Email security scanners open links automatically, so a link alone must never cast a vote. The confirmation page can reuse the token-based access Loomio already uses for guest voting (`stance_token`).

## Matrix and bridges

Loomio already posts to Matrix rooms. The mautrix bridges connect Matrix to WhatsApp, Signal, Discord and other networks ([mautrix](https://github.com/mautrix)). Most of them work by puppeting each person's own account. A self-hosted group that already runs these bridges could reach those networks through Loomio's Matrix integration. Running bridges is significant operational work, so this suits communities that already do it and is not a core feature.
