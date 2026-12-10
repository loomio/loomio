class VersionSerializer < ApplicationSerializer
  attributes :id,
             :whodunnit,
             :previous_id,
             :created_at,
             :item_id,
             :item_type,
             :object_changes

  # has_one :discussion
  # has_one :comment
  # has_one :poll
  # has_one :stance

  def whodunnit
    object.whodunnit.to_i
  end

  def include_object_changes?
    !hide_stance_object_changes?
  end

  def discussion
    object.item
  end

  def poll
    object.item
  end

  def comment
    object.item
  end

  def stance
    object.item
  end

  def previous_id
    object.previous.try :id
  end

  def include_discussion?
    object.item_type == 'Discussion'
  end

  def include_poll?
    object.item_type == 'Poll'
  end

  def include_comment?
    object.item_type == 'Comment'
  end

  def include_stance?
    object.item_type == 'Stance'
  end

  private

  def stance_item
    object.item if object.item_type == 'Stance'
  end

  # Match StanceSerializer: redacted, revoked, and unreleased stance data
  # must not be exposed through version history.
  def hide_stance_object_changes?
    stance = stance_item
    return false unless stance.present?

    stance.redacted_at.present? ||
      stance.revoked_at.present? ||
      (stance.participant_id != scope&.dig(:current_user_id) && !stance.poll.results_available?)
  end
end
