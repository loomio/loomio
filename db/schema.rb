# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.2].define(version: 2027_01_02_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "citext"
  enable_extension "hstore"
  enable_extension "pg_stat_statements"
  enable_extension "pg_trgm"
  enable_extension "pgcrypto"
  enable_extension "plpgsql"

  create_table "account_completion_proofs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.boolean "name_managed", default: false, null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["expires_at"], name: "index_account_completion_proofs_on_expires_at"
    t.index ["user_id"], name: "index_account_completion_proofs_on_user_id"
  end

  create_table "action_mailbox_inbound_emails", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "message_checksum", null: false
    t.string "message_id", null: false
    t.datetime "processing_completed_at"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["message_id", "id"], name: "index_inbound_emails_on_message_id_and_id"
    t.index ["message_id", "message_checksum"], name: "index_action_mailbox_inbound_emails_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["id"], name: "active_storage_blobs_idx", unique: true
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "anonymous_ballot_choices", id: false, force: :cascade do |t|
    t.uuid "anonymous_ballot_id", null: false
    t.bigint "poll_option_id", null: false
    t.integer "score", default: 1, null: false
    t.index ["anonymous_ballot_id", "poll_option_id"], name: "index_anonymous_ballot_choices_on_ballot_and_option", unique: true
    t.index ["anonymous_ballot_id"], name: "index_anonymous_ballot_choices_on_anonymous_ballot_id"
    t.index ["poll_option_id"], name: "index_anonymous_ballot_choices_on_poll_option_id"
  end

  add_check_constraint "anonymous_ballot_choices", "score >= 0", name: "anonymous_ballot_choices_score_nonnegative", validate: false

  create_table "anonymous_ballots", id: :uuid, default: -> { "public.gen_random_uuid()" }, force: :cascade do |t|
    t.boolean "none_of_the_above", default: false, null: false
    t.bigint "poll_id", null: false
    t.index ["poll_id"], name: "index_anonymous_ballots_on_poll_id"
  end

  create_table "anonymous_option_tallies", force: :cascade do |t|
    t.bigint "poll_id", null: false
    t.bigint "poll_option_id", null: false
    t.decimal "total_score", precision: 30, scale: 3, default: "0.0", null: false
    t.decimal "vote_weight", precision: 30, scale: 3, default: "0.0", null: false
    t.index ["poll_id"], name: "index_anonymous_option_tallies_on_poll_id"
    t.index ["poll_option_id"], name: "index_anonymous_option_tallies_on_poll_option_id", unique: true
    t.check_constraint "total_score >= 0::numeric", name: "anonymous_option_tallies_total_score_nonnegative"
    t.check_constraint "vote_weight >= 0::numeric", name: "anonymous_option_tallies_vote_weight_nonnegative"
  end

  create_table "anonymous_poll_voters", force: :cascade do |t|
    t.boolean "ballot_submitted", default: false, null: false
    t.boolean "group_member", default: false
    t.datetime "invited_at"
    t.bigint "inviter_id"
    t.bigint "poll_id", null: false
    t.bigint "voter_id", null: false
    t.decimal "weight", precision: 12, scale: 3, default: "1.0", null: false
    t.datetime "revoked_at"
    t.bigint "revoker_id"
    t.index ["inviter_id"], name: "index_anonymous_poll_voters_on_inviter_id"
    t.index ["poll_id", "voter_id"], name: "index_anonymous_poll_voters_on_poll_id_and_voter_id", unique: true
    t.index ["poll_id"], name: "index_anonymous_poll_voters_on_poll_id"
    t.index ["revoker_id"], name: "index_anonymous_poll_voters_on_revoker_id"
    t.index ["voter_id"], name: "index_anonymous_poll_voters_on_voter_id"
    t.check_constraint "ballot_submitted = false OR revoked_at IS NULL", name: "anonymous_poll_voters_submitted_not_revoked"
    t.check_constraint "weight >= 0::numeric", name: "anonymous_poll_voters_weight_nonnegative"
  end

  create_table "bookmarks", force: :cascade do |t|
    t.bigint "bookmarkable_id", null: false
    t.string "bookmarkable_type", null: false
    t.datetime "created_at", null: false
    t.datetime "discarded_at"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["bookmarkable_type", "bookmarkable_id"], name: "index_bookmarks_on_bookmarkable"
    t.index ["discarded_at"], name: "index_bookmarks_on_discarded_at"
    t.index ["user_id", "bookmarkable_type", "bookmarkable_id"], name: "index_bookmarks_on_user_and_bookmarkable", unique: true
    t.index ["user_id"], name: "index_bookmarks_on_user_id"
  end

  create_table "calendar_invitations", force: :cascade do |t|
    t.bigint "poll_id", null: false
    t.bigint "user_id", null: false
    t.string "email", null: false
    t.string "token", null: false
    t.integer "delivered_sequence"
    t.datetime "delivered_at"
    t.integer "response_sequence"
    t.datetime "response_dtstamp"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["poll_id", "user_id"], name: "index_calendar_invitations_on_poll_id_and_user_id", unique: true
    t.index ["poll_id"], name: "index_calendar_invitations_on_poll_id"
    t.index ["token"], name: "index_calendar_invitations_on_token", unique: true
    t.index ["user_id"], name: "index_calendar_invitations_on_user_id"
  end

  create_table "calendar_subscriptions", force: :cascade do |t|
    t.bigint "membership_id", null: false
    t.string "token", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["membership_id"], name: "index_calendar_subscriptions_on_membership_id", unique: true
    t.index ["token"], name: "index_calendar_subscriptions_on_token", unique: true
  end

  create_table "chatbots", force: :cascade do |t|
    t.string "access_token"
    t.integer "author_id"
    t.string "channel"
    t.datetime "created_at", null: false
    t.string "event_kinds", array: true
    t.integer "group_id"
    t.string "kind"
    t.string "name"
    t.boolean "notification_only", default: false, null: false
    t.string "server"
    t.datetime "updated_at", null: false
    t.string "webhook_kind"
    t.index ["group_id"], name: "index_chatbots_on_group_id"
  end

  create_table "comments", id: :serial, force: :cascade do |t|
    t.jsonb "attachments", default: [], null: false
    t.text "body", default: ""
    t.string "body_format", limit: 10, default: "md", null: false
    t.string "content_locale"
    t.datetime "created_at"
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.datetime "edited_at"
    t.jsonb "link_previews", default: [], null: false
    t.integer "parent_id"
    t.string "parent_type", null: false
    t.datetime "updated_at"
    t.integer "user_id", default: 0
    t.integer "versions_count", default: 0
    t.index ["created_at"], name: "index_comments_on_created_at"
    t.index ["discarded_by"], name: "index_comments_on_discarded_by"
    t.index ["parent_type", "parent_id"], name: "index_comments_on_parent_type_and_parent_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "discussion_templates", force: :cascade do |t|
    t.boolean "allow_comments", default: true, null: false
    t.boolean "allow_reactions", default: true, null: false
    t.jsonb "attachments", default: [], null: false
    t.integer "author_id"
    t.integer "comment_length_max"
    t.string "content_locale"
    t.datetime "created_at", null: false
    t.boolean "default_to_direct_discussion", default: false, null: false
    t.text "description"
    t.string "description_format", limit: 10, default: "html", null: false
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.integer "group_id"
    t.datetime "hidden_at"
    t.integer "hider_id"
    t.string "key"
    t.jsonb "link_previews", default: [], null: false
    t.integer "max_depth", default: 3, null: false
    t.boolean "newest_first", default: false, null: false
    t.jsonb "poll_template_keys_or_ids", default: [], null: false
    t.integer "position"
    t.string "process_introduction"
    t.string "process_introduction_format", default: "html", null: false
    t.string "process_name"
    t.string "process_subtitle"
    t.boolean "public", default: false, null: false
    t.string "recipient_audience"
    t.integer "source_discussion_id"
    t.string "tags", default: [], array: true
    t.string "title"
    t.string "title_placeholder"
    t.datetime "updated_at", null: false
    t.boolean "attachments_admin_only", default: false, null: false
    t.boolean "polls_one_at_a_time", default: false, null: false
    t.index ["author_id"], name: "index_discussion_templates_on_author_id"
    t.index ["discarded_at"], name: "index_discussion_templates_on_discarded_at"
    t.index ["discarded_by"], name: "index_discussion_templates_on_discarded_by"
    t.index ["hidden_at"], name: "index_discussion_templates_on_hidden_at"
    t.index ["hider_id"], name: "index_discussion_templates_on_hider_id"
  end

  create_table "discussions", id: :serial, force: :cascade do |t|
    t.jsonb "attachments", default: [], null: false
    t.integer "author_id"
    t.string "content_locale"
    t.datetime "created_at"
    t.text "description"
    t.string "description_format", limit: 10, default: "md", null: false
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.integer "discussion_template_id"
    t.string "discussion_template_key"
    t.jsonb "info", default: {}, null: false
    t.string "key", limit: 255
    t.jsonb "link_previews", default: [], null: false
    t.string "tags", default: [], array: true
    t.boolean "template", default: false, null: false
    t.string "title", limit: 255
    t.integer "topic_id"
    t.datetime "updated_at"
    t.integer "versions_count", default: 0
    t.datetime "context_changed_at"
    t.index ["author_id"], name: "index_discussions_on_author_id"
    t.index ["created_at"], name: "index_discussions_on_created_at"
    t.index ["discarded_at"], name: "index_discussions_on_discarded_at", where: "(discarded_at IS NULL)"
    t.index ["discarded_by"], name: "index_discussions_on_discarded_by"
    t.index ["key"], name: "index_discussions_on_key", unique: true
    t.index ["tags"], name: "index_discussions_on_tags", using: :gin
    t.index ["template"], name: "index_discussions_on_template", where: "(template IS TRUE)"
    t.index ["topic_id"], name: "index_discussions_on_topic_id"
  end

  create_table "email_suppressions", force: :cascade do |t|
    t.string "clear_method"
    t.datetime "cleared_at"
    t.bigint "cleared_by_id"
    t.datetime "created_at", null: false
    t.string "email_sha256", null: false
    t.bigint "notification_delivery_event_id"
    t.datetime "occurred_at"
    t.string "reason", null: false
    t.string "source_key", null: false
    t.datetime "updated_at", null: false
    t.index ["cleared_by_id"], name: "index_email_suppressions_on_cleared_by_id"
    t.index ["email_sha256", "id"], name: "index_email_suppressions_on_email_sha256_and_id"
    t.index ["email_sha256"], name: "index_email_suppressions_active_address", where: "(cleared_at IS NULL)"
    t.index ["notification_delivery_event_id"], name: "index_email_suppressions_on_notification_delivery_event_id"
    t.index ["source_key"], name: "index_email_suppressions_on_source_key", unique: true
  end

  create_table "forward_email_rules", force: :cascade do |t|
    t.string "email"
    t.citext "handle", null: false
  end

  create_table "group_external_calendars", force: :cascade do |t|
    t.bigint "group_id", null: false
    t.bigint "creator_id"
    t.string "name", null: false
    t.text "url", null: false
    t.string "color", default: "teal", null: false
    t.string "etag"
    t.string "last_modified"
    t.datetime "last_synced_at"
    t.string "last_error"
    t.jsonb "cached_events", default: [], null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["creator_id"], name: "index_group_external_calendars_on_creator_id"
    t.index ["group_id"], name: "index_group_external_calendars_on_group_id"
  end

  create_table "group_follows", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["group_id"], name: "index_group_follows_on_group_id"
    t.index ["user_id", "group_id"], name: "index_group_follows_on_user_id_and_group_id", unique: true
    t.index ["user_id"], name: "index_group_follows_on_user_id"
  end

  create_table "group_handle_redirects", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.citext "handle", null: false
    t.datetime "updated_at", null: false
    t.index ["group_id", "handle"], name: "index_group_handle_redirects_on_group_id_and_handle", unique: true
    t.index ["group_id"], name: "index_group_handle_redirects_on_group_id"
    t.index ["handle"], name: "index_group_handle_redirects_on_handle", unique: true
  end

  create_table "groups", id: :serial, force: :cascade do |t|
    t.integer "admin_memberships_count", default: 0, null: false
    t.string "admin_tags"
    t.boolean "admins_can_edit_user_content", default: true, null: false
    t.jsonb "attachments", default: [], null: false
    t.string "category"
    t.string "city"
    t.string "content_locale"
    t.string "country"
    t.datetime "created_at"
    t.integer "creator_id"
    t.text "description"
    t.string "description_format", limit: 10, default: "md", null: false
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.string "discussion_privacy_options", default: "private_only", null: false
    t.integer "discussions_count", default: 0, null: false
    t.string "full_name", limit: 255
    t.citext "handle"
    t.jsonb "info", default: {}, null: false
    t.boolean "is_visible_to_parent_members", default: false, null: false
    t.boolean "is_visible_to_public", default: true, null: false
    t.string "key", limit: 255
    t.jsonb "link_previews", default: [], null: false
    t.boolean "listed_in_explore", default: false, null: false
    t.boolean "members_can_add_guests", default: true, null: false
    t.boolean "members_can_add_members", default: false, null: false
    t.boolean "members_can_announce", default: true, null: false
    t.boolean "members_can_create_subgroups", default: false, null: false
    t.boolean "members_can_create_tags", default: true, null: false
    t.boolean "members_can_create_templates", default: false, null: false
    t.boolean "members_can_delete_comments", default: true, null: false
    t.boolean "members_can_edit_comments", default: true
    t.boolean "members_can_edit_discussions", default: true, null: false
    t.boolean "members_can_raise_motions", default: true, null: false
    t.boolean "members_can_start_discussions", default: true, null: false
    t.boolean "members_can_vote", default: true, null: false
    t.string "membership_granted_upon", default: "approval", null: false
    t.integer "memberships_count", default: 0, null: false
    t.string "name", limit: 255
    t.boolean "non_members_can_start_discussions", default: false, null: false
    t.integer "org_members_count", default: 0, null: false
    t.integer "parent_id"
    t.boolean "parent_members_can_see_discussions", default: false, null: false
    t.integer "pending_memberships_count", default: 0, null: false
    t.integer "poll_templates_count", default: 0, null: false
    t.integer "polls_count", default: 0, null: false
    t.string "region"
    t.string "request_to_join_prompt"
    t.integer "subscription_id"
    t.integer "theme_id"
    t.string "token"
    t.datetime "updated_at"
    t.virtual "is_root", type: :boolean, as: "(parent_id IS NULL)", stored: true
    t.virtual "parent_is_root", type: :boolean, as: "\nCASE\n    WHEN (parent_id IS NOT NULL) THEN true\n    ELSE NULL::boolean\nEND", stored: true
    t.boolean "calendar_enabled", default: false, null: false
    t.boolean "tasks_enabled", default: true, null: false
    t.boolean "moderators_can_add_members", default: false, null: false
    t.index ["created_at"], name: "index_groups_on_created_at"
    t.index ["creator_id"], name: "index_groups_on_creator_id"
    t.index ["discarded_at"], name: "index_groups_on_discarded_at", where: "(discarded_at IS NULL)"
    t.index ["full_name"], name: "index_groups_on_full_name"
    t.index ["handle"], name: "index_groups_on_handle", unique: true
    t.index ["id", "is_root"], name: "index_groups_on_id_and_is_root", unique: true
    t.index ["key"], name: "index_groups_on_key", unique: true
    t.index ["name"], name: "index_groups_on_name"
    t.index ["parent_id"], name: "index_groups_on_parent_id"
    t.index ["subscription_id"], name: "groups_subscription_id_idx"
    t.index ["token"], name: "index_groups_on_token", unique: true
  end

  create_table "help_bot_questions", force: :cascade do |t|
    t.string "summary", null: false
    t.string "locale", default: "en", null: false
    t.string "source", default: "help", null: false
    t.jsonb "cited_paths", default: [], null: false
    t.boolean "answered_from_docs", default: false, null: false
    t.datetime "reported_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "conversation_id"
    t.integer "turn_number", default: 1, null: false
    t.text "question"
    t.text "answer"
    t.index ["answered_from_docs"], name: "index_help_bot_questions_on_answered_from_docs"
    t.index ["conversation_id"], name: "index_help_bot_questions_on_conversation_id"
    t.index ["created_at"], name: "index_help_bot_questions_on_created_at"
    t.index ["locale"], name: "index_help_bot_questions_on_locale"
    t.index ["reported_at"], name: "index_help_bot_questions_on_reported_at"
  end

  create_table "legacy_anonymous_vote_reasons", primary_key: "anonymous_ballot_id", id: :uuid, default: nil, force: :cascade do |t|
    t.text "body", null: false
  end

  create_table "login_tokens", id: :serial, force: :cascade do |t|
    t.integer "code", null: false
    t.datetime "created_at"
    t.integer "failed_attempts", default: 0, null: false
    t.boolean "is_reactivation", default: false, null: false
    t.string "redirect"
    t.string "token"
    t.datetime "updated_at"
    t.integer "user_id"
    t.datetime "used_at"
    t.index ["token"], name: "index_login_tokens_on_token"
  end

  create_table "member_email_aliases", force: :cascade do |t|
    t.integer "author_id", null: false
    t.datetime "created_at", null: false
    t.citext "email", null: false
    t.integer "group_id", null: false
    t.boolean "require_dkim", default: true, null: false
    t.boolean "require_spf", default: true, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["email", "group_id"], name: "index_member_email_aliases_on_email_and_group_id", unique: true
  end

  create_table "membership_requests", id: :serial, force: :cascade do |t|
    t.datetime "approved_at"
    t.datetime "created_at", null: false
    t.text "decline_reason"
    t.datetime "declined_at"
    t.string "email", limit: 255
    t.integer "group_id", null: false
    t.text "introduction"
    t.string "name", limit: 255
    t.integer "requestor_id"
    t.integer "responder_id"
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_membership_requests_on_group_id"
    t.index ["requestor_id"], name: "index_membership_requests_on_requestor_id"
    t.index ["responder_id"], name: "index_membership_requests_on_responder_id"
  end

  create_table "memberships", id: :serial, force: :cascade do |t|
    t.datetime "accepted_at"
    t.boolean "admin", default: false, null: false
    t.datetime "created_at"
    t.boolean "delegate", default: false, null: false
    t.jsonb "experiences", default: {}, null: false
    t.integer "group_id", null: false
    t.integer "inviter_id"
    t.datetime "revoked_at"
    t.integer "revoker_id"
    t.string "title"
    t.string "token"
    t.datetime "updated_at"
    t.integer "user_id", null: false
    t.integer "volume_email", default: 2, null: false
    t.integer "volume_push", default: 2, null: false
    t.decimal "weight", precision: 12, scale: 3, default: "1.0", null: false
    t.boolean "moderator", default: false, null: false
    t.index ["created_at"], name: "index_memberships_on_created_at"
    t.index ["group_id", "user_id"], name: "index_memberships_on_group_id_and_user_id", unique: true
    t.index ["group_id"], name: "index_memberships_on_group_id_active_moderator", where: "((moderator = true) AND (revoked_at IS NULL))"
    t.index ["inviter_id"], name: "index_memberships_on_inviter_id"
    t.index ["revoked_at", "id"], name: "index_memberships_on_revoked_at_and_id_for_relay", where: "(revoked_at IS NOT NULL)"
    t.index ["revoker_id"], name: "index_memberships_on_revoker_id"
    t.index ["token"], name: "index_memberships_on_token", unique: true
    t.index ["user_id", "volume_email"], name: "index_memberships_on_user_id_and_volume_email"
    t.index ["user_id", "volume_push"], name: "index_memberships_on_user_id_and_volume_push"
    t.index ["volume_email"], name: "index_memberships_on_volume_email"
    t.index ["volume_push"], name: "index_memberships_on_volume_push"
    t.check_constraint "NOT (admin AND moderator)", name: "memberships_single_role"
    t.check_constraint "volume_email = ANY (ARRAY[1, 2, 3])", name: "memberships_volume_email"
    t.check_constraint "volume_push = ANY (ARRAY[1, 2, 3])", name: "memberships_volume_push"
    t.check_constraint "weight >= 0::numeric", name: "memberships_weight_nonnegative"
  end

  create_table "mobile_access_tokens", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.uuid "mobile_device_id", null: false
    t.datetime "revoked_at"
    t.text "scopes", null: false
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["expires_at"], name: "index_mobile_access_tokens_on_expires_at"
    t.index ["mobile_device_id"], name: "index_mobile_access_tokens_on_mobile_device_id"
    t.index ["token_digest"], name: "index_mobile_access_tokens_on_token_digest", unique: true
  end

  create_table "mobile_authorization_codes", force: :cascade do |t|
    t.string "client_id", null: false
    t.string "code_challenge", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.string "redirect_uri", null: false
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.datetime "used_at"
    t.bigint "user_id", null: false
    t.index ["expires_at"], name: "index_mobile_authorization_codes_on_expires_at"
    t.index ["token_digest"], name: "index_mobile_authorization_codes_on_token_digest", unique: true
    t.index ["user_id"], name: "index_mobile_authorization_codes_on_user_id"
  end

  create_table "mobile_devices", id: :uuid, default: -> { "public.gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "last_seen_at", null: false
    t.string "name", null: false
    t.string "platform", default: "ios", null: false
    t.integer "protocol_version", default: 1, null: false
    t.uuid "refresh_family_id", default: -> { "public.gen_random_uuid()" }, null: false
    t.datetime "revoked_at"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id", "revoked_at"], name: "index_mobile_devices_on_user_id_and_revoked_at"
    t.index ["user_id"], name: "index_mobile_devices_on_user_id"
    t.check_constraint "protocol_version > 0", name: "mobile_devices_protocol_version"
  end

  create_table "mobile_push_registrations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "delivery_key_ciphertext", null: false
    t.uuid "mobile_device_id", null: false
    t.uuid "registration_id", null: false
    t.datetime "updated_at", null: false
    t.index ["mobile_device_id"], name: "index_mobile_push_registrations_on_mobile_device_id", unique: true
    t.index ["registration_id"], name: "index_mobile_push_registrations_on_registration_id", unique: true
  end

  create_table "mobile_refresh_tokens", force: :cascade do |t|
    t.datetime "consumed_at"
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.uuid "family_id", null: false
    t.datetime "idle_expires_at", null: false
    t.uuid "mobile_device_id", null: false
    t.bigint "parent_id"
    t.datetime "revoked_at"
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["family_id", "revoked_at"], name: "index_mobile_refresh_tokens_on_family_id_and_revoked_at"
    t.index ["mobile_device_id"], name: "index_mobile_refresh_tokens_on_mobile_device_id"
    t.index ["parent_id"], name: "index_mobile_refresh_tokens_on_parent_id"
    t.index ["token_digest"], name: "index_mobile_refresh_tokens_on_token_digest", unique: true
  end

  create_table "mobile_relay_authorizations", force: :cascade do |t|
    t.datetime "consumed_at"
    t.datetime "created_at", null: false
    t.text "delivery_key_ciphertext", null: false
    t.datetime "expires_at", null: false
    t.uuid "mobile_device_id", null: false
    t.uuid "registration_id", null: false
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["expires_at"], name: "index_mobile_relay_authorizations_on_expires_at"
    t.index ["mobile_device_id"], name: "index_mobile_relay_authorizations_on_mobile_device_id"
    t.index ["token_digest"], name: "index_mobile_relay_authorizations_on_token_digest", unique: true
  end

  create_table "mobile_web_session_tickets", force: :cascade do |t|
    t.datetime "consumed_at"
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.uuid "mobile_device_id", null: false
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["expires_at"], name: "index_mobile_web_session_tickets_on_expires_at"
    t.index ["mobile_device_id"], name: "index_mobile_web_session_tickets_on_mobile_device_id"
    t.index ["token_digest"], name: "index_mobile_web_session_tickets_on_token_digest", unique: true
  end

  create_table "notification_deliveries", force: :cascade do |t|
    t.string "channel", null: false
    t.datetime "created_at", null: false
    t.datetime "delivered_at"
    t.string "email_message_id"
    t.bigint "notification_id", null: false
    t.string "provider_message_id"
    t.bigint "recipient_id", null: false
    t.string "recipient_type", null: false
    t.jsonb "translation_values", default: {}, null: false
    t.datetime "updated_at", null: false
    t.datetime "viewed_at"
    t.index ["delivered_at", "id"], name: "index_notification_deliveries_on_email_send_cursor", where: "(((channel)::text = 'email'::text) AND (delivered_at IS NOT NULL))"
    t.index ["email_message_id"], name: "index_notification_deliveries_on_email_message_id", unique: true
    t.index ["notification_id", "channel", "recipient_type", "recipient_id"], name: "index_notification_deliveries_on_identity", unique: true
    t.index ["notification_id"], name: "index_notification_deliveries_on_notification_id"
    t.index ["provider_message_id"], name: "index_notification_deliveries_on_provider_message_id"
    t.index ["recipient_type", "recipient_id"], name: "index_notification_deliveries_on_recipient"
    t.check_constraint "channel::text = ANY (ARRAY['in_app'::character varying::text, 'email'::character varying::text, 'push'::character varying::text, 'chatbot'::character varying::text])", name: "notification_deliveries_channel"
  end

  create_table "notification_delivery_events", force: :cascade do |t|
    t.string "bounce_type"
    t.datetime "created_at", null: false
    t.text "detail"
    t.string "kind", null: false
    t.bigint "notification_delivery_id", null: false
    t.datetime "occurred_at", null: false
    t.string "source_key", null: false
    t.datetime "updated_at", null: false
    t.index ["notification_delivery_id", "source_key"], name: "index_notification_delivery_events_on_source", unique: true
    t.index ["notification_delivery_id"], name: "index_notification_delivery_events_on_notification_delivery_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.integer "actor_id"
    t.datetime "created_at", null: false
    t.datetime "deliveries_generated_at"
    t.string "kind", null: false
    t.string "recipient_audience"
    t.integer "recipient_chatbot_ids", default: [], null: false, array: true
    t.jsonb "recipient_context", default: {}, null: false
    t.text "recipient_message"
    t.integer "recipient_user_ids", default: [], null: false, array: true
    t.bigint "subject_id", null: false
    t.string "subject_type", null: false
    t.jsonb "translation_values", default: {}, null: false
    t.datetime "updated_at", null: false
    t.index ["actor_id"], name: "index_notifications_on_actor_id"
    t.index ["id"], name: "index_notifications_on_pending_delivery_resolution", where: "(deliveries_generated_at IS NULL)"
    t.index ["recipient_user_ids"], name: "index_notifications_on_recipient_user_ids", using: :gin
    t.index ["subject_type", "subject_id"], name: "index_notifications_on_subject"
  end

  create_table "omniauth_identities", id: :serial, force: :cascade do |t|
    t.string "access_token", default: ""
    t.datetime "created_at", null: false
    t.jsonb "custom_fields", default: {}, null: false
    t.string "email", limit: 255
    t.string "identity_type", limit: 255
    t.string "logo"
    t.string "name", limit: 255
    t.string "uid", limit: 255
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["email"], name: "index_personas_on_email"
    t.index ["identity_type", "uid"], name: "index_omniauth_identities_on_identity_type_and_uid", unique: true
    t.index ["user_id"], name: "index_personas_on_user_id"
  end

  create_table "outcomes", id: :serial, force: :cascade do |t|
    t.jsonb "attachments", default: [], null: false
    t.integer "author_id", null: false
    t.string "content_locale"
    t.datetime "created_at"
    t.jsonb "custom_fields", default: {}, null: false
    t.boolean "latest", default: true, null: false
    t.jsonb "link_previews", default: [], null: false
    t.integer "poll_id", null: false
    t.integer "poll_option_id"
    t.date "review_on"
    t.text "statement", null: false
    t.string "statement_format", limit: 10, default: "md", null: false
    t.datetime "updated_at"
    t.integer "versions_count", default: 0, null: false
    t.index ["author_id"], name: "index_outcomes_on_author_id"
    t.index ["created_at"], name: "index_outcomes_on_created_at"
    t.index ["poll_id"], name: "index_outcomes_on_poll_id"
  end

  create_table "partition_sequences", primary_key: ["key", "id"], force: :cascade do |t|
    t.integer "counter", default: 0
    t.integer "id", null: false
    t.text "key", null: false
  end

  create_table "passkey_challenges", force: :cascade do |t|
    t.string "ceremony", null: false
    t.string "challenge_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["challenge_digest"], name: "index_passkey_challenges_on_challenge_digest", unique: true
    t.index ["expires_at"], name: "index_passkey_challenges_on_expires_at"
    t.index ["user_id"], name: "index_passkey_challenges_on_user_id"
  end

  create_table "passkey_credentials", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "external_id", null: false
    t.datetime "last_used_at"
    t.string "name", null: false
    t.binary "public_key", null: false
    t.bigint "sign_count", default: 0, null: false
    t.jsonb "transports", default: [], null: false
    t.datetime "updated_at", null: false
    t.string "user_handle", null: false
    t.bigint "user_id", null: false
    t.index ["external_id"], name: "index_passkey_credentials_on_external_id", unique: true
    t.index ["user_id"], name: "index_passkey_credentials_on_user_id"
  end

  create_table "pending_emails", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.bigint "inbound_email_id", null: false
    t.string "sender_email"
    t.string "sender_name"
    t.integer "status", default: 0, null: false
    t.string "subject"
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_pending_emails_on_group_id"
    t.index ["inbound_email_id"], name: "index_pending_emails_on_inbound_email_id", unique: true
  end

  create_table "pg_search_documents", force: :cascade do |t|
    t.bigint "author_id"
    t.datetime "authored_at"
    t.text "content"
    t.datetime "created_at", null: false
    t.bigint "discussion_id"
    t.bigint "group_id"
    t.bigint "poll_id"
    t.bigint "searchable_id"
    t.string "searchable_type"
    t.string "tags", default: [], array: true
    t.bigint "topic_id"
    t.tsvector "ts_content"
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_pg_search_documents_on_author_id"
    t.index ["discussion_id"], name: "index_pg_search_documents_on_discussion_id"
    t.index ["group_id"], name: "index_pg_search_documents_on_group_id"
    t.index ["poll_id"], name: "index_pg_search_documents_on_poll_id"
    t.index ["searchable_type", "searchable_id"], name: "index_pg_search_documents_on_searchable"
    t.index ["tags"], name: "index_pg_search_documents_on_tags", using: :gin
    t.index ["topic_id"], name: "index_pg_search_documents_on_topic_id"
    t.index ["ts_content"], name: "pg_search_documents_searchable_index", using: :gin
  end

  create_table "pg_search_words", id: false, force: :cascade do |t|
    t.integer "document_count", null: false
    t.text "word", null: false
    t.index ["word"], name: "index_pg_search_words_on_word", unique: true
    t.index ["word"], name: "index_pg_search_words_on_word_trigram", opclass: :gin_trgm_ops, using: :gin
  end

  create_table "poll_options", id: :serial, force: :cascade do |t|
    t.datetime "created_at"
    t.string "icon"
    t.string "meaning"
    t.string "name", null: false
    t.integer "poll_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "prompt"
    t.jsonb "vote_counts_by_score", default: {}, null: false
    t.string "test_against"
    t.string "test_operator"
    t.integer "test_percent"
    t.decimal "total_score", precision: 30, scale: 3, default: "0.0", null: false
    t.bigint "unweighted_score", default: 0, null: false
    t.datetime "updated_at"
    t.integer "vote_count", default: 0, null: false
    t.jsonb "scores_by_voter", default: {}, null: false
    t.decimal "vote_weight", precision: 30, scale: 3, default: "0.0", null: false
    t.boolean "exclude_from_votes_cast", default: false, null: false
    t.index ["poll_id"], name: "index_poll_options_on_poll_id"
    t.check_constraint "NOT (exclude_from_votes_cast AND test_operator IS NOT NULL AND test_against::text = 'score_percent'::text)", name: "poll_options_excluded_not_tested_against_votes_cast"
    t.check_constraint "test_operator IS NULL OR (test_operator::text = ANY (ARRAY['gte'::character varying::text, 'gt'::character varying::text, 'lte'::character varying::text, 'lt'::character varying::text]))", name: "poll_options_test_operator"
    t.check_constraint "test_operator::text IS DISTINCT FROM 'gt'::text OR test_percent IS NULL OR test_percent < 100", name: "poll_options_test_gt_below_100"
    t.check_constraint "test_operator::text IS DISTINCT FROM 'lt'::text OR test_percent IS NULL OR test_percent > 0", name: "poll_options_test_lt_above_0"
  end

  create_table "poll_templates", force: :cascade do |t|
    t.integer "agree_target"
    t.boolean "allow_comments", default: true, null: false
    t.boolean "allow_reactions", default: true, null: false
    t.boolean "anonymous", default: false, null: false
    t.integer "author_id", null: false
    t.boolean "can_respond_maybe", default: true, null: false
    t.string "chart_type"
    t.integer "comment_length_max"
    t.string "content_locale"
    t.datetime "created_at", null: false
    t.integer "default_duration_in_days", default: 7, null: false
    t.text "details"
    t.string "details_format", limit: 10, default: "md", null: false
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.integer "points_per_voter"
    t.integer "group_id", null: false
    t.datetime "hidden_at"
    t.integer "hide_results", default: 0, null: false
    t.integer "hider_id"
    t.string "key"
    t.boolean "limit_reason_length", default: true, null: false
    t.jsonb "link_previews", default: [], null: false
    t.integer "score_max"
    t.integer "choice_count_max"
    t.integer "meeting_duration"
    t.integer "score_min"
    t.integer "choice_count_min"
    t.integer "notify_on_closing_soon", default: 0, null: false
    t.boolean "notify_on_open", default: true, null: false
    t.integer "outcome_review_due_in_days"
    t.string "outcome_statement"
    t.string "outcome_statement_format", default: "html", null: false
    t.string "poll_option_name_format", default: "plain", null: false
    t.jsonb "poll_options", default: [], null: false
    t.string "poll_type", null: false
    t.integer "position", default: 0, null: false
    t.string "process_introduction"
    t.string "process_introduction_format", default: "md", null: false
    t.string "process_name"
    t.string "process_subtitle"
    t.boolean "public", default: false, null: false
    t.integer "quorum_pct"
    t.string "reason_prompt"
    t.boolean "show_none_of_the_above", default: false, null: false
    t.boolean "shuffle_options", default: false, null: false
    t.boolean "specified_voters_only", default: false, null: false
    t.integer "stance_reason_required", default: 1, null: false
    t.string "stv_method", default: "scottish", null: false
    t.string "stv_quota", default: "droop", null: false
    t.integer "stv_seats", default: 1, null: false
    t.string "tags", default: [], array: true
    t.string "title"
    t.string "title_placeholder"
    t.datetime "updated_at", null: false
    t.boolean "weighted_voting", default: false, null: false
    t.boolean "attachments_admin_only", default: false, null: false
    t.string "quorum_operator", default: "gte", null: false
    t.string "voter_audience", default: "group", null: false
    t.index ["discarded_at"], name: "index_poll_templates_on_discarded_at"
    t.index ["discarded_by"], name: "index_poll_templates_on_discarded_by"
    t.index ["hidden_at"], name: "index_poll_templates_on_hidden_at"
    t.index ["hider_id"], name: "index_poll_templates_on_hider_id"
    t.check_constraint "quorum_operator::text = ANY (ARRAY['gte'::character varying::text, 'gt'::character varying::text])", name: "poll_templates_quorum_operator"
    t.check_constraint "quorum_pct IS NULL OR quorum_operator::text <> 'gt'::text OR quorum_pct < 100", name: "poll_templates_quorum_gt_below_100"
    t.check_constraint "voter_audience::text = ANY (ARRAY['group'::character varying::text, 'delegates'::character varying::text, 'none'::character varying::text])", name: "poll_templates_voter_audience"
  end

  create_table "polls", id: :serial, force: :cascade do |t|
    t.integer "agree_target"
    t.boolean "anonymous", default: false, null: false
    t.jsonb "attachments", default: [], null: false
    t.integer "author_id", null: false
    t.string "chart_type"
    t.datetime "closed_at"
    t.datetime "closing_at"
    t.string "content_locale"
    t.datetime "created_at"
    t.jsonb "custom_fields", default: {}, null: false
    t.integer "default_duration_in_days"
    t.text "details"
    t.string "details_format", limit: 10, default: "md", null: false
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.integer "points_per_voter"
    t.integer "hide_results", default: 0, null: false
    t.string "key", null: false
    t.boolean "limit_reason_length", default: true, null: false
    t.jsonb "link_previews", default: [], null: false
    t.integer "score_max"
    t.integer "choice_count_max"
    t.integer "score_min"
    t.integer "choice_count_min"
    t.integer "vote_count_none_of_the_above", default: 0, null: false
    t.integer "notify_on_closing_soon", default: 0, null: false
    t.boolean "notify_on_open", default: true, null: false
    t.datetime "opened_at"
    t.datetime "opening_at"
    t.string "poll_option_name_format"
    t.integer "poll_template_id"
    t.string "poll_template_key"
    t.string "poll_type", null: false
    t.string "process_name"
    t.string "process_subtitle"
    t.string "process_url"
    t.integer "quorum_pct"
    t.string "reason_prompt"
    t.boolean "show_none_of_the_above", default: false, null: false
    t.boolean "shuffle_options", default: false, null: false
    t.boolean "specified_voters_only", default: false, null: false
    t.jsonb "scores_by_option", default: [], null: false
    t.integer "stance_reason_required", default: 1, null: false
    t.string "stv_method"
    t.string "stv_quota"
    t.integer "stv_seats"
    t.string "tags", default: [], array: true
    t.boolean "template", default: false, null: false
    t.string "title", null: false
    t.integer "topic_id"
    t.integer "vote_count_uncast", default: 0, null: false
    t.datetime "updated_at"
    t.integer "versions_count", default: 0
    t.integer "vote_count_eligible", default: 0, null: false
    t.boolean "weighted_voting", default: false, null: false
    t.datetime "event_starts_at"
    t.datetime "event_ends_at"
    t.boolean "event_all_day", default: false, null: false
    t.text "event_location"
    t.datetime "event_cancelled_at"
    t.string "calendar_uid"
    t.integer "calendar_sequence", default: 0, null: false
    t.bigint "source_outcome_id"
    t.string "quorum_operator", default: "gte", null: false
    t.decimal "vote_weight_none_of_the_above", precision: 30, scale: 3, default: "0.0", null: false
    t.index ["author_id"], name: "index_polls_on_author_id"
    t.index ["calendar_uid"], name: "index_polls_on_calendar_uid", unique: true
    t.index ["closed_at", "closing_at"], name: "index_polls_on_closed_at_and_closing_at"
    t.index ["closed_at", "topic_id"], name: "index_polls_on_closed_at_and_topic_id"
    t.index ["discarded_by"], name: "index_polls_on_discarded_by"
    t.index ["event_starts_at"], name: "index_polls_on_event_starts_at", where: "((poll_type)::text = 'event'::text)"
    t.index ["key"], name: "index_polls_on_key", unique: true
    t.index ["opening_at"], name: "index_polls_on_pending_opening_at", where: "((opened_at IS NULL) AND (closed_at IS NULL) AND (discarded_at IS NULL) AND (opening_at IS NOT NULL))"
    t.index ["source_outcome_id"], name: "index_polls_on_source_outcome_id"
    t.index ["tags"], name: "index_polls_on_tags", using: :gin
    t.index ["topic_id"], name: "index_polls_on_topic_id"
    t.check_constraint "quorum_operator::text = ANY (ARRAY['gte'::character varying::text, 'gt'::character varying::text])", name: "polls_quorum_operator"
    t.check_constraint "quorum_pct IS NULL OR quorum_operator::text <> 'gt'::text OR quorum_pct < 100", name: "polls_quorum_gt_below_100"
    t.check_constraint "vote_weight_none_of_the_above >= 0::numeric", name: "polls_vote_weight_none_of_the_above_nonnegative"
  end

  create_table "push_subscriptions", force: :cascade do |t|
    t.string "auth_key", null: false
    t.datetime "created_at", null: false
    t.text "endpoint", null: false
    t.string "endpoint_digest", null: false
    t.datetime "expires_at"
    t.integer "failure_count", default: 0, null: false
    t.datetime "last_seen_at"
    t.string "name"
    t.string "p256dh_key", null: false
    t.datetime "revoked_at"
    t.bigint "session_id", null: false
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["endpoint_digest"], name: "index_active_push_subscriptions_on_endpoint_digest", unique: true, where: "(revoked_at IS NULL)"
    t.index ["session_id"], name: "index_push_subscriptions_on_session_id"
    t.index ["user_id", "revoked_at"], name: "index_push_subscriptions_on_user_id_and_revoked_at"
    t.index ["user_id"], name: "index_push_subscriptions_on_user_id"
    t.check_constraint "failure_count >= 0", name: "push_subscriptions_failure_count"
  end

  create_table "reactions", id: :serial, force: :cascade do |t|
    t.datetime "created_at"
    t.integer "reactable_id"
    t.string "reactable_type", default: "Comment", null: false
    t.string "reaction", default: "+1", null: false
    t.datetime "updated_at"
    t.integer "user_id"
    t.index ["created_at"], name: "index_reactions_on_created_at"
    t.index ["reactable_id", "reactable_type"], name: "index_reactions_on_reactable_id_and_reactable_type"
    t.index ["user_id"], name: "index_reactions_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.datetime "revoked_at"
    t.index ["revoked_at"], name: "index_sessions_on_revoked_at", where: "(revoked_at IS NOT NULL)"
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "solid_cable_messages", force: :cascade do |t|
    t.binary "channel", null: false
    t.bigint "channel_hash", null: false
    t.datetime "created_at", null: false
    t.binary "payload", null: false
    t.index ["channel"], name: "index_solid_cable_messages_on_channel"
    t.index ["channel_hash"], name: "index_solid_cable_messages_on_channel_hash"
    t.index ["created_at"], name: "index_solid_cable_messages_on_created_at"
  end

  create_table "solid_cache_entries", force: :cascade do |t|
    t.integer "byte_size", null: false
    t.datetime "created_at", null: false
    t.binary "key", null: false
    t.bigint "key_hash", null: false
    t.binary "value", null: false
    t.index ["byte_size"], name: "index_solid_cache_entries_on_byte_size"
    t.index ["key_hash", "byte_size"], name: "index_solid_cache_entries_on_key_hash_and_byte_size"
    t.index ["key_hash"], name: "index_solid_cache_entries_on_key_hash", unique: true
  end

  create_table "solid_queue_batch_executions", force: :cascade do |t|
    t.bigint "batch_id", null: false
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.index ["batch_id"], name: "index_solid_queue_batch_executions_on_batch_id"
    t.index ["job_id"], name: "index_solid_queue_batch_executions_on_job_id", unique: true
  end

  create_table "solid_queue_batches", force: :cascade do |t|
    t.string "active_job_batch_id"
    t.integer "completed_jobs", default: 0, null: false
    t.datetime "created_at", null: false
    t.string "description"
    t.datetime "enqueued_at"
    t.datetime "failed_at"
    t.integer "failed_jobs", default: 0, null: false
    t.datetime "finished_at"
    t.text "metadata"
    t.text "on_failure"
    t.text "on_finish"
    t.text "on_success"
    t.integer "total_jobs", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["active_job_batch_id"], name: "index_solid_queue_batches_on_active_job_batch_id", unique: true
    t.index ["finished_at"], name: "index_solid_queue_batches_on_finished_at"
  end

  create_table "solid_queue_blocked_executions", force: :cascade do |t|
    t.string "concurrency_key", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.index ["concurrency_key", "priority", "job_id"], name: "index_solid_queue_blocked_executions_for_release"
    t.index ["expires_at", "concurrency_key"], name: "index_solid_queue_blocked_executions_for_maintenance"
    t.index ["job_id"], name: "index_solid_queue_blocked_executions_on_job_id", unique: true
  end

  create_table "solid_queue_claimed_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.bigint "process_id"
    t.index ["job_id"], name: "index_solid_queue_claimed_executions_on_job_id", unique: true
    t.index ["process_id", "job_id"], name: "index_solid_queue_claimed_executions_on_process_id_and_job_id"
  end

  create_table "solid_queue_failed_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "error"
    t.bigint "job_id", null: false
    t.index ["job_id"], name: "index_solid_queue_failed_executions_on_job_id", unique: true
  end

  create_table "solid_queue_jobs", force: :cascade do |t|
    t.string "active_job_id"
    t.text "arguments"
    t.bigint "batch_id"
    t.string "class_name", null: false
    t.string "concurrency_key"
    t.datetime "created_at", null: false
    t.datetime "finished_at"
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.datetime "scheduled_at"
    t.datetime "updated_at", null: false
    t.index ["active_job_id"], name: "index_solid_queue_jobs_on_active_job_id"
    t.index ["batch_id"], name: "index_solid_queue_jobs_on_batch_id"
    t.index ["class_name"], name: "index_solid_queue_jobs_on_class_name"
    t.index ["finished_at"], name: "index_solid_queue_jobs_on_finished_at"
    t.index ["queue_name", "finished_at"], name: "index_solid_queue_jobs_for_filtering"
    t.index ["scheduled_at", "finished_at"], name: "index_solid_queue_jobs_for_alerting"
  end

  create_table "solid_queue_pauses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "queue_name", null: false
    t.index ["queue_name"], name: "index_solid_queue_pauses_on_queue_name", unique: true
  end

  create_table "solid_queue_processes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "hostname"
    t.string "kind", null: false
    t.datetime "last_heartbeat_at", null: false
    t.text "metadata"
    t.string "name", null: false
    t.integer "pid", null: false
    t.bigint "supervisor_id"
    t.index ["last_heartbeat_at"], name: "index_solid_queue_processes_on_last_heartbeat_at"
    t.index ["name", "supervisor_id"], name: "index_solid_queue_processes_on_name_and_supervisor_id", unique: true
    t.index ["supervisor_id"], name: "index_solid_queue_processes_on_supervisor_id"
  end

  create_table "solid_queue_ready_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.index ["job_id"], name: "index_solid_queue_ready_executions_on_job_id", unique: true
    t.index ["priority", "job_id"], name: "index_solid_queue_poll_all"
    t.index ["queue_name", "priority", "job_id"], name: "index_solid_queue_poll_by_queue"
  end

  create_table "solid_queue_recurring_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.datetime "run_at", null: false
    t.string "task_key", null: false
    t.index ["job_id"], name: "index_solid_queue_recurring_executions_on_job_id", unique: true
    t.index ["task_key", "run_at"], name: "index_solid_queue_recurring_executions_on_task_key_and_run_at", unique: true
  end

  create_table "solid_queue_recurring_tasks", force: :cascade do |t|
    t.text "arguments"
    t.string "class_name"
    t.string "command", limit: 2048
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key", null: false
    t.integer "priority", default: 0
    t.string "queue_name"
    t.string "schedule", null: false
    t.boolean "static", default: true, null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_solid_queue_recurring_tasks_on_key", unique: true
    t.index ["static"], name: "index_solid_queue_recurring_tasks_on_static"
  end

  create_table "solid_queue_scheduled_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.datetime "scheduled_at", null: false
    t.index ["job_id"], name: "index_solid_queue_scheduled_executions_on_job_id", unique: true
    t.index ["scheduled_at", "priority", "job_id"], name: "index_solid_queue_dispatch_all"
  end

  create_table "solid_queue_semaphores", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.string "key", null: false
    t.datetime "updated_at", null: false
    t.integer "value", default: 1, null: false
    t.index ["expires_at"], name: "index_solid_queue_semaphores_on_expires_at"
    t.index ["key", "value"], name: "index_solid_queue_semaphores_on_key_and_value"
    t.index ["key"], name: "index_solid_queue_semaphores_on_key", unique: true
  end

  create_table "spam_rule_hits", force: :cascade do |t|
    t.bigint "spam_rule_id", null: false
    t.string "action", null: false
    t.datetime "bucket_at", null: false
    t.bigint "count", default: 0, null: false
    t.datetime "last_matched_at", null: false
    t.index ["bucket_at"], name: "index_spam_rule_hits_on_bucket_at"
    t.index ["spam_rule_id", "action", "bucket_at"], name: "index_spam_rule_hits_on_spam_rule_id_and_action_and_bucket_at", unique: true
    t.index ["spam_rule_id"], name: "index_spam_rule_hits_on_spam_rule_id"
    t.check_constraint "count > 0", name: "spam_rule_hits_positive_count"
  end

  create_table "spam_rules", force: :cascade do |t|
    t.string "kind", null: false
    t.text "pattern", null: false
    t.text "reason"
    t.datetime "expires_at"
    t.datetime "discarded_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.check_constraint "kind::text = ANY (ARRAY['ip'::character varying::text, 'email_domain'::character varying::text, 'regex'::character varying::text])", name: "spam_rules_kind"
    t.check_constraint "length(btrim(pattern)) >= 1 AND length(btrim(pattern)) <= 4096", name: "spam_rules_pattern_length"
  end

  create_table "stance_choices", id: :serial, force: :cascade do |t|
    t.datetime "created_at"
    t.integer "poll_option_id", null: false
    t.integer "score", default: 1, null: false
    t.integer "stance_id", null: false
    t.datetime "updated_at"
    t.index ["poll_option_id"], name: "index_stance_choices_on_poll_option_id"
    t.index ["stance_id", "poll_option_id"], name: "index_stance_choices_on_stance_id_and_poll_option_id", unique: true
    t.index ["stance_id"], name: "index_stance_choices_on_stance_id"
  end

  add_check_constraint "stance_choices", "score >= 0", name: "stance_choices_score_nonnegative", validate: false

  create_table "stances", id: :serial, force: :cascade do |t|
    t.datetime "accepted_at"
    t.jsonb "attachments", default: [], null: false
    t.datetime "cast_at"
    t.string "content_locale"
    t.datetime "created_at"
    t.integer "inviter_id"
    t.boolean "latest", default: true, null: false
    t.jsonb "link_previews", default: [], null: false
    t.boolean "none_of_the_above", default: false, null: false
    t.jsonb "option_scores", default: {}, null: false
    t.integer "participant_id", null: false
    t.integer "poll_id", null: false
    t.string "reason"
    t.string "reason_format", limit: 10, default: "md", null: false
    t.datetime "redacted_at"
    t.integer "redactor_id"
    t.datetime "revoked_at"
    t.integer "revoker_id"
    t.string "token"
    t.datetime "updated_at"
    t.integer "versions_count", default: 0
    t.decimal "weight", precision: 12, scale: 3, default: "1.0", null: false
    t.index ["cast_at", "id"], name: "index_stances_on_cast_at_and_id_for_relay", where: "((cast_at IS NOT NULL) AND (redacted_at IS NULL))"
    t.index ["created_at"], name: "index_stances_on_created_at"
    t.index ["inviter_id"], name: "index_stances_on_inviter_id"
    t.index ["participant_id"], name: "index_stances_on_participant_id"
    t.index ["poll_id", "cast_at"], name: "index_stances_on_poll_id_and_cast_at", order: "NULLS FIRST"
    t.index ["poll_id", "participant_id", "latest"], name: "index_stances_on_poll_id_and_participant_id_and_latest", unique: true, where: "(latest = true)"
    t.index ["poll_id"], name: "index_stances_on_poll_id"
    t.index ["redactor_id"], name: "index_stances_on_redactor_id"
    t.index ["revoker_id"], name: "index_stances_on_revoker_id"
    t.index ["token"], name: "index_stances_on_token", unique: true
    t.check_constraint "weight >= 0::numeric", name: "stances_weight_nonnegative"
  end

  create_table "subscription_update_receipts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "event_id", null: false
    t.string "payload_digest", null: false
    t.datetime "processed_at"
    t.bigint "subscription_id"
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_subscription_update_receipts_on_event_id", unique: true
    t.index ["subscription_id"], name: "index_subscription_update_receipts_on_subscription_id"
  end

  create_table "subscriptions", id: :serial, force: :cascade do |t|
    t.datetime "activated_at"
    t.boolean "allow_guests", default: true, null: false
    t.string "billing_service_price_point_id"
    t.string "billing_service_product_id"
    t.string "billing_service_subscription_id"
    t.datetime "billing_service_updated_at"
    t.datetime "canceled_at"
    t.integer "chargify_subscription_id"
    t.datetime "created_at"
    t.datetime "expires_at"
    t.jsonb "info"
    t.string "lead_status"
    t.integer "max_members"
    t.integer "max_orgs"
    t.integer "max_threads"
    t.integer "members_count"
    t.integer "owner_id"
    t.string "payment_method", default: "none", null: false
    t.string "plan", default: "free"
    t.datetime "renewed_at"
    t.datetime "renews_at"
    t.string "state", default: "active", null: false
    t.datetime "updated_at"
    t.boolean "allow_email_invitations", default: true, null: false
    t.datetime "trial_extended_at"
    t.bigint "billing_service_version"
    t.integer "max_subgroups"
    t.index ["billing_service_subscription_id"], name: "index_subscriptions_on_billing_service_id", unique: true, where: "(billing_service_subscription_id IS NOT NULL)"
    t.index ["expires_at", "id"], name: "index_subscriptions_on_trial_expiry_for_relay", where: "(((plan)::text = 'trial'::text) AND (expires_at IS NOT NULL))"
    t.index ["owner_id"], name: "index_subscriptions_on_owner_id"
    t.index ["plan"], name: "index_subscriptions_on_plan"
  end

  create_table "taggings", id: :serial, force: :cascade do |t|
    t.datetime "created_at"
    t.integer "tag_id", null: false
    t.integer "taggable_id", null: false
    t.string "taggable_type", null: false
    t.datetime "updated_at"
    t.index ["tag_id"], name: "index_taggings_on_tag_id"
    t.index ["taggable_type", "taggable_id"], name: "index_taggings_on_taggable_type_and_taggable_id"
  end

  create_table "tags", id: :serial, force: :cascade do |t|
    t.string "color"
    t.datetime "created_at"
    t.integer "group_id", null: false
    t.citext "name", null: false
    t.integer "priority", default: 0, null: false
    t.datetime "updated_at"
    t.integer "used_group_ids", default: [], null: false, array: true
    t.index ["group_id", "name"], name: "index_tags_on_group_id_and_name", unique: true
    t.index ["group_id"], name: "index_tags_on_group_id"
    t.index ["name"], name: "index_tags_on_name"
    t.index ["used_group_ids"], name: "index_tags_on_used_group_ids", using: :gin
  end

  create_table "tasks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "discarded_at"
    t.datetime "done_at"
    t.string "name", null: false
    t.bigint "record_id"
    t.string "record_type"
    t.datetime "updated_at", null: false
    t.integer "position", default: 0, null: false
    t.datetime "dismissed_at"
    t.bigint "topic_id"
    t.date "reminder_dates", default: [], null: false, array: true
    t.index ["discarded_at"], name: "index_tasks_on_discarded_at"
    t.index ["id"], name: "index_tasks_with_active_reminders", where: "((discarded_at IS NULL) AND (done_at IS NULL) AND (dismissed_at IS NULL) AND (cardinality(reminder_dates) > 0))"
    t.index ["record_type", "record_id"], name: "index_tasks_on_record_type_and_record_id"
    t.index ["topic_id"], name: "index_tasks_on_topic_id_active", where: "((discarded_at IS NULL) AND (dismissed_at IS NULL))"
    t.check_constraint "NOT (done_at IS NOT NULL AND dismissed_at IS NOT NULL)", name: "tasks_not_done_and_dismissed"
  end

  create_table "tasks_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "task_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.date "reminded_on"
    t.index ["task_id", "reminded_on"], name: "index_tasks_users_on_task_id_and_reminded_on"
    t.index ["task_id"], name: "index_tasks_users_on_task_id"
    t.index ["user_id"], name: "index_tasks_users_on_user_id"
  end

  create_table "topic_items", id: :serial, force: :cascade do |t|
    t.integer "child_count", default: 0, null: false
    t.datetime "created_at"
    t.integer "depth", default: 0, null: false
    t.integer "itemable_id", null: false
    t.string "itemable_type", limit: 255, null: false
    t.string "kind", limit: 255, null: false
    t.integer "parent_id"
    t.boolean "pinned", default: false, null: false
    t.text "pinned_title"
    t.integer "position", default: 0, null: false
    t.string "position_key"
    t.integer "sequence_id"
    t.integer "topic_id", null: false
    t.datetime "updated_at"
    t.integer "user_id"
    t.string "tags", default: [], null: false, array: true
    t.index ["created_at"], name: "index_topic_items_on_created_at"
    t.index ["id", "topic_id"], name: "index_topic_items_on_id_and_topic_id", unique: true
    t.index ["itemable_id", "kind"], name: "index_topic_items_on_itemable_id_and_kind"
    t.index ["itemable_type", "itemable_id", "kind"], name: "index_topic_items_on_unique_discussion_root", unique: true, where: "(((itemable_type)::text = 'Discussion'::text) AND ((kind)::text = 'new_discussion'::text))"
    t.index ["itemable_type", "itemable_id", "kind"], name: "index_topic_items_on_unique_poll_root", unique: true, where: "(((itemable_type)::text = 'Poll'::text) AND ((kind)::text = 'poll_created'::text))"
    t.index ["itemable_type", "itemable_id"], name: "index_topic_items_on_itemable_type_and_itemable_id"
    t.index ["parent_id", "topic_id"], name: "index_topic_items_on_parent_id_and_topic_id", where: "(topic_id IS NOT NULL)"
    t.index ["parent_id"], name: "index_topic_items_on_parent_id"
    t.index ["position_key"], name: "index_topic_items_on_position_key"
    t.index ["tags"], name: "index_topic_items_on_tags", using: :gin
    t.index ["topic_id", "depth", "sequence_id"], name: "index_topic_items_on_topic_id_depth_sequence_id"
    t.index ["topic_id", "sequence_id"], name: "index_topic_items_on_topic_id_and_sequence_id", unique: true
    t.index ["topic_id", "sequence_id"], name: "index_topic_items_on_topic_id_sequence_id_pinned", where: "(pinned = true)"
    t.index ["topic_id"], name: "index_topic_items_on_topic_id"
    t.index ["topic_id"], name: "index_topic_items_with_tags_on_topic_id", where: "(cardinality(tags) > 0)"
    t.index ["user_id"], name: "index_topic_items_on_user_id"
    t.check_constraint "btrim(itemable_type::text) <> ''::text", name: "topic_items_itemable_type_present"
    t.check_constraint "btrim(kind::text) <> ''::text", name: "topic_items_kind_present"
    t.check_constraint "cardinality(tags) = 0 OR kind::text = 'new_discussion'::text AND itemable_type::text = 'Discussion'::text OR kind::text = 'poll_created'::text AND itemable_type::text = 'Poll'::text OR kind::text = 'outcome_created'::text AND itemable_type::text = 'Outcome'::text OR kind::text = 'new_comment'::text AND itemable_type::text = 'Comment'::text", name: "topic_items_tags_supported"
  end

  create_table "topic_readers", id: :serial, force: :cascade do |t|
    t.datetime "accepted_at"
    t.boolean "admin", default: false, null: false
    t.datetime "created_at"
    t.datetime "dismissed_at"
    t.boolean "guest", default: false, null: false
    t.integer "inviter_id"
    t.datetime "last_read_at"
    t.string "read_ranges_string"
    t.datetime "revoked_at"
    t.integer "revoker_id"
    t.string "token"
    t.integer "topic_id", null: false
    t.datetime "updated_at"
    t.integer "user_id", null: false
    t.integer "volume_email", default: 2, null: false
    t.integer "volume_push", default: 2, null: false
    t.index ["guest"], name: "discussion_readers_guests", where: "(guest = true)"
    t.index ["inviter_id"], name: "inviter_id_not_null", where: "(inviter_id IS NOT NULL)"
    t.index ["revoker_id"], name: "index_topic_readers_on_revoker_id"
    t.index ["token"], name: "index_discussion_readers_on_token", unique: true
    t.index ["topic_id", "user_id"], name: "index_topic_readers_on_topic_id_and_user_id", unique: true
    t.index ["user_id", "topic_id"], name: "index_topic_readers_guest_user_id", where: "(guest = true)"
    t.index ["user_id"], name: "index_topic_readers_on_user_id"
    t.check_constraint "volume_email = ANY (ARRAY[1, 2, 3])", name: "topic_readers_volume_email"
    t.check_constraint "volume_push = ANY (ARRAY[1, 2, 3])", name: "topic_readers_volume_push"
  end

  create_table "topics", force: :cascade do |t|
    t.boolean "allow_comments", default: true, null: false
    t.boolean "allow_reactions", default: true, null: false
    t.integer "comment_length_max"
    t.datetime "created_at", null: false
    t.datetime "discarded_at"
    t.integer "discarded_by"
    t.integer "group_id"
    t.integer "items_count", default: 0, null: false
    t.datetime "last_activity_at"
    t.datetime "locked_at"
    t.integer "locker_id"
    t.integer "max_depth", default: 3, null: false
    t.boolean "newest_first", default: false, null: false
    t.datetime "pinned_at"
    t.boolean "private", default: true, null: false
    t.string "ranges_string"
    t.integer "seen_by_count", default: 0, null: false
    t.string "tags", default: [], array: true
    t.integer "topicable_id", null: false
    t.string "topicable_type", null: false
    t.datetime "updated_at", null: false
    t.boolean "has_tagged_replies", default: false, null: false
    t.boolean "attachments_admin_only", default: false, null: false
    t.boolean "polls_one_at_a_time", default: false, null: false
    t.index ["discarded_at"], name: "index_topics_on_discarded_at_null", where: "(discarded_at IS NULL)"
    t.index ["discarded_by"], name: "index_topics_on_discarded_by"
    t.index ["group_id", "last_activity_at"], name: "index_topics_on_group_last_activity_inbox", order: { last_activity_at: :desc }, where: "(discarded_at IS NULL)"
    t.index ["group_id"], name: "index_topics_on_group_id"
    t.index ["last_activity_at"], name: "index_topics_on_last_activity_at", order: :desc
    t.index ["locked_at"], name: "index_topics_on_locked_at"
    t.index ["locker_id"], name: "index_topics_on_locker_id"
    t.index ["tags"], name: "index_topics_on_tags", using: :gin
    t.index ["topicable_type", "topicable_id"], name: "index_topics_on_topicable_type_and_topicable_id", unique: true
  end

  create_table "translations", id: :serial, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.hstore "fields"
    t.string "language", limit: 255
    t.integer "translatable_id"
    t.string "translatable_type", limit: 255
    t.datetime "updated_at", null: false
    t.index ["language"], name: "index_translations_on_language"
    t.index ["translatable_type", "translatable_id"], name: "index_translations_on_translatable_type_and_translatable_id"
  end

  create_table "trial_invitation_recipients", force: :cascade do |t|
    t.inet "ip_address", null: false
    t.integer "actor_id", null: false
    t.integer "recipient_id", null: false
    t.datetime "invited_at", null: false
    t.index ["invited_at"], name: "index_trial_invitation_recipients_on_invited_at"
    t.index ["ip_address", "actor_id", "recipient_id"], name: "index_trial_invitation_recipients_identity", unique: true
    t.index ["ip_address", "invited_at"], name: "index_trial_invitation_recipients_on_ip_address_and_invited_at"
  end

  create_table "users", id: :serial, force: :cascade do |t|
    t.string "api_key", null: false
    t.jsonb "attachments", default: [], null: false
    t.boolean "auto_translate", default: false, null: false
    t.boolean "autodetect_time_zone", default: true, null: false
    t.string "avatar_initials", limit: 255
    t.string "avatar_kind", limit: 255, default: "initials", null: false
    t.boolean "bot", default: false, null: false
    t.string "city"
    t.string "content_locale"
    t.string "country"
    t.datetime "created_at"
    t.datetime "current_sign_in_at"
    t.inet "current_sign_in_ip"
    t.string "date_time_pref"
    t.datetime "deactivated_at"
    t.integer "deactivator_id"
    t.string "detected_locale", limit: 255
    t.citext "email"
    t.string "email_api_key", limit: 255, null: false
    t.integer "email_catch_up_day", default: 7
    t.boolean "email_newsletter", default: false, null: false
    t.string "email_sha256"
    t.boolean "email_verified", default: false, null: false
    t.jsonb "experiences", default: {}, null: false
    t.integer "failed_attempts", default: 0, null: false
    t.boolean "is_admin", default: false
    t.string "key", limit: 255
    t.datetime "last_seen_at"
    t.datetime "last_sign_in_at"
    t.inet "last_sign_in_ip"
    t.datetime "legal_accepted_at"
    t.jsonb "link_previews", default: [], null: false
    t.string "location", default: "", null: false
    t.datetime "locked_at"
    t.integer "memberships_count", default: 0, null: false
    t.string "name", limit: 255
    t.string "password_digest", limit: 128, default: ""
    t.string "region"
    t.string "secret_token", default: -> { "public.gen_random_uuid()" }, null: false
    t.string "selected_locale", limit: 255
    t.string "short_bio", default: "", null: false
    t.string "short_bio_format", limit: 10, default: "md", null: false
    t.integer "sign_in_count", default: 0
    t.string "time_zone", limit: 255
    t.string "unsubscribe_token", limit: 255, null: false
    t.datetime "updated_at"
    t.string "username", limit: 255
    t.integer "volume_email_default", default: 2, null: false
    t.integer "volume_push_default", default: 2, null: false
    t.string "webauthn_id"
    t.index ["api_key"], name: "index_users_on_api_key"
    t.index ["created_at", "id"], name: "index_users_on_created_at_and_id_for_abuse_review"
    t.index ["deactivator_id"], name: "index_users_on_deactivator_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["email_verified"], name: "index_users_on_email_verified"
    t.index ["key"], name: "index_users_on_key", unique: true
    t.index ["unsubscribe_token"], name: "index_users_on_unsubscribe_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
    t.index ["webauthn_id"], name: "index_users_on_webauthn_id", unique: true
    t.check_constraint "volume_email_default = ANY (ARRAY[1, 2, 3])", name: "users_volume_email_default"
    t.check_constraint "volume_push_default = ANY (ARRAY[1, 2, 3])", name: "users_volume_push_default"
  end

  create_table "versions", id: :serial, force: :cascade do |t|
    t.datetime "created_at"
    t.string "event", limit: 255, null: false
    t.integer "item_id", null: false
    t.string "item_type", limit: 255, null: false
    t.jsonb "object_changes"
    t.integer "whodunnit"
    t.index ["item_type", "item_id"], name: "index_versions_on_item_type_and_item_id"
  end

  add_foreign_key "account_completion_proofs", "users", on_delete: :cascade
  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "anonymous_ballot_choices", "anonymous_ballots"
  add_foreign_key "anonymous_ballot_choices", "poll_options"
  add_foreign_key "anonymous_ballots", "polls"
  add_foreign_key "anonymous_option_tallies", "poll_options"
  add_foreign_key "anonymous_option_tallies", "polls"
  add_foreign_key "anonymous_poll_voters", "polls"
  add_foreign_key "anonymous_poll_voters", "users", column: "inviter_id"
  add_foreign_key "anonymous_poll_voters", "users", column: "revoker_id"
  add_foreign_key "anonymous_poll_voters", "users", column: "voter_id"
  add_foreign_key "calendar_invitations", "polls", on_delete: :cascade
  add_foreign_key "calendar_invitations", "users", on_delete: :cascade
  add_foreign_key "calendar_subscriptions", "memberships", on_delete: :cascade
  add_foreign_key "discussions", "topics", deferrable: :deferred
  add_foreign_key "email_suppressions", "notification_delivery_events", on_delete: :nullify
  add_foreign_key "email_suppressions", "users", column: "cleared_by_id", on_delete: :nullify
  add_foreign_key "group_external_calendars", "groups", on_delete: :cascade
  add_foreign_key "group_external_calendars", "users", column: "creator_id", on_delete: :nullify
  add_foreign_key "group_follows", "groups", on_delete: :cascade
  add_foreign_key "group_follows", "users", on_delete: :cascade
  add_foreign_key "group_handle_redirects", "groups"
  add_foreign_key "groups", "groups", column: "parent_id"
  add_foreign_key "groups", "groups", column: ["parent_id", "parent_is_root"], primary_key: ["id", "is_root"], name: "fk_groups_single_level_subgroup"
  add_foreign_key "legacy_anonymous_vote_reasons", "anonymous_ballots", on_delete: :cascade
  add_foreign_key "membership_requests", "groups", on_delete: :cascade
  add_foreign_key "memberships", "groups", on_delete: :cascade
  add_foreign_key "memberships", "users", on_delete: :cascade
  add_foreign_key "mobile_access_tokens", "mobile_devices", on_delete: :cascade
  add_foreign_key "mobile_authorization_codes", "users", on_delete: :cascade
  add_foreign_key "mobile_devices", "users", on_delete: :cascade
  add_foreign_key "mobile_push_registrations", "mobile_devices", on_delete: :cascade
  add_foreign_key "mobile_refresh_tokens", "mobile_devices", on_delete: :cascade
  add_foreign_key "mobile_refresh_tokens", "mobile_refresh_tokens", column: "parent_id", on_delete: :nullify
  add_foreign_key "mobile_relay_authorizations", "mobile_devices", on_delete: :cascade
  add_foreign_key "mobile_web_session_tickets", "mobile_devices", on_delete: :cascade
  add_foreign_key "notification_deliveries", "notifications", on_delete: :cascade
  add_foreign_key "notification_delivery_events", "notification_deliveries", on_delete: :cascade
  add_foreign_key "notifications", "users", column: "actor_id", on_delete: :nullify
  add_foreign_key "outcomes", "polls"
  add_foreign_key "passkey_challenges", "users", on_delete: :cascade
  add_foreign_key "passkey_credentials", "users"
  add_foreign_key "pending_emails", "action_mailbox_inbound_emails", column: "inbound_email_id"
  add_foreign_key "pending_emails", "groups", on_delete: :cascade
  add_foreign_key "poll_options", "polls", on_delete: :cascade
  add_foreign_key "polls", "outcomes", column: "source_outcome_id", on_delete: :nullify, deferrable: :deferred
  add_foreign_key "polls", "topics", deferrable: :deferred
  add_foreign_key "push_subscriptions", "sessions", on_delete: :cascade
  add_foreign_key "push_subscriptions", "users", on_delete: :cascade
  add_foreign_key "sessions", "users"
  add_foreign_key "solid_queue_batch_executions", "solid_queue_batches", column: "batch_id", on_delete: :cascade
  add_foreign_key "solid_queue_batch_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_blocked_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_claimed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_failed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_ready_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_recurring_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_scheduled_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "spam_rule_hits", "spam_rules", on_delete: :cascade
  add_foreign_key "stance_choices", "poll_options", on_delete: :cascade
  add_foreign_key "stance_choices", "stances", on_delete: :cascade
  add_foreign_key "stances", "polls"
  add_foreign_key "stances", "users", column: "inviter_id", on_delete: :nullify
  add_foreign_key "stances", "users", column: "participant_id", on_delete: :cascade
  add_foreign_key "stances", "users", column: "redactor_id", on_delete: :nullify
  add_foreign_key "stances", "users", column: "revoker_id", on_delete: :nullify
  add_foreign_key "subscription_update_receipts", "subscriptions"
  add_foreign_key "taggings", "tags", on_delete: :cascade
  add_foreign_key "tags", "groups", on_delete: :cascade
  add_foreign_key "tasks_users", "tasks", on_delete: :cascade
  add_foreign_key "tasks_users", "users", on_delete: :cascade
  add_foreign_key "topic_items", "topic_items", column: ["parent_id", "topic_id"], primary_key: ["id", "topic_id"], name: "topic_items_parent_same_topic", on_delete: :cascade, deferrable: :immediate
  add_foreign_key "topic_items", "topics"
  add_foreign_key "topic_readers", "topics", on_delete: :cascade
  add_foreign_key "topic_readers", "users", on_delete: :cascade
  add_foreign_key "topics", "groups"
  add_foreign_key "trial_invitation_recipients", "users", column: "actor_id", on_delete: :cascade
  add_foreign_key "trial_invitation_recipients", "users", column: "recipient_id", on_delete: :cascade
end
