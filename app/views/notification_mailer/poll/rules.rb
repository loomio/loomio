# frozen_string_literal: true

class Views::NotificationMailer::Poll::Rules < Views::ApplicationMailer::Component

  def initialize(poll:)
    @poll = poll
  end

  def view_template
    return unless @poll.quorum_pct || @poll.results.any? { |r| r[:test_operator] }

    h3 { plain t('poll_common_action_panel.for_this_poll_type_to_be_valid', poll_type: t("poll_types.#{@poll.poll_type}")) }
    ul do
      if @poll.quorum_pct
        text = t(@poll.quorum_requirement_key, pct: @poll.quorum_pct)
        li { plain(@poll.participation_visible? ? "#{@poll.quorum_reached? ? '✓' : '✗'} #{text}" : text) }
      end
      @poll.results.select { |r| r['test_operator'] }.each do |option|
        text = t(option['test_requirement_key'], percent: option['test_percent'], name: option['name'])
        li { plain(@poll.results_available? ? "#{option['test_result'] ? '✓' : '✗'} #{text}" : text) }
      end
    end
  end
end
