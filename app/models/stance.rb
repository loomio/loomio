class Stance < ApplicationRecord
  include HasMentions
  include Reactable
  include Bookmarkable
  include HasTopicItems
  include HasNotifications
  include Searchable
  include ValidatesBallot

  extend HasTokens
  initialized_with_token :token

  def self.pg_search_insert_statement(id: nil, author_id: nil, poll_id: nil)
    content_str = "regexp_replace(CONCAT_WS(' ', stances.reason, users.name), E'<[^>]+>', '', 'gi')"
    <<~SQL.squish
      INSERT INTO pg_search_documents (
        searchable_type,
        searchable_id,
        poll_id,
        group_id,
        discussion_id,
        topic_id,
        tags,
        author_id,
        authored_at,
        content,
        ts_content,
        created_at,
        updated_at)
      SELECT 'Stance' AS searchable_type,
        stances.id AS searchable_id,
        stances.poll_id AS poll_id,
        t.group_id as group_id,
        CASE WHEN t.topicable_type = 'Discussion' THEN t.topicable_id ELSE NULL END AS discussion_id,
        polls.topic_id AS topic_id,
        ARRAY[]::varchar[] AS tags,
        stances.participant_id AS author_id,
        stances.cast_at AS authored_at,
        #{content_str} AS content,
        to_tsvector('simple', #{content_str}) as ts_content,
        now() AS created_at,
        now() AS updated_at
      FROM stances
        LEFT JOIN users ON users.id = stances.participant_id
        LEFT JOIN polls ON polls.id = stances.poll_id
        LEFT JOIN topics t ON t.id = polls.topic_id
      WHERE polls.discarded_at IS NULL
        AND stances.cast_at IS NOT null
        AND stances.redacted_at IS NULL
        AND NOT (polls.hide_results = 2 AND polls.closed_at IS NULL)
        #{id ? " AND stances.id = #{id.to_i} LIMIT 1" : ''}
        #{author_id ? " AND stances.participant_id = #{author_id.to_i}" : ''}
        #{poll_id ? " AND stances.poll_id = #{poll_id.to_i}" : ''}
    SQL
  end

  ORDER_SCOPES = ['newest_first', 'oldest_first', 'priority_first', 'priority_last']
  include Translatable
  is_translatable on: :reason
  is_mentionable  on: :reason
  include HasRichText

  is_rich_text on: :reason, materialize_tasks: false

  belongs_to :poll, required: true
  belongs_to :inviter, class_name: 'User'

  has_many :stance_choices, dependent: :destroy
  has_many :poll_options, through: :stance_choices

  # Weight changes are recorded by WeightHistory under their own event and kept
  # out of the vote's revision history. Votes on polls with hidden results are
  # not versioned while results are unavailable.
  WEIGHT_EVENT = "weight".freeze
  has_paper_trail only: [:reason, :option_scores, :none_of_the_above, :revoked_at, :revoker_id, :redacted_at, :redactor_id, :inviter_id, :attachments],
                  if: proc { |stance| stance.poll&.results_available? },
                  versions: {scope: -> { where.not(event: WEIGHT_EVENT).order(:created_at) }}

  accepts_nested_attributes_for :stance_choices

  belongs_to :participant, class_name: 'User', required: true

  alias user participant
  alias author participant

  scope :latest, -> { where(latest: true, revoked_at: nil) }
  scope :newest_first, -> { order("cast_at DESC NULLS LAST") }
  scope :uncast_first, -> { order("cast_at DESC NULLS FIRST") }
  scope :oldest_first, -> { order(created_at: :asc) }
  scope :priority_first, -> { joins(:poll_options).order('poll_options.priority ASC') }
  scope :priority_last, -> { joins(:poll_options).order('poll_options.priority DESC') }
  scope :with_reason, -> { where("reason IS NOT NULL AND reason != '' AND reason != '<p></p>'") }
  scope :cast, -> { where("stances.cast_at IS NOT NULL") }
  scope :uncast, -> { where("stances.cast_at IS NULL") }
  scope :revoked, -> { where("revoked_at IS NOT NULL") }
  scope :invited, -> { where("inviter_id is not null") }
  scope :none_of_the_above, -> { where(none_of_the_above: true) }

  scope :redeemable, -> {
    latest.invited.uncast.where('stances.accepted_at IS NULL')
      .where(poll_id: Poll.where(topic_id: Topic.left_joins(:group).group_enabled.select(:id)).select(:id))
      .where(<<~SQL.squish)
        NOT EXISTS (
          SELECT 1
          FROM memberships
          INNER JOIN topics ON topics.group_id = memberships.group_id
          INNER JOIN polls ON polls.topic_id = topics.id
          WHERE polls.id = stances.poll_id
            AND memberships.user_id = stances.participant_id
            AND memberships.revoked_at IS NULL
        )
      SQL
  }
  scope :redeemable_by,  -> (user_id) {
    redeemable.joins(:participant).where("stances.participant_id = ? or users.email_verified = false", user_id)
  }

  validate :valid_reason_length
  validate :valid_reason_required
  validate :poll_id_cannot_change, on: :update
  validate :poll_is_not_anonymous
  before_validation :clamp_weight_without_vote_weights

  %w[group mailer group_id discussion_id discussion members voters tags topic topic_id].each do |message|
    delegate(message, to: :poll)
  end

  before_save :assign_option_scores
  after_save :update_versions_count!

  def title_model
    poll
  end

  def build_replacement
    Stance.new(
      poll: poll,
      participant_id: participant_id,
      inviter_id: inviter_id,
      weight: weight,
      reason_format: reason_format,
      latest: true
    )
  end


  def created_topic_item
    topic_items
      .where(kind: %w[stance_created stance_updated], topic_id: poll.topic_id)
      .order(:id)
      .first
  end

  def create_missing_created_topic_item!
    return unless add_to_thread?

    topic_items.create(
      kind: created_topic_item_kind,
      user_id: author_id,
      created_at: created_at,
      topic: poll.topic
    )
  end

  def author_name
    participant&.name
  end

  def clamp_weight_without_vote_weights
    self.weight = 1 if poll && !poll.weighted_voting?
  end

  def assign_option_scores
    self.option_scores = build_option_scores
  end

  def build_option_scores
    stance_choices.map { |sc| [sc.poll_option_id.to_s, sc.score] }.to_h
  end

  def update_option_scores!
    update_columns(option_scores: assign_option_scores)
  end

  def update_versions_count!
    update_columns(versions_count: versions.count)
  end

  def author_id
    participant_id
  end

  def user_id
    participant_id
  end

  def locale
    author&.locale || group&.locale || poll.author.locale
  end

  def add_to_thread?
    poll.hide_results != 'until_closed' &&
    !body_is_blank? &&
    !TopicItem.where(itemable: self,
                 topic_id: poll.topic_id,
                 kind: ['stance_created', 'stance_updated']).exists?
  end

  def shared_update_visible?
    poll.results_available?
  end

  def body
    reason
  end

  def body_format
    reason_format
  end

  def parent_topic_item
    poll.created_topic_item
  end

  def discarded?
    false
  end

  def choice=(choice)
    self.cast_at ||= Time.zone.now
    if choice.kind_of?(Hash)
      self.stance_choices_attributes = poll.poll_options.where(name: choice.keys).map do |option|
        {poll_option_id: option.id,
         score: choice[option.name]}
      end
    else
      options = poll.poll_options.where(name: choice)
      self.stance_choices_attributes = options.map do |option|
        {poll_option_id: option.id}
      end
    end
  end

  def visible_reason
    redacted_at.present? ? nil : reason
  end

  def score_for(option)
    option_scores[option.id] || 0
  end

  private

  def poll_id_cannot_change
    raise "Stance poll_id cannot change" if will_save_change_to_poll_id?
  end

  def poll_is_not_anonymous
    errors.add(:poll, :invalid) if poll.anonymous?
  end

  def valid_reason_length
    return if !cast_at
    return if !poll.limit_reason_length
    return if reason_visible_text_length <= 500

    errors.add(:reason, I18n.t(:"poll_common.too_long"))
  end

  def valid_reason_required
    return if !cast_at
    return unless reason_required?
    return if reason_visible_text.length > 5

    errors.add(:reason, I18n.t(:"poll_common_form.stance_reason_is_required"))
  end

  def reason_required?
    return true if poll.stance_reason_required == "required"
    icons_reason_required = case poll.stance_reason_required
                            when "required_for_disagree_or_block"
                              %w[disagree block]
                            when "required_for_block"
                              %w[block]
                            else
                              return false
                            end

    stance_choices.any? { |choice| icons_reason_required.include?(choice.poll_option.icon) }
  end

  def ballot_validation_required?
    cast_at.present?
  end

  def ballot_choices_for_validation
    stance_choices
  end

  def ballot_choices_error_attribute
    :stance_choices
  end
end
