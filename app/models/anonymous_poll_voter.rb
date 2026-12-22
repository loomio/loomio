# ballot_submitted is a boolean on purpose: a submission time could be matched
# against anonymous ballots to reveal how someone voted.
class AnonymousPollVoter < ApplicationRecord
  belongs_to :poll
  belongs_to :voter, class_name: "User"
  belongs_to :inviter, class_name: "User", optional: true
  belongs_to :revoker, class_name: "User", optional: true

  scope :active, -> { where(revoked_at: nil) }
  scope :revoked, -> { where.not(revoked_at: nil) }

  validates :voter_id, uniqueness: { scope: :poll_id }
  validates :weight, numericality: { greater_than_or_equal_to: 0 }
  validate :poll_is_anonymous
  validate :identity_cannot_change, on: :update
  validate :ballot_submission_cannot_be_reversed, on: :update
  validate :weight_cannot_change_after_voting_opens, on: :update
  validate :revocation_cannot_change_after_voting_opens, on: :update
  before_validation :clamp_weight_without_vote_weights

  def revoked?
    revoked_at.present?
  end

  private

  def poll_is_anonymous
    errors.add(:poll, :invalid) unless poll&.anonymous?
  end

  def clamp_weight_without_vote_weights
    self.weight = 1 if poll && !poll.weighted_voting?
  end

  def unrevoking?
    revoked_at_in_database.present? && revoked_at.nil? && !ballot_submitted_in_database
  end

  def identity_cannot_change
    if will_save_change_to_poll_id? || will_save_change_to_voter_id? || (will_save_change_to_inviter_id? && !unrevoking?)
      errors.add(:base, :invalid)
    end
  end

  def ballot_submission_cannot_be_reversed
    if will_save_change_to_ballot_submitted? && ballot_submitted_in_database
      errors.add(:ballot_submitted, :invalid)
    end
  end

  def weight_cannot_change_after_voting_opens
    return unless will_save_change_to_weight?
    return if unrevoking?
    return unless ballot_submitted_in_database || poll&.opened? || poll&.anonymous_votes_cast?

    errors.add(:weight, :invalid)
  end

  def revocation_cannot_change_after_voting_opens
    return unless will_save_change_to_revoked_at? || will_save_change_to_revoker_id?
    # Un-revoking via explicit re-invitation is equivalent to adding a new voter while open.
    return if unrevoking?
    return unless ballot_submitted_in_database || poll&.opened? || poll&.anonymous_votes_cast?

    errors.add(:revoked_at, :invalid)
  end
end
