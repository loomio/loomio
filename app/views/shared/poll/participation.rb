# frozen_string_literal: true

class Views::Shared::Poll::Participation < Views::Shared::Component
  def initialize(poll:)
    @poll = poll
  end

  def view_template
    return unless @poll.participation_visible?

    p(class: "email-poll-meta") do
      plain t(
        @poll.participation_key,
        num: @poll.vote_count_cast,
        total: @poll.vote_count_eligible,
        pct: @poll.participation_pct
      )
    end
  end
end
