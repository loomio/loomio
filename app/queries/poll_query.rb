class PollQuery
  def self.start
    Poll.distinct.kept.includes(:poll_options, :author)
  end

  def self.visible_to(user: LoggedOutUser.new,
                      chain: start,
                      group_ids: [],
                      topic_id: nil,
                      poll_ids: nil)
    chain = chain.where(id: poll_ids) unless poll_ids.nil?
    topic_ids = chain.except(:includes).select(:topic_id) unless poll_ids.nil?
    visible_scope(user: user, chain: chain, group_ids: group_ids, relevant: false, topic_id: topic_id, topic_ids: topic_ids)
  end

  def self.relevant_to(user: LoggedOutUser.new,
                       chain: start,
                       group_ids: [])
    visible_scope(user: user, chain: chain, group_ids: group_ids, relevant: true)
  end

  # Topics own poll access. Preserve the narrower dashboard relevance rules
  # and direct authorship access for polls created without an author reader.
  def self.visible_scope(user:, chain:, group_ids:, relevant:, topic_id: nil, topic_ids: nil)
    return chain.none if user.deactivated_at.present?

    group_ids = Array(group_ids).compact.map(&:to_i)
    # Bound both topic UNION arms for single-poll and batch permission checks;
    # otherwise PostgreSQL can collect every accessible topic first. Deriving
    # batch topic IDs from the requested polls keeps unrelated topics out.
    chain = chain.where(topic_id: topic_id) if topic_id
    topics = if relevant
      # Parent-only readers appear in feeds only when browsing that subgroup.
      TopicQuery.relevant_to(user: user, group_ids: group_ids, or_subgroups: group_ids.any?)
    else
      TopicQuery.visible_to(user: user, group_ids: group_ids, topic_id: topic_id, topic_ids: topic_ids)
    end
    visible = chain.where(topic_id: topics.except(:includes).select(:id))
    return visible if group_ids.any?

    direct_topics = Topic.not_discarded.where(group_id: nil).select(:id)
    direct_topics = direct_topics.where(id: topic_id) if topic_id
    direct_topics = direct_topics.where(id: topic_ids) unless topic_ids.nil?
    visible.or(chain.where(author_id: user.id || 0, topic_id: direct_topics))
  end

  def self.filter(chain:, params:, user: LoggedOutUser.new)
    if params[:group_key].present? && (group = Group.find_by(key: params[:group_key]))
      group_ids = (params[:subgroups] == "none") ? [group.id] : group.id_and_subgroup_ids
      chain = chain.joins(:topic).where("topics.group_id": group_ids)
    elsif params[:direct].present?
      chain = chain.joins(:topic).where(topics: { group_id: nil })
    elsif params[:exclude_direct].present?
      chain = chain.joins(:topic).where.not(topics: { group_id: nil })
    end

    if discussion = Discussion.find_by(key: params[:discussion_key]) || Discussion.find_by(id: params[:discussion_id])
      chain = chain.where(topic_id: discussion.topic_id)
    end

    if (tags = (params[:tags] || '').split('|')).any?
      chain = chain.joins(:topic).where("topics.tags @> ARRAY[?]::varchar[]", tags)
    end

    if params[:status] == 'vote'
      return chain.none unless user.is_logged_in? && user.deactivated_at.nil?

      # Pending votes belong to this viewer's current electorate record. Other
      # people's votes and historical/revoked stances do not change that state.
      # Group-scoped browsing also includes public polls. Require current
      # membership or guest access before treating a retained voter as pending.
      chain = relevant_to(user: user, chain: chain.active.where('polls.closing_at > ?', Time.current))
      stances = Stance.latest.uncast.where(participant_id: user.id).select(:poll_id)
      voters = AnonymousPollVoter.active.where(voter_id: user.id, ballot_submitted: false).select(:poll_id)
      chain = chain.where(anonymous: false, id: stances)
                   .or(chain.where(anonymous: true, id: voters))
    end

    chain = chain.where(author_id: params[:author_id]) if params[:author_id]
    chain = chain.where(poll_type: params[:poll_type]) if params[:poll_type]
    chain = chain.send(params[:status]) if %w(active closed recent template).include?(params[:status])
    chain = chain.search_for(params[:query]) if params[:query]
    chain
  end
end
