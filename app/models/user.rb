class User < ApplicationRecord
  include ReadableUnguessableUrls
  include HasExperiences
  include HasAvatar
  include SelfReferencing
  include HasRichText
  include LocalesHelper

  is_rich_text on: :short_bio, materialize_tasks: false

  extend HasTokens
  extend HasDefaults

  extend NoSpam
  no_spam_for :name, :email

  has_paper_trail only: [:name, :username, :email, :email_newsletter, :email_verified, :is_admin, :bot, :locked_at, :deactivated_at, :deactivator_id]

  MAX_AVATAR_IMAGE_SIZE_CONST = 100.megabytes
  MAXIMUM_LOGIN_ATTEMPTS = ENV.fetch('MAX_LOGIN_ATTEMPTS', 10).to_i
  UNLOCK_IN = 6.hours

  has_secure_password validations: false
  attr_accessor :token
  attr_accessor :membership_token
  attr_accessor :group_token
  attr_accessor :topic_reader_token
  attr_accessor :stance_token

  attr_accessor :legal_accepted

  attr_writer   :has_password
  attr_accessor :require_valid_signup

  before_save :set_legal_accepted_at, if: :legal_accepted

  validates :email, presence: true, email: true, length: { maximum: 200 }
  # 0-6 are weekdays (Sunday first), 7 is every day, 8 every second day, nil never.
  validates :email_catch_up_day, inclusion: { in: 0..8 }, allow_nil: true

  validates :name,               presence: true, if: :require_valid_signup
  validates :legal_accepted,     presence: true, if: :require_legal_accepted

  has_one_attached :uploaded_avatar

  validates_uniqueness_of :email
  validates_uniqueness_of :username, if: :email
  before_validation :generate_username, if: :email
  validates_length_of :name, maximum: 100
  validates_length_of :username, maximum: 30
  validates_length_of :short_bio, maximum: 5000
  validates_format_of :username, with: MentionParser::USERNAME_PATTERN, message: I18n.t(:'user.error.username_must_use_valid_characters')
  validates_confirmation_of :password, if: :password_required?

  validates_length_of :password, minimum: 8, allow_nil: true
  validates :password, pwned_password: true, if: -> { Rails.env.production? && password.present? }

  has_many :admin_memberships,
           -> { where('memberships.admin': true, revoked_at: nil) },
           class_name: 'Membership'

  has_many :memberships, -> { active }, dependent: :destroy
  has_many :all_memberships, dependent: :destroy, class_name: "Membership"
  has_many :group_follows, dependent: :destroy
  has_many :followed_groups, through: :group_follows, source: :group

  has_many :adminable_groups,
           -> { where(discarded_at: nil) },
           through: :admin_memberships,
           class_name: 'Group',
           source: :group

  has_many :membership_requests,
           foreign_key: 'requestor_id',
           dependent: :destroy

  has_many :groups,
           -> { where(discarded_at: nil) },
           through: :memberships

  has_many :discussions, through: :groups

  # A topic owns its thread or standalone poll, so deleting a user deletes the
  # topics they started rather than the records under them. Callbacks run in
  # declaration order: this must stay above authored_polls, which removes their
  # remaining polls in other people's threads.
  before_destroy :destroy_started_topics
  has_many :authored_discussions, class_name: 'Discussion', foreign_key: 'author_id'
  has_many :authored_polls, class_name: 'Poll', foreign_key: :author_id, dependent: :destroy
  has_many :created_groups, class_name: 'Group', foreign_key: :creator_id, dependent: :destroy

  has_many :identities, class_name: "Identity", dependent: :destroy

  has_many :reactions, dependent: :destroy
  has_many :bookmarks, dependent: :destroy
  has_many :stances, foreign_key: :participant_id, dependent: :destroy
  has_many :participated_polls, through: :stances, source: :poll
  has_many :group_polls, through: :groups, source: :polls

  has_many :topic_readers, dependent: :destroy
  has_many :guest_topic_readers, -> { TopicReader.active.guests }, class_name: 'TopicReader', dependent: :destroy

  def guest_topic_ids
    guest_topic_readers.pluck(:topic_id)
  end

  def destroy_started_topics
    Topic.where(topicable_type: 'Discussion', topicable_id: authored_discussions.select(:id))
         .or(Topic.where(topicable_type: 'Poll', topicable_id: authored_polls.select(:id)))
         .find_each(&:destroy!)
  end

  has_many :guest_stances, -> { Stance.latest.invited }, class_name: 'Stance', dependent: :destroy, foreign_key: :participant_id
  has_many :guest_polls, through: :guest_stances, source: :poll
  has_many :notification_deliveries, as: :recipient, dependent: :destroy
  has_many :notifications, through: :notification_deliveries
  has_many :comments, dependent: :destroy
  has_many :login_tokens, dependent: :destroy
  has_many :passkey_credentials, dependent: :destroy
  has_many :sessions, dependent: :destroy
  has_many :mobile_devices, dependent: :destroy
  has_many :mobile_push_registrations, through: :mobile_devices
  has_many :topic_items, dependent: :destroy
  has_many :push_subscriptions, dependent: :destroy
  has_many :calendar_invitations, dependent: :destroy

  has_many :tags, through: :groups

  before_save :set_avatar_initials
  after_save :join_default_onboarding_group, if: :became_registered_user?
  after_update :rotate_calendar_invitations, if: :saved_change_to_email?

  initialized_with_token :unsubscribe_token
  initialized_with_token :email_api_key
  initialized_with_token :api_key
  initialized_with_token :secret_token

  enum :volume_email_default, {quiet: 1, normal: 2, loud: 3}, prefix: :email_default
  enum :volume_push_default, {quiet: 1, normal: 2, loud: 3}, prefix: :push_default

  scope :active, -> { where(deactivated_at: nil) }
  scope :email_deliverable, -> {
    where(<<~SQL)
      NOT EXISTS (
        SELECT 1 FROM email_suppressions
        WHERE email_suppressions.cleared_at IS NULL
          AND email_suppressions.email_sha256 = encode(digest(lower(btrim(users.email)), 'sha256'), 'hex')
      )
    SQL
  }

  def email_delivery_blocked?
    EmailSuppression.for_address(email).active.exists?
  end
  scope :deactivated, -> { where("deactivated_at IS NOT NULL") }
  scope :sorted_by_name, -> { order("lower(name)") }
  scope :admins, -> { where(is_admin: true) }
  scope :coordinators, -> { joins(:memberships).where('memberships.admin = ?', true).group('users.id') }
  scope :verified, -> { where(email_verified: true) }
  scope :unverified, -> { where(email_verified: false) }
  # Search users by name and username. Email matching is off by default so
  # non-admin callers cannot turn a search endpoint into an email oracle;
  # pass email: :exact for non-admin inviters or email: :prefix for admins.
  scope :search, lambda { |q, email: :none|
    next all if q.blank?

    escaped = sanitize_sql_like(q.to_s)
    bindings = { first: "#{escaped}%", other: "% #{escaped}%" }
    clauses = [
      "users.name ilike :first",
      "users.name ilike :other",
      "users.username ilike :first"
    ]

    case email
    when :none
      # Name and username only.
    when :exact
      clauses << "LOWER(users.email) = LOWER(:exact)"
      bindings[:exact] = q.to_s.strip
    when :prefix
      clauses << "users.email ilike :first"
    else
      raise ArgumentError, "Unknown email search mode: #{email.inspect}"
    end

    where(clauses.join(" OR "), bindings)
  }
  scope :visible_by, ->(user) { distinct.active.verified.joins(:memberships).where("memberships.group_id": user.group_ids).where.not(id: user.id) }
  scope :humans, -> { where(bot: false) }
  scope :bots, -> { where(bot: true) }

  def has_passkey?
    passkey_credentials.exists?
  end

  def default_format
    if experiences['html-editor.uses-markdown']
      'md'
    else
      'html'
    end
  end

  def date_time_pref
    self[:date_time_pref] || 'day_abbr'
  end

  def author
    self
  end

  def is_paying?
    group_ids = memberships.accepted.joins(:group).where(groups: { discarded_at: nil })
      .pluck('groups.id', 'groups.parent_id').flatten.compact.uniq
    Group.enabled.where(id: group_ids, parent_id: nil).joins(:subscription)
      .where.not(subscriptions: { plan: Subscription::NON_PAID_PLANS }).exists?
  end

  def email_invitations_allowed?
    group_ids = memberships.accepted.joins(:group).where(groups: { discarded_at: nil })
      .pluck('groups.id', 'groups.parent_id').flatten.compact.uniq
    Group.enabled.where(id: group_ids, parent_id: nil).joins(:subscription)
      .where(subscriptions: { allow_email_invitations: true }).exists?
  end

  def is_paying
    is_paying?
  end

  def invitations_rate_limit
    trial_limit = AppConfig.trial_invitations_rate_limit
    paid_limit = ENV["PAID_INVITATIONS_RATE_LIMIT"].presence&.to_i
    return unless trial_limit || paid_limit

    is_paying? ? paid_limit : trial_limit
  end

  def browseable_group_ids
    Group.where(
      "id in (:group_ids) OR
      (parent_id in (:group_ids) AND
       (is_visible_to_public = TRUE OR is_visible_to_parent_members = TRUE))",
      group_ids: self.group_ids).pluck(:id)
  end

  def set_legal_accepted_at
    self.legal_accepted_at = Time.now
  end

  # Deployments can place every new account in a preconfigured welcome group.
  def join_default_onboarding_group
    return unless AppConfig.default_onboarding_group_id

    MembershipService.add_member(group: Group.enabled.find(AppConfig.default_onboarding_group_id), user: self)
  end

  def became_registered_user?
    name.present? && (previously_new_record? || (saved_change_to_name? && name_before_last_save.blank?))
  end

  def require_legal_accepted
    self.require_valid_signup && legal_acceptance_required?
  end

  # Existing accounts without a recorded acceptance can continue using Loomio
  # until an operator explicitly enables enforcement for them. New accounts
  # still complete the terms step before their first session.
  def legal_acceptance_required?
    return false if ENV['TERMS_URL'].blank? || legal_accepted_at.present?
    return true if ENV['LOOMIO_ENFORCE_TERMS_FOR_EXISTING_USERS'].present?

    current_sign_in_at.blank? && last_seen_at.blank? && sign_in_count.to_i.zero?
  end

  def incomplete?
    name.blank? || legal_acceptance_required?
  end

  def self.email_status_for(email)
    find_by(email: email)&.email_status || :unused
  end

  def self.find_for_authentication(conditions)
    verified.find_by(conditions)
  end

  def self.find_for_database_authentication(conditions)
    find_for_authentication(conditions)
  end

  def self.authenticate_by(attributes)
    user = find_for_database_authentication(email: attributes[:email] || attributes[:email_address])
    return unless user&.active?
    return if user.access_locked?

    user if user.valid_password?(attributes[:password])
  end

  def update_memberships_count
    RecordCounts.recount!(self) { { memberships_count: memberships.count } }
  end

  def self.update_membership_counts_for_ids(ids)
    users = where(id: ids)
    users.order(:id).with_write_lock(:id) do
      users.update_all(memberships_count: Arel.sql(<<~SQL.squish))
        (SELECT COUNT(*) FROM memberships
         WHERE memberships.user_id = users.id AND memberships.revoked_at IS NULL)
      SQL
    end
  end

  def first_name
    name.split(' ').first
  end

  def last_name
    name.split(' ').drop(1).join(' ')
  end

  def remember_me
    true
  end

  def is_logged_in?
    true
  end

  def has_password
    password_digest.present?
  end

  def valid_password?(password)
    return false if password.blank? || !has_password

    authenticate(password).present?
  end

  def password_required?
    password.present? || password_confirmation.present?
  end

  def active?
    !deactivated?
  end

  def deactivated?
    deactivated_at.present?
  end

  def access_locked?
    locked_at.present? && locked_at > UNLOCK_IN.ago
  end

  def unlock_access!
    update!(failed_attempts: 0, locked_at: nil)
  end

  def increment_failed_attempts!
    with_lock do
      unlock_access! if locked_at.present? && !access_locked?
      increment!(:failed_attempts)
      lock_access! if failed_attempts >= MAXIMUM_LOGIN_ATTEMPTS
    end
  end

  def reset_failed_attempts!
    update_columns(failed_attempts: 0, locked_at: nil) if failed_attempts.positive? || locked_at.present?
  end

  def lock_access!
    update_columns(locked_at: Time.current)
  end

  def email_status
    if deactivated_at.present? then :inactive else :active end
  end

  def name_and_email
    "\"#{name}\" <#{email}>"
  end

  # Provide can? and cannot? as methods for checking permissions
  def ability
    @ability ||= ::Ability::Base.new(self)
  end

  delegate :can?, :cannot?, :to => :ability

  def is_member_of?(group)
    !!memberships.find_by(group_id: group&.id)
  end

  def is_admin_of?(group)
    !!memberships.find_by(group_id: group&.id, admin: true)
  end

  def is_moderator_of?(group)
    !!memberships.find_by(group_id: group&.id, moderator: true)
  end

  def first_name
    self.name.to_s.split(' ').first
  end

  def time_zone
    return 'UTC' if self[:time_zone] == "Etc/Unknown"
    self[:time_zone] || 'UTC'
  end

  def self.helper_bot
    verified.find_by(email: ApplicationMailer::NOTIFICATIONS_EMAIL_ADDRESS) ||
    create!(email: ApplicationMailer::NOTIFICATIONS_EMAIL_ADDRESS,
            name: 'Loomio Helper Bot',
            password: SecureRandom.hex(20),
            email_verified: true,
            bot: true)
  end

  def name
    if deactivated_at && self[:name].nil?
      I18n.t('profile_page.deleted_account')
    else
      self[:name]
    end
  end

  def name_or_username
    self[:name] || self[:username]
  end

  def locale
    first_supported_locale([selected_locale, detected_locale].compact).to_s
  end

  def update_detected_locale(locale)
    self.update_attribute(:detected_locale, locale) if detected_locale&.to_s != locale.to_s
  end

  def generate_username
    self.username ||= ::UsernameGenerator.new(self).generate
  end

  protected

  def rotate_calendar_invitations
    calendar_invitations.find_each(&:rotate_for_current_email!)
  end

  def password_required?
    !password.nil? || !password_confirmation.nil?
  end
end
