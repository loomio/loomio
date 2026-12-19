# Aggregate weighted totals per option for anonymous weighted polls.
# Individual ballots, submission times, and unweighted headcounts are never
# persisted so a voter's weight cannot be linked back to their choices.
class AnonymousOptionTally < ApplicationRecord
  belongs_to :poll
  belongs_to :poll_option

  validates :poll_option_id, uniqueness: true
  validates :total_score, :vote_weight, numericality: { greater_than_or_equal_to: 0 }
  validate :poll_is_anonymous_weighted
  validate :poll_option_belongs_to_poll

  before_destroy { throw(:abort) }

  def self.record_choices!(poll:, choices:, weight:)
    return if choices.empty?

    weight_decimal = BigDecimal(weight.to_s)
    values = choices.sort_by(&:poll_option_id).map do |choice|
      score_delta = BigDecimal(choice.score.to_s) * weight_decimal
      sanitize_sql_array(["(?, ?, ?, ?)", poll.id, choice.poll_option_id, score_delta, weight_decimal])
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
