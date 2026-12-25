# frozen_string_literal: true

class Views::NotificationMailer::Common::Avatar < Views::ApplicationMailer::Component
  def initialize(user:, size: 36, archive: false)
    @user = user
    @size = size
    @archive = archive
  end

  def view_template
    render Views::Shared::Avatar.new(user: @user, size: @size, archive: @archive)
  end
end
