class PollTemplate < ApplicationRecord
  include HasCountChanges
  include Hideable
  include DiscardableBy
  include HasRichText

  is_rich_text on: :details, materialize_tasks: false

  VOTER_AUDIENCES = %w[group delegates none].freeze

  # Settings a template carries to the polls started from it. This single list
  # drives template files, permitted params, the serializer and the client.
  SETTINGS = %w[
    poll_type
    process_name
    process_subtitle
    process_introduction
    process_introduction_format
    title
    title_placeholder
    details
    details_format
    anonymous
    weighted_voting
    specified_voters_only
    voter_audience
    notify_on_closing_soon
    notify_on_open
    content_locale
    shuffle_options
    show_none_of_the_above
    hide_results
    chart_type
    score_min
    score_max
    choice_count_min
    choice_count_max
    points_per_voter
    reason_prompt
    tags
    poll_options
    stance_reason_required
    limit_reason_length
    default_duration_in_days
    agree_target
    meeting_duration
    can_respond_maybe
    poll_option_name_format
    outcome_statement
    outcome_statement_format
    outcome_review_due_in_days
    quorum_pct
    quorum_operator
    allow_comments
    allow_reactions
    comment_length_max
    attachments_admin_only
    stv_seats
    stv_method
    stv_quota
  ].freeze

  POLL_OPTION_SETTINGS = %w[
    name
    icon
    meaning
    prompt
    priority
    test_operator
    test_percent
    test_against
    exclude_from_votes_cast
  ].freeze

  attribute :example, :boolean, default: false

  belongs_to :author, class_name: "User"
  belongs_to :group, class_name: "Group"

  enum :notify_on_closing_soon, {nobody: 0, author: 1, voters_uncast: 2, voters: 3}
  enum :hide_results, {off: 0, until_vote: 1, until_closed: 2}
  enum :stance_reason_required, {
    disabled: 0,
    optional: 1,
    required: 2,
    required_for_disagree_or_block: 3,
    required_for_block: 4
  }

  after_save :update_group_template_count, if: -> { saved_changes.keys.intersect?(%w[id group_id discarded_at]) }
  after_destroy :update_group_template_count

  def update_group_template_count
    before, after = count_states
    RecordCounts.update!(Group, :poll_templates_count,
      before: counted_group_id(before), after: counted_group_id(after), records: [group])
  end

  def counted_group_id(state)
    state['group_id'] if state && state['discarded_at'].nil?
  end
  private :update_group_template_count, :counted_group_id

  validates :poll_type, inclusion: { in: AppConfig.poll_types.keys }
  validates :details, length: { maximum: AppConfig.app_features[:max_message_length] }
  validates :process_name, presence: true
  validates :process_subtitle, presence: true
  validates :default_duration_in_days, presence: true
  normalizes :quorum_pct, with: ->(v) { v.nil? ? nil : [ [ v, 0 ].max, 100 ].min }
  normalizes :quorum_operator, with: ->(v) { v.presence || 'gte' }
  normalizes :voter_audience, with: ->(v) { v.presence || 'group' }
  before_validation :sync_voter_audience_and_specified_voters_only
  before_validation :reset_quorum_operator_without_quorum
  validates :quorum_operator, inclusion: { in: Poll::QUORUM_OPERATORS }
  validates :voter_audience, inclusion: { in: VOTER_AUDIENCES }
  validate :quorum_gt_below_100
  normalizes :comment_length_max, with: ->(v) { v.presence&.to_i }
  validate :weighted_voting_available
  validate :poll_options_vote_share_valid
  validate :event_attendance_configuration, if: -> { poll_type == 'event' }

  has_paper_trail only: [
    :poll_type,
    :process_name,
    :process_subtitle,
    :process_introduction,
    :process_introduction_format,
    :title,
    :details,
    :details_format,
    :group_id,
    :anonymous,
    :weighted_voting,
    :shuffle_options,
    :show_none_of_the_above,
    :chart_type,
    :specified_voters_only,
    :voter_audience,
    :stance_reason_required,
    :notify_on_closing_soon,
    :notify_on_open,
    :hide_results,
    :score_min,
    :score_max,
    :choice_count_min,
    :choice_count_max,
    :points_per_voter,
    :reason_prompt,
    :poll_options,
    :limit_reason_length,
    :default_duration_in_days,
    :meeting_duration,
    :can_respond_maybe,
    :tags,
    :comment_length_max,
    :attachments_admin_only,
    :hidden_at,
    :discarded_at
  ]

  def dump_i18n
    out = {}
    [
    :title,
    :title_placeholder,
    :process_name,
    :process_subtitle,
    :process_introduction,
    :details,
    :reason_prompt,
    :outcome_statement
    ].map(&:to_s).each do |key|
      unless self.send(key) == AppConfig.poll_types.dig(self.poll_type, 'defaults', key)
        out[key] = self[key]
      end
    end

    tags.each do |tag|
      out[tag.underscore.gsub(" ", "_")] = tag
    end

    self.poll_options.each do |poll_option|
      option_name = poll_option.slice('name').values[0].parameterize(separator: '_').gsub('-', '_')
      poll_option.slice('name', 'meaning', 'prompt').each_pair do |key, value|
        if key == 'name'
          out[option_name] = value
        else
          out[option_name+"_"+key] = value
        end
      end
    end

    {process_name.underscore.gsub(" ", "_") => out}
  end

  private

  def sync_voter_audience_and_specified_voters_only
    if will_save_change_to_specified_voters_only? && !will_save_change_to_voter_audience?
      self.voter_audience = specified_voters_only? ? 'none' : 'group'
    elsif VOTER_AUDIENCES.include?(voter_audience)
      self.specified_voters_only = (voter_audience != 'group')
    end
  end

  def reset_quorum_operator_without_quorum
    self.quorum_operator = 'gte' if quorum_pct.nil? && Poll::QUORUM_OPERATORS.include?(quorum_operator)
  end

  def quorum_gt_below_100
    errors.add(:quorum_pct, :less_than, count: 100) if quorum_operator == 'gt' && quorum_pct.present? && quorum_pct >= 100
  end

  def poll_options_vote_share_valid
    Array(poll_options).each do |raw_option|
      option = raw_option.with_indifferent_access
      operator = option[:test_operator].presence
      percent = option[:test_percent].present? ? option[:test_percent].to_i : nil
      excluded = ActiveModel::Type::Boolean.new.cast(option[:exclude_from_votes_cast])

      if operator && !PollOption::TEST_OPERATORS.include?(operator)
        errors.add(:poll_options, :invalid)
      elsif operator == 'gt' && percent && percent >= 100
        errors.add(:poll_options, :invalid)
      elsif operator == 'lt' && percent && percent <= 0
        errors.add(:poll_options, :invalid)
      elsif excluded && operator && option[:test_against] == 'score_percent'
        errors.add(:poll_options, :invalid)
      end
    end
  end

  def event_attendance_configuration
    EventPoll.validate_attendance(self, icons: poll_options.map { |option| option.with_indifferent_access[:icon] })
  end

  # Use the poll rule, so a template cannot save a combination that polls
  # started from it would reject.
  def weighted_voting_available
    return unless weighted_voting?
    return if Poll.weighted_voting_available?(poll_type: poll_type, anonymous: anonymous?)

    errors.add(:weighted_voting, :invalid)
  end
end
