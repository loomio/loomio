# frozen_string_literal: true

module Views::Chatbot::Slack::Concerns
  private

  def render_slack_results(poll)
    return unless poll.opened? || poll.closed?

    if poll.results_visible?
      sd "**#{t(poll.closed_at ? :'poll_common.results' : :'poll_common.current_results')}**"
      md "\n"
      md "\n"

      if poll.poll_type == "meeting"
        render_meeting_table(poll)
      elsif poll.poll_type == "stv"
        render_stv_table(poll)
      else
        render_simple_table(poll)
      end

      md "\n"
    else
      sd "**#{t('poll_common_action_panel.results_hidden_until_closed')}**"
      md "\n"
    end

    slack_convert { render_uncast(poll) }
    md "\n"
  end
end
