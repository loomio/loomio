require 'csv'
require 'zip'

class GroupExporter
  include Routing

  attr_accessor :group
  attr_reader :field_names, :group_ids

  EXPORT_MODELS = {
    groups:        %w[id key name description created_at],
    memberships:   %w[group_id group_name user_id user_name user_email admin moderator title delegate vote_weight created_at accepted_at],
    discussions:   %w[id group_id group_name topic_id author_id author_name title description created_at],
    comments:      %w[id group_id topic_id author_id author_name title body created_at],
    polls:         %w[id key group_id group_name topic_id author_id author_name title details poll_type weighted_voting anonymous hide_results vote_count_cast vote_count_eligible opened_at closing_at closed_at created_at],
    stances:       %w[id poll_id participant_id author_name weight reason latest cast_at created_at updated_at],
    outcomes:      %w[id poll_id author_id statement created_at updated_at]
  }.freeze

  POLLS_CSV_FIELDS = %w[
    id key group_id group_name topic_id title poll_type author_id author_name
    opened_at closing_at closed_at vote_count_cast vote_count_eligible
    weighted_voting anonymous hide_results outcome_statement poll_url
  ].freeze

  FIELD_HEADERS = {
    'id' => 'ID',
    'group_id' => 'Group ID',
    'user_id' => 'User ID',
    'topic_id' => 'Topic ID',
    'author_id' => 'Author ID',
    'poll_id' => 'Poll ID',
    'participant_id' => 'Participant ID',
    'poll_url' => 'Poll URL'
  }.freeze

  EXPORT_MODELS.keys.each do |model|
    define_method model, -> {
      instance_variable_get(:"@#{model}") ||
      instance_variable_set(:"@#{model}", models_for(model))
    }

    define_method :"#{model.to_s.singularize}_fields", -> { EXPORT_MODELS[model] }
  end

  def initialize(group, actor: nil, group_ids: nil)
    @group = group
    @actor = actor
    @field_names = {}
    @group_ids = if group_ids
      Array(group_ids)
    elsif actor
      GroupService.export_group_ids(group: group, actor: actor)
    else
      @group.all_groups.pluck(:id)
    end
    @admin_group_ids = actor ? actor.adminable_group_ids : @group_ids
  end

  def header_for(field)
    key = field.to_s
    @field_names.fetch(key) { FIELD_HEADERS.fetch(key) { key.humanize } }
  end

  def value_for(model, field)
    value = case [model, field.to_s]
            in [Membership, 'group_name']
              model.group_full_name
            in [Membership, 'user_email']
              if @actor
                UserEmailVisibility.visible_for_membership?(
                  membership: model,
                  user: model.user,
                  actor_id: @actor.id,
                  admin_group_ids: @admin_group_ids
                ) ? model.user_email : nil
              else
                UserEmailVisibility.membership_email_disclosable_to_group_admin?(membership: model, user: model.user) ? model.user_email : nil
              end
            in [Membership, 'vote_weight']
              VoteWeight.format(model.weight)
            in [Discussion, 'group_name']
              model.group.full_name
            in [Poll, 'group_name']
              model.group.full_name
            in [Poll, 'outcome_statement']
              model.results_available? ? model.current_outcome&.statement : nil
            in [Poll, 'poll_url']
              poll_url(model)
            in [Stance, 'weight']
              VoteWeight.format(model.weight)
            in [Stance, 'reason']
              model.redacted_at ? nil : model.reason
            else
              model.public_send(field)
            end

    value.is_a?(Time) ? value.iso8601 : value
  end

  def table_to_csv(model, fields: nil, opts: {})
    fields ||= send(:"#{model.to_s.singularize}_fields")
    records = send(:"#{model}")
    build_csv(fields: fields, records: records, opts: opts)
  end

  def members_to_csv(opts = {})
    table_to_csv(:memberships, opts: opts)
  end

  def polls_to_csv(opts = {})
    build_csv(fields: POLLS_CSV_FIELDS, records: polls, opts: opts)
  end

  # Package each exported table as its own CSV so spreadsheets can sort, filter,
  # and inspect records without mixed headers or column widths.
  def to_csv_zip(opts = {})
    buffer = Zip::OutputStream.write_buffer do |zip|
      EXPORT_MODELS.keys.each do |model|
        zip.put_next_entry("#{model}.csv")
        zip.write(table_to_csv(model, opts: opts))
      end
    end
    buffer.string
  end

  # Package each exported table as its own worksheet in an Excel workbook.
  def to_xlsx
    sheets = EXPORT_MODELS.keys.each_with_object({}) do |model, hash|
      fields = send(:"#{model.to_s.singularize}_fields")
      records = send(:"#{model}")
      hash[model.to_s.humanize] = {
        headers: fields.map { |field| header_for(field) },
        rows: records.map { |record| fields.map { |field| value_for(record, field) } }
      }
    end
    XlsxExport.build(sheets)
  end

  def members_file_name
    "#{@group.full_name} members #{Date.current.iso8601}".parameterize + ".csv"
  end

  def polls_file_name
    "#{@group.full_name} polls #{Date.current.iso8601}".parameterize + ".csv"
  end

  def zip_file_name
    "#{@group.full_name} CSV export #{DateTime.now.iso8601}".parameterize + ".zip"
  end

  def xlsx_file_name
    "#{@group.full_name} XLSX export #{DateTime.now.iso8601}".parameterize + ".xlsx"
  end

  private

  def build_csv(fields:, records:, opts: {})
    CSV.generate(**opts) do |csv|
      csv << fields.map { |field| header_for(field) }
      records.each { |record| csv << fields.map { |field| value_for(record, field) } }
    end
  end

  def models_for(model)
    relation = case model
               when :groups
                 Group.where(id: @group_ids)
               when :memberships
                 Membership.includes(:user, :group).active.where(group_id: @group_ids)
               when :discussions
                 Discussion.kept.includes(:author, topic: :group)
                           .joins(:topic)
                           .where(topics: { group_id: @group_ids, discarded_at: nil })
               when :comments
                 Comment.kept.includes(:user).preload(:parent)
                        .joins("INNER JOIN topic_items ON topic_items.itemable_type = 'Comment' AND topic_items.itemable_id = comments.id")
                        .joins("INNER JOIN topics ON topics.id = topic_items.topic_id")
                        .joins("LEFT OUTER JOIN polls AS topic_polls ON topics.topicable_type = 'Poll' AND topics.topicable_id = topic_polls.id")
                        .where(topics: { group_id: @group_ids, discarded_at: nil })
                        .where("topic_polls.id IS NULL OR (topic_polls.discarded_at IS NULL AND (topic_polls.anonymous = false OR topic_polls.closed_at IS NOT NULL))")
               when :polls
                 # Exclude open anonymous polls so neither participation nor
                 # configuration leaks through group exports before closing.
                 Poll.kept.includes(:author, :current_outcome, topic: :group)
                     .joins(:topic)
                     .where(topics: { group_id: @group_ids, discarded_at: nil })
                     .where("polls.anonymous = false OR polls.closed_at IS NOT NULL")
               when :stances
                 # Never export anonymous ballots or stances from open polls
                 # whose results are hidden until voting closes.
                 Stance.includes(:participant, :poll)
                       .where(revoked_at: nil)
                       .joins(:poll)
                       .joins("INNER JOIN topics ON topics.id = polls.topic_id")
                       .where(topics: { group_id: @group_ids, discarded_at: nil },
                              polls: { discarded_at: nil, anonymous: false })
                       .where("polls.hide_results != ? OR polls.closed_at IS NOT NULL", Poll.hide_results[:until_closed])
               when :outcomes
                 Outcome.joins(:poll)
                        .joins("INNER JOIN topics ON topics.id = polls.topic_id")
                        .where(topics: { group_id: @group_ids, discarded_at: nil },
                               polls: { discarded_at: nil })
                        .where("polls.anonymous = false OR polls.closed_at IS NOT NULL")
                        .where("polls.hide_results != ? OR polls.closed_at IS NOT NULL", Poll.hide_results[:until_closed])
               else
                 raise ArgumentError, "Unsupported export model: #{model}"
               end

    table = relation.klass.arel_table
    relation.order(table[:created_at].asc, table[:id].asc)
  end
end
