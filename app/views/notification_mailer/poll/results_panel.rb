# frozen_string_literal: true

class Views::NotificationMailer::Poll::ResultsPanel < Views::ApplicationMailer::Component
  def initialize(poll:, current_user:, for_export: false, archive: false)
    @poll = poll
    @current_user = current_user
    @for_export = for_export
    @archive = archive
  end

  def view_template
    render Views::Shared::Poll::ResultsPanel.new(
      poll: @poll,
      current_user: @current_user,
      for_export: @for_export,
      archive: @archive,
      email: !@archive
    )
  end
end
