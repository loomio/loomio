# frozen_string_literal: true

require "json"
module Crm
  class EventStream
    Stream = Struct.new(:name, :id_column, :sql, :time_cursor, keyword_init: true)
    Batch = Struct.new(:last_id, :last_sort, :events, keyword_init: true)

    # Every event carries a top-level group_id (the loomio group it belongs to,
    # directly or indirectly; NULL for account-level events like signup/session).
    # Sendwich resolves that to a surrogate organization_id.
    #
    # meta_json is kept lean — ids, enums and flags only. We do NOT copy
    # discussion/poll titles or bodies (needs customer permission). The one
    # exception is the low-volume groups stream, which carries group name /
    # handle so CRM can populate the organization record (never group description).
    STREAMS = [
      Stream.new(name: "users", id_column: "users.id", sql: <<~SQL.squish),
        SELECT users.id AS cursor_id,
               'user:' || users.id AS external_id,
               'signup' AS kind,
               users.created_at AS occurred_at,
               users.email AS person_email,
               users.name AS person_name,
               NULL::integer AS group_id,
               jsonb_build_object('user_id', users.id) AS meta_json
        FROM users
        WHERE users.email IS NOT NULL AND users.created_at IS NOT NULL
      SQL
      Stream.new(name: "groups", id_column: "groups.id", sql: <<~SQL.squish),
        SELECT groups.id AS cursor_id,
               'group:' || groups.id AS external_id,
               'group_created' AS kind,
               groups.created_at AS occurred_at,
               creators.email AS person_email,
               creators.name AS person_name,
               groups.id AS group_id,
               jsonb_build_object(
                 'parent_id', groups.parent_id,
                 'parent_key', parents.key,
                 'key', groups.key,
                 'name', groups.name,
                 'full_name', groups.full_name,
                 'handle', groups.handle,
                 'category', groups.category,
                 'subscription_id', groups.subscription_id
               ) AS meta_json
        FROM groups
        LEFT JOIN users creators ON creators.id = groups.creator_id
        LEFT JOIN groups parents ON parents.id = groups.parent_id
        WHERE groups.created_at IS NOT NULL
      SQL
      # Subscription lifecycle events are keyed by subscription, but one
      # subscription can cover several root groups. Emit a current snapshot
      # per group so the sink never has to infer that many-to-one mapping.
      # updated_at makes assignment and subscription changes resumable.
      Stream.new(name: "group_subscriptions", id_column: "groups.id", time_cursor: true, sql: <<~SQL.squish),
        SELECT groups.id AS cursor_id,
               'group:' || groups.id || ':subscription' AS external_id,
               'subscription_snapshot' AS kind,
               GREATEST(groups.updated_at, COALESCE(subscriptions.updated_at, groups.updated_at)) AS occurred_at,
               owners.email AS person_email,
               owners.name AS person_name,
               groups.id AS group_id,
               jsonb_build_object(
                 'subscription_id', subscriptions.id,
                 'plan', COALESCE(subscriptions.plan, 'free'),
                 'state', COALESCE(subscriptions.state, 'active'),
                 'payment_method', COALESCE(NULLIF(subscriptions.payment_method, ''), 'none'),
                 'expires_at', subscriptions.expires_at,
                 'members_count', subscriptions.members_count,
                 'inherited', groups.parent_id IS NOT NULL,
                 'active', CASE
                   WHEN subscriptions.id IS NULL THEN TRUE
                   ELSE subscriptions.state IN ('active', 'pending')
                     AND (subscriptions.expires_at IS NULL OR subscriptions.expires_at > NOW())
                 END
               ) AS meta_json
        FROM groups
        LEFT JOIN groups parents ON parents.id = groups.parent_id
        LEFT JOIN subscriptions ON subscriptions.id = COALESCE(groups.subscription_id, parents.subscription_id)
        LEFT JOIN users owners ON owners.id = subscriptions.owner_id
        WHERE groups.updated_at IS NOT NULL
      SQL
      Stream.new(name: "group_admins", id_column: "groups.id", time_cursor: true, sql: <<~SQL.squish),
        SELECT groups.id AS cursor_id,
               'group:' || groups.id || ':admins' AS external_id,
               'group_admins_snapshot' AS kind,
               GREATEST(groups.updated_at, COALESCE(MAX(memberships.updated_at), groups.updated_at)) AS occurred_at,
               NULL AS person_email,
               NULL AS person_name,
               groups.id AS group_id,
               jsonb_build_object(
                 'admins', COALESCE(
                   jsonb_agg(jsonb_build_object('email', users.email, 'name', users.name))
                     FILTER (WHERE memberships.admin = TRUE AND memberships.revoked_at IS NULL AND users.email IS NOT NULL),
                   '[]'::jsonb
                 )
               ) AS meta_json
        FROM groups
        LEFT JOIN memberships ON memberships.group_id = groups.id
        LEFT JOIN users ON users.id = memberships.user_id
        WHERE groups.updated_at IS NOT NULL
        GROUP BY groups.id
      SQL
      Stream.new(name: "membership_invitations", id_column: "memberships.id", sql: <<~SQL.squish),
        SELECT memberships.id AS cursor_id,
               'membership:' || memberships.id || CASE WHEN memberships.inviter_id IS NULL THEN ':joined' ELSE ':invited' END AS external_id,
               CASE WHEN memberships.inviter_id IS NULL THEN 'member_joined' ELSE 'member_invited' END AS kind,
               memberships.created_at AS occurred_at,
               COALESCE(inviters.email, members.email) AS person_email,
               COALESCE(inviters.name, members.name) AS person_name,
               memberships.group_id AS group_id,
               jsonb_build_object(
                 'membership_id', memberships.id,
                 'actor_id', inviters.id,
                 'invitee_id', members.id,
                 'invitee_email', members.email,
                 'invitee_name', members.name,
                 'user_id', memberships.user_id
               ) AS meta_json
        FROM memberships
        LEFT JOIN users members ON members.id = memberships.user_id
        LEFT JOIN users inviters ON inviters.id = memberships.inviter_id
        WHERE memberships.created_at IS NOT NULL
      SQL
      Stream.new(name: "membership_acceptances", id_column: "notifications.id", sql: <<~SQL.squish),
        SELECT notifications.id AS cursor_id,
               'loomio_notification:' || notifications.id AS external_id,
               'membership_accepted' AS kind,
               notifications.created_at AS occurred_at,
               members.email AS person_email,
               members.name AS person_name,
               memberships.group_id AS group_id,
               jsonb_build_object(
                 'membership_id', memberships.id,
                 'user_id', memberships.user_id
               ) AS meta_json
        FROM notifications
        INNER JOIN memberships ON notifications.subject_type = 'Membership' AND notifications.subject_id = memberships.id
        LEFT JOIN users members ON members.id = memberships.user_id
        WHERE notifications.kind = 'invitation_accepted' AND notifications.created_at IS NOT NULL
      SQL
      Stream.new(name: "membership_revocations", id_column: "memberships.id", time_cursor: true, sql: <<~SQL.squish),
        SELECT memberships.id AS cursor_id,
               'membership:' || memberships.id || ':revoked' AS external_id,
               'membership_revoked' AS kind,
               memberships.revoked_at AS occurred_at,
               members.email AS person_email,
               members.name AS person_name,
               memberships.group_id AS group_id,
               jsonb_build_object(
                 'membership_id', memberships.id,
                 'user_id', memberships.user_id,
                 'revoker_id', revokers.id,
                 'revoker_email', revokers.email,
                 'revoker_name', revokers.name
               ) AS meta_json
        FROM memberships
        LEFT JOIN users members ON members.id = memberships.user_id
        LEFT JOIN users revokers ON revokers.id = memberships.revoker_id
        WHERE memberships.revoked_at IS NOT NULL
      SQL
      Stream.new(name: "discussions", id_column: "discussions.id", sql: <<~SQL.squish),
        SELECT discussions.id AS cursor_id,
               'discussion:' || discussions.id AS external_id,
               'discussion_created' AS kind,
               discussions.created_at AS occurred_at,
               authors.email AS person_email,
               authors.name AS person_name,
               topics.group_id AS group_id,
               jsonb_build_object(
                 'discussion_id', discussions.id,
                 'topic_id', discussions.topic_id
               ) AS meta_json
        FROM discussions
        LEFT JOIN users authors ON authors.id = discussions.author_id
        LEFT JOIN topics ON topics.id = discussions.topic_id
        WHERE discussions.created_at IS NOT NULL AND discussions.discarded_at IS NULL
      SQL
      Stream.new(name: "polls", id_column: "polls.id", sql: <<~SQL.squish),
        SELECT polls.id AS cursor_id,
               'poll:' || polls.id AS external_id,
               'poll_created' AS kind,
               polls.created_at AS occurred_at,
               authors.email AS person_email,
               authors.name AS person_name,
               topics.group_id AS group_id,
               jsonb_build_object(
                 'poll_id', polls.id,
                 'poll_type', polls.poll_type,
                 'topic_id', polls.topic_id
               ) AS meta_json
        FROM polls
        LEFT JOIN users authors ON authors.id = polls.author_id
        LEFT JOIN topics ON topics.id = polls.topic_id
        WHERE polls.created_at IS NOT NULL AND polls.discarded_at IS NULL
      SQL
      Stream.new(name: "outcomes", id_column: "outcomes.id", sql: <<~SQL.squish),
        SELECT outcomes.id AS cursor_id,
               'outcome:' || outcomes.id AS external_id,
               'poll_outcome_created' AS kind,
               outcomes.created_at AS occurred_at,
               authors.email AS person_email,
               authors.name AS person_name,
               topics.group_id AS group_id,
               jsonb_build_object(
                 'outcome_id', outcomes.id,
                 'poll_id', outcomes.poll_id,
                 'poll_type', polls.poll_type,
                 'topic_id', polls.topic_id
               ) AS meta_json
        FROM outcomes
        LEFT JOIN users authors ON authors.id = outcomes.author_id
        LEFT JOIN polls ON polls.id = outcomes.poll_id
        LEFT JOIN topics ON topics.id = polls.topic_id
        WHERE outcomes.created_at IS NOT NULL
      SQL
      Stream.new(name: "stances", id_column: "stances.id", time_cursor: true, sql: <<~SQL.squish),
        SELECT stances.id AS cursor_id,
               'stance:' || stances.id AS external_id,
               'vote_cast' AS kind,
               stances.cast_at AS occurred_at,
               participants.email AS person_email,
               participants.name AS person_name,
               topics.group_id AS group_id,
               jsonb_build_object(
                 'stance_id', stances.id,
                 'poll_id', stances.poll_id,
                 'poll_type', polls.poll_type,
                 'topic_id', polls.topic_id
               ) AS meta_json
        FROM stances
        LEFT JOIN users participants ON participants.id = stances.participant_id
        LEFT JOIN polls ON polls.id = stances.poll_id
        LEFT JOIN topics ON topics.id = polls.topic_id
        WHERE stances.cast_at IS NOT NULL AND stances.redacted_at IS NULL
      SQL
      Stream.new(name: "subscription_starts", id_column: "subscriptions.id", sql: <<~SQL.squish),
        SELECT subscriptions.id AS cursor_id,
               'subscription:' || subscriptions.id || ':started' AS external_id,
               'subscription_started' AS kind,
               COALESCE(subscriptions.activated_at, subscriptions.created_at) AS occurred_at,
               owners.email AS person_email,
               owners.name AS person_name,
               owner_groups.id AS group_id,
               jsonb_build_object(
                 'subscription_id', subscriptions.id,
                 'plan', subscriptions.plan,
                 'state', subscriptions.state,
                 'payment_method', subscriptions.payment_method,
                 'expires_at', subscriptions.expires_at,
                 'members_count', subscriptions.members_count
               ) AS meta_json
        FROM subscriptions
        LEFT JOIN users owners ON owners.id = subscriptions.owner_id
        LEFT JOIN groups owner_groups ON owner_groups.subscription_id = subscriptions.id AND owner_groups.parent_id IS NULL
        WHERE COALESCE(subscriptions.activated_at, subscriptions.created_at) IS NOT NULL
          AND subscriptions.state IS NOT NULL
          AND subscriptions.state != 'pending'
      SQL
      Stream.new(name: "subscription_renewals", id_column: "subscriptions.id", sql: <<~SQL.squish),
        SELECT subscriptions.id AS cursor_id,
               'subscription:' || subscriptions.id || ':renewed' AS external_id,
               'subscription_renewed' AS kind,
               subscriptions.renewed_at AS occurred_at,
               owners.email AS person_email,
               owners.name AS person_name,
               owner_groups.id AS group_id,
               jsonb_build_object(
                 'subscription_id', subscriptions.id,
                 'plan', subscriptions.plan,
                 'state', subscriptions.state,
                 'payment_method', subscriptions.payment_method,
                 'members_count', subscriptions.members_count
               ) AS meta_json
        FROM subscriptions
        LEFT JOIN users owners ON owners.id = subscriptions.owner_id
        LEFT JOIN groups owner_groups ON owner_groups.subscription_id = subscriptions.id AND owner_groups.parent_id IS NULL
        WHERE subscriptions.renewed_at IS NOT NULL
      SQL
      Stream.new(name: "trial_ends", id_column: "subscriptions.id", time_cursor: true, sql: <<~SQL.squish),
        SELECT subscriptions.id AS cursor_id,
               'subscription:' || subscriptions.id || ':trial-ended' AS external_id,
               'subscription_trial_ended' AS kind,
               subscriptions.expires_at AS occurred_at,
               owners.email AS person_email,
               owners.name AS person_name,
               owner_groups.id AS group_id,
               jsonb_build_object(
                 'subscription_id', subscriptions.id,
                 'plan', subscriptions.plan,
                 'state', subscriptions.state,
                 'payment_method', subscriptions.payment_method,
                 'members_count', subscriptions.members_count,
                 'ended_reason', 'expired'
               ) AS meta_json
        FROM subscriptions
        LEFT JOIN users owners ON owners.id = subscriptions.owner_id
        LEFT JOIN groups owner_groups ON owner_groups.subscription_id = subscriptions.id AND owner_groups.parent_id IS NULL
        WHERE subscriptions.plan = 'trial'
          AND subscriptions.expires_at IS NOT NULL
          AND subscriptions.expires_at >= NOW() - INTERVAL '90 days'
          AND subscriptions.expires_at <= NOW()
      SQL
      Stream.new(name: "subscription_cancellations", id_column: "subscriptions.id", sql: <<~SQL.squish),
        SELECT subscriptions.id AS cursor_id,
               'subscription:' || subscriptions.id || ':canceled' AS external_id,
               'subscription_canceled' AS kind,
               subscriptions.canceled_at AS occurred_at,
               owners.email AS person_email,
               owners.name AS person_name,
               owner_groups.id AS group_id,
               jsonb_build_object(
                 'subscription_id', subscriptions.id,
                 'plan', subscriptions.plan,
                 'state', subscriptions.state,
                 'payment_method', subscriptions.payment_method,
                 'members_count', subscriptions.members_count
               ) AS meta_json
        FROM subscriptions
        LEFT JOIN users owners ON owners.id = subscriptions.owner_id
        LEFT JOIN groups owner_groups ON owner_groups.subscription_id = subscriptions.id AND owner_groups.parent_id IS NULL
        WHERE subscriptions.canceled_at IS NOT NULL
      SQL
      Stream.new(name: "comments", id_column: "comments.id", sql: <<~SQL.squish),
        SELECT comments.id AS cursor_id,
               'comment:' || comments.id AS external_id,
               'comment_created' AS kind,
               comments.created_at AS occurred_at,
               authors.email AS person_email,
               authors.name AS person_name,
               topics.group_id AS group_id,
               jsonb_build_object(
                 'comment_id', comments.id,
                 'topic_id', topics.id,
                 'discussion_id', CASE WHEN topics.topicable_type = 'Discussion' THEN topics.topicable_id END
               ) AS meta_json
        FROM comments
        LEFT JOIN users authors ON authors.id = comments.user_id
        LEFT JOIN topic_items ON topic_items.itemable_type = 'Comment' AND topic_items.itemable_id = comments.id
        LEFT JOIN topic_items parent_topic_items ON comments.parent_type = 'Comment' AND parent_topic_items.itemable_type = 'Comment' AND parent_topic_items.itemable_id = comments.parent_id
        LEFT JOIN discussions parent_discussions ON comments.parent_type = 'Discussion' AND parent_discussions.id = comments.parent_id
        LEFT JOIN topics ON topics.id = COALESCE(topic_items.topic_id, parent_topic_items.topic_id, parent_discussions.topic_id)
        WHERE comments.created_at IS NOT NULL AND comments.discarded_at IS NULL
      SQL
      Stream.new(name: "reactions", id_column: "reactions.id", sql: <<~SQL.squish),
        SELECT reactions.id AS cursor_id,
               'reaction:' || reactions.id AS external_id,
               'reaction_created' AS kind,
               reactions.created_at AS occurred_at,
               reactors.email AS person_email,
               reactors.name AS person_name,
               topics.group_id AS group_id,
               jsonb_build_object(
                 'reaction_id', reactions.id,
                 'reaction', reactions.reaction,
                 'reactable_type', reactions.reactable_type,
                 'reactable_id', reactions.reactable_id,
                 'topic_id', topics.id
               ) AS meta_json
        FROM reactions
        LEFT JOIN users reactors ON reactors.id = reactions.user_id
        LEFT JOIN topic_items ON topic_items.itemable_type = reactions.reactable_type AND topic_items.itemable_id = reactions.reactable_id
        LEFT JOIN discussions reacted_discussions ON reactions.reactable_type = 'Discussion' AND reacted_discussions.id = reactions.reactable_id
        LEFT JOIN polls reacted_polls ON reactions.reactable_type = 'Poll' AND reacted_polls.id = reactions.reactable_id
        LEFT JOIN stances reacted_stances ON reactions.reactable_type = 'Stance' AND reacted_stances.id = reactions.reactable_id
        LEFT JOIN polls stance_polls ON stance_polls.id = reacted_stances.poll_id
        LEFT JOIN outcomes reacted_outcomes ON reactions.reactable_type = 'Outcome' AND reacted_outcomes.id = reactions.reactable_id
        LEFT JOIN polls outcome_polls ON outcome_polls.id = reacted_outcomes.poll_id
        LEFT JOIN comments reacted_comments ON reactions.reactable_type = 'Comment' AND reacted_comments.id = reactions.reactable_id
        LEFT JOIN topic_items reacted_parent_items ON reacted_comments.parent_type = 'Comment' AND reacted_parent_items.itemable_type = 'Comment' AND reacted_parent_items.itemable_id = reacted_comments.parent_id
        LEFT JOIN discussions reacted_parent_discussions ON reacted_comments.parent_type = 'Discussion' AND reacted_parent_discussions.id = reacted_comments.parent_id
        LEFT JOIN topics ON topics.id = COALESCE(topic_items.topic_id, reacted_discussions.topic_id, reacted_polls.topic_id, stance_polls.topic_id, outcome_polls.topic_id, reacted_parent_items.topic_id, reacted_parent_discussions.topic_id)
        WHERE reactions.created_at IS NOT NULL
      SQL
      Stream.new(name: "chatbots", id_column: "chatbots.id", sql: <<~SQL.squish),
        SELECT chatbots.id AS cursor_id,
               'chatbot:' || chatbots.id AS external_id,
               'added_chatbot' AS kind,
               chatbots.created_at AS occurred_at,
               authors.email AS person_email,
               authors.name AS person_name,
               chatbots.group_id AS group_id,
               jsonb_build_object(
                 'chatbot_id', chatbots.id,
                 'author_id', chatbots.author_id,
                 'kind', chatbots.kind,
                 'webhook_kind', chatbots.webhook_kind
               ) AS meta_json
        FROM chatbots
        LEFT JOIN users authors ON authors.id = chatbots.author_id
        WHERE chatbots.created_at IS NOT NULL
      SQL
      Stream.new(name: "sessions", id_column: "sessions.id", sql: <<~SQL.squish)
        SELECT sessions.id AS cursor_id,
               'session:' || sessions.id AS external_id,
               'session_started' AS kind,
               sessions.created_at AS occurred_at,
               users.email AS person_email,
               users.name AS person_name,
               NULL::integer AS group_id,
               jsonb_build_object(
                 'session_id', sessions.id,
                 'user_id', sessions.user_id,
                 'ip_address', sessions.ip_address
               ) AS meta_json
        FROM sessions
        LEFT JOIN users ON users.id = sessions.user_id
        WHERE sessions.created_at IS NOT NULL
      SQL
    ].index_by(&:name).freeze

    def stream_names
      STREAMS.keys
    end

    def cursor_type(stream_name)
      STREAMS.fetch(stream_name).time_cursor ? "time" : "id"
    end

    def batch(stream_name:, after_id:, after_sort: nil, limit:)
      stream = STREAMS.fetch(stream_name)
      return time_batch(stream, after_id:, after_sort:, limit:) if stream.time_cursor

      id_batch(stream, after_id:, limit:)
    end

    private

    def id_batch(stream, after_id:, limit:)
      rows = ActiveRecord::Base.connection.exec_query(<<~SQL.squish).to_a
        #{stream.sql}
        AND #{stream.id_column} > #{Integer(after_id)}
        ORDER BY #{stream.id_column}
        FETCH FIRST #{Integer(limit)} ROWS WITH TIES
      SQL

      Batch.new(
        last_id: rows.last&.fetch("cursor_id").to_i,
        last_sort: nil,
        events: rows.map { |row| event_from(row) }
      )
    end

    def time_batch(stream, after_id:, after_sort:, limit:)
      cursor_sort = "(EXTRACT(EPOCH FROM sub.occurred_at) * 1000000)::bigint"
      predicate = if after_sort.nil?
        "TRUE"
      else
        cursor_time = "to_timestamp(#{Integer(after_sort)} / 1000000.0) AT TIME ZONE 'UTC'"
        "(sub.occurred_at, sub.cursor_id) > (#{cursor_time}, #{Integer(after_id)})"
      end

      rows = ActiveRecord::Base.connection.exec_query(<<~SQL.squish).to_a
        SELECT sub.*, #{cursor_sort} AS cursor_sort
        FROM (#{stream.sql}) sub
        WHERE #{predicate}
        ORDER BY sub.occurred_at, sub.cursor_id
        FETCH FIRST #{Integer(limit)} ROWS WITH TIES
      SQL

      Batch.new(
        last_id: rows.last&.fetch("cursor_id").to_i,
        last_sort: rows.last&.fetch("cursor_sort")&.to_i,
        events: rows.map { |row| event_from(row) }
      )
    end

    def event_from(row)
      {
        cursor_id: row.fetch("cursor_id"),
        cursor_sort: row["cursor_sort"],
        external_id: row.fetch("external_id"),
        kind: row.fetch("kind"),
        occurred_at: row.fetch("occurred_at").iso8601,
        person_email: row["person_email"],
        person_name: row["person_name"],
        group_id: row["group_id"],
        meta_json: coerce_meta_json(row["meta_json"])
      }
    end

    # jsonb_build_object comes back from exec_query as a raw JSON string, so
    # parse it into a Hash. Otherwise it is serialized as a JSON string over
    # the wire and Sendwich's strong params drop it (expects an object).
    def coerce_meta_json(value)
      case value
      when Hash then value
      when String then JSON.parse(value)
      else {}
      end
    rescue JSON::ParserError
      {}
    end
  end
end
