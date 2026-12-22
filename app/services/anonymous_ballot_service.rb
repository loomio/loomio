class AnonymousBallotService
  def self.create(anonymous_ballot:, actor:)
    poll = anonymous_ballot.poll
    actor.ability.authorize!(:vote_in, poll)
    raise CanCan::AccessDenied unless poll.anonymous?

    AnonymousBallot.transaction do
      poll.lock!
      unless poll.active?
        message = actor.ability.unauthorized_message(:vote_in, poll)
        raise CanCan::AccessDenied.new(message, :vote_in, poll)
      end

      voter = poll.anonymous_poll_voters.active.find_by!(voter_id: actor.id)
      voter.lock!
      raise CanCan::AccessDenied if voter.ballot_submitted?

      if poll.anonymous_weighted?
        raise ActiveRecord::RecordInvalid.new(anonymous_ballot) unless anonymous_ballot.valid?

        record_weighted_tally!(poll: poll, anonymous_ballot: anonymous_ballot, weight: voter.weight)
      else
        anonymous_ballot.save!
      end
      voter.update_columns(ballot_submitted: true)
      poll.update_counts!
    end

    EventBus.broadcast("vote_cast", poll.group, poll)
    anonymous_ballot
  end

  # Fold a weighted anonymous ballot straight into per-option tallies so no
  # individual ballot row or unweighted headcount is ever written to the database.
  def self.record_weighted_tally!(poll:, anonymous_ballot:, weight:)
    if anonymous_ballot.none_of_the_above?
      Poll.where(id: poll.id).update_all(
        [ "vote_weight_none_of_the_above = vote_weight_none_of_the_above + ?", BigDecimal(weight.to_s) ]
      )
      poll.reload
      return
    end

    AnonymousOptionTally.record_choices!(
      poll: poll,
      choices: anonymous_ballot.anonymous_ballot_choices,
      weight: weight
    )
  end
  private_class_method :record_weighted_tally!
end
