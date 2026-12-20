class Api::V1::AttachmentsController < Api::V1::RestfulController
  def index
    group_ids = if params[:group_id].present?
      group = current_user.groups.find_by!(id: params[:group_id])
      case params[:subgroups]
      when 'mine', 'all'
        [ group.id ] | (current_user.group_ids & group.id_and_subgroup_ids)
      else
        [ group.id ]
      end
    else
      current_user.group_ids
    end
    limit = params[:limit] || params[:per] || 20
    offset = params[:offset] || params[:from] || 0
    self.collection, self.collection_count = AttachmentQuery.find_and_count(
      group_ids, params[:q], limit, offset, user: current_user, sort: params[:sort]
    )
    respond_with_collection
  end

  def destroy
    if params[:id].blank?
      result = AttachmentService.destroy_batch(
        selection: AttachmentSelection.from_params(params, actor: current_user),
        actor: current_user
      )
      render json: { meta: result[:meta] }
      return
    end

    attachment = load_and_authorize :attachment, :destroy
    record = attachment.record
    attachment.purge_later
    record.save!
    serializer = "#{record.class.to_s}Serializer".constantize
    root = record.class.to_s.pluralize.underscore
    self.collection = [record]
    render json: ActiveModel::ArraySerializer.new(
      resources_to_serialize,
      scope: default_scope,
      each_serializer: serializer,
      root: root
    ).as_json
  end

  def serializer_class
    AttachmentSerializer
  end

  def accessible_records
    AttachmentQuery
  end

  def serializer_root
    'attachments'
  end
end
