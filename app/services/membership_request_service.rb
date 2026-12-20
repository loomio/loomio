class MembershipRequestService
  def self.create(membership_request:, actor:)
    membership_request.requestor = actor
    actor.ability.authorize!(:create, membership_request)
    return membership_request unless membership_request.valid?

    MembershipRequest.transaction do
      membership_request.save!
      NotificationService.create!(
        kind: "membership_requested",
        subject: membership_request,
        actor: actor
      )
    end
    membership_request
  end

  def self.approve(membership_request:, actor:)
    actor.ability.authorize! :approve, membership_request
    MembershipRequest.transaction do
      membership_request.approve!(actor)
      membership = MembershipService.add_member(group: membership_request.group, user: membership_request.requestor)
      NotificationService.create!(
        kind: "membership_request_approved",
        subject: membership,
        actor: actor
      )
    end
    membership_request
  end

  def self.decline(membership_request:, actor:, decline_reason:)
    actor.ability.authorize! :decline, membership_request
    MembershipRequest.transaction do
      membership_request.decline!(actor, decline_reason: decline_reason)
      NotificationService.create!(
        kind: "membership_request_declined",
        subject: membership_request,
        actor: actor
      )
    end
    membership_request
  end

  def self.ignore(membership_request:, actor:)
    actor.ability.authorize! :ignore, membership_request
    membership_request.ignore!(actor)
  end

  def self.approve_batch(selection:, actor:)
    requests = selection.authorize!(:approve)
    return { membership_requests: [], meta: { updated_count: 0 } } if requests.empty?

    MembershipRequest.transaction do
      requests.each do |membership_request|
        membership_request.approve!(actor)
        membership = MembershipService.add_member(group: membership_request.group, user: membership_request.requestor)
        NotificationService.create!(
          kind: "membership_request_approved",
          subject: membership,
          actor: actor
        )
      end
    end

    {
      membership_requests: requests,
      meta: { updated_count: requests.size }
    }
  end

  def self.decline_batch(selection:, actor:, decline_reason:)
    reason = decline_reason.to_s.strip
    requests = selection.authorize!(:decline)
    return { membership_requests: [], meta: { updated_count: 0 } } if requests.empty?

    MembershipRequest.transaction do
      requests.each do |membership_request|
        membership_request.decline!(actor, decline_reason: reason)
        NotificationService.create!(
          kind: "membership_request_declined",
          subject: membership_request,
          actor: actor
        )
      end
    end

    {
      membership_requests: requests,
      meta: { updated_count: requests.size }
    }
  end

  def self.ignore_batch(selection:, actor:)
    requests = selection.authorize!(:ignore)
    return { membership_requests: [], meta: { updated_count: 0 } } if requests.empty?

    MembershipRequest.transaction do
      requests.each { |membership_request| membership_request.ignore!(actor) }
    end

    ids = requests.map(&:id)
    {
      membership_requests: requests,
      meta: {
        updated_count: requests.size,
        undo: {
          endpoint: "membership_requests/unignore",
          method: "post",
          params: { membership_request_ids: ids }
        }
      }
    }
  end

  def self.unignore_batch(selection:, actor:)
    requests = selection.authorize!(:ignore)
    return { membership_requests: [], meta: { updated_count: 0 } } if requests.empty?

    MembershipRequest.transaction do
      requests.each do |membership_request|
        unless membership_request.declined_at.present? && membership_request.decline_reason.blank? && membership_request.approved_at.blank?
          membership_request.errors.add(:base, "Membership request cannot be unignored")
          raise ActiveRecord::RecordInvalid, membership_request
        end

        # Reset silently ignored state directly because validate_response_is_final guards normal updates.
        membership_request.update_columns(responder_id: nil, declined_at: nil, updated_at: Time.current)
        membership_request.reload
      end
    end

    {
      membership_requests: requests,
      meta: { updated_count: requests.size }
    }
  end
end
