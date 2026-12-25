# frozen_string_literal: true

class Views::NotificationMailer::Poll::VotingPeriod < Views::ApplicationMailer::Component
  def initialize(poll:, recipient:)
    @poll = poll
    @recipient = recipient
  end

  def view_template
    render Views::Shared::Poll::VotingPeriod.new(poll: @poll, recipient: @recipient, personal: true)
  end
end
