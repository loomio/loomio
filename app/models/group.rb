class Group < ApplicationRecord
  include Discard::Model
  include HasRichText
  include ReadableUnguessableUrls
  include SelfReferencing
  include GroupPrivacy
  include HasNotifications
  include Translatable

  extend HasTokens
  extend NoSpam

  is_rich_text    on: :description
  is_translatable on: [:description, :name]
  initialized_with_token :token
  no_spam_for :name, :description

  belongs_to :creator, class_name: 'User'
  alias_method :author, :creator

  belongs_to :parent, class_name: 'Group'
  scope :any_trial, -> { joins(:subscription).where('subscriptions.plan = ?', 'trial') }
  scope :expired_demo, -> {
    joins(:subscription)
      .where('subscriptions.plan = ?', 'demo')
      .where('groups.created_at < ?', 7.days.ago)
      .where.not("groups.info @> ?", { demo_group_source: true }.to_json)
      .where.not("groups.info @> ?", { demo_group_public: true }.to_json)
  }
  scope :not_demo, -> { joins(:subscription).where('subscriptions.plan != ?', 'demo') }

  has_many :topics, dependent: :destroy
  has_many :discussions, through: :topics, source: :topicable, source_type: 'Discussion'
  has_many :discussion_templates, dependent: :destroy
  has_many :public_discussions, -> { visible_to_public }, through: :topics, source: :topicable, source_type: 'Discussion'
  has_many :comments, through: :discussions

  has_many :all_memberships, dependent: :destroy, class_name: 'Membership'
  has_many :all_members, through: :all_memberships, source: :user

  has_many :memberships, -> { active }
  has_many :members, -> { active }, through: :memberships, source: :user
  has_many :group_follows, dependent: :destroy
  has_many :followers, through: :group_follows, source: :user

  has_many :delegate_memberships, -> { active.delegates }, class_name: "Membership"
  has_many :delegates, through: :delegate_memberships, source: :user

  has_many :accepted_memberships, -> { active.accepted }, class_name: "Membership"
  has_many :accepted_members, through: :accepted_memberships, source: :user

  has_many :admin_memberships, -> { active.where(admin: true) }, class_name: 'Membership'
  has_many :admins, -> { active }, through: :admin_memberships, source: :user

  has_many :moderator_memberships, -> { active.where(moderator: true) }, class_name: 'Membership'
  has_many :moderators, -> { active }, through: :moderator_memberships, source: :user

  has_many :membership_requests, dependent: :destroy
  has_many :pending_membership_requests, -> { pending }, class_name: 'MembershipRequest'

  has_many :polls, through: :topics, source: :polls
  has_many :poll_templates, dependent: :destroy
  has_many :group_external_calendars, dependent: :destroy

  has_many :requested_users, through: :membership_requests, source: :user
  has_many :comments, through: :discussions
  has_many :public_comments, through: :public_discussions, source: :comments

  has_many :chatbots, dependent: :destroy

  has_many :handle_redirects,
           class_name: 'GroupHandleRedirect',
           dependent: :destroy

  has_many :tags, foreign_key: :group_id

  belongs_to :subscription

  has_many :subgroups,
           -> { merge(Group.kept) },
           class_name: 'Group',
           foreign_key: 'parent_id'
  has_many :all_subgroups, dependent: :destroy, class_name: 'Group', foreign_key: :parent_id
  include GroupExportRelations

  scope :with_serializer_includes, -> { includes(:subscription) }
  scope :parents_only, -> { where(parent_id: nil) }
  scope :enabled, -> { kept.where(subscription_active_sql) }
  scope :visible_to_public, -> { kept.where(is_visible_to_public: true) }
  scope :hidden_from_public, -> { kept.where(is_visible_to_public: false) }
  scope :mention_search, lambda { |q|
    escaped = sanitize_sql_like(q.to_s)
    where("groups.name ilike :first OR groups.name ilike :other OR groups.handle ilike :first",
          first: "#{escaped}%", other: "% #{escaped}%")
  }
  scope :explore_search, ->(query) { where("name ilike :q or description ilike :q", q: "%#{sanitize_sql_like(query.to_s)}%") }

  scope :by_slack_team, ->(team_id) {
     joins(:identities)
    .where("(omniauth_identities.custom_fields->'slack_team_id')::jsonb ? :team_id", team_id: team_id)
  }

  scope :search_for, ->(query) { where("name ilike :q", q: "%#{sanitize_sql_like(query.to_s)}%") }

  validates_presence_of :name
  validates :name, length: { maximum: 250 }
  validates :request_to_join_prompt, length: { maximum: 500 }

  validate :limit_inheritance
  validates :subscription, absence: true, if: :is_subgroup?
  validate :handle_is_valid
  validates :handle, uniqueness: true, allow_nil: true
  validate :handle_is_not_retired_handle
  validate :handle_is_not_reserved

  delegate :locale, to: :creator, allow_nil: true
  delegate :time_zone, to: :creator, allow_nil: true
  delegate :date_time_pref, to: :creator, allow_nil: true

  after_update :update_organization_counts_after_move, if: :saved_change_to_parent_id?

  def update_organization_counts_after_move
    Group.update_org_members_count_for_group_ids([parent_id_before_last_save, parent_id || id])
  end
  private :update_organization_counts_after_move

  # Imports, account merges and revocations bypass membership callbacks. Rebuild
  # all three related counts together using one scan of the active memberships.
  def update_membership_counts
    RecordCounts.recount!(self) do
      total, pending, admins = memberships.pick(
        Arel.sql('COUNT(*)'),
        Arel.sql('COUNT(*) FILTER (WHERE accepted_at IS NULL)'),
        Arel.sql('COUNT(*) FILTER (WHERE admin = TRUE)'))
      { memberships_count: total, pending_memberships_count: pending, admin_memberships_count: admins }
    end
  end

  def update_content_counts
    RecordCounts.recount!(self) do
      { polls_count: polls.count, discussions_count: discussions.kept.count,
        poll_templates_count: poll_templates.kept.count }
    end
  end

  def update_org_members_count
    RecordCounts.recount!(self) do
      { org_members_count: Membership.active.where(group_id: id_and_subgroup_ids).distinct.count(:user_id) }
    end
  end

  delegate :include?, to: :users, prefix: true
  delegate :members, to: :parent, prefix: true

  has_one_attached :cover_photo, dependent: :purge_later
  has_one_attached :logo, dependent: :purge_later

  has_paper_trail only: [:name,
                         :parent_id,
                         :description,
                         :description_format,
                         :handle,
                         :discarded_at,
                         :discarded_by,
                         :parent_members_can_see_discussions,
                         :key,
                         :is_visible_to_public,
                         :is_visible_to_parent_members,
                         :discussion_privacy_options,
                         :members_can_add_members,
                         :moderators_can_add_members,
                         :members_can_add_guests,
                         :members_can_vote,
                         :membership_granted_upon,
                         :members_can_edit_discussions,
                         :members_can_edit_comments,
                         :members_can_delete_comments,
                         :members_can_raise_motions,
                         :members_can_start_discussions,
                         :non_members_can_start_discussions,
                         :members_can_create_subgroups,
                         :members_can_create_tags,
                         :creator_id,
                         :subscription_id,
                         :members_can_announce,
                         :members_can_create_templates,
                         :admins_can_edit_user_content,
                         :listed_in_explore,
                         :attachments,
                         :calendar_enabled,
                         :tasks_enabled]

  validates :description, length: { maximum: AppConfig.app_features[:max_message_length] }
  before_validation :ensure_handle_is_not_empty

  def title_model
    self
  end

  def logo_url(size = 512)
    return nil unless logo.attached?
    size = size.to_i
    Rails.application.routes.url_helpers.rails_representation_path(
      logo.representation(resize_to_limit: [size,size], saver: {quality: 80, strip: true}),
      only_path: true
    )
  rescue ActiveStorage::UnrepresentableError
    self.cover_photo.delete
    nil
  end

  def custom_cover_photo?
    !GroupService::DEFAULT_COVER_PHOTO_FILENAMES.include? cover_photo.filename.to_s
  end

  def cover_url(size = 512) # 2048x512 or 1024x256 normal res
    size = size.to_i
    return nil unless cover_photo.attached?
    Rails.application.routes.url_helpers.rails_representation_path(
      cover_photo.representation(HasRichText::PREVIEW_OPTIONS.merge(resize_to_limit: [size*4,size])),
      only_path: true
    )
  rescue ActiveStorage::UnrepresentableError
    self.cover_photo.delete
    nil
  end

  def self_or_parent_logo_url(size = 512)
    logo_url(size) || (parent && parent.logo_url(size))
  end

  def self_or_parent_cover_url(size = 512)
    cover_url(size) || (parent && parent.cover_url(size))
  end

  def admins_include?(user)
    admins.exists?(user.id)
  end

  def moderators_include?(user)
    moderators.exists?(user.id)
  end

  def admins_or_moderators_include?(user)
    members.where("memberships.admin = TRUE OR memberships.moderator = TRUE").exists?(user.id)
  end

  def members_include?(user)
    members.exists?(user.id)
  end

  def email_enabled_members
    members.where.not('memberships.volume_email': Membership.volume_emails[:quiet])
  end

  def email_loud_members
    members.where('memberships.volume_email': Membership.volume_emails[:loud])
  end

  def push_enabled_members
    members.where.not('memberships.volume_push': Membership.volume_pushes[:quiet])
  end

  def push_loud_members
    members.where('memberships.volume_push': Membership.volume_pushes[:loud])
  end

  def author_id
    creator_id
  end

  def user_id
    creator_id
  end

  def discussion_id
    nil
  end

  def accepted_memberships_count
    memberships_count - pending_memberships_count
  end

  def poll_id
    nil
  end

  def poll
    nil
  end

  def title
    full_name
  end

  def guests
    User.none
  end



  def parent_or_self
    parent || self
  end

  # A missing subscription is the permanent free tier. Subgroups inherit the
  # organisation subscription rather than requiring a subscription of their own.
  def subscription_active?
    return Group.where(id: id).where(self.class.subscription_active_sql).exists? if persisted?

    subscription_record = parent_or_self.subscription
    subscription_record.nil? || subscription_record.is_active?
  end

  # Subgroups inherit the organisation's billing owner.
  def billing_owner
    parent_or_self.subscription&.billing_owner || "none"
  end

  def enabled?
    return kept? && subscription_active? unless persisted?

    Group.enabled.exists?(id: id)
  end

  def self_and_subgroups
    Group.where(id: [id].concat(subgroup_ids))
  end

  def add_member!(user, inviter: nil)
    save! unless persisted?
    user.save! unless user.persisted?

    if membership = Membership.find_by(user_id: user.id, group_id: id)
      if membership.revoked_at
        membership.update!(admin: false, moderator: false, revoked_at: nil, revoker_id: nil, accepted_at: DateTime.now, inviter: inviter)
      end
    else
      membership = Membership.create!(user_id: user.id, group_id: id, inviter: inviter, accepted_at: DateTime.now)
    end

    membership
  rescue ActiveRecord::RecordNotUnique
    retry
  end

  def membership_for(user)
    memberships.find_by(user_id: user.id)
  end

  def add_members!(users, inviter: nil)
    users.map { |user| add_member!(user, inviter: inviter) }
  end

  def add_admin!(user)
    add_member!(user).tap do |m|
      m.make_admin!
      update(creator: user) if creator.blank?
    end.reload
  end

  def add_moderator!(user)
    add_member!(user).tap(&:make_moderator!).reload
  end

  def ensure_handle_is_not_empty
    self.handle = nil if self.handle.to_s.strip == ""
  end

  def discard!(actor: nil, at: Time.current, group_ids: id_and_subgroup_ids)
    Group.transaction do
      PaperTrail.request(whodunnit: actor&.id) do
        Group.kept.where(id: group_ids).find_each do |group|
          group.assign_attributes(discarded_at: at, discarded_by: actor&.id)
          group.save!(validate: false)
        end
      end
    end
    reload
  end

  def undiscard!(actor: nil)
    discarded_at = self.discarded_at
    return reload unless discarded_at

    Group.transaction do
      PaperTrail.request(whodunnit: actor&.id) do
        # Preserve subgroups that were already discarded before this tree was.
        Group.where(id: id_and_subgroup_ids, discarded_at: discarded_at).find_each do |group|
          group.assign_attributes(discarded_at: nil, discarded_by: nil)
          group.save!(validate: false)
        end
      end
    end
    reload
  end

  # Top-level paths used by the marketing website (pages and language prefixes).
  # The website build writes this file into public/; without it nothing is reserved.
  def self.reserved_handles
    @reserved_handles ||= begin
      path = Rails.root.join("public/reserved-group-handles.txt")
      lines = File.exist?(path) ? File.readlines(path) : []
      lines.map { |line| line.strip.downcase }.reject { |line| line.empty? || line.start_with?("#") }.to_set
    end
  end

  # Shared SQL form of subscription_active? for scopes that require an enabled group.
  # Loomio subscriptions live on root groups; a subgroup inherits its parent.
  def self.subscription_active_sql
    subscription_id = "COALESCE(groups.subscription_id, " \
                      "(SELECT parent.subscription_id FROM groups parent WHERE parent.id = groups.parent_id))"
    <<~SQL.squish
      (#{subscription_id} IS NULL OR EXISTS (
        SELECT 1 FROM subscriptions enabled_subscriptions
        WHERE enabled_subscriptions.id = #{subscription_id}
          AND #{Subscription.active_sql("enabled_subscriptions")}
      ))
    SQL
  end

  def org_accepted_members_count
    Membership.active.accepted.where(group_id: id_and_subgroup_ids).count('distinct user_id')
  end

  def org_polls_count
    Group.where(id: id_and_subgroup_ids).sum(:polls_count)
  end

  def is_demo?
    Subscription.for(parent_or_self).plan == 'demo'
  end

  def is_trial_or_demo?
    ['trial', 'demo'].include?(Subscription.for(parent_or_self).plan)
  end

  def is_subgroup_of_hidden_parent?
    is_subgroup? and parent.is_hidden_from_public?
  end

  def is_parent?
    parent_id.blank?
  end

  def is_subgroup?
    !is_parent?
  end

  def admin_email
    admins.first.email
  end

  def full_name
    if is_subgroup?
      [parent&.name, name].compact.join(' - ')
    else
      name
    end
  end

  def id_and_subgroup_ids
    all_subgroup_ids.concat([id]).compact.uniq
  end

  def self.update_org_members_count_for_group_ids(group_ids)
    parent_ids = Group
      .where(id: Array(group_ids).compact)
      .pluck(Arel.sql('COALESCE(parent_id, id)'))
      .compact
      .uniq

    Group.where(id: parent_ids).order(:id).each(&:update_org_members_count)
  end


  DEFAULT_POLL_TEMPLATE_POSITIONS = {
    'proposal' => 0,
    'poll' => 1,
    'meeting' => 2,
  }.freeze

  LEGACY_DEFAULT_POLL_TEMPLATE_POSITIONS = {
    'practice_proposal' => 0,
    'check' => 1,
    'advice' => 2,
    'consent' => 3,
    'consensus' => 4,
    'majority' => 5,
    'poll' => 6,
    'meeting' => 7,
    'event' => 8,
    'dot_vote' => 9,
    'score' => 10,
    'ranked_choice' => 11,
    'stv' => 12,
  }.freeze

  def legacy_default_poll_templates?
    !!self[:info]['legacy_default_poll_templates']
  end

  def legacy_default_poll_templates=(val)
    self[:info]['legacy_default_poll_templates'] = !!val
  end

  def poll_template_positions
    self[:info]['poll_template_positions'] ||= (
      legacy_default_poll_templates? ? LEGACY_DEFAULT_POLL_TEMPLATE_POSITIONS : DEFAULT_POLL_TEMPLATE_POSITIONS
    ).dup
  end

  def categorize_poll_templates
    if self[:info].has_key? 'categorize_poll_templates'
      self[:info]['categorize_poll_templates']
    else
      true
    end
  end

  def categorize_poll_templates=(val)
    self[:info]['categorize_poll_templates'] = val
  end

  def hidden_poll_templates
    self[:info]['hidden_poll_templates'] ||= AppConfig.app_features.fetch(:hidden_poll_templates, [])
    self[:info]['hidden_poll_templates']
  end

  def hidden_poll_templates=(val)
    self[:info]['hidden_poll_templates'] = val
  end


  private
  def variant_path(variant)
    Rails.application.routes.url_helpers.rails_representation_path(variant, only_path: true)
  end

  def handle_is_valid
    self.handle = nil if self.handle.to_s.strip == "" || (is_subgroup? && parent.handle.nil?)
    return if handle.nil?
    if handle != handle.parameterize
      errors.add(:handle, I18n.t(:'group.error.handle_must_be_url_friendly'))
      return
    end
    if is_subgroup? && parent.handle && !handle.starts_with?("#{parent.handle}-")
      errors.add(:handle, I18n.t(:'group.error.handle_must_begin_with_parent_handle', parent_handle: parent.handle))
    end
  end

  def handle_is_not_reserved
    return if handle.blank? || !will_save_change_to_handle?

    errors.add(:handle, :taken) if Group.reserved_handles.include?(handle)
  end

  def handle_is_not_retired_handle
    return if handle.blank?

    if GroupHandleRedirect.where(handle: handle).where.not(group_id: id).exists?
      errors.add(:handle, :taken)
    end
  end

  def limit_inheritance
    if parent_id.present?
      errors[:base] << "Can't set a subgroup as parent" unless parent.parent_id.nil?
    end
  end
end
