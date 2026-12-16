class Api::V1::SessionsController < ApplicationController
  include PrettyUrlHelper
  include RequiresLocalLogin
  skip_before_action :require_local_login, only: :destroy

  def create
    unless turnstile_ok?
      render json: { errors: { turnstile: [I18n.t('auth_form.turnstile_required')] } }, status: 403
      return
    end
    # Authentication consumes the token, so identify the method first.
    method = sign_in_method
    user = attempt_login
    if user.nil? || user.deactivated?
      Sentry.metrics.count("auth.sign_in_failed", attributes: { reason: failure_reason })
      render json: { errors: failure_message }, status: 401
    elsif user.incomplete?
      stage_account_completion(user, authentication_method: method)
      render json: {
        incomplete: true,
        email: user.email,
        name: user.name,
        legal_acceptance_required: user.legal_acceptance_required?,
        email_newsletter: user.email_newsletter
      }
    else
      user = sign_in(user)
      flash[:notice] = t('auth_form.signed_in')
      EmailSuppressionService.clear!(user: user, actor: user, method: 'sign_in')
      Sentry.metrics.count("auth.sign_in", attributes: { method: method })
      render json: Boot::User.new(user, root_url: URI(root_url).origin, flash: flash).payload.merge(
        signed_in_via_login_code: method == "login_code",
        signed_in_via_password: method == "password",
        authentication_redirect: authentication_return_path
      ).compact
    end
    session.delete(:pending_login_token)
  end

  def destroy
    current_user.update_columns(secret_token: UUIDTools::UUID.random_create.to_s) if current_user.is_logged_in?

    sign_out

    flash[:notice] = t('auth_form.signed_out')
    render json: { success: :ok }
  end

  private

  def require_local_login
    # Existing links, including admin sign-in links, remain usable on SSO-only
    # sites. Requesting a new link still requires local login to be enabled.
    return if pending_login_token&.useable?

    super
  end

  def sign_in_method
    if pending_login_token&.useable?
      "login_token"
    elsif resource_params[:code].present?
      "login_code"
    else
      "password"
    end
  end

  def failure_reason
    if session[:pending_login_token].present?
      "invalid_token"
    else
      "invalid_login"
    end
  end

  def failure_message
    if session[:pending_login_token].present?
      { token: [I18n.t('auth_form.invalid_token')] }
    else
      { password: [I18n.t('auth_form.invalid_login')] }
    end
  end

  def login_user
    @login_user ||= User.find_for_authentication(email: resource_params[:email])
  end

  def attempt_login
    if pending_login_token&.useable?
      login_link_user
    elsif !AppConfig.local_login_enabled?
      # A token may expire or be consumed after the before-action checks it.
      # Never fall back to local credentials on an SSO-only site.
      nil
    elsif resource_params[:code]
      login_token_user
    else
      password_user
    end
  end

  # Consume links before staging account completion as well as signing in.
  # Locking and rechecking prevents concurrent requests from reusing a link.
  def login_link_user
    LoginToken.transaction do
      token = LoginToken.lock.find_by(token: session[:pending_login_token])
      next unless token&.useable?

      SpamRules.authorize_email!(token.user.email, action: 'sign_in')
      token.update!(used_at: Time.current)
      token.user
    end
  end

  def password_user
    return unless resource_params[:password].present?

    unless login_user&.has_password && !login_user.access_locked?
      BCrypt::Password.create(resource_params[:password])
      return
    end

    if login_user.valid_password?(resource_params[:password])
      login_user
    else
      login_user.increment_failed_attempts!
      nil
    end
  end

  def login_token_user
    LoginToken.transaction do
      token = LoginToken.redeemable.lock.find_by(code: resource_params.require(:code))
      if login_token_matches?(token)
        SpamRules.authorize_email!(token.user.email, action: 'sign_in')
        token.update!(used_at: Time.current)
        token.user
      else
        # This path only runs once the request has cleared turnstile_ok?, so a
        # wrong code here is a genuine login attempt worth counting against the
        # token's MAX_FAILED_CODE_ATTEMPTS budget.
        record_failed_login_code_attempt
        nil
      end
    end
  end

  def login_token_matches?(token)
    resource_params[:email].present? && token&.useable? && token.user.email.casecmp?(resource_params[:email])
  end

  # Used only to decide whether a fresh turnstile is required. A matching code
  # means the user already solved a CAPTCHA to receive it, so skip turnstile.
  # A mismatch must NOT mutate token state here (that would let an
  # unauthenticated, CAPTCHA-less request burn a victim's remaining attempts) —
  # it simply falls through to the turnstile check. Failed-attempt accounting
  # happens later, in login_token_user, behind the turnstile gate.
  def usable_login_token_for_code
    return unless resource_params[:code].present?

    token = LoginToken.redeemable.find_by(code: resource_params[:code])
    token if login_token_matches?(token)
  end

  def record_failed_login_code_attempt
    return if resource_params[:email].blank?

    LoginToken.transaction do
      user = User.find_by(email: resource_params[:email])
      next unless user

      # Count every wrong code against all currently usable tokens for this
      # account so requesting multiple codes does not multiply guess attempts.
      user.login_tokens.redeemable.order(:id).lock.select(&:useable?).each(&:record_failed_code_attempt!)
    end
  end

  def resource_params
    params.fetch(:user, {}).permit(:code, :email, :name, :password, :remember_me, :turnstile_token)
  end

  # Users who request a login-token have already solved a CAPTCHA to get the
  # email — don't ask them to solve a second one (their previous token is now
  # burnt at Cloudflare). The per-email sessions throttle + 6-digit code
  # entropy make code-flow safe without a fresh CAPTCHA.
  def turnstile_ok?
    return true if pending_login_token&.useable?
    return true if usable_login_token_for_code
    TurnstileService.verify(params.dig(:user, :turnstile_token) || params[:turnstile_token],
                            remote_ip: request.remote_ip)
  end
end
