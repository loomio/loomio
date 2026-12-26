# Resolve a user-selected audience at notification creation time. The returned
# relation is snapshotted as recipient IDs so membership changes between the
# request and background delivery cannot change who the actor addressed.
class NotificationAudienceService
  class UnknownAudienceKindError < StandardError; end

  def self.available(model:, actor:, exclude_members: false, include_actor: false)
    audience_candidates(model).filter_map do |audience|
      users = resolve(
        model: model,
        kind: audience[:id],
        actor: actor,
        exclude_members: exclude_members,
        include_actor: include_actor
      )
      size = users.count
      audience.merge(size: size) if size.positive?
    rescue CanCan::AccessDenied, ActiveRecord::RecordNotFound
      nil
    end
  end

  # recipient_audience stays a single string param/column for backwards
  # compatibility, but may contain multiple comma-separated audience IDs
  # (e.g. "group-10,group-20") or an array. Every audience is authorized
  # individually before merging and deduplicating recipients.
  def self.normalize_kinds(kind)
    Array(kind).flat_map { |value| value.to_s.split(",") }.map(&:strip).reject(&:blank?).uniq
  end

  def self.serialize(kind)
    normalize_kinds(kind).join(",").presence
  end

  def self.resolve(model:, kind:, actor:, exclude_members: false, include_actor: false)
    kinds = normalize_kinds(kind)
    return User.none if kinds.empty?

    poll = poll_for(model)
    users = if kinds.one?
      resolve_one(model: model, kind: kinds.first, actor: actor, poll: poll).active
    else
      user_ids = kinds.flat_map { |single_kind| resolve_one(model: model, kind: single_kind, actor: actor, poll: poll).active.pluck(:id) }.uniq
      User.active.where(id: user_ids)
    end

    if exclude_members
      member_ids = if model.is_a?(Group)
        model.member_ids
      elsif poll
        poll.voters_unmasked.select(:id)
      else
        []
      end
      users = users.where.not(id: member_ids)
    end

    include_actor ? users.active.humans : users.active.humans.where.not(id: actor.id)
  end

  def self.resolve_one(model:, kind:, actor:, poll:)
    case kind
    when /\Agroup-(\d+)\z/
      id = Regexp.last_match(1).to_i
      group = group_audience_scope(model).find(id)
      authorize_group_audience!(model: model, group: group, actor: actor)
      group.id == group_for(model)&.id ? group.members : group.accepted_members
    when /\Adelegates-(\d+)\z/
      id = Regexp.last_match(1).to_i
      group = group_for(model).parent_or_self.self_and_subgroups.find(id)
      authorize_group_audience!(model: model, group: group, actor: actor, allow_group_members_autocomplete: false)
      group.delegates
    when "group"
      authorize_notify!(model: model, actor: actor)
      group_for(model).members
    when "topic"
      authorize_notify!(model: model, actor: actor)
      topic = topic_for(model)
      raise CanCan::AccessDenied unless topic&.readers&.exists?
      topic.readers
    when "voters"
      raise CanCan::AccessDenied unless poll && poll.vote_count_eligible.to_i.positive?
      poll.voters_unmasked
    when "voters_cast"
      authorize_voter_status_audience!(poll)
      poll.voters_cast_unmasked
    when "voters_uncast"
      authorize_voter_status_audience!(poll)
      poll.voters_uncast_unmasked
    when "non_voters"
      raise CanCan::AccessDenied unless poll
      raise CanCan::AccessDenied if poll.anonymous?
      poll.non_voters
    else
      raise UnknownAudienceKindError
    end
  end
  private_class_method :resolve_one

  # Poll and outcome announcements are governed by poll management permissions
  # rather than the group's discussion-announcement setting. Other group-backed
  # audiences (discussions, threads, cross-group invites) use the target group's
  # notification permission.
  def self.authorize_notify!(model:, actor:)
    group = group_for(model)
    if model.is_a?(Poll) || model.is_a?(Outcome)
      raise CanCan::AccessDenied if group&.is_demo?
      actor.ability.authorize!(:announce, model)
    elsif group.present?
      actor.ability.authorize!(:notify, group)
    else
      actor.ability.authorize!(:announce, model)
    end
  end

  def self.authorize_group_audience!(model:, group:, actor:, allow_group_members_autocomplete: true)
    if allow_group_members_autocomplete && model.is_a?(Group)
      raise CanCan::AccessDenied unless actor.can?(:members_autocomplete, group)
    elsif (model.is_a?(Poll) || model.is_a?(Outcome)) && group.id == group_for(model)&.id
      raise CanCan::AccessDenied if group.is_demo?
      raise CanCan::AccessDenied unless actor.can?(:announce, model)
    else
      raise CanCan::AccessDenied unless actor.can?(:notify, group)
    end
  end
  private_class_method :authorize_group_audience!

  def self.audience_candidates(model)
    candidates = []
    # Unsaved discussions and polls preview recipients through their group.
    # Membership invitations exclude this audience through exclude_members.
    if model.is_a?(Group)
      candidates << { id: "group", kind: "group", name: model.name }
      candidates << { id: "delegates-#{model.id}", kind: "delegates", name: model.name }
    end
    topic = topic_for(model)
    poll = poll_for(model)

    # Group threads offer the group instead; "Everyone in the thread" only makes sense in direct threads.
    candidates << { id: "topic", kind: "topic" } if topic && topic.group_id.blank? && topic.readers.exists?

    if poll&.persisted? && poll.vote_count_eligible.to_i.positive?
      candidates << { id: "voters", kind: "voters" }
      if !poll.anonymous? && poll.vote_count_cast.to_i.positive? && poll.vote_count_uncast.to_i.positive?
        candidates << { id: "voters_cast", kind: "voters_cast" }
        candidates << { id: "voters_uncast", kind: "voters_uncast" }
      end
    end

    group = group_for(model)
    if group.present? && group.persisted?
      groups = if model.is_a?(Group)
        group_audience_scope(model).to_a
      else
        [ group, group.parent, *group.parent_or_self.subgroups ].compact.uniq
      end
      groups.each do |candidate_group|
        candidates << { id: "group-#{candidate_group.id}", kind: "group", name: candidate_group.name }
        next if model.is_a?(Group)

        candidates << { id: "delegates-#{candidate_group.id}", kind: "delegates", name: candidate_group.name }
      end
    end

    candidates.uniq { |audience| audience[:id] }
  end

  def self.authorize_voter_status_audience!(poll)
    raise CanCan::AccessDenied unless poll
    raise CanCan::AccessDenied if poll.anonymous?
    unless poll.vote_count_cast.to_i.positive? && poll.vote_count_uncast.to_i.positive?
      raise CanCan::AccessDenied
    end
  end

  def self.poll_for(model)
    return model if model.is_a?(Poll)

    model.poll if model.respond_to?(:poll)
  end

  def self.group_for(model)
    return model if model.is_a?(Group)

    model.group if model.respond_to?(:group)
  end

  def self.group_audience_scope(model)
    scope = group_for(model).parent_or_self.self_and_subgroups
    model.is_a?(Group) ? scope.where.not(id: model.id) : scope
  end

  def self.topic_for(model)
    return model if model.is_a?(Topic)

    model.topic if model.respond_to?(:topic)
  end

  private_class_method :audience_candidates,
                       :authorize_voter_status_audience!,
                       :group_audience_scope,
                       :group_for,
                       :poll_for,
                       :topic_for
end
