module PendingActionsHelper
  private
  def handle_pending_actions(user = current_user)
    if user.is_logged_in?
      session.delete(:pending_user_id)
      consume_pending_login_token
      consume_pending_identity(user)
      consume_pending_group(user)
      consume_pending_membership(user)
      consume_pending_topic_reader(user)
      consume_pending_stance(user)
      session.delete(:pending_login_token)
      session.delete(:pending_identity_id)
      session.delete(:pending_group_token)
      session.delete(:pending_topic_reader_token)
      session.delete(:pending_stance_token)
    end
  end

  def consume_pending_login_token
    pending_login_token.update(used_at: Time.current) if pending_login_token
  end

  def consume_pending_identity(user)
    pending_identity&.link_to_user!(user)
  end

  def consume_pending_group(user)
    RetryOnError.with_limit(2) do
      if pending_group && !Membership.where(user_id: user.id, group_id: pending_group.id).exists?
        membership = pending_group.memberships.create(user: user)
        MembershipService.redeem(membership: membership, actor: user)
      end
    end
  end

  def consume_pending_membership(user)
    if pending_membership
      MembershipService.redeem(membership: pending_membership, actor: user)
    end
  end

  # memberships are valid even if not accepted, but this lets us know if people are using them
  def accept_pending_membership
    group = @group || @discussion&.group || @poll&.group
    return unless group
    membership = group.membership_for(current_user)
    return unless membership && membership.accepted_at.nil?

    MembershipService.redeem_if_pending!(membership)
    # Redemption updates counters through another group instance.
    group.reload
  end

  def consume_pending_topic_reader(user)
    if reader = pending_topic_reader
      TopicReaderService.redeem(topic_reader: reader, actor: user)
    end
  end

  def consume_pending_stance(user)
    StanceService.redeem(stance: pending_stance, actor: user) if pending_stance
  end

  def pending_group
    Group.find_by(token: session[:pending_group_token]) if session[:pending_group_token]
  end

  def pending_login_token
    LoginToken.find_by(token: session[:pending_login_token]) if session[:pending_login_token]
  end

  def pending_invitation
    pending_membership || pending_topic_reader || pending_stance
  end

  def pending_membership_token
    params[:membership_token] || session[:pending_membership_token]
  end

  def pending_membership
    Membership.pending.find_by(token: pending_membership_token) if pending_membership_token
  end

  def pending_topic_reader_token
    params[:topic_reader_token] || session[:pending_topic_reader_token]
  end

  def pending_topic_reader
    TopicReader.redeemable.find_by(token: pending_topic_reader_token) if pending_topic_reader_token
  end

  def pending_stance_token
    params[:stance_token] || session[:pending_stance_token]
  end

  def pending_stance
    Stance.find_by(token: pending_stance_token) if pending_stance_token
  end

  def pending_identity
    Identity.pending.find_by(id: session[:pending_identity_id]) if session[:pending_identity_id]
  end

  # Only resume a staged account completion while its server-side proof is
  # still valid. Clearing stale session keys here keeps an expired or revoked
  # proof from trapping the browser on the completion modal.
  def pending_user
    return unless session[:pending_user_id]

    proof = pending_account_completion_proof
    if proof&.active? && proof.user_id == session[:pending_user_id].to_i && proof.user.incomplete?
      proof.user
    else
      discard_account_completion
      nil
    end
  end

  def serialized_pending_identity
    pending_completion = session[:pending_account_completion] || {}
    Pending::TokenSerializer.new(pending_login_token, root: false).as_json ||
    Pending::IdentitySerializer.new(pending_identity, root: false).as_json ||
    Pending::MembershipSerializer.new(pending_membership, root: false).as_json ||
    Pending::StanceSerializer.new(pending_stance, root: false).as_json ||
    Pending::TopicReaderSerializer.new(pending_topic_reader, root: false).as_json ||
    Pending::GroupSerializer.new(pending_group, root: false).as_json ||
    Pending::UserSerializer.new(
      pending_user,
      root: false,
      scope: { name_managed: pending_completion[:name_managed] || pending_completion['name_managed'] }
    ).as_json || {}
  end
end
