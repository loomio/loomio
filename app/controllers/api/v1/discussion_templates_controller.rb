class Api::V1::DiscussionTemplatesController < Api::V1::RestfulController
  def browse_tags
    tag_counts = {}
    DiscussionTemplateService.default_templates.each do |dt|
      Array(dt.tags).each do |tag|
        tag_counts[tag] ||= 0
        tag_counts[tag] += 1
      end
    end
    render json: tag_counts.sort_by {|k,v| -v}.to_h.keys.slice(0, 20), root: false
  end

  def browse
    templates = DiscussionTemplateService.default_templates

    if params[:query].present?
      q = params[:query].downcase
      templates = templates.select do |dt|
        dt.process_name.to_s.downcase.include?(q) ||
        dt.process_subtitle.to_s.downcase.include?(q) ||
        Array(dt.tags).any? { |tag| tag.downcase.include?(q) }
      end
    end

    results = templates.first(50).map { |dt|
      {
        key: dt.key,
        process_name: dt.process_name,
        process_subtitle: dt.process_subtitle,
        tags: dt.tags
      }
    }

    if params[:group_id].present?
      group = current_user.groups.find_by(id: params[:group_id])
      if group
        group_ids = [group.id]
        group_ids << group.parent_id if group.parent_id && current_user.group_ids.include?(group.parent_id)

        db_results = DiscussionTemplate.kept.visible.where(group_id: group_ids).order(:group_id, :position).map { |dt|
          {
            id: dt.id,
            key: dt.key,
            process_name: dt.process_name,
            process_subtitle: dt.process_subtitle,
            group_name: dt.group.name,
            tags: dt.tags || []
          }
        }
        results = db_results + results
      end
    end

    render root: false, json: results
  end

  def index
    if params[:key]
      self.collection = DiscussionTemplateService.default_templates.select { |dt| dt.key == params[:key] }
    elsif params[:id]
      template = DiscussionTemplate.find_by(id: params[:id])
      self.collection = template_accessible?(template) ? [ template ] : []
    elsif (group = find_accessible_group(params[:group_id]))
      self.collection = DiscussionTemplateService.group_templates(group: group)
      unless group.admins_or_moderators_include?(current_user)
        self.collection = self.collection.reject(&:hidden?)
      end
    else
      blank = DiscussionTemplateService.default_templates.select { |dt| dt.key == 'blank' }
      direct = if current_user.is_logged_in?
        admin_group_ids = current_user.adminable_groups.pluck(:id)
        DiscussionTemplate.kept
          .where(group_id: current_user.group_ids, default_to_direct_discussion: true)
          .where("hidden_at IS NULL OR group_id IN (?)", admin_group_ids.presence || [0])
          .order(:group_id, :position)
          .to_a
      else
        []
      end
      self.collection = blank + direct
    end

    respond_with_collection
  end

  def show
    @discussion_template = DiscussionTemplate.find(params[:id])
    raise ActiveRecord::RecordNotFound unless template_accessible?(@discussion_template)
    respond_with_resource
  end

  def export
    template = DiscussionTemplate.where(group_id: current_user.group_ids).find(params[:id])
    send_data(
      JSON.pretty_generate(TemplateFileService.export(template: template)),
      filename: [
        template.group.full_name,
        template.process_name.presence || "discussion template"
      ].join(" ").parameterize + ".json",
      type: "application/json"
    )
  end

  def positions
    group = current_user.adminable_groups.find_by!(id: params[:group_id])

    params[:ids].each_with_index do |val, index|
      DiscussionTemplate.where(id: val.to_i, group_id: group.id).update_all(position: index)
    end

    index
  end

  def hide
    @discussion_template = find_template_for_author_or_admin(:visible)
    @discussion_template.hide!(actor: current_user)
    index
  end

  def unhide
    @discussion_template = find_template_for_author_or_admin(:hidden)
    @discussion_template.unhide!
    index
  end

  def destroy
    @discussion_template = find_template_for_author_or_admin
    @discussion_template.discard!(actor: current_user)
    destroy_response
  end

  private

  def find_accessible_group(id)
    group = Group.kept.find_by(id: id)
    return unless group
    return group if group.members.exists?(current_user.id)
    return unless current_user.email_verified?
    return if group.group_privacy == 'secret'
    return unless group.non_members_can_start_discussions?
    return unless current_user.can?(:show, group)

    group
  end

  def template_accessible?(template)
    return false unless template
    return false if template.discarded?
    return true if template.public?

    group = find_accessible_group(template.group_id)
    return false unless group

    group.members.exists?(current_user.id) || !template.hidden?
  end

  def find_template_for_author_or_admin(scope = nil)
    if params[:group_id]
      group = current_user.groups.find_by!(id: params[:group_id])
      templates = group.discussion_templates.kept
      templates = templates.send(scope) if scope
      template = templates.find_by!(id: params[:id])
    else
      template = DiscussionTemplate.kept.find(params[:id])
      group = current_user.groups.find_by!(id: template.group_id)
    end

    unless group.admins_or_moderators_include?(current_user) || template.author_id == current_user.id
      raise CanCan::AccessDenied
    end

    template
  end

  def access_by_id(collection, id_col = 'id')
    h = {}
    collection.each do |row|
      h[row.send(id_col)] = row
    end
    h
  end

end
