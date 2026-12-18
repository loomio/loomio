# Current state

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md).

This page describes what Loomio does today. It is based on the code in this repository as of December 2026.

## Decisions

A `Topic` (`app/models/topic.rb`) is the container for a thread. It holds either a Discussion or a standalone Poll, along with a timeline of `TopicItem`s: new comments, votes cast, outcomes, edits and so on. A poll is made of `PollOption`s, and each participant's vote is a `Stance` with one or more `StanceChoice`s. The group records the result as an `Outcome`.

Loomio has ten poll types, defined in `config/poll_types.yml`: proposal, poll, count, check, question, meeting (time poll), dot vote, score, ranked choice and STV. Process templates such as consent, consensus, advice and majority are defined in `config/poll_templates.yml`. Polls can also use:

- quorum, and vote share requirements on each option;
- vote weights (`VoteWeight`);
- anonymous ballots (`AnonymousBallot`, `AnonymousBallotChoice`, `AnonymousPollVoter`);
- hidden results;
- scheduled opening and closing.

Counting happens on the server. STV uses `app/services/stv_count_service.rb`, which has Scottish and Meek counters, and stores round-by-round results in `custom_fields['stv_results']`. Rank (`ranked_choice`) gives points by position. It is not instant-runoff voting (`docs/help/en/user_manual/polls/rank`).

A group admin can mark members as *delegates* (`Membership#delegate`). A poll can then be limited to delegates (`docs/help/en/user_manual/groups/delegated_voters`). This restricts who may vote. It does not let anyone vote on someone else's behalf.

## Chat integrations

Chat integrations send messages in one direction, from Loomio to the chat platform.

- **Webhooks:** Slack, Microsoft Teams, Discord, Mattermost and Webex, plus any service that accepts Markdown webhooks (`app/models/chatbot.rb`).
- **Matrix:** a bot access token and room ID (`app/extras/clients/matrix.rb`).
- `ChatbotService.publish_topic_item!` (`app/services/chatbot_service.rb`) posts the timeline item kinds each integration subscribes to. A person can also send a notification to an integration manually.
- Messages are rendered for each platform by components in `app/views/chatbot/` (Slack, Markdown, Matrix). They carry link buttons back to Loomio.

## Email

Email works in both directions.

- Replies to notification emails become comments. Messages sent to a group's address start new threads, and unknown senders wait in a moderation queue (`app/services/inbound_email_service.rb`, Action Mailbox).
- One-click email actions cover unsubscribing, marking as read and setting notification volume (`app/controllers/email_actions_controller.rb`). People cannot vote from an email.

## Push and native apps

- Web push is built in. Native push goes through the push relay (`push-relay/`), which sends no notification content.
- The iOS, Android and desktop apps run each server's web app inside an embedded browser view. Native code handles connecting to servers, signing in, the activity list and notifications.
- The mobile authentication protocol (`ios/docs/MOBILE_AUTH_PROTOCOL.md`) issues tokens with these scopes only: `activity:read activity:write notifications:manage relay:register web_session:create device:revoke`. Native code cannot vote or comment directly.

## History: Loomio's interactive Slack app

Loomio once had an interactive Slack app:

- `/loomio <poll type> <title>` started a poll from Slack (`Slack::Initiator`).
- Members voted with message buttons (`Slack::Participator`).
- Both needed a linked Slack identity for each person.

The app was replaced by unified webhooks in 2020 (commit `17be8e2988`, pull request #6461). The leftover code was removed in 2021 (`8993519b76`, "remove dead slack stuff"). The repository does not record why. Because this proposal suggests going back toward interactive chat, the reasons matter. They are the first open question in [Roadmap and open questions](roadmap-and-questions.md).

## What the extensions can build on

- **Services enforce the rules.** Writes go through `StanceService`, `CommentService` and `PollService`, which check permissions and validate ballots (`ValidatesBallot`). An action that arrives from chat can call the same services with the linked user as the actor. It needs no new rules of its own.
- **Notification deliveries have channels.** `NotificationDelivery::CHANNELS` is `%w[in_app email push chatbot]` (`app/models/notification_delivery.rb`). The design is in `docs/system/notification_delivery_plan.md`. Interactive chat delivery fits that model as another channel.
- **Identities.** `Identity` (table `omniauth_identities`) already links Loomio users to outside accounts for sign-in (`config/providers.yml`: OAuth, SAML, Google, Nextcloud). A newly seen identity is held as pending until a signed-in user deliberately links it (`app/services/identity_service.rb`). Merging accounts moves identities (`app/workers/migrate_user_worker.rb`), and redacting an account deletes them (`app/workers/redact_user_worker.rb`). Linked chat accounts can use the same model and inherit this behaviour. See [Identity: who is acting](identity-linking.md).
- **Email already ties actions to a user without a sign-in.** A reply to a notification is attributed by its reply-to address, which carries the user's ID and a per-user secret (`email_api_key`). Mail to a group's address is attributed only if the sender address matches the member's account email or an alias approved by a group admin (`MemberEmailAlias`); anything else is held for moderation. The same pattern of a secret issued by Loomio, not a claimed address, applies to SMS reply codes.
- **Authentication policy.** `docs/system/authentication.md` requires that sites using only single sign-on expose no other way to sign in. Linked chat accounts must therefore authorize actions only, never sign-ins.
- **Server-side counting.** The STV count service is a model for new counting methods.
