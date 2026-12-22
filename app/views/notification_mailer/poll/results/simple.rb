# frozen_string_literal: true

class Views::NotificationMailer::Poll::Results::Simple < Views::ApplicationMailer::Component
  def initialize(poll:, recipient:, archive: false)
    @poll = poll
    @recipient = recipient
    @archive = archive
  end

  def view_template
    render Views::Shared::Poll::Results::Simple.new(
      poll: @poll,
      recipient: @recipient,
      archive: @archive,
      email: !@archive
    )
  end
end
