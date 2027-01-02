# frozen_string_literal: true

class Api::V1::HelpAssistantController < Api::V1::RestfulController
  TURNSTILE_COOKIE_NAME = :help_assistant_verified
  TURNSTILE_COOKIE_TTL = 2.hours

  before_action :authorize_help_assistant!, only: %i[messages report]

  def show
    signed_in = signed_in_user?
    locale = (signed_in ? current_user.locale.presence : nil) || I18n.locale.to_s
    render json: {
      available: HelpAssistantService.available?,
      public_available: HelpAssistantService.public_available?,
      signed_in: signed_in,
      contact_enabled: AppConfig.app_features[:show_contact],
      turnstile_verified: signed_in || help_assistant_turnstile_verified?,
      locale: locale
    }
  end

  def messages
    unless HelpAssistantService.available?
      render json: { error: I18n.t("errors.help_assistant_unavailable", default: "Help Bot is currently unavailable") },
             status: :service_unavailable
      return
    end

    actor = signed_in_user? ? current_user : nil
    result = HelpAssistantService.ask(
      question: params[:question],
      history: history_param,
      locale: params[:locale].presence || actor&.locale.presence || I18n.locale.to_s,
      source: params[:source].presence || "help",
      conversation_id: params[:conversation_id],
      actor: actor,
      client_ip: request.remote_ip
    )

    render json: {
      answer: result.answer,
      answer_html: result.answer_html,
      citations: result.citations.map { |c| { path: c.path, anchor: c.anchor, title: c.title, section_title: c.section_title, url: c.url } },
      screenshots: result.screenshots.map do |s|
        {
          key: s.key,
          alt: s.alt,
          url: s.url,
          light_urls: s.light_urls,
          dark_urls: s.dark_urls,
          page_path: s.page_path,
          page_url: s.page_url
        }
      end,
      answered_from_docs: result.answered_from_docs,
      report_token: result.report_token
    }
  rescue HelpAssistantService::InvalidQuestion => error
    render json: { error: error.message }, status: :unprocessable_entity
  rescue HelpAssistantService::RateLimited
    render json: { error: I18n.t("errors.help_assistant_rate_limited", default: "You have reached the Help Bot limit. Please try again later.") },
           status: :too_many_requests
  rescue GeminiHelpClient::Error => error
    Sentry.capture_exception(error) if defined?(Sentry)
    render json: { error: I18n.t("errors.help_assistant_failed", default: "Could not get an answer right now. Please try again.") },
           status: :bad_gateway
  end

  def report
    actor = signed_in_user? ? current_user : nil
    HelpAssistantService.report_unsatisfactory(
      token: params[:report_token],
      actor: actor,
      client_ip: request.remote_ip,
      name: params[:name],
      email: params[:email],
      note: params[:note]
    )

    render json: { reported: true }
  rescue HelpAssistantService::InvalidReportToken, HelpAssistantService::InvalidReportContact => error
    render json: { error: error.message }, status: :unprocessable_entity
  rescue SpamRules::Denied
    render json: { error: I18n.t("errors.help_assistant_report_failed", default: "Could not send your enquiry right now.") },
           status: :unprocessable_entity
  rescue HelpAssistantService::RateLimited
    render json: { error: "Rate limit exceeded" }, status: :too_many_requests
  end

  private

  def signed_in_user?
    current_user&.is_logged_in? || false
  end

  def help_assistant_turnstile_verified?
    cookies.signed[TURNSTILE_COOKIE_NAME].present?
  end

  def authorize_help_assistant!
    return if signed_in_user?

    unless HelpAssistantService.public_available?
      return head :unauthorized
    end

    return unless TurnstileService.enabled?
    return if help_assistant_turnstile_verified?

    if TurnstileService.verify(params[:turnstile_token], remote_ip: request.remote_ip)
      cookies.signed[TURNSTILE_COOKIE_NAME] = {
        value: "1",
        expires: TURNSTILE_COOKIE_TTL.from_now,
        httponly: true,
        same_site: :lax,
        secure: request.ssl?
      }
    else
      render json: {
        error: I18n.t("errors.help_assistant_turnstile_required", default: "Please complete the verification check and try again."),
        turnstile_required: true
      }, status: :forbidden
    end
  end

  def history_param
    Array(params[:history]).filter_map do |entry|
      next unless entry.is_a?(ActionController::Parameters) || entry.is_a?(Hash)

      permitted = entry.is_a?(ActionController::Parameters) ? entry.permit(:role, :content).to_h : entry
      { role: permitted["role"] || permitted[:role], content: permitted["content"] || permitted[:content] }
    end
  end
end
