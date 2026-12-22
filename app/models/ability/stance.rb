module Ability::Stance
  def initialize(user)
    super(user)

    can :show, ::Stance do |stance|
      user.can?(:show, stance.poll)
    end

    can [:update], ::Stance do |stance|
      can?(:vote_in, stance.poll) &&
      stance.participant == user &&
      stance.latest?
    end

    can :set_weight, ::Stance do |stance|
      !stance.poll.anonymous? &&
      stance.poll.weighted_voting? &&
      stance.poll.closed_at.nil? &&
      stance.poll.admins.exists?(user.id)
    end

    can [:uncast], ::Stance do |stance|
      can?(:update, stance) && stance.cast_at.present?
    end

    can [:create], ::Stance do |stance|
      user.can? :vote_in, stance.poll
    end

    can :redeem, ::Stance do |stance|
      Stance.redeemable.exists?(stance.id)
    end

    can [:resend, :remove], ::Stance do |stance|
      stance.poll.admins.exists?(user.id)
    end

    can [:redact], ::Stance do |stance|
      stance.redacted_at.nil? && stance.poll.admins.exists?(user.id)
    end

    can [:unredact], ::Stance do |stance|
      stance.redacted_at.present? && stance.poll.admins.exists?(user.id)
    end

  end
end
