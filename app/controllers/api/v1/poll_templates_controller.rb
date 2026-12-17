class Api::V1::PollTemplatesController < Api::V1::RestfulController
  def index
    group = current_user.groups.find_by(id: params[:group_id]) || NullGroup.new

    if params[:key_or_id].present? && (params[:key_or_id].to_i.to_s == params[:key_or_id].to_s)
      @poll_template = PollTemplate.kept.find_by!(group_id: current_user.group_ids, id: params[:key_or_id])
      respond_with_resource
    else
      self.collection = PollTemplateService.group_templates(group: group)
      unless group.admins_or_moderators_include?(current_user)
        self.collection = self.collection.reject(&:hidden?)
      end
      respond_with_collection
    end
  end

  def browse
    templates = PollTemplateService.default_templates + PollTemplateService.public_example_templates

    results = templates.map { |dt|
      {
        key: dt.key,
        poll_type: dt.poll_type,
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

        db_results = PollTemplate.kept.visible.where(group_id: group_ids).order(:group_id, :position).map { |dt|
          {
            id: dt.id,
            key: dt.key,
            poll_type: dt.poll_type,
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

  def show
    @poll_template = PollTemplate.kept.find_by!(group_id: current_user.group_ids, id: params[:id])
    respond_with_resource
  end

  def export
    group = current_user.groups.find(params[:group_id])
    template = PollTemplateService.group_templates(group: group).find do |poll_template|
      poll_template.id.to_s == params[:id] || poll_template.key == params[:id]
    end
    raise ActiveRecord::RecordNotFound unless template

    send_data(
      JSON.pretty_generate(TemplateFileService.export(template: template)),
      filename: [
        group.full_name,
        template.process_name.presence || "poll template"
      ].join(" ").parameterize + ".json",
      type: "application/json"
    )
  end

  def update
    if params[:id].to_i.to_s != params[:id].to_s
      self.resource = PollTemplate.find_by(group_id: params[:poll_template][:group_id], key: params[:id])
    else
      load_resource
    end

    update_action
    update_response
  end

  def positions
    group = current_user.adminable_groups.find_by!(id: params[:group_id])
    params[:ids].each_with_index do |val, index|
      if val.is_a? Integer
        PollTemplate.where(id: val, group_id: group.id).update_all(position: index)
      else
        group.poll_template_positions[val] = index
      end
    end

    group.save!
    index
  end

  def settings
    group = current_user.adminable_groups.find_by!(id: params[:group_id])
    if params.has_key?(:categorize_poll_templates)
      group.categorize_poll_templates = params[:categorize_poll_templates]
      group.save!
      MessageChannelService.publish_models([group], group_id: group.id)
      success_response
    else
      error_response(404)
    end
  end

  def destroy
    @poll_template = find_template_for_author_or_admin
    @poll_template.discard!(actor: current_user)
    destroy_response
  end

  def hide
    if params[:id]
      @poll_template = find_template_for_author_or_admin(:visible)
      @poll_template.hide!(actor: current_user)
      return index
    end

    @group = current_user.adminable_groups.find_by!(id: params[:group_id])

    if PollTemplateService.group_templates(group: @group).any? {|pt| pt.key == params[:key]}
      @group = current_user.adminable_groups.find_by(id: params[:group_id])
      @group.hidden_poll_templates ||= []
      @group.hidden_poll_templates.push params[:key].parameterize
      @group.hidden_poll_templates.uniq!
      @group.save!
      index
    else
      response_with_error(404)
    end
  end

  def unhide
    if params[:id]
      @poll_template = find_template_for_author_or_admin(:hidden)
      @poll_template.unhide!
      return index
    end

    @group = current_user.adminable_groups.find_by!(id: params[:group_id])

    if PollTemplateService.group_templates(group: @group).any? {|pt| pt.key == params[:key]}
      @group = current_user.adminable_groups.find_by(id: params[:group_id])
      @group.hidden_poll_templates -= [params[:key].parameterize]
      @group.save!
      self.resource = @group
      index
    else
      response_with_error(404)
    end
  end

  private

  def find_template_for_author_or_admin(scope = nil)
    if params[:group_id]
      group = current_user.groups.find_by!(id: params[:group_id])
      templates = group.poll_templates.kept
      templates = templates.send(scope) if scope
      template = templates.find_by!(id: params[:id])
    else
      template = PollTemplate.kept.find(params[:id])
      group = current_user.groups.find_by!(id: template.group_id)
    end

    unless group.admins_or_moderators_include?(current_user) || template.author_id == current_user.id
      raise CanCan::AccessDenied
    end

    template
  end
end
