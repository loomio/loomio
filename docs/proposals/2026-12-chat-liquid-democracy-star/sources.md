# Sources

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md).

External sources were checked in December 2026. Sources marked "third-party" are not from the vendor and should be confirmed before anyone relies on them.

## Chat platforms

### Slack

- [Verifying requests from Slack](https://docs.slack.dev/authentication/verifying-requests-from-slack)
- [Web API rate limits](https://docs.slack.dev/apis/web-api/rate-limits)
- [Events API rate limits](https://api.slack.com/changelog/2020-09-15-events-api-rate-limits)
- [Deprecations and changes](https://api.slack.com/changelog/deprecations)

### Discord

- [Receiving and responding to interactions](https://docs.discord.com/developers/interactions/receiving-and-responding)
- [Poll resource](https://docs.discord.com/developers/resources/poll)

### WhatsApp

- [Pricing on the WhatsApp Business Platform](https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing)
- [Groups API](https://developers.facebook.com/documentation/business-messaging/whatsapp/groups/)
- [Webhooks overview](https://developers.facebook.com/documentation/business-messaging/whatsapp/webhooks/overview)
- [Contacts in message webhooks](https://developers.facebook.com/documentation/business-messaging/whatsapp/webhooks/reference/messages/contacts)

### iMessage and Apple

- [Messages framework](https://developer.apple.com/documentation/messages)
- [MSMessagesAppViewController](https://developer.apple.com/documentation/messages/msmessagesappviewcontroller)
- [MSMessage](https://developer.apple.com/documentation/messages/msmessage)
- [MSSession](https://developer.apple.com/documentation/messages/mssession)
- [Apple is bringing polls to iMessage (TechCrunch)](https://techcrunch.com/2025/06/09/apple-is-bringing-polls-to-imessage/)
- [How to create polls in Messages (MacRumors)](https://www.macrumors.com/how-to/ios-create-polls-messages-app/)
- [Messages for Business FAQ](https://register.apple.com/resources/messages/messaging-documentation/faq)
- [Apple Messages for Business (Twilio)](https://www.twilio.com/en-us/messaging/channels/apple-messages-for-business)

### RCS and SMS

- [Turn on RCS messaging on your iPhone (Apple)](https://support.apple.com/is-is/122195)
- [iOS 18.1 expands RCS to Business Messaging (Twilio)](https://www.twilio.com/en-us/blog/insights/trends/rcs-business-messaging-apple-update)
- [A2P 10DLC (Twilio)](https://www.twilio.com/docs/messaging/compliance/a2p-10dlc)
- [Business communications: SMS and telephone best practice (UK NCSC)](https://www.ncsc.gov.uk/guidance/business-communications-sms-and-telephone-best-practice)

### Matrix bridges

- [mautrix bridges](https://github.com/mautrix)
- [mautrix-imessage documentation](https://docs.mau.fi/bridges/go/imessage/index.html)

## Comparable tools

### OpaVote

- [Voting methods](https://www.opavote.com/methods)
- [Single transferable vote](https://www.opavote.com/methods/single-transferable-vote)
- [Help overview](https://opavote.com/help/overview)
- [Pricing](https://www.opavote.com/pricing)
- [OpaVote on Capterra](https://www.capterra.com/p/172746/OpaVote/) (third-party)

### OpenSlides

- [Functions](https://openslides.com/en/functions/)
- [Polls and voting](https://openslides.com/en/functions/polls-and-voting/)
- [Electronic voting](https://openslides.com/en/electronic-voting/)
- [Elections](https://openslides.com/en/functions/elections/)
- [Secret ballots: how does that work?](https://support.openslides.com/help/en-gb/10/27)
- [Version history](https://support.openslides.com/help/en-gb/45-about-openslides/80-version-history)

## Voting methods and delegation

- [STAR Voting technical specifications](https://www.starvoting.org/technical_specifications)
- [STAR voting (Wikipedia)](https://en.wikipedia.org/wiki/STAR_voting)
- [LiquidFeedback (Wikipedia)](https://en.wikipedia.org/wiki/LiquidFeedback)
- [Grossi and Nitsche, Delegations as adaptive representation patterns (arXiv, 2025)](https://arxiv.org/abs/2506.09789)

## Loomio's Slack history

- [Should we integrate Loomio into Slack? (Loomio discussion)](https://www.loomio.com/d/G3s9vqau/should-we-integrate-loomio-into-slack)
- [Loomio bot in the Slack app directory](https://slack.com/apps/A2NFV56V7-loomiobot)
- Commits `17be8e2988` (unified webhooks, #6461, 2020) and `8993519b76` (removal of the remaining Slack app code, 2021)

## Repository references

| Topic | Path |
| --- | --- |
| Topics and timelines | `app/models/topic.rb`, `app/models/topic_item.rb` |
| Poll types and templates | `config/poll_types.yml`, `config/poll_templates.yml` |
| STV counting | `app/services/stv_count_service.rb` |
| Poll export (CSV, BLT) | `app/extras/poll_exporter.rb` |
| Markdown results | `app/services/poll_markdown_results_service.rb` |
| Anonymous ballots | `app/models/anonymous_ballot.rb`, `app/models/anonymous_ballot_choice.rb` |
| Chat integrations | `app/models/chatbot.rb`, `app/services/chatbot_service.rb`, `app/extras/clients/matrix.rb`, `app/views/chatbot/` |
| Inbound email | `app/services/inbound_email_service.rb` |
| Email actions | `app/controllers/email_actions_controller.rb` |
| Notification deliveries | `app/models/notification_delivery.rb`, `docs/system/notification_delivery_plan.md` |
| Identities and linking | `app/models/identity.rb`, `app/services/identity_service.rb`, `config/providers.yml` |
| Account merge and redaction | `app/workers/migrate_user_worker.rb`, `app/workers/redact_user_worker.rb` |
| Email reply attribution and aliases | `app/services/inbound_email_service.rb`, `app/models/member_email_alias.rb` |
| Authentication policy | `docs/system/authentication.md` |
| Mobile authentication | `ios/docs/MOBILE_AUTH_PROTOCOL.md` |
| Delegates (restricted electorate) | `docs/help/en/user_manual/groups/delegated_voters` |
| Code style and state conventions | `docs/agents/code_style.md` |
