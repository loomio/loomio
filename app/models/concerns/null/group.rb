module Null::Group
  include Null::Object

  Subscription = Struct.new(
    :max_members, :max_threads, :max_subgroups, :allow_guests, :allow_email_invitations,
    :trial_extended_at, :plan, :state, :is_active?, :renews_at, :expires_at, :members_count,
    keyword_init: true
  )

  def group
    self
  end

  alias :read_attribute_for_serialization :send

  def admins_include?(user)
    false
  end

  def moderators_include?(user)
    false
  end

  def admins_or_moderators_include?(user)
    false
  end

  def members_include?(user)
    false
  end

  def membership_for(_user)
    nil
  end

  def update_membership_counts
    raise ArgumentError, 'Membership counts require a real group'
  end

  def update_content_counts
    raise ArgumentError, 'Content counts require a real group'
  end

  def full_name
    I18n.t('discussion.direct')
  end

  def save
    true
  end

  def name
    I18n.t('discussion.direct')
  end

  def nil_methods
    %w(
      parent
      id
      key
      locale
      content_locale
      handle
      description
      description_format
      group_id
      add_member!
      logo_or_parent_logo
      created_at
      creator_id
      parent_id
      cover_url
      logo_url
      category
      discarded_at
      discarded_by
      request_to_join_prompt
    )
  end

  def hash_methods
    %w[info]
  end

  def true_methods
    %w[
      private_discussions_only?
      members_can_raise_motions
      members_can_edit_comments
      members_can_delete_comments
      discussion_private_default
      members_can_announce
      members_can_edit_discussions
      members_can_create_tags
      members_can_add_guests
    ]
  end

  def empty_methods
    %w[
      member_ids
      identities
      hidden_poll_templates
      attachments
      link_previews
    ]
  end

  def discussion_privacy_options
    'private_only'
  end

  def membership_granted_upon
    'invitation'
  end

  def false_methods
    %w(
      parent_members_can_see_discussions
      public_discussions_only?
      is_demo?
      is_trial_or_demo?
      is_visible_to_public
      is_visible_to_parent_members
      members_can_add_members
      moderators_can_add_members
      members_can_create_subgroups
      members_can_start_discussions
      non_members_can_start_discussions
      admins_can_edit_user_content
      members_can_create_templates
      listed_in_explore
      custom_cover_photo?
      is_parent?
      calendar_enabled
      calendar_enabled?
      tasks_enabled
      tasks_enabled?
    )
  end

  def zero_methods
    %w[
      memberships_count
      polls_count
      active_polls_count
      discussions_count
      pending_memberships_count
      poll_templates_count
      accepted_memberships_count
      memberships_count
      pending_memberships_count
      admin_memberships_count
      org_members_count
    ]
  end

  def none_methods
    {
      members: :user,
      self_and_subgroups: :group,
      accepted_members: :user,
      chatbots: :chatbot,
      tags: :tag,
      poll_templates: :poll_template,
      discussion_templates: :discussion_template,
      memberships: :membership,
      admins: :user,
      moderators: :user
    }
  end

  def discussion_templates=(arg)
    nil
  end

  def info
    {}
  end

  def categorize_poll_templates
    true
  end

  def group_privacy
    'private_only'
  end

  def parent_or_self
    self
  end

  def enabled?
    true
  end

  def kept?
    true
  end

  def discarded?
    false
  end

  def subscription_active?
    true
  end

  def self_or_parent_logo_url(size = 512)
    nil
  end

  def self_or_parent_cover_url(size = 512)
    nil
  end

  def id_and_subgroup_ids
    []
  end

  def legacy_default_poll_templates?
    false
  end

  def poll_template_positions
    {
      'proposal' => 0,
      'poll' => 1,
      'meeting' => 2,
      'check' => 3,
      'consent' => 4,
      'consensus' => 5,
      'majority' => 6,
      'advice' => 7,
      'gradients_of_agreement' => 8,
      'dot_vote' => 9,
      'score' => 10,
      'ranked_choice' => 11,
      'stv' => 12,
      'event' => 13,
      'count' => 14,
      'question' => 15,
    }
  end


  def subscription
    Subscription.new(
      max_members:             nil,
      max_threads:             nil,
      max_subgroups:           nil,
      allow_guests:            true,
      allow_email_invitations: true,
      trial_extended_at:       nil,
      plan:                    nil,
      state:                   nil,
      is_active?:              true,
      renews_at:               nil,
      expires_at:              nil,
      members_count:           0
    )
  end
end
