class TopicSerializer < ApplicationSerializer
  attributes :id,
             :group_id,
             :items_count,
             :replies_count,
             :ranges,
             :max_depth,
             :polls_one_at_a_time,
             :allow_comments,
             :allow_reactions,
             :comment_length_max,
             :attachments_admin_only,
             :active_polls_count,
             :tasks_done_count,
             :tasks_total_count,
             :last_activity_at,
             :discarded_at,
             :locked_at,
             :locker_id,
             :pinned_at,
             :topicable_id,
             :topicable_type,
             :has_anonymous_polls,
             :seen_by_count,
             :direct_members_count,
             :tags,
             :has_tagged_replies

  # Reader attributes
  attributes :topic_reader_id,
             :reader_volume_email,
             :reader_volume_push,
             :last_read_at,
             :dismissed_at,
             :read_ranges,
             :reader_inviter_id,
             :reader_guest,
             :reader_admin

  has_one :discussion, serializer: DiscussionSerializer, root: :discussions
  has_one :poll, serializer: PollSerializer, root: :polls
  has_one :group, serializer: GroupSerializer, root: :groups
  has_many :recent_participants, serializer: UserSerializer, root: :users, key: :recent_participant_ids
  has_many :direct_members, serializer: UserSerializer, root: :users, key: :direct_member_ids

  def discussion
    cache_fetch(:discussions_by_id, object.topicable_id) { object.topicable }
  end

  def include_discussion?
    object.topicable_type == 'Discussion'
  end

  def poll
    cache_fetch(:polls_by_id, object.topicable_id) { object.topicable }
  end

  def include_poll?
    object.topicable_type == 'Poll'
  end

  def group
    cache_fetch(:groups_by_id, object.group_id) { object.group }
  end

  def include_group?
    include_type?('group') && object.group_id.present?
  end

  def recent_participants
    ids = cache_fetch(:recent_participant_ids_by_topic_id, object.id) || []
    users_by_id = scope[:cache]&.scope&.fetch(:users_by_id, {}) || {}
    ids.filter_map { |id| users_by_id[id] }
  end

  def include_recent_participants?
    include_type?('user') && scope[:cache]&.scope&.key?(:recent_participant_ids_by_topic_id)
  end

  def direct_members
    ids = cache_fetch(:direct_member_ids_by_topic_id, object.id) || []
    users_by_id = scope[:cache]&.scope&.fetch(:users_by_id, {}) || {}
    ids.filter_map { |id| users_by_id[id] }
  end

  def include_direct_members?
    object.group_id.nil? &&
      include_type?('user') &&
      scope[:cache]&.scope&.key?(:direct_member_ids_by_topic_id)
  end

  def direct_members_count
    cache_fetch(:direct_members_count_by_topic_id, object.id) || 0
  end

  def include_direct_members_count?
    object.group_id.nil? &&
      scope[:cache]&.scope&.key?(:direct_members_count_by_topic_id)
  end

  def replies_count
    object.items_count - 1
  end

  def has_anonymous_polls
    cache_fetch(:anonymous_polls_by_topic_id, object.id) { object.has_anonymous_polls? }
  end

  def active_polls_count
    cache_fetch(:active_polls_counts_by_topic_id, object.id) { object.active_polls_count }
  end

  def tasks_done_count
    tasks_counts[:done]
  end

  def tasks_total_count
    tasks_counts[:total]
  end

  def tasks_counts
    @tasks_counts ||= cache_fetch(:tasks_counts_by_topic_id, object.id) { object.tasks_counts }
  end

  def ranges
    object.ranges || []
  end

  # def active_polls
  #   cache_fetch(:polls_by_topic_id, object.topic_id) { [] }
  # end

  def reader
    return @reader if defined?(@reader)
    return @reader = nil unless scope[:current_user_id]

    @reader = cache_fetch(:topic_readers_by_topic_id, object.id) do
      m = cache_fetch(:memberships_by_group_id, object.group_id) { nil }
      TopicReader.find_or_initialize_by(user_id: scope[:current_user_id], topic_id: object.id) do |tr|
        tr.volume_email = m&.volume_email || 'normal'
        tr.volume_push = m&.volume_push || 'normal'
      end
    end

    return @reader if @reader.present?

    m = cache_fetch(:memberships_by_group_id, object.group_id) { nil }
    @reader = TopicReader.new(
      user_id: scope[:current_user_id],
      topic_id: object.id,
      volume_email: m&.volume_email || 'normal',
      volume_push: m&.volume_push || 'normal'
    )
  end

  def topic_reader_id
    reader&.id
  end

  def include_topic_reader_id?
    reader.present? && reader.persisted?
  end

  def reader_volume_email
    reader&.computed_volume_email
  end

  def include_reader_volume_email?
    reader.present?
  end

  def reader_volume_push
    reader&.computed_volume_push
  end

  def include_reader_volume_push?
    reader.present?
  end

  def last_read_at
    reader&.last_read_at
  end

  def include_last_read_at?
    reader.present?
  end

  def dismissed_at
    reader&.dismissed_at
  end

  def include_dismissed_at?
    reader.present?
  end

  def read_ranges
    reader&.read_ranges
  end

  def include_read_ranges?
    reader.present?
  end

  def reader_inviter_id
    reader&.inviter_id
  end

  def include_reader_inviter_id?
    reader.present?
  end

  # Revoked readers keep their flags so access can be restored, but they are
  # no longer guests or thread admins.
  def reader_guest
    reader.revoked_at.nil? && reader.guest
  end

  def include_reader_guest?
    reader.present?
  end

  def reader_admin
    reader.revoked_at.nil? && reader.admin
  end

  def include_reader_admin?
    reader.present?
  end
end
