# frozen_string_literal: true

class Api::V1::HelpAssistantController < Api::V1::RestfulController
  before_action :require_current_user, only: %i[messages report]

  def show
    signed_in = current_user&.is_logged_in? || false
    locale = (signed_in ? current_user.locale.presence : nil) || I18n.locale.to_s
    render json: {
      available: HelpAssistantService.available?,
      signed_in: signed_in,
      contact_enabled: AppConfig.app_features[:show_contact],
      locale: locale
    }
  end

  def messages
    unless HelpAssistantService.available?
      render json: { error: I18n.t("errors.help_assistant_unavailable", default: "Help Bot is currently unavailable") },
             status: :service_unavailable
      return
    end

    result = HelpAssistantService.ask(
      question: params[:question],
      history: history_param,
      locale: params[:locale].presence || current_user.locale.presence || I18n.locale.to_s,
      source: params[:source].presence || "help",
      actor: current_user
    )

    render json: {
      answer: result.answer,
      answer_html: result.answer_html,
      citations: result.citations.map { |c| { path: c.path, anchor: c.anchor, title: c.title, section_title: c.section_title, url: c.url } },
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
    HelpAssistantService.report_unsatisfactory(
      token: params[:report_token],
      actor: current_user,
      note: params[:note]
    )

    render json: { reported: true }
  rescue HelpAssistantService::InvalidReportToken => error
    render json: { error: error.message }, status: :unprocessable_entity
  rescue HelpAssistantService::RateLimited
    render json: { error: "Rate limit exceeded" }, status: :too_many_requests
  end

  private

  def history_param
    Array(params[:history]).filter_map do |entry|
      next unless entry.is_a?(ActionController::Parameters) || entry.is_a?(Hash)

      permitted = entry.is_a?(ActionController::Parameters) ? entry.permit(:role, :content).to_h : entry
      { role: permitted["role"] || permitted[:role], content: permitted["content"] || permitted[:content] }
    end
  end
end
