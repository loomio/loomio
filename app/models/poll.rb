class Poll < ApplicationRecord
  include EventPoll
  include HasCountChanges
  include LocksTopicsForCounts
  PARTICIPATION_STATUS_VOTES_MIN = 3
  RESULT_VOTER_IDS_MAX = 50
  QUORUM_OPERATORS = %w[gte gt].freeze
  TOPIC_WRITE_LOCK_ATTRIBUTES = %w[
    topic_id opened_at closed_at discarded_at anonymous poll_type hide_results weighted_voting
  ].freeze

  extend  HasCustomFields
  include ReadableUnguessableUrls
  include HasTopicItems
  include HasNotifications
  include HasMentions
  include SelfReferencing
  include Reactable
  include Bookmarkable
  include HasRichText
  include Discard::Model
  include Searchable

  def self.pg_search_insert_statement(id: nil, author_id: nil)
    content_str = "regexp_replace(CONCAT_WS(' ', polls.title, polls.details, users.name), E'<[^>]+>', '', 'gi')"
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
      SELECT 'Poll' AS searchable_type,
        polls.id AS searchable_id,
        polls.id AS poll_id,
        t.group_id as group_id,
        CASE WHEN t.topicable_type = 'Discussion' THEN t.topicable_id ELSE NULL END AS discussion_id,
        polls.topic_id AS topic_id,
        search_data.tags,
        polls.author_id AS author_id,
        polls.created_at AS authored_at,
        search_data.content,
        search_data.ts_content,
        now() AS created_at,
        now() AS updated_at
      FROM polls
        LEFT JOIN topics t ON t.id = polls.topic_id
        LEFT JOIN users ON users.id = polls.author_id
        #{Searchable.index_fields_sql(content_str, TopicItem.tags_sql_for(Poll))}
      WHERE polls.discarded_at IS NULL
        #{id ? " AND polls.id = #{id.to_i} LIMIT 1" : ""}
        #{author_id ? " AND polls.author_id = #{author_id.to_i}" : ""}
    SQL
  end

  is_rich_text on: :details

  extend NoSpam
  no_spam_for :title, :details

  set_custom_fields :meeting_duration,
                    :time_zone,
                    :can_respond_maybe

  TEMPLATE_DEFAULT_FIELDS = %w[
    poll_option_name_format
    chart_type
    default_duration_in_days
  ].freeze

  BALLOT_DEFAULT_FIELDS = %w[
    score_max
    score_min
    points_per_voter
  ].freeze

  TEMPLATE_DEFAULT_FIELDS.each do |field|
    define_method field, -> {
      self[field] || self[:custom_fields][field] || AppConfig.poll_types.dig(self.poll_type, 'defaults', field)
    }

    define_method :"#{field}=", ->(value) {
      self[:custom_fields].delete(field)
      if value == AppConfig.poll_types.dig(self.poll_type, 'defaults', field)
        self[field] = nil
      else
        self[field] = value
      end
      value
    }
  end

  BALLOT_DEFAULT_FIELDS.each do |field|
    define_method field, -> {
      self[field] || AppConfig.poll_types.dig(self.poll_type, 'defaults', field)
    }

    define_method :"#{field}=", ->(value) {
      if value == AppConfig.poll_types.dig(self.poll_type, 'defaults', field)
        self[field] = nil
      else
        self[field] = value
      end
      value
    }
  end

  TEMPLATE_VALUES = %w(has_option_icon
                       ballot_rule
                       order_results_by
                       prevent_anonymous
                       prevent_weighted_voting
                       vote_method
                       material_icon
                       require_all_choices
                       has_options).freeze

  TEMPLATE_VALUES.each do |field|
    define_method field, -> { AppConfig.poll_types.dig(self.poll_type, field) }
  end

  # Polls and poll templates share this rule. poll_types.yml marks the voting
  # methods that do not support weighted totals (such as STV).
  def self.weighted_voting_available?(poll_type:)
    !AppConfig.poll_types.dig(poll_type, 'prevent_weighted_voting')
  end

  # Weighted anonymous polls accumulate directly into per-option tallies rather
  # than persisting individual ballot rows.
  def anonymous_weighted?
    anonymous? && weighted_voting?
  end

  def anonymous_votes_cast?
    anonymous_ballots.exists? ||
      anonymous_option_tallies.exists? ||
      anonymous_poll_voters.active.where(ballot_submitted: true).exists?
  end

  def author
    super || LoggedOutUser.new(name: I18n.t('profile_page.deleted_account'))
  end

  def title_model
    self
  end

  def poll_template
    return PollTemplate.find_by(id: poll_template_id) if poll_template_id
    return PollTemplateService.built_in_templates.find {|pt| pt.key == poll_template_key } if poll_template_key
    return nil
  end

  def create_missing_created_topic_item!
    self.topic_items.create(
      kind: created_topic_item_kind,
      user_id: author_id,
      created_at: created_at,
      topic: topic)
  end

  def choice_count_min
    if require_all_choices
      poll_option_count
    else
      self[:choice_count_min] ||
      AppConfig.poll_types.dig(self.poll_type, 'defaults', 'choice_count_min') ||
      0
    end
  end

  # Types without a configured maximum offer no setting for it, so their limit
  # always follows the options. Clients echo the serialized value back on edit,
  # and a stored copy would go stale when options are added.
  def choice_count_max
    choice_count_max_default = AppConfig.poll_types.dig(self.poll_type, 'defaults', 'choice_count_max')
    if require_all_choices || choice_count_max_default.nil?
      poll_option_count
    else
      self[:choice_count_max] || choice_count_max_default
    end
  end

  include Translatable
  is_translatable on: [:title, :details]
  is_mentionable on: :details

  belongs_to :author, class_name: "User"
  has_many   :outcomes, dependent: :destroy
  has_one    :current_outcome, -> { where(latest: true) }, class_name: 'Outcome'

  attr_accessor :tags_pending

  belongs_to :topic, autosave: true

  enum :notify_on_closing_soon, {nobody: 0, author: 1, voters_uncast: 2, voters: 3}
  enum :hide_results, {off: 0, until_vote: 1, until_closed: 2}
  enum :stance_reason_required, {
    disabled: 0,
    optional: 1,
    required: 2,
    required_for_disagree_or_block: 3,
    required_for_block: 4
  }

  has_many :stances, dependent: :destroy
  has_many :stance_choices, through: :stances
  has_many :voters_from_stances, -> { merge(Stance.latest) }, through: :stances, source: :participant
  has_many :voters_uncast_from_stances, -> { merge(Stance.latest.uncast) }, through: :stances, source: :participant
  has_many :voters_cast_from_stances, -> { merge(Stance.latest.cast) }, through: :stances, source: :participant
  has_many :voters_none_of_the_above, -> { merge(Stance.latest.none_of_the_above) }, through: :stances, source: :participant

  has_many :anonymous_poll_voters, dependent: :destroy
  has_many :anonymous_ballots, dependent: :destroy
  has_many :anonymous_ballot_choices, through: :anonymous_ballots
  has_many :anonymous_option_tallies
  has_many :legacy_anonymous_vote_reasons, through: :anonymous_ballots

  has_many :poll_options, -> { order('priority') }, dependent: :destroy, autosave: true
  accepts_nested_attributes_for :poll_options, allow_destroy: true


  scope :active, -> { kept.where('polls.closed_at': nil).where('polls.opened_at IS NOT NULL') }
  scope :template, -> { kept.where('polls.template': true) }
  scope :closed, -> { kept.where("polls.closed_at IS NOT NULL") }
  scope :recent, -> { kept.where("polls.opened_at IS NOT NULL").where("polls.closed_at IS NULL or polls.closed_at > ?", 7.days.ago) }
  scope :search_for, ->(fragment) { kept.where("polls.title ilike :fragment", fragment: "%#{sanitize_sql_like(fragment.to_s)}%") }
  scope :lapsed_but_not_closed, -> { kept.where(closed_at: nil).where("polls.opened_at IS NOT NULL OR polls.opening_at IS NOT NULL").where("polls.closing_at <= ?", Time.current) }
  scope :active_or_closed_after, ->(since) { kept.where("polls.closed_at IS NULL OR polls.closed_at > ?", since) }
  scope :closing_soon_not_published, ->(timeframe) do
     active
    .where(topic_id: Topic.left_joins(:group).group_enabled.select(:id))
    .distinct
    .where(closing_at: timeframe)
    .where("NOT EXISTS (SELECT 1 FROM notifications
                WHERE notifications.created_at   >= polls.closing_at - INTERVAL '25 hours' AND
                      notifications.subject_id   = polls.id AND
                      notifications.subject_type = 'Poll' AND
                      notifications.kind         = 'poll_closing_soon')")
  end

  validates :poll_type, inclusion: { in: AppConfig.poll_types.keys }
  validates :details, length: {maximum: AppConfig.app_features[:max_message_length] }

  before_validation :clamp_choice_count_min
  normalizes :quorum_pct, with: ->(v) { v.nil? ? nil : [ [ v, 0 ].max, 100 ].min }
  normalizes :quorum_operator, with: ->(v) { v.presence || 'gte' }
  before_validation :reset_quorum_operator_without_quorum
  validates :quorum_operator, inclusion: { in: QUORUM_OPERATORS }
  validate :quorum_gt_below_100
  validate :closes_in_future
  validate :opening_at_before_closing_at
  validate :configuration_changes_are_allowed
  validate :cannot_reopen_after_revealing_results
  validate :anonymous_invariants
  validate :anonymous_configuration_cannot_change_after_ballot
  validate :weighted_voting_available
  validate :stv_settings_are_valid, if: :stv_settings_validation_required?
  validate :score_bounds_are_valid, if: :score_bounds_validation_required?
  validate :title_if_not_discarded

  alias_method :user, :author

  has_paper_trail only: [
    :author_id,
    :poll_type,
    :title,
    :details,
    :details_format,
    :closing_at,
    :closed_at,
    :anonymous,
    :discarded_at,
    :discarded_by,
    :specified_voters_only,
    :stance_reason_required,
    :tags,
    :notify_on_closing_soon,
    :notify_on_open,
    :weighted_voting,
    :hide_results,
    :opening_at,
    :quorum_pct,
    :quorum_operator,
    :agree_target,
    :choice_count_min,
    :choice_count_max,
    :score_min,
    :score_max,
    :points_per_voter,
    :stv_method,
    :stv_quota,
    :stv_seats,
    :show_none_of_the_above,
    :attachments,
    :event_starts_at,
    :event_ends_at,
    :event_all_day,
    :event_location,
    :event_cancelled_at]

  after_save :record_poll_option_names_change
  after_save :update_poll_counts, if: -> { saved_changes.keys.intersect?(%w[id topic_id]) }
  after_save :sync_outcome_tasks_metadata, if: -> { saved_changes.keys.intersect?(%w[topic_id discarded_at]) }
  after_destroy :update_poll_counts

  def sync_outcome_tasks_metadata
    outcome_ids = outcomes.pluck(:id)
    return if outcome_ids.empty?

    Task.where(record_type: 'Outcome', record_id: outcome_ids).update_all(
      topic_id: topic_id,
      discarded_at: discarded_at
    )
  end
  around_create :with_topics_write_lock_for_counts, prepend: true
  around_update :with_topics_write_lock_for_counts, if: -> { changes.keys.intersect?(TOPIC_WRITE_LOCK_ATTRIBUTES) }, prepend: true
  around_destroy :with_topics_write_lock_for_counts, prepend: true
  def enqueue_search_index_update
    ReindexPollWorker.perform_later(id)
  end
  before_update :recheck_configuration_changes, if: -> { changes.keys.intersect?(%w[anonymous poll_type hide_results weighted_voting]) }
  after_update :convert_unopened_electorate, if: :saved_change_to_anonymous?
  after_update :synchronize_stance_weights_after_vote_weights_change

  # Move the electorate between its two storage formats before opening. Check
  # the storage invariants here as well as in validation, before changing rows.
  # This callback runs in the poll update transaction under the topic lock.
  def convert_unopened_electorate
    self.class.uncached do
      raise 'Cannot convert an electorate after voting has opened' if self.class.where(id: id).where.not(opened_at: nil).exists?
      raise 'Cannot convert an electorate with cast stances' if stances.cast.exists?
      raise 'Cannot convert an electorate with stance choices' if StanceChoice.where(stance_id: stances.select(:id)).exists?
      raise 'Cannot convert an electorate with anonymous ballots' if anonymous_ballots.exists?
      raise 'Cannot convert an electorate with anonymous option tallies' if anonymous_option_tallies.exists?
      raise 'Cannot convert an electorate with submitted anonymous voters' if anonymous_poll_voters.where(ballot_submitted: true).exists?

      if anonymous?
        raise 'Cannot convert into an existing anonymous electorate' if anonymous_poll_voters.exists?
      else
        raise 'Cannot convert into existing active named stances' if stances.where(revoked_at: nil).exists?
      end
    end

    if anonymous?
      eligible_stances = stances.latest.to_a
      group_member_ids = group.members.where(id: eligible_stances.map(&:participant_id)).pluck(:id).to_set
      rows = eligible_stances.map do |stance|
        {poll_id: id, voter_id: stance.participant_id, inviter_id: stance.inviter_id,
          invited_at: stance.created_at, group_member: group_member_ids.include?(stance.participant_id),
          ballot_submitted: false, weight: weighted_voting? ? stance.weight : 1}
      end
      AnonymousPollVoter.insert_all!(rows) if rows.any?
      # Keep revoked voter records so changing modes does not re-enrol excluded voters.
      stances.where(revoked_at: nil).destroy_all
    else
      eligible_voters = anonymous_poll_voters.active.includes(:voter).to_a
      weights = weighted_voting? ? member_vote_weights_by_user_id(eligible_voters.map(&:voter_id)) : {}
      eligible_voters.each do |voter|
        stance = stances.find_or_initialize_by(participant_id: voter.voter_id, latest: true)
        stance.update!(inviter_id: voter.inviter_id || author_id, revoked_at: nil, revoker_id: nil,
          created_at: voter.invited_at, reason_format: voter.voter.default_format,
          weight: weighted_voting? ? (saved_change_to_weighted_voting? ? weights.fetch(voter.voter_id, 1) : voter.weight) : 1)
      end
      anonymous_poll_voters.revoked.includes(:voter).find_each do |voter|
        stance = stances.find_or_initialize_by(participant_id: voter.voter_id, latest: true)
        stance.update!(inviter_id: voter.inviter_id || author_id, revoked_at: voter.revoked_at,
          revoker_id: voter.revoker_id, created_at: voter.invited_at,
          reason_format: voter.voter.default_format, weight: 1)
      end
      anonymous_poll_voters.delete_all
    end
    update_counts!
  end
  private :convert_unopened_electorate

  # Switching vote weights resets issued stances (or unopened anonymous voter
  # records) so stored weights and poll results reflect the current voting mode.
  def synchronize_stance_weights_after_vote_weights_change
    return unless saved_change_to_weighted_voting?

    if anonymous?
      return anonymous_poll_voters.active.where.not(weight: 1).update_all(weight: 1) unless weighted_voting?

      reset_anonymous_voter_weights_from_memberships!
      return
    end

    unless weighted_voting?
      scope = stances.where.not(weight: 1)
      record_stance_weights(scope) { scope.update_all(weight: 1) }
      return
    end

    reset_stance_weights_from_memberships!
  end

  def reset_anonymous_voter_weights_from_memberships!
    return anonymous_poll_voters.active.update_all(weight: 1) unless group_id

    member_weight = Membership.active.where(group_id: group_id)
      .where('memberships.user_id = anonymous_poll_voters.voter_id')
      .select(:weight)
      .limit(1)
    anonymous_poll_voters.active.update_all(weight: Arel.sql("COALESCE((#{member_weight.to_sql}), 1)"))
  end

  # Copy current group defaults into issued votes in one statement. Voters
  # without an active membership, including direct-poll voters, receive 1.
  def reset_stance_weights_from_memberships!
    scope = stances.latest
    return record_stance_weights(scope) { scope.update_all(weight: 1) } unless group_id

    member_weight = Membership.active.where(group_id: group_id)
      .where('memberships.user_id = stances.participant_id')
      .select(:weight)
      .limit(1)
    record_stance_weights(scope) { scope.update_all(weight: Arel.sql("COALESCE((#{member_weight.to_sql}), 1)")) }
  end

  def record_stance_weights(scope, &update)
    WeightHistory.record(scope, actor_id: PaperTrail.request.whodunnit, event: Stance::WEIGHT_EVENT, &update)
  end
  private :record_stance_weights

  def update_poll_counts
    before, after = count_states
    RecordCounts.update!(Group, :polls_count,
      before: counted_group_id(before), after: counted_group_id(after), records: [group])
  end

  def counted_group_id(state)
    return unless state

    # Closed/discarded polls still count toward the group's total. During
    # mutual topic/poll autosave, use the loaded group until the topic has an ID.
    state['topic_id'] ? @count_group_ids.fetch(state['topic_id']) : group_id
  end
  private :update_poll_counts, :counted_group_id

  # Operations that change a poll and its timeline must lock the topic first.
  # A branch move can change the owner while we wait; retry from a savepoint
  # so the old topic lock is released before acquiring the new owner's lock.
  def with_topic_lock
    owner_id = topic_id_in_database
    destination_id = topic_id
    destination_changed = will_save_change_to_topic_id?
    loop do
      completed = false
      result = Topic.where(id: [owner_id, destination_changed ? destination_id : owner_id])
                    .order(:id).with_write_lock(requires_new: true) do |topics|
        owners = topics.index_by(&:id)
        current_poll = self.class.find(id)
        if current_poll.topic_id != owner_id
          owner_id = current_poll.topic_id
          raise ActiveRecord::Rollback
        end

        # Refresh the stored source without losing an intentional destination.
        self.topic_id = owner_id
        clear_attribute_change(:topic_id)
        self.topic_id = destination_id if destination_changed
        association(:topic).target = owners.fetch(topic_id)
        current_poll.association(:topic).target = owners.fetch(owner_id)
        value = yield current_poll
        completed = true
        value
      end
      return result if completed
    end
  end

  delegate :locale, to: :author
  delegate :name, to: :author, prefix: true
  delegate :guests, :guest_ids, :add_guest!, :add_admin!, :admins, :members, :group_id, :group, to: :topic

  def has_score_icons
    vote_method == "time_poll"
  end

  def has_variable_score
    !(score_min == score_max)
  end

  def is_single_choice?
    choice_count_min == 1 && choice_count_max == 1
  end

  def results_include_uncast_row?
    poll_type != "meeting"
  end

  def dates_as_options
    poll_option_name_format == 'iso8601'
  end

  def chart_column
    case poll_type
    when 'count' then (agree_target ? 'target_percent' : 'voter_percent')
    when 'check', 'proposal' then 'score_percent'
    else
      'max_score_percent'
    end
  end

  def can_respond_maybe
    self[:custom_fields].fetch('can_respond_maybe', false)
  end

  # Result headings keep master's labels. A column whose value includes vote
  # weights gets a "Weighted" label instead, in the unit voters give: votes for
  # one-point methods, points otherwise.
  RESULT_HEADING_KEYS = {
    'name' => 'common.option',
    'target_percent' => 'poll_count_form.pct_of_target',
    'score_percent' => 'poll_ranked_choice_form.pct_of_points',
    'votes_cast_percent' => 'poll_ranked_choice_form.pct_of_votes_cast',
    'voter_percent' => 'poll_ranked_choice_form.pct_of_voters',
    'rank' => 'poll_ranked_choice_form.rank',
    'score' => 'poll_ranked_choice_form.points',
    'unweighted_score' => 'poll_ranked_choice_form.points',
    'average' => 'poll_ranked_choice_form.mean',
    'stv_status' => 'poll_common.status',
    'vote_count' => 'membership_card.voters',
    'votes' => 'poll_common.votes'
  }.freeze

  WEIGHTED_VOTES_HEADING_KEYS = {
    'voter_percent' => 'poll_common.pct_of_eligible_vote_weight',
    'score' => 'poll_common.weighted_votes',
    'score_percent' => 'poll_common.pct_of_vote_weight_cast',
    'votes_cast_percent' => 'poll_common.pct_of_vote_weight_cast'
  }.freeze

  WEIGHTED_POINTS_HEADING_KEYS = {
    'voter_percent' => 'poll_common.pct_of_eligible_vote_weight',
    'score' => 'poll_common.weighted_points',
    'score_percent' => 'poll_common.pct_of_weighted_points',
    'votes_cast_percent' => 'poll_common.pct_of_weighted_points',
    'average' => 'poll_common.weighted_mean'
  }.freeze

  def result_columns
    weighted_voting? ? weighted_result_columns : unweighted_result_columns
  end

  def unweighted_result_columns
    case poll_type
    when 'event'
      %w[name vote_count voters]
    when 'proposal'
      %w[chart name votes votes_cast_percent voter_percent voters]
    when 'check'
      %w[chart name voter_percent vote_count voters]
    when 'count'
      if agree_target
        %w[chart name target_percent vote_count voters]
      else
        %w[chart name vote_count voters]
      end
    when 'ranked_choice'
      %w[chart name rank score_percent score average vote_count]
    when 'stv'
      %w[chart name stv_status vote_count]
    when 'dot_vote'
      %w[chart name score_percent score average vote_count]
    when 'score'
      %w[chart name score average vote_count]
    when 'poll'
      %w[chart name score_percent vote_count voters]
    when 'meeting'
      %w[chart name score voters]
    else
      []
    end
  end

  # Weighted results list the counts first, plain before weighted, then the
  # percentages. Anonymous weighted polls omit unweighted per-option counts so
  # headcount and weighted total cannot be combined to identify individual voters.
  def weighted_result_columns
    columns = case poll_type
    when 'proposal'
      %w[chart name votes score voter_percent votes_cast_percent voters]
    when 'check'
      %w[chart name vote_count score voter_percent voters]
    when 'count'
      if agree_target
        %w[chart name vote_count score target_percent voters]
      else
        %w[chart name vote_count score voters]
      end
    when 'poll'
      %w[chart name vote_count score score_percent voters]
    when 'ranked_choice'
      %w[chart name rank unweighted_score score score_percent average vote_count]
    when 'dot_vote'
      %w[chart name unweighted_score score score_percent average vote_count]
    when 'score'
      %w[chart name unweighted_score score average vote_count]
    else
      unweighted_result_columns
    end
    if anonymous?
      hidden = %w[votes vote_count unweighted_score voters]
      hidden << 'average' if %w[dot_vote ranked_choice].include?(poll_type)
      columns - hidden
    else
      columns
    end
  end

  def result_heading_key(column)
    if event?
      return 'calendar.attendance' if column == 'name'
      return 'calendar.people' if column == 'vote_count'
    end
    weighted_keys = if !weighted_voting? then {}
    elsif one_point_choices? then WEIGHTED_VOTES_HEADING_KEYS
    else WEIGHTED_POINTS_HEADING_KEYS
    end
    weighted_keys.fetch(column) { RESULT_HEADING_KEYS.fetch(column) }
  end

  def result_heading_keys
    result_columns.excluding('chart', 'voters').index_with { |column| result_heading_key(column) }
  end

  def member_vote_weights_by_user_id(user_ids)
    return {} unless group_id

    Membership.active.where(group_id: group_id, user_id: user_ids).pluck(:user_id, :weight).to_h
  end

  def one_point_choices?
    score_min == 1 && score_max == 1
  end

  def results
    PollService.calculate_results(self, self.poll_options)
  end

  def stv_results
    custom_fields['stv_results']
  end

  def stv_results=(value)
    custom_fields['stv_results'] = value
  end

  def user_id
    author_id
  end

  def vote_count_cast
    vote_count_eligible - vote_count_uncast
  end

  def participation_pct(vote_weight_eligible: nil, vote_weight_cast: nil)
    if weighted_voting?
      total = vote_weight_eligible || self.vote_weight_eligible
      return total.positive? ? ((vote_weight_cast || self.vote_weight_cast) / total * 100).to_i : 0
    end

    return 0 if vote_count_eligible == 0
    ((vote_count_cast.to_f / vote_count_eligible) * 100).to_i
  end

  def participation_key
    weighted_voting? ? 'poll_common_percent_voted.pct_vote_weight_participation' : 'poll_common_percent_voted.pct_participation'
  end

  # General-purpose voter relations must not reveal participation identities for
  # anonymous ballots. Callers that intentionally need the named
  # electorate, such as authorization and reminder delivery, use *_unmasked.
  def voters
    anonymous? ? User.none : voters_from_stances
  end

  def voter_ids
    voters.ids
  end

  def voters_uncast
    anonymous? ? User.none : voters_uncast_from_stances
  end

  def voters_cast
    anonymous? ? User.none : voters_cast_from_stances
  end

  def voters_unmasked
    return User.where(id: anonymous_poll_voters.active.select(:voter_id)) if anonymous?

    voters
  end

  def voters_uncast_unmasked
    return User.where(id: anonymous_poll_voters.active.where(ballot_submitted: false).select(:voter_id)) if anonymous?

    voters_uncast
  end

  def voters_cast_unmasked
    return User.where(id: anonymous_poll_voters.active.where(ballot_submitted: true).select(:voter_id)) if anonymous?

    voters_cast
  end

  # Who voted in an anonymous poll stays hidden until enough people have voted
  # that the list says little about any one person: the quorum when the poll
  # has one (always measured in voters, not vote weight), otherwise half the
  # electorate, and never fewer than three votes.
  def participation_status_votes_required
    votes_required = if quorum_pct
      required = quorum_pct.to_d / 100 * vote_count_eligible
      quorum_operator == 'gt' ? required.floor + 1 : required.ceil
    else
      (vote_count_eligible / 2.0).ceil
    end
    [votes_required, PARTICIPATION_STATUS_VOTES_MIN].max
  end

  def participation_status_visible?
    return true unless anonymous?

    if anonymous_weighted?
      anonymous_poll_voters.active.where(ballot_submitted: true).offset(participation_status_votes_required - 1).exists?
    else
      anonymous_ballots.offset(participation_status_votes_required - 1).exists?
    end
  end

  def participation_visible?
    !anonymous? || closed?
  end

  # Membership and invitation details belong to group members and the poll's
  # voters. Visitors to a public poll see names only.
  def voter_details_visible_to?(user)
    return false unless group_id.present? && user&.is_logged_in?

    members.exists?(user.id) || voters_unmasked.exists?(user.id)
  end

  def voter_email_visible_to?(user)
    voter_details_visible_to?(user) && group.admins.exists?(user.id)
  end

  # Named weighted polls expose voter weights to everyone viewing votes. Closed
  # anonymous weighted polls treat admins and members alike: once enough
  # distinct voters have participated, group members, poll voters, and poll
  # admins all see every active voter's locked weight so anyone can audit the
  # weighted sums without giving admins special insight into results.
  def voter_weights_visible_to?(user)
    return false unless weighted_voting?
    return true unless anonymous?
    return false unless closed? && user&.is_logged_in?

    participation_status_visible? && (members.exists?(user.id) || voters_unmasked.exists?(user.id) || admins.exists?(user.id))
  end

  # Grace window absorbs sub-second creation latency on immediately-opened polls
  # so only voters added genuinely after opening are flagged as late additions.
  def late_voter_cutoff
    return unless opened_at.present?

    opened_at + 5.seconds
  end

  def added_after_open?(invited_at)
    cutoff = late_voter_cutoff
    cutoff.present? && invited_at.present? && invited_at > cutoff
  end

  def body
    details
  end

  def body=(val)
    self.details = val
  end

  def body_format
    details_format
  end

  def time_zone
    custom_fields.fetch('time_zone', author.time_zone)
  end

  def quorum_threshold(vote_weight_eligible: nil)
    return 0 if quorum_pct.nil?

    total = weighted_voting? ? (vote_weight_eligible || self.vote_weight_eligible) : vote_count_eligible
    required = quorum_pct.to_d / 100 * total
    if quorum_operator == 'gt'
      # Weights are stored to 3 decimal places, so the smallest value strictly above required is +0.001.
      weighted_voting? ? required.floor(3) + BigDecimal('0.001') : required.floor + 1
    else
      weighted_voting? ? required.ceil(3) : required.ceil
    end
  end

  def quorum_reached?(vote_weight_eligible: nil, vote_weight_cast: nil)
    return false if quorum_pct.nil?
    vote_weight_eligible ||= self.vote_weight_eligible if weighted_voting?
    return false if weighted_voting? && vote_weight_eligible.zero? && (quorum_pct.positive? || quorum_operator == 'gt')

    quorum_shortfall(vote_weight_eligible: vote_weight_eligible, vote_weight_cast: vote_weight_cast) <= 0
  end

  def quorum_shortfall(vote_weight_eligible: nil, vote_weight_cast: nil)
    return 0 if quorum_pct.nil?

    quorum_threshold(vote_weight_eligible: vote_weight_eligible) - (weighted_voting? ? (vote_weight_cast || self.vote_weight_cast) : vote_count_cast)
  end

  # Use the weights issued in this poll, including pending votes and overrides.
  # Latest excludes replaced and revoked votes; group defaults may have changed.
  def vote_weight_eligible
    anonymous? ? anonymous_poll_voters.active.sum(:weight) : stances.latest.sum(:weight)
  end

  def vote_weight_cast
    anonymous? ? anonymous_poll_voters.active.where(ballot_submitted: true).sum(:weight) : stances.latest.cast.sum(:weight)
  end

  def vote_weight_uncast
    anonymous? ? anonymous_poll_voters.active.where(ballot_submitted: false).sum(:weight) : stances.latest.uncast.sum(:weight)
  end

  def vote_weight_none_of_the_above
    anonymous? ? self[:vote_weight_none_of_the_above] : stances.latest.cast.none_of_the_above.sum(:weight)
  end

  def quorum_requirement_key
    prefix = quorum_operator == 'gt' ? 'more_than_pct' : 'pct'
    if weighted_voting?
      "poll_common_percent_voted.#{prefix}_of_eligible_vote_weight_must_participate"
    else
      "poll_common_percent_voted.#{prefix}_of_eligible_voters_must_participate"
    end
  end

  def vote_share_requirement_key(option)
    return unless option.test_operator

    basis = if weighted_voting?
      option.test_against == 'voter_percent' ? 'eligible_vote_weight' : 'vote_weight_cast'
    else
      option.test_against
    end
    "poll_option_form.name_#{option.test_operator}_#{basis}"
  end

  def format_vote_share_requirement(option)
    text = I18n.t(option['test_requirement_key'], percent: option['test_percent'], name: option['name'])
    excluded = Array(option['test_excluded_names'])
    excluded.any? ? I18n.t('poll_option_form.requirement_excluding', requirement: text, excluded: excluded.join(', ')) : text
  end

  # Result data for until-vote polls may be sent to the client, which owns that
  # presentation rule. Until-closed polls remain protected at the backend.
  def results_available?
    hide_results != 'until_closed' || closed_at.present?
  end

  # Server-rendered output must apply the recipient-specific until-vote rule.
  def results_visible?(voted: false)
    results_available? && (hide_results != 'until_vote' || closed_at.present? || voted)
  end

  # this should not be run on anonymous polls
  def reset_latest_stances!
    self.transaction do
      self.stances.update_all(latest: false)
      Stance.where("id IN
        (SELECT DISTINCT ON (participant_id) id
         FROM stances
         WHERE poll_id = #{id}
         ORDER BY participant_id, created_at DESC)").update_all(latest: true)
    end
  end

  def total_score
    scores_by_option.sum { |score| BigDecimal(score.to_s) }
  end

  def update_counts!
    poll_options.reload.each(&:update_counts!)
    if anonymous?
      attributes = {
        scores_by_option: poll_options.map { |option| option.total_score.to_f },
        vote_count_eligible: anonymous_poll_voters.active.count,
        vote_count_uncast: anonymous_poll_voters.active.where(ballot_submitted: false).count,
        versions_count: versions.count
      }
      attributes[:vote_count_none_of_the_above] = anonymous_ballots.where(none_of_the_above: true).count unless anonymous_weighted?
      return update_columns(attributes)
    end

    update_columns(
      scores_by_option: poll_options.map { |option| option.total_score.to_f },
      vote_count_eligible: stances.latest.count,
      vote_count_uncast: stances.latest.uncast.count,
      vote_count_none_of_the_above: stances.latest.cast.where(none_of_the_above: true).count,
      versions_count: versions.count
    )
  end

  def opened?
    !!opened_at
  end

  def active?
    kept? && (closing_at && closing_at > Time.now) && !closed_at && opened?
  end

  # A pending vote is current user state, not merely the absence of any stance.
  # Recheck access and electorate rules so stale notifications cannot disclose or
  # request action on polls the user can no longer see or participate in.
  def vote_needed_from?(user)
    return false unless active?
    return false unless user.can?(:show, self)
    return false unless user.can?(:vote_in, self)

    if anonymous?
      anonymous_poll_voters.active.exists?(voter_id: user.id, ballot_submitted: false)
    else
      !stances.latest.cast.exists?(participant_id: user.id)
    end
  end

  def scheduled?
    opening_at.present? && !opened?
  end

  # A poll that has neither opened nor been scheduled to open is still a draft,
  # even when a closing deadline has already been chosen.
  def draft?
    !opened? && !scheduled? && !closed?
  end

  def closed?
    !!closed_at
  end

  # Options live in their own table, so PaperTrail cannot see them. Add the
  # change to the version this save created, or record one if it made none.
  # PaperTrail versions every create, and updates that change a tracked column.
  def record_poll_option_names_change
    before, @poll_option_names_before = @poll_option_names_before, nil
    return if before.nil? || !PaperTrail.enabled? || !PaperTrail.request.enabled_for_model?(Poll)
    after = poll_options.reject { |option| option.destroyed? || option.marked_for_destruction? }
                        .sort_by { |option| option.priority.to_i }.map(&:name)
    return if before == after

    change = {"poll_option_names" => [before, after]}
    if previously_new_record? || saved_changes.keys.intersect?(paper_trail_options[:only].map(&:to_s))
      version = versions.reorder(:id).last
      version.update_columns(object_changes: version.object_changes.merge(change))
    else
      versions.create!(event: "update", whodunnit: PaperTrail.request.whodunnit, object_changes: change)
      update_column(:versions_count, versions.count)
    end
  end
  private :record_poll_option_names_change

  def poll_option_names
    poll_options.map(&:name)
  end

  def poll_option_names=(names)
    @poll_option_names_before ||= persisted? ? poll_options.reject(&:new_record?).map(&:name) : []
    names    = Array(names)
    existing = Array(poll_options.pluck(:name))
    names = names.sort if poll_type == 'meeting'
    names.each_with_index do |name, priority|
      option = poll_options.find_or_initialize_by(name: name)
      option.priority = priority
      os = AppConfig.poll_types.dig(self.poll_type, 'common_poll_options') || []
      if params = os.find {|o| o['key'] == name }
        option.name = I18n.t(params['name_i18n'])
        option.icon = params['icon']
        option.meaning = I18n.t(params['meaning_i18n'])
        option.prompt = I18n.t(params['prompt_i18n'])
      end
    end
    removed = (existing - names)
    poll_options.each {|option| option.mark_for_destruction if removed.include?(option.name) }
    names
  end

  alias options= poll_option_names=
  alias options poll_option_names

  def is_new_version?
    !self.poll_options.map(&:persisted?).all? ||
    (['title', 'details', 'closing_at', 'opening_at'] & self.changes.keys).any?
  end

  def prioritise_poll_options!
    if self.poll_type == 'meeting'
      self.poll_options.sort {|a,b| a.name <=> b.name }.each_with_index {|o, i| o.priority = i }
    end
  end

  private

  def score_bounds_validation_required?
    new_record? || will_save_change_to_score_min? || will_save_change_to_score_max?
  end

  def score_bounds_are_valid
    minimum = Integer(score_min, exception: false)
    maximum = Integer(score_max, exception: false)

    errors.add(:score_min, :invalid) if score_min.present? && (minimum.nil? || minimum.negative?)
    errors.add(:score_max, :invalid) if score_max.present? && (maximum.nil? || maximum.negative?)
    errors.add(:score_max, :invalid) if minimum && maximum && maximum < minimum
  end

  def title_if_not_discarded
    if !discarded_at && title.to_s.empty?
      errors.add(:title, I18n.t(:"activerecord.errors.messages.blank"))
    end
  end

  # Once closing has revealed results, voting cannot resume under this rule.
  def cannot_reopen_after_revealing_results
    if closed_at_in_database.present? && closed_at.nil? && hide_results_in_database == 'until_closed'
      errors.add(:closed_at, :invalid)
    end
  end

  # Opening is the configuration cutoff. Read current storage to protect stale
  # forms, and retain protection for inconsistent legacy rows containing votes.
  def configuration_changes_are_allowed
    return unless persisted? && changes.keys.intersect?(%w[anonymous poll_type hide_results weighted_voting])

    poll_in_database = self.class.uncached { self.class.select(:id, :anonymous, :hide_results, :opened_at).find(id) }
    locked = poll_in_database.opened?
    if !locked && changes.keys.intersect?(%w[anonymous poll_type weighted_voting])
      locked = stances.cast.exists? || anonymous_votes_cast?
    end
    return unless locked

    if will_save_change_to_anonymous?
      errors.add :anonymous, (poll_in_database.anonymous? ? :cannot_deanonymize : :invalid)
    end
    if will_save_change_to_poll_type?
      errors.add :poll_type, :invalid
    end
    if will_save_change_to_hide_results? && poll_in_database.hide_results == 'until_closed' && hide_results != 'until_closed'
      errors.add :hide_results, :cannot_show_results_early
    end
    if will_save_change_to_weighted_voting? && (poll_in_database.anonymous? || anonymous?)
      errors.add :weighted_voting, :invalid
    end
  end

  def recheck_configuration_changes
    configuration_changes_are_allowed
    throw(:abort) if errors.any?
  end

  def anonymous_invariants
    return unless anonymous?

    errors.add(:hide_results, :invalid) unless hide_results == "until_closed"
    errors.add(:stance_reason_required, :invalid) unless stance_reason_required == "disabled"
    errors.add(:notify_on_closing_soon, :invalid) unless notify_on_closing_soon == "voters_uncast"
  end

  def anonymous_configuration_cannot_change_after_ballot
    return unless anonymous? && persisted? && anonymous_votes_cast?

    protected_attributes = %w[
      anonymous hide_results stance_reason_required poll_type weighted_voting
      score_min score_max choice_count_min choice_count_max
      points_per_voter show_none_of_the_above stv_seats stv_method stv_quota
    ]
    if (changes_to_save.keys & protected_attributes).any?
      errors.add(:base, :anonymous_ballot_configuration_frozen)
    end
  end

  def weighted_voting_available
    return unless weighted_voting?
    return if Poll.weighted_voting_available?(poll_type: poll_type)

    errors.add(:weighted_voting, :invalid)
  end

  STV_METHODS = %w[scottish meek].freeze
  STV_QUOTAS = %w[droop hare].freeze

  # An STV count needs at least one seat and more candidates than seats, or
  # every candidate is simply elected. The counters fall back to defaults for
  # blank settings, so only reject values that are present and unsupported.
  def stv_settings_are_valid
    seats = stv_seats || 1
    errors.add(:stv_seats, :greater_than_or_equal_to, count: 1) if seats < 1
    errors.add(:stv_seats, :less_than, count: poll_option_count) if poll_option_count > 0 && seats >= poll_option_count
    errors.add(:stv_method, :inclusion) if stv_method.present? && !STV_METHODS.include?(stv_method)
    errors.add(:stv_quota, :inclusion) if stv_quota.present? && !STV_QUOTAS.include?(stv_quota)
  end

  # Validate when the settings or candidates change, so polls saved before
  # this validation existed can still be closed and counted.
  def stv_settings_validation_required?
    return false unless poll_type == 'stv'

    new_record? ||
      will_save_change_to_poll_type? ||
      will_save_change_to_stv_seats? ||
      will_save_change_to_stv_method? ||
      will_save_change_to_stv_quota? ||
      poll_options.any? { |option| option.new_record? || option.marked_for_destruction? }
  end

  def closes_in_future
    return if closed_at
    return if closing_at.nil?
    return if closing_at > Time.zone.now
    errors.add(:closing_at, I18n.t(:"poll.error.must_be_in_the_future"))
  end

  def opening_at_before_closing_at
    return if closed_at
    return if opening_at.nil?
    if closing_at.nil?
      errors.add(:closing_at, I18n.t(:"poll.error.must_be_in_the_future"))
      return
    end
    return if opening_at < closing_at
    errors.add(:opening_at, I18n.t(:"poll.error.opening_at_before_closing_at"))
  end

  def clamp_choice_count_min
    return if self[:choice_count_min].nil?
    if self[:choice_count_min] > poll_option_count
      self.choice_count_min = poll_option_count
    end
  end

  def reset_quorum_operator_without_quorum
    self.quorum_operator = 'gte' if quorum_pct.nil? && QUORUM_OPERATORS.include?(quorum_operator)
  end

  def quorum_gt_below_100
    errors.add(:quorum_pct, :less_than, count: 100) if quorum_operator == 'gt' && quorum_pct.present? && quorum_pct >= 100
  end

  def poll_option_count
    poll_options.count { |option| !option.marked_for_destruction? }
  end
end
