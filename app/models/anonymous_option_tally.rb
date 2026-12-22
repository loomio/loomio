# Aggregate weighted totals per option for anonymous weighted polls.
# Individual ballots, submission times, and unweighted headcounts are never
# persisted so a voter's weight cannot be linked back to their choices.
class AnonymousOptionTally < ApplicationRecord
  belongs_to :poll
  belongs_to :poll_option

  # record_choices! writes through raw SQL upsert for atomicity; DB check
  # constraints, unique index on poll_option_id, and ValidatesBallot enforce
  # these invariants on the write path, while the validations guard direct use.
  validates :poll_option_id, uniqueness: true
  validates :total_score, :vote_weight, numericality: { greater_than_or_equal_to: 0 }
  validate :poll_is_anonymous_weighted
  validate :poll_option_belongs_to_poll

  before_destroy { throw(:abort) }

  def self.record_choices!(poll:, choices:, weight:)
    return if choices.empty?

    weight_decimal = BigDecimal(weight.to_s)
    # Dot vote and Ranked choice omit per-option averages and voter_percent so
    # summed voter weight cannot be paired with weighted points; leave
    # vote_weight at 0 in storage rather than relying only on serializer hiding.
    stored_vote_weight = %w[dot_vote ranked_choice].include?(poll.poll_type) ? BigDecimal("0") : weight_decimal
    values = choices.sort_by(&:poll_option_id).map do |choice|
      score_delta = BigDecimal(choice.score.to_s) * weight_decimal
      sanitize_sql_array(["(?, ?, ?, ?)", poll.id, choice.poll_option_id, score_delta, stored_vote_weight])
    end

    sql = <<~SQL.squish
      INSERT INTO anonymous_option_tallies (poll_id, poll_option_id, total_score, vote_weight)
      VALUES #{values.join(', ')}
      ON CONFLICT (poll_option_id)
      DO UPDATE SET
        total_score = anonymous_option_tallies.total_score + EXCLUDED.total_score,
        vote_weight = anonymous_option_tallies.vote_weight + EXCLUDED.vote_weight
    SQL
    connection.update(sql, "AnonymousOptionTally Upsert")
  end

  private

  def poll_is_anonymous_weighted
    errors.add(:poll, :invalid) unless poll&.anonymous_weighted?
  end

  def poll_option_belongs_to_poll
    return unless poll && poll_option

    errors.add(:poll_option, :invalid) unless poll_option.poll_id == poll_id
  end
end
