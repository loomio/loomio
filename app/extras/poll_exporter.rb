require 'csv'

class PollExporter
  include Routing

  OPTION_KEYS = %w[id poll_id name name_format rank unweighted_score score score_percent max_score_percent voter_percent average vote_count color].freeze

  def initialize(poll, actor: LoggedOutUser.new)
    @poll = poll
    @actor = actor || LoggedOutUser.new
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

  def voters_file_name
    "poll-#{@poll.id}-#{@poll.key}-#{@poll.title.parameterize}-voters.csv"
  end

  def voters_xlsx_file_name
    "poll-#{@poll.id}-#{@poll.key}-#{@poll.title.parameterize}-voters.xlsx"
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

    data = {
      id: @poll.id,
      group_id: @poll.group_id,
      topic_id: @poll.topic_id,
      author_id: @poll.author.id,
      title: @poll.title,
      author_name: @poll.author.name,
      poll_type: @poll.poll_type,
      anonymous: @poll.anonymous?,
      weighted_voting: @poll.weighted_voting?,
      created_at: @poll.created_at,
      opened_at: @poll.opened_at,
      closing_at: @poll.closing_at,
      closed_at: @poll.closed_at,
      quorum_pct: @poll.quorum_pct,
      quorum_operator: (@poll.quorum_pct ? @poll.quorum_operator : nil),
      quorum_threshold: (@poll.quorum_pct ? PollService.result_number(@poll.quorum_threshold) : nil),
      quorum_reached: (@poll.quorum_pct ? @poll.quorum_reached? : nil)
    }.merge(PollVotesService.reconciliation_totals(poll: @poll))
    data.merge(
      details: @poll.details,
      group_name: @poll.group.full_name,
      discussion_title: @poll.topic.topicable.title,
      outcome_author_id: outcome&.author_id,
      outcome_author_name: outcome&.author&.name,
      outcome_created_at: outcome&.created_at,
      outcome_statement: outcome&.statement,
      poll_url: poll_url(@poll)
    ).compact
  end

  def to_csv(opts={})
    raise CanCan::AccessDenied unless @poll.results_available?

    meta = meta_table
    CSV.generate do |csv|
      csv << ['poll']
      csv << meta.keys
      csv << meta.values
      csv << ['poll_options']
      csv << OPTION_KEYS
      option_rows.each { |row| csv << row }
      if @poll.anonymous?
        headers, rows = roll_table(PollVotesService.anonymous_roll(poll: @poll, actor: @actor))
        csv << ['voters']
        csv << headers
        rows.each { |row| csv << row }
      else
        csv << ['votes']
        csv << vote_headers
        vote_rows.each { |row| csv << row }
      end
    end
  end

  # Package a single poll as a 3-sheet Excel workbook (Poll, Options, Votes or
  # Voters for anonymous polls) so each section has its own clean header row.
  def to_xlsx
    raise CanCan::AccessDenied unless @poll.results_available?

    third_sheet_name, third_headers, third_rows = if @poll.anonymous?
      headers, rows = roll_table(PollVotesService.anonymous_roll(poll: @poll, actor: @actor))
      ["Voters", headers, rows]
    else
      ["Votes", vote_headers, vote_rows]
    end

    XlsxExport.build(
      "Poll" => {
        headers: %w[Field Value],
        rows: meta_table.map { |key, value| [key.to_s, value] }
      },
      "Options" => {
        headers: OPTION_KEYS,
        rows: option_rows
      },
      third_sheet_name => {
        headers: third_headers,
        rows: third_rows
      }
    )
  end

  # Pre-vote / admin electorate roll export: includes eligible voters and
  # configured vote weights only, never voting status, cast counts, or ballots.
  def to_voters_csv
    headers, rows = roll_table(PollVotesService.preopen_roll(poll: @poll, actor: @actor))
    meta = voters_meta_table

    CSV.generate do |csv|
      csv << ['poll']
      csv << meta.keys
      csv << meta.values
      csv << ['voters']
      csv << headers
      rows.each { |row| csv << row }
    end
  end

  def to_voters_xlsx
    headers, rows = roll_table(PollVotesService.preopen_roll(poll: @poll, actor: @actor))

    XlsxExport.build(
      "Poll" => {
        headers: %w[Field Value],
        rows: voters_meta_table.map { |key, value| [key.to_s, value] }
      },
      "Voters" => {
        headers: headers,
        rows: rows
      }
    )
  end

  private

  def option_rows
    PollService.calculate_results(@poll, @poll.poll_options).map { |r| r.slice(*OPTION_KEYS).values }
  end

  def voters_meta_table
    data = {
      id: @poll.id,
      group_id: @poll.group_id,
      topic_id: @poll.topic_id,
      title: @poll.title,
      poll_type: @poll.poll_type,
      anonymous: @poll.anonymous?,
      weighted_voting: @poll.weighted_voting?,
      opening_at: @poll.opening_at,
      opened_at: @poll.opened_at,
      closing_at: @poll.closing_at,
      quorum_pct: @poll.quorum_pct,
      quorum_operator: (@poll.quorum_pct ? @poll.quorum_operator : nil),
      quorum_threshold: (@poll.quorum_pct ? PollService.result_number(@poll.quorum_threshold) : nil),
      vote_count_eligible: @poll.vote_count_eligible
    }
    data[:vote_weight_eligible] = PollService.result_number(@poll.vote_weight_eligible) if @poll.weighted_voting?
    data.merge(
      group_name: @poll.group.full_name,
      poll_url: poll_url(@poll)
    ).compact
  end

  def roll_table(roll)
    meta = roll.fetch(:meta)
    columns = [[:voter_id, 'voter_id'], [:voter_name, 'voter_name']]
    columns << [:voter_email, 'voter_email'] if meta[:show_voter_email]
    columns << [:vote_cast, 'vote_cast'] if meta[:participation_status_visible]
    columns << [:weight, 'vote_weight'] if @poll.weighted_voting? && (meta[:show_voter_weights] || meta[:show_own_weight])
    if meta[:show_voter_details]
      columns.concat([[:member_since, 'member_since'], [:inviter_name, 'inviter_name'], [:invited_on, 'invited_on']])
      columns << [:added_after_open, 'added_after_open'] if @poll.opened_at.present?
    end

    headers = columns.map(&:last)
    rows = roll.fetch(:voters).map { |voter| columns.map { |key, _| voter[key] } }
    [headers, rows]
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
