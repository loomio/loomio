class Api::V1::PendingEmailsController < Api::V1::RestfulController
  def index
    raise CanCan::AccessDenied unless current_user.adminable_group_ids.include?(params[:group_id].to_i)
    instantiate_collection
    respond_with_collection
  end

  def aliases
    raise CanCan::AccessDenied unless current_user.adminable_group_ids.include?(params[:group_id].to_i)
    aliases = MemberEmailAlias.where(group_id: params[:group_id])
    render json: ActiveModel::ArraySerializer.new(
      aliases,
      scope: default_scope,
      each_serializer: MemberEmailAliasSerializer,
      root: :aliases,
      meta: meta.merge(root: :aliases, total: collection_count)
    ).as_json
  end

  def destroy_alias
    if params[:alias_ids].present?
      ids = Array(params[:alias_ids]).filter_map { |v| Integer(v, exception: false) }.select(&:positive?).uniq.sort
      aliases = MemberEmailAlias.where(id: ids, group_id: current_user.adminable_group_ids).to_a
      raise CanCan::AccessDenied unless aliases.size == ids.size

      MemberEmailAlias.transaction do
        aliases.each(&:destroy!)
      end
      InboundEmailService.retry_pending if aliases.any?
      render json: { meta: { updated_count: aliases.size } }
    else
      member_email_alias = MemberEmailAlias.where(group_id: current_user.adminable_group_ids).find(params[:id])
      member_email_alias.destroy
      InboundEmailService.retry_pending
      success_response
    end
  end

  def allow
    @pending_email = PendingEmail.pending.where(group_id: current_user.adminable_group_ids).find(params[:id])
    if @pending_email.group.is_trial_or_demo?
      respond_with_error(403, "trial groups cannot add aliases")
    else
      user = @pending_email.group.members.active.find(params[:user_id])
      PendingEmail.transaction do
        MemberEmailAlias.find_or_initialize_by(
          email: @pending_email.sender_email,
          group_id: @pending_email.group_id
        ).update!(user: user, author_id: current_user.id)
        InboundEmailService.approve(@pending_email)
      end
      respond_with_resource
    end
  end

  def block
    if params[:id].blank?
      ids = Array(params[:pending_email_ids]).filter_map { |v| Integer(v, exception: false) }.select(&:positive?).uniq.sort
      return render json: { pending_emails: [], meta: { updated_count: 0 } } if ids.empty?

      emails = PendingEmail.pending.where(id: ids, group_id: current_user.adminable_group_ids).order(:id).to_a
      raise CanCan::AccessDenied unless emails.size == ids.size

      PendingEmail.transaction do
        emails.each do |email|
          MemberEmailAlias.find_or_initialize_by(
            email: email.sender_email,
            group_id: email.group_id
          ).update!(user_id: nil, author_id: current_user.id)
          email.notifications.destroy_all
          email.blocked!
        end
      end

      add_meta(:updated_count, emails.size)
      self.collection = emails
      respond_with_collection
    else
      @pending_email = PendingEmail.pending.where(group_id: current_user.adminable_group_ids).find(params[:id])
      PendingEmail.transaction do
        MemberEmailAlias.find_or_initialize_by(
          email: @pending_email.sender_email,
          group_id: @pending_email.group_id
        ).update!(user_id: nil, author_id: current_user.id)
        @pending_email.notifications.destroy_all
        @pending_email.blocked!
      end
      respond_with_resource
    end
  end

  private

  def accessible_records
    PendingEmail.pending.where(group_id: params[:group_id])
  end
end
