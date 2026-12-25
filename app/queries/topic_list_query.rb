# Shared by topic lists in the API and initial HTML responses, so group,
# subgroup, privacy and filter rules are applied before either is serialized.
class TopicListQuery
  attr_reader :user, :params

  def initialize(user:, params:)
    @user = user
    @params = params.with_indifferent_access
  end

  def records
    records = TopicQuery.relevant_to(
      user: user,
      or_subgroups: %w[all mine].include?(params[:subgroups]) || target_group&.is_subgroup?,
      group_ids: group_ids,
      only_direct: params.has_key?(:direct),
      exclude_direct: params.has_key?(:exclude_direct),
      only_unread: params.has_key?(:unread)
    ).with_topicable
    records = apply_sort(records)

    if params[:topicable_type].present?
      records = records.where(topicable_type: params[:topicable_type])
    end

    case params[:filter]
    when 'locked'
      records = records.locked
    when 'unlocked'
      records = records.not_locked
    end

    tags = Array(params[:tags]).reject(&:blank?)
    records = records.tagged(tags) if tags.any?

    if params[:last_activity_gte].present?
      records = records.where('topics.last_activity_at >= ?', Time.zone.parse(params[:last_activity_gte]))
    end

    if params[:q].present? && params[:topicable_type] == 'Discussion'
      escaped = ActiveRecord::Base.sanitize_sql_like(params[:q].to_s)
      records = records.joins("INNER JOIN discussions ON discussions.id = topics.topicable_id")
                       .where("discussions.title ILIKE ?", "%#{escaped}%")
    end

    if params[:participant_id].present?
      pid = params[:participant_id].to_i
      if params.has_key?(:direct)
        records = if user.is_logged_in?
          records.where(
            "EXISTS (SELECT 1 FROM topic_readers participant_tr WHERE participant_tr.topic_id = topics.id AND participant_tr.user_id = ? AND participant_tr.revoked_at IS NULL AND participant_tr.guest = TRUE)",
            pid
          )
        else
          records.none
        end
      else
        clauses = [
          "(topics.topicable_type = 'Discussion' AND EXISTS (SELECT 1 FROM discussions participant_d WHERE participant_d.id = topics.topicable_id AND participant_d.author_id = :pid))",
          "(topics.topicable_type = 'Poll' AND EXISTS (SELECT 1 FROM polls participant_p WHERE participant_p.id = topics.topicable_id AND participant_p.author_id = :pid))"
        ]
        if user.is_logged_in?
          clauses << "(topics.group_id IS NULL AND EXISTS (SELECT 1 FROM topic_readers participant_tr WHERE participant_tr.topic_id = topics.id AND participant_tr.user_id = :pid AND participant_tr.revoked_at IS NULL AND participant_tr.guest = TRUE))"
        end
        records = records.where(clauses.join(" OR "), pid: pid)
      end
    end

    records
  end

  private

  def apply_sort(records)
    case params[:sort]
    when 'newest'
      records.order(created_at: :desc, id: :desc)
    when 'oldest'
      records.order(created_at: :asc, id: :asc)
    else
      records.recent_activity_first.order(id: :desc)
    end
  end

  def target_group
    return @target_group if defined?(@target_group)

    @target_group = params[:group_id].present? ? Group.find(params[:group_id]) : nil
  end

  def group_ids
    return [] unless target_group

    case params[:subgroups]
    when 'all'
      [target_group.id] + target_group.subgroup_ids
    when 'mine'
      if user.is_logged_in?
        [target_group.id].concat(user.group_ids & target_group.id_and_subgroup_ids)
      else
        [target_group.id]
      end
    else
      [target_group.id]
    end.compact.uniq
  end
end
