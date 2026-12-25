# frozen_string_literal: true

class Views::NotificationMailer::Poll::Rules < Views::ApplicationMailer::Component
  def initialize(poll:)
    @poll = poll
  end

  def view_template
    render Views::Shared::Poll::Rules.new(poll: @poll)
  end
end
