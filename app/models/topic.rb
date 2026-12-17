class Topic < ApplicationRecord
  include SelfReferencing

  # Hold the tree lock before dependent items/polls start taking their locks.
  around_destroy :with_tree_write_lock_for_destruction, prepend: true

  def with_tree_write_lock_for_destruction
    self.class.where(id: id).with_write_lock(:id) { yield }
  end
  private :with_tree_write_lock_for_destruction

  has_paper_trail only: [:group_id, :private, :allow_comments, :allow_reactions, :attachments_admin_only, :locked_at, :locker_id, :discarded_at, :discarded_by]

  belongs_to :topicable, polymorphic: true
  belongs_to :group, class_name: 'Group', optional: true
  belongs_to :locker, foreign_key: 'locker_id', class_name: 'User', optional: true
  has_many :items, -> { includes(:user) }, class_name: 'TopicItem', dependent: :destroy
  has_many :topic_readers, dependent: :destroy
  has_many :readers, -> { merge TopicReader.active }, through: :topic_readers, source: :user
  has_many :comments, through: :items, source: :itemable, source_type: 'Comment'
  has_many :polls, dependent: :destroy
  has_many :discussions, dependent: :destroy

  scope :joins_topicables, -> {
    joins("LEFT OUTER JOIN discussions ON discussions.id = topics.topicable_id AND topics.topicable_type = 'Discussion'")
    .joins("LEFT OUTER JOIN polls ON polls.id = topics.topicable_id AND topics.topicable_type = 'Poll'")
  }

  scope :joins_groups, -> {
    joins("LEFT OUTER JOIN groups ON topics.group_id = groups.id")
  }

  scope :joins_reader, ->(user_id) {
    joins("LEFT OUTER JOIN topic_readers dr ON dr.topic_id = topics.id AND dr.user_id = #{user_id.to_i}")
  }

  scope :not_discarded, -> {
    where(discarded_at: nil)
  }

  # Topics are deleted from the top down, but older deletions could leave a
  # topic whose thread or poll is gone; keep those out of lists.
  scope :with_topicable, -> {
    where(<<~SQL.squish)
      (topics.topicable_type = 'Discussion' AND EXISTS (SELECT 1 FROM discussions WHERE discussions.id = topics.topicable_id))
      OR (topics.topicable_type = 'Poll' AND EXISTS (SELECT 1 FROM polls WHERE polls.id = topics.topicable_id))
    SQL
  }

  scope :group_kept, -> {
    where(group_kept_condition)
  }

  scope :group_enabled, -> {
    where(group_enabled_condition)
  }

  def self.group_kept_condition
    arel_table[:group_id].eq(nil).or(Group.arel_table[:discarded_at].eq(nil))
  end

  def self.group_enabled_condition
    arel_table[:group_id].eq(nil).or(
      Group.arel_table[:discarded_at].eq(nil).and(Arel.sql(Group.subscription_active_sql))
    )
  end

  scope :locked, -> { where.not(locked_at: nil) }
  scope :not_locked, -> { where(locked_at: nil) }

  scope :tagged, ->(tags) {
    where("topics.tags @> ARRAY[?]::varchar[]", tags)
  }

  scope :recent_activity_first, -> { order(Arel.sql("topics.last_activity_at DESC NULLS LAST")) }

  scope :visible_to, ->(user) {
    joins_groups
      .joins_reader(user.id)
      .not_discarded
      .group_kept
      .where("(topics.group_id IN (:user_group_ids)) OR
              (topics.private = FALSE) OR
              (dr.id IS NOT NULL AND dr.revoked_at IS NULL AND dr.guest = TRUE) OR
              (groups.parent_members_can_see_discussions = TRUE AND groups.parent_id IN (:user_group_ids))",
              user_group_ids: user.group_ids)
  }

  include HasTags

  after_update :transfer_group_content_counts, if: :saved_change_to_group_id?

  def transfer_group_content_counts
    changes = { polls_count: polls.count, discussions_count: discussions.kept.count }
    old_group_id = group_id_before_last_save
    deltas = {}
    deltas[old_group_id] = changes.transform_values { |count| -count } if old_group_id
    deltas[group_id] = changes if group_id
    RecordCounts.adjust!(Group, deltas, records: [group])
  end
  private :transfer_group_content_counts

  # Discarded and closed anonymous polls still require read-receipt privacy.
  # EXISTS stops at the first match; RecordCache batches this same predicate.
  scope :with_anonymous_polls, -> {
    where(Poll.where(anonymous: true).where('polls.topic_id = topics.id').arel.exists)
  }

  def has_anonymous_polls?
    self.class.with_anonymous_polls.exists?(id: id)
  end

  def active_polls_count
    polls.active.count
  end

  def tasks_counts
    done, total = Task.where(topic_id: id, discarded_at: nil, dismissed_at: nil)
                      .pick(Arel.sql("COUNT(*) FILTER (WHERE done_at IS NOT NULL)"), Arel.sql("COUNT(*)"))
    { done: done.to_i, total: total.to_i }
  end

  validate :privacy_is_permitted_by_group

  before_create :enforce_subscription_thread_limit!
  after_create :sync_topicable_tasks_topic_id
  after_destroy :drop_sequence_id_sequence

  def sync_topicable_tasks_topic_id
    return unless topicable_type.present? && topicable_id.present?

    Task.where(record_type: topicable_type, record_id: topicable_id, topic_id: nil).update_all(topic_id: id)
  end

  normalizes :comment_length_max, with: ->(v) { v.presence&.to_i }

  delegate :members_can_raise_motions, to: :group

  def enforce_subscription_thread_limit!
    return if group_id.blank?

    parent_group = group.parent_or_self
    subscription = parent_group.subscription
    return if subscription&.max_threads.nil?

    subscription.with_lock do
      thread_count = Topic.where(group_id: parent_group.id_and_subgroup_ids).count
      raise Subscription::MaxThreadsExceeded if thread_count >= subscription.max_threads
    end
  end

  def replies_count
    items_count - 1
  end

  def discussion
    topicable_type == 'Discussion' && topicable
  end

  def poll
    topicable if topicable_type == 'Poll'
  end

  def group
    super || NullGroup.new
  end

  def admins_include?(user)
    if persisted?
      admins.exists?(user.id)
    else
      if group.present?
        group.admins_or_moderators_include?(user)
      else
        topicable.author == user
      end
    end
  end

  def members_include?(user)
    return members.exists?(user.id) if persisted?
    group.present? ? group.members_include?(user) : topicable.author == user
  end

  def members
    return User.none unless persisted?

    # Split the "group member OR topic guest" union into two separately-indexed
    # arms (à la TopicQuery.visible_scope) and UNION them, rather than LEFT
    # JOINing both tables and filtering with an OR. The OR form forces the
    # planner to drive from the whole users table, so when a caller appends a
    # filter (e.g. mention_search) it scans all users — ~1.5s on large groups.
    # The two-arm form drives from the small membership / guest sets instead.
    member_arm = User.active
        .joins("JOIN memberships m ON m.user_id = users.id")
        .where("m.group_id = ? AND m.revoked_at IS NULL", group_id || 0)

    guest_arm = User.active
        .joins("JOIN topic_readers tr ON tr.user_id = users.id")
        .where("tr.topic_id = ? AND tr.guest = TRUE AND tr.revoked_at IS NULL", id)

    User.from("(#{member_arm.to_sql} UNION #{guest_arm.to_sql}) AS users")
  end

  def admins
    return User.none unless persisted?

    # Two-arm UNION (see #members) so the list path drives from the small
    # admin-membership / admin-reader sets instead of seq-scanning all users.
    member_arm = User.active
        .joins("JOIN memberships m ON m.user_id = users.id")
        .where("m.group_id = ? AND (m.admin = TRUE OR m.moderator = TRUE) AND m.revoked_at IS NULL", group_id || 0)

    guest_arm = User.active
        .joins("JOIN topic_readers tr ON tr.user_id = users.id")
        .where("tr.topic_id = ? AND tr.admin = TRUE AND tr.revoked_at IS NULL", id)

    User.from("(#{member_arm.to_sql} UNION #{guest_arm.to_sql}) AS users")
  end

  def guests
    return User.none unless persisted?
    User.active
        .joins("LEFT OUTER JOIN topic_readers tr ON tr.topic_id = #{id} AND tr.user_id = users.id")
        .joins("LEFT OUTER JOIN memberships m ON m.user_id = users.id AND m.group_id = #{group_id || 0}")
        .where('(m.id IS NULL OR m.revoked_at IS NOT NULL) AND (tr.id IS NOT NULL AND tr.guest = TRUE AND tr.revoked_at IS NULL)')
  end

  def guest_ids
    guests.pluck(:id)
  end

  def add_guest!(user, inviter)
    if (tr = topic_readers.find_by(user: user))
      tr.update(guest: true, inviter: inviter)
    else
      topic_readers.create!(
        user: user,
        inviter: inviter,
        guest: true,
        volume_email: user.volume_email_default,
        volume_push: user.volume_push_default
      )
    end
  end

  def add_admin!(user, inviter)
    if (tr = topic_readers.find_by(user: user))
      tr.update(inviter: inviter, admin: true)
    else
      topic_readers.create!(
        user: user,
        inviter: inviter,
        admin: true,
        volume_email: user.volume_email_default,
        volume_push: user.volume_push_default
      )
    end
  end

  def update_sequence_info!
    sequence_ids = items.order(:sequence_id).pluck(:sequence_id).compact
    new_ranges = RangeSet.serialize RangeSet.reduce RangeSet.ranges_from_list(sequence_ids)
    update_columns(
      items_count: sequence_ids.count,
      ranges_string: new_ranges,
      last_activity_at: items.order(:sequence_id).last&.created_at || topicable.created_at
    )
  end


  def ranges
    RangeSet.parse(ranges_string)
  end

  def first_sequence_id
    Array(ranges.first).first.to_i
  end

  def last_sequence_id
    Array(ranges.last).last.to_i
  end

  # Start from the same active member/guest union used for topic authorization,
  # then join the records that hold topic and group delivery preferences.
  private def members_with_volumes
    members
        .joins("LEFT OUTER JOIN topic_readers tr ON tr.topic_id = #{id} AND tr.user_id = users.id")
        .joins("LEFT OUTER JOIN memberships m ON m.user_id = users.id AND m.group_id = #{group_id || 0}")
  end

  # Persisted membership and topic-reader volumes are non-null snapshots.
  # Account defaults seed them at creation; account changes are not live fallbacks.
  def email_enabled_members
    members_with_volumes.where(
      'coalesce(tr.volume_email, m.volume_email) != :level',
      level: TopicReader.volume_emails[:quiet]
    )
  end

  def email_normal_members
    members_with_volumes.where(
      'coalesce(tr.volume_email, m.volume_email) = :level',
      level: TopicReader.volume_emails[:normal]
    )
  end

  def email_loud_members
    members_with_volumes.where(
      'coalesce(tr.volume_email, m.volume_email) = :level',
      level: TopicReader.volume_emails[:loud]
    )
  end

  def push_enabled_members
    members_with_volumes.where(
      'coalesce(tr.volume_push, m.volume_push) != :level',
      level: TopicReader.volume_pushes[:quiet]
    )
  end

  def push_loud_members
    members_with_volumes.where(
      'coalesce(tr.volume_push, m.volume_push) = :level',
      level: TopicReader.volume_pushes[:loud]
    )
  end

  def public?
    !self.private
  end

  def drop_sequence_id_sequence
    SequenceService.drop_seq!('topic_sequence_id', id)
  end

  private
  def privacy_is_permitted_by_group
    return unless group
    errors.add(:private, 'must be private') if !self.private && group.private_discussions_only?
    errors.add(:private, 'must be public') if self.private && group.public_discussions_only?
  end
end
