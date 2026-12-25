# frozen_string_literal: true

class Views::Shared::Poll::Rules < Views::Shared::Component
  def initialize(poll:)
    @poll = poll
  end

  def view_template
    results = @poll.results
    return unless @poll.quorum_pct || results.any? { |r| r[:test_operator] }

    h3 { plain t("poll_common_action_panel.for_this_poll_type_to_be_valid", poll_type: t("poll_types.#{@poll.poll_type}")) }
    ul do
      if @poll.quorum_pct
        text = t(@poll.quorum_requirement_key, pct: @poll.quorum_pct)
        li { plain(@poll.participation_visible? ? "#{@poll.quorum_reached? ? '✓' : '✗'} #{text}" : text) }
      end
      results.select { |r| r["test_operator"] }.each do |option|
        text = @poll.format_vote_share_requirement(option)
        li { plain(@poll.results_available? ? "#{option['test_result'] ? '✓' : '✗'} #{text}" : text) }
      end
    end
  end
end
