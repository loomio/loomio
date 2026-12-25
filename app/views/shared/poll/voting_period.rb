# frozen_string_literal: true

class Views::Shared::Poll::VotingPeriod < Views::Shared::Component
  def initialize(poll:, recipient:, personal: false)
    @poll = poll
    @recipient = recipient
    @personal = personal
  end

  def view_template
    if @poll.scheduled?
      days = ((@poll.closing_at - @poll.opening_at) / 1.day).round
      p(class: "email-poll-meta") do
        plain t(
          "poll_mailer.common.voting_opens_and_closes",
          opens: format_date_for_humans(@poll.opening_at, @recipient.time_zone, @recipient.date_time_pref),
          closes: format_date_for_humans(@poll.closing_at, @recipient.time_zone, @recipient.date_time_pref),
          days: days
        )
      end
    elsif @poll.active?
      stance = @personal ? recipient_stance(@recipient, @poll) : nil
      key = stance && !stance.cast_at ? "poll_mailer.common.you_have_until" : "poll_mailer.common.voting_closes"
      p(class: "email-poll-meta") do
        plain t(key, when: format_date_for_humans(@poll.closing_at, @recipient.time_zone, @recipient.date_time_pref))
      end
    elsif @poll.closed? && @poll.opened_at
      days = ((@poll.closed_at - @poll.opened_at) / 1.day).round
      p(class: "email-poll-meta") do
        plain t(
          "poll_mailer.common.voting_opened_and_closed",
          opens: format_date_for_humans(@poll.opened_at, @recipient.time_zone, @recipient.date_time_pref),
          closes: format_date_for_humans(@poll.closed_at, @recipient.time_zone, @recipient.date_time_pref),
          days: days
        )
      end
    end
  end
end
