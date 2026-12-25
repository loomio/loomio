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
      quorum_reached: (@poll.quorum_pct ? @poll.quorum_reached? : nil),
      vote_count_cast: @poll.vote_count_cast,
      vote_count_uncast: @poll.vote_count_uncast,
      vote_count_eligible: @poll.vote_count_eligible
    }
    if @poll.weighted_voting?
      data[:vote_weight_eligible] = PollService.result_number(@poll.vote_weight_eligible)
      data[:vote_weight_cast] = PollService.result_number(@poll.vote_weight_cast)
      data[:vote_weight_uncast] = PollService.result_number(@poll.vote_weight_uncast)
      if @poll.show_none_of_the_above?
        data[:vote_weight_none_of_the_above] = PollService.result_number(@poll.vote_weight_none_of_the_above)
      end
    end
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

    CSV.generate do |csv|
      csv << ['poll']
      csv << meta_table.keys
      csv << meta_table.values
      csv << ['poll_options']
      csv << OPTION_KEYS
      option_rows.each { |row| csv << row }
      if @poll.anonymous?
        csv << ['voters']
        csv << anonymous_voter_headers
        anonymous_voter_rows.each { |row| csv << row }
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
      ["Voters", anonymous_voter_headers, anonymous_voter_rows]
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
    raise CanCan::AccessDenied unless @actor.can?(:export_voters, @poll)

    CSV.generate do |csv|
      csv << ['poll']
      csv << voters_meta_table.keys
      csv << voters_meta_table.values
      csv << ['voters']
      csv << preopen_voter_headers
      preopen_voter_rows.each { |row| csv << row }
    end
  end

  def to_voters_xlsx
    raise CanCan::AccessDenied unless @actor.can?(:export_voters, @poll)

    XlsxExport.build(
      "Poll" => {
        headers: %w[Field Value],
        rows: voters_meta_table.map { |key, value| [key.to_s, value] }
      },
      "Voters" => {
        headers: preopen_voter_headers,
        rows: preopen_voter_rows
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

  def anonymous_voter_columns
    @anonymous_voter_columns ||= begin
      show_details = @poll.voter_details_visible_to?(@actor)
      show_email = @poll.voter_email_visible_to?(@actor)
      show_weights = @poll.voter_weights_visible_to?(@actor)
      show_own_weight = @poll.weighted_voting? && @actor.is_logged_in? && @poll.anonymous_poll_voters.active.exists?(voter_id: @actor.id)
      show_status = @poll.participation_status_visible?

      cols = %w[voter_id voter_name]
      cols << 'voter_email' if show_email
      cols << 'vote_cast' if show_status
      cols << 'vote_weight' if @poll.weighted_voting? && (show_weights || show_own_weight)
      if show_details
        cols.concat(%w[member_since inviter_name invited_on])
        cols << 'added_after_open' if @poll.opened_at.present?
      end
      {
        headers: cols,
        show_details:,
        show_email:,
        show_weights:,
        show_status:
      }
    end
  end

  def anonymous_voter_headers
    anonymous_voter_columns[:headers]
  end

  # Deterministic ID order ensures the exported roll never reflects submission
  # order, and rows carry only authorized participation metadata.
  def anonymous_voter_rows
    cfg = anonymous_voter_columns
    records = @poll.anonymous_poll_voters.active.includes(:voter, :inviter).order(:id).to_a
    memberships = cfg[:show_details] ? @poll.group.memberships.where(user_id: records.map(&:voter_id)).index_by(&:user_id) : {}

    records.map do |record|
      row = [record.voter_id, record.voter.name]
      row << record.voter.email if cfg[:show_email]
      row << record.ballot_submitted if cfg[:show_status]
      if cfg[:headers].include?('vote_weight')
        row << ((cfg[:show_weights] || record.voter_id == @actor.id) ? VoteWeight.format(record.weight) : nil)
      end
      if cfg[:show_details]
        row << memberships[record.voter_id]&.accepted_at&.to_date&.iso8601
        row << record.inviter&.name
        row << record.invited_at&.to_date&.iso8601
        row << @poll.added_after_open?(record.invited_at) if @poll.opened_at.present?
      end
      row
    end
  end

  def preopen_voter_columns
    @preopen_voter_columns ||= begin
      show_details = @poll.voter_details_visible_to?(@actor)
      show_email = @poll.voter_email_visible_to?(@actor)

      cols = %w[voter_id voter_name]
      cols << 'voter_email' if show_email
      cols << 'vote_weight' if @poll.weighted_voting?
      if show_details
        cols.concat(%w[member_since inviter_name invited_on])
        cols << 'added_after_open' if @poll.opened_at.present?
      end
      {headers: cols, show_details:, show_email:}
    end
  end

  def preopen_voter_headers
    preopen_voter_columns[:headers]
  end

  def preopen_voter_rows
    cfg = preopen_voter_columns
    if @poll.anonymous?
      records = @poll.anonymous_poll_voters.active.includes(:voter, :inviter).order(:id).to_a
      memberships = cfg[:show_details] ? @poll.group.memberships.where(user_id: records.map(&:voter_id)).index_by(&:user_id) : {}
      records.map do |record|
        build_preopen_voter_row(
          user: record.voter,
          weight: record.weight,
          inviter: record.inviter,
          invited_at: record.invited_at,
          membership: memberships[record.voter_id],
          cfg: cfg
        )
      end
    else
      records = @poll.stances.latest.includes(:participant, :inviter).order(:id).to_a
      memberships = cfg[:show_details] ? @poll.group.memberships.where(user_id: records.map(&:participant_id)).index_by(&:user_id) : {}
      records.map do |record|
        build_preopen_voter_row(
          user: record.participant,
          weight: record.weight,
          inviter: record.inviter,
          invited_at: record.created_at,
          membership: memberships[record.participant_id],
          cfg: cfg
        )
      end
    end
  end

  def build_preopen_voter_row(user:, weight:, inviter:, invited_at:, membership:, cfg:)
    row = [user.id, user.name]
    row << user.email if cfg[:show_email]
    row << VoteWeight.format(weight) if @poll.weighted_voting?
    if cfg[:show_details]
      row << membership&.accepted_at&.to_date&.iso8601
      row << inviter&.name
      row << invited_at&.to_date&.iso8601
      row << @poll.added_after_open?(invited_at) if @poll.opened_at.present?
    end
    row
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
