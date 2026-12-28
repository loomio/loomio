class PermittedParams < Struct.new(:params)
  MODELS = %w(
    user group membership_request membership poll poll_template outcome
    stance anonymous_ballot discussion discussion_template topic_reader topic comment
    contact_message chatbot contact_request reaction bookmark tag
  )

  MODELS.each do |kind|
    define_method(kind) do
      permitted_attributes = self.send("#{kind}_attributes")
      params.require(kind).permit(*permitted_attributes)
    end
    alias_method :"api_#{kind}", kind.to_sym
  end

  alias :read_attribute_for_serialization :send

  def user_attributes
    [:name, :avatar_kind, :email, :password, :password_confirmation, :current_password,
     :remember_me, :uploaded_avatar, :username, :short_bio, :short_bio_format, :location,
     :autodetect_time_zone, :time_zone, :selected_locale,
     :volume_email_default, :volume_push_default,
     :email_catch_up_day, :email_newsletter,
     :date_time_pref, :bot, :auto_translate,
     :legal_accepted,
     :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
   ]
  end

  def poll_attributes
    [
      :agree_target,
      :title,
      :details,
      :details_format,
      :default_duration_in_days,
      :poll_type,
      :group_id,
      :topic_id,
      :closing_at,
      :opening_at,
      :open_now,
      :anonymous,
      :hide_results,
      :key,
      :limit_reason_length,
      :shuffle_options,
      :show_none_of_the_above,
      :notify_on_closing_soon,
      :notify_on_open,
      :specified_voters_only,
      :weighted_voting,
      :allow_comments,
      :allow_reactions,
      :recipient_audience,
      :recipient_message,
      :include_actor,
      :comment_length_max,
      :attachments_admin_only,
      :tags, {tags: []},
      :notify_recipients,
      :recipient_user_ids, {recipient_user_ids: []},
      :recipient_chatbot_ids, {recipient_chatbot_ids: []},
      :recipient_emails, {recipient_emails: []},
      :can_respond_maybe,
      :points_per_voter,
      :score_max,
      :score_min,
      :options, {options: []},
      :process_name,
      :process_subtitle,
      :poll_option_name_format,
      :reason_prompt,
      :template,
      :time_zone,
      :stance_reason_required,
      :meeting_duration,
      :event_starts_at,
      :event_ends_at,
      :event_all_day,
      :event_location,
      :source_outcome_id,
      :choice_count_min,
      :choice_count_max,
      :chart_type,
      :stv_seats,
      :stv_method,
      :stv_quota,
      :quorum_pct,
      :quorum_operator,
      :poll_template_id,
      :poll_template_key,
      :poll_options_attributes, {poll_options_attributes:
        [:id,
         :name,
         :icon,
         :meaning,
         :prompt,
         :priority,
         :test_operator,
         :test_percent,
         :test_against,
         :exclude_from_votes_cast,
         :_destroy]
      },
      :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
    ]
  end

  def poll_template_attributes
    [
      :key, :group_id, :position,
      *(PollTemplate::SETTINGS - %w[tags poll_options]).map(&:to_sym),
      :tags, {tags: []},
      :poll_options, {poll_options: PollTemplate::POLL_OPTION_SETTINGS.map(&:to_sym)},
      :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
    ]
  end

  def stance_attributes
    [:poll_id, :reason, :reason_format, :none_of_the_above,
     :stance_choices_attributes, {stance_choices_attributes: [:score, :poll_option_id]},
     :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
   ]
  end

  def stance_choice_attributes
    [:score, :poll_option_id, :stance_id]
  end

  def anonymous_ballot_attributes
    [
      :poll_id,
      :none_of_the_above,
      :anonymous_ballot_choices_attributes,
      { anonymous_ballot_choices_attributes: [:score, :poll_option_id] }
    ]
  end

  def outcome_attributes
    [:statement, :statement_format, :poll_id, :poll_option_id, :review_on, :recipient_audience, :include_actor,
     :event_location, :event_summary, :event_description,
     :notify_recipients,
     :recipient_user_ids, {recipient_user_ids: []},
     :recipient_chatbot_ids, {recipient_chatbot_ids: []},
     :recipient_emails, {recipient_emails: []},
     :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
   ]
  end

  def membership_request_attributes
    [:name, :email, :introduction, :group_id, :decline_reason]
  end

  def membership_attributes
    [:title, :volume_email, :volume_push, :apply_to_all, :set_default]
  end

  def topic_reader_attributes
    [:volume_email, :volume_push]
  end

  def topic_attributes
    [:newest_first, :max_depth, :polls_one_at_a_time, :allow_comments, :allow_reactions, :comment_length_max, :attachments_admin_only, :tags, {tags: []}]
  end

  def group_attributes
    [:parent_id, :name, :handle, :group_privacy, :is_visible_to_public, :discussion_privacy_options,
     :members_can_add_members, :moderators_can_add_members, :members_can_add_guests, :members_can_announce,
     :members_can_edit_discussions, :members_can_edit_comments, :members_can_delete_comments,
     :description, :description_format, :is_visible_to_parent_members, :parent_members_can_see_discussions,
     :membership_granted_upon, :cover_photo, :logo, :category, :members_can_raise_motions,
     :members_can_start_discussions, :non_members_can_start_discussions, :members_can_create_subgroups, :members_can_create_tags, :members_can_create_templates, :admins_can_edit_user_content,
     :request_to_join_prompt, :listed_in_explore, :calendar_enabled, :tasks_enabled,
     :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
   ]
  end

  def chatbot_attributes
   [:name, :group_id, :kind, :webhook_kind, :server, :access_token, :channel, :notification_only, :event_kinds, {event_kinds: []}]
  end

  def discussion_attributes
    [:title,
     :description,
     :description_format,
     :discussion_template_id,
     :discussion_template_key,
     :group_id,
     :private,
     :newest_first,
     :max_depth,
     :polls_one_at_a_time,
     :allow_comments,
     :allow_reactions,
     :comment_length_max,
     :attachments_admin_only,
     :notify_recipients,
     :recipient_audience,
     :recipient_message,
     :tags, {tags: []},
     :recipient_user_ids, {recipient_user_ids: []},
     :recipient_chatbot_ids, {recipient_chatbot_ids: []},
     :recipient_emails, {recipient_emails: []},
     :selected_topic_item_ids, {selected_topic_item_ids: []},
     :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
    ]
  end

  def discussion_template_attributes
    [
      :key, :group_id,
      *(DiscussionTemplate::SETTINGS - %w[tags poll_template_keys_or_ids]).map(&:to_sym),
      :poll_template_keys_or_ids, {poll_template_keys_or_ids: []},
      :tags, {tags: []},
      :link_previews, :files, :image_files, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]}, {files: []}, {image_files: []}
    ]
  end

  def tag_attributes
    [:name, :color, :group_id]
  end

  def comment_attributes
    [:body, :body_format, :parent_id, :parent_type,
      :link_previews, {link_previews: [:image, :title, :description, :url, :hostname, :fit, :align]},
      :files, {files: []},
      :image_files, {image_files: []}]
  end

  def bookmark_attributes
    [:bookmarkable_id, :bookmarkable_type]
  end

  def reaction_attributes
    [:reaction, :reactable_id, :reactable_type]
  end

  def contact_message_attributes
    [:email, :subject, :message, :name, { attachments: [:filename, :content_type, :data] }]
  end

  def contact_request_attributes
    [:recipient_id, :message]
  end

end
