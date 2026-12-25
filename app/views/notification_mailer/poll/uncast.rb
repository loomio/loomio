# frozen_string_literal: true

class Views::NotificationMailer::Poll::Uncast < Views::ApplicationMailer::Component
  def initialize(poll:)
    @poll = poll
  end

  def view_template
    render Views::Shared::Poll::Participation.new(poll: @poll)
  end
end
