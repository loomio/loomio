require 'csv'

class PollExporter
  include Routing

  OPTION_KEYS = %w[id poll_id name name_format rank unweighted_score score score_percent max_score_percent voter_percent average vote_count color].freeze

  def initialize(poll)
    @poll = poll
  end

  def file_name
    "poll-#{@poll.id}-#{@poll.key}-#{@poll.title.parameterize}.csv"
  end

  def xlsx_file_name
    "poll-#{@poll.id}-#{@poll.key}-#{@poll.title.parameterize}.xlsx"
  end

  def blt_file_name
    "poll-#{@poll.id}-#{@poll.key}-#{@poll.title.parameterize}.blt"
  end

  def to_blt
    raise CanCan::AccessDenied if @poll.anonymous? && !@poll.closed?

    options = @poll.poll_options.order(:priority)
    option_id_to_index = options.each_with_index.map { |o, i| [o.id, i + 1] }.to_h
    seats = @poll.stv_seats || 1

    ballots = StvCountService.extract_ballots(@poll).map do |ballot|
      ballot.map { |poll_option_id| option_id_to_index.fetch(poll_option_id) }
    end

    grouped = ballots.tally

    lines = []
    lines << "#{options.size} #{seats}"
    grouped.sort_by { |ballot, _count| ballot }.each do |ballot, count|
      lines << "#{count} #{ballot.join(' ')} 0"
    end
    lines << "0"
    options.each { |o| lines << "\"#{o.name}\"" }
    lines << "\"#{@poll.title}\""
    lines.join("\n") + "\n"
  end

  def meta_table
    outcome = @poll.current_outcome

    {
      id: @poll.id,
      group_id: @poll.group_id,
      topic_id: @poll.topic_id,
      author_id: @poll.author.id,
      title: @poll.title,
      author_name: @poll.author.name,
      created_at: @poll.created_at,
      closed_at: @poll.closed_at,
      vote_count_cast: @poll.vote_count_cast,
      vote_count_uncast: @poll.vote_count_uncast,
      vote_count_eligible: @poll.vote_count_eligible,
      details: @poll.details,
      group_name: @poll.group.full_name,
      discussion_title: @poll.topic.topicable.title,
      outcome_author_id: outcome&.author_id,
      outcome_author_name: outcome&.author&.name,
      outcome_created_at: outcome&.created_at,
      outcome_statement: outcome&.statement,
      poll_url: poll_url(@poll)
    }.compact
  end

  def to_csv(opts={})
    CSV.generate do |csv|
      csv << ['poll']
      csv << meta_table.keys
      csv << meta_table.values
      csv << ['poll_options']
      csv << OPTION_KEYS
      option_rows.each { |row| csv << row }
      csv << ['votes']
      csv << vote_headers
      vote_rows.each { |row| csv << row }
    end
  end

  # Package a single poll as a 3-sheet Excel workbook (Poll, Options, Votes)
  # so each section has its own clean header row for sorting and filtering.
  def to_xlsx
    XlsxExport.build(
      "Poll" => {
        headers: %w[Field Value],
        rows: meta_table.map { |key, value| [key.to_s, value] }
      },
      "Options" => {
        headers: OPTION_KEYS,
        rows: option_rows
      },
      "Votes" => {
        headers: vote_headers,
        rows: vote_rows
      }
    )
  end

  private

  def option_rows
    PollService.calculate_results(@poll, @poll.poll_options).map { |r| r.slice(*OPTION_KEYS).values }
  end

  def vote_headers
    ['id', 'poll_id', 'voter_id', 'voter_name', 'member_title', 'delegate', 'vote_weight', 'created_at', 'updated_at', 'cast_at', 'none_of_the_above', 'reason', 'reason_format'] + @poll.poll_option_names
  end

  def vote_rows
    memberships_by_user_id = Membership.active.where(group_id: @poll.group_id, user_id: @poll.stances.latest.select(:participant_id)).index_by(&:user_id)
    @poll.stances.latest.map do |stance|
      membership = memberships_by_user_id[stance.participant_id]
      line = [
        stance.id,
        stance.poll_id,
        stance.participant_id,
        stance.author_name,
        membership&.title,
        membership&.delegate,
        @poll.anonymous? ? nil : VoteWeight.format(stance.weight),
        @poll.anonymous? ? nil : stance.created_at&.iso8601,
        @poll.anonymous? ? nil : stance.updated_at&.iso8601,
        @poll.anonymous? ? nil : stance.cast_at&.iso8601,
        stance.none_of_the_above,
        stance.redacted_at ? nil : stance.reason,
        stance.reason_format
      ]

      @poll.poll_options.each do |poll_option|
        line.push(stance.option_scores[poll_option.id.to_s] || nil)
      end
      line
    end
  end
end
