# frozen_string_literal: true

class Views::NotificationMailer::Poll::Results::Stv < Views::ApplicationMailer::Component
  def initialize(poll:, recipient:)
    @poll = poll
    @recipient = recipient
  end

  def view_template
    render Views::Shared::Poll::Results::Stv.new(poll: @poll, recipient: @recipient)
  end
end
