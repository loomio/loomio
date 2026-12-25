# frozen_string_literal: true

class Views::Shared::Avatar < Views::Shared::Component
  def initialize(user:, size: 36, archive: false)
    @user = user
    @size = size
    @archive = archive
  end

  def view_template
    user = @user.presence || LoggedOutUser.new

    if @archive
      colors = AppConfig.theme[:brand_colors].slice(:yellow425, :blue400, :blue50, :grey100).values
      bg = colors[(user.id || 0) % colors.length]
      initials = user.respond_to?(:avatar_initials) ? user.avatar_initials.to_s : "AU"
      font_size = [(@size * 0.4).round, 10].max
      span(
        class: "email-avatar lmo-archive-avatar",
        title: user.name,
        aria_hidden: "true",
        style: "width: #{@size}px; height: #{@size}px; background-color: #{bg}; font-size: #{font_size}px;"
      ) { plain initials }
      return
    end

    avatar_url = if user.thumb_url
                   url = user.thumb_url
                   url.start_with?("/") ? "#{root_url.chomp('/')}#{url}" : url
                 else
                   user.avatar_initials_url(64)
                 end

    img(
      src: avatar_url,
      alt: user.name,
      class: "email-avatar",
      style: "width: #{@size}px; height: #{@size}px",
      width: @size,
      height: @size
    )
  end
end
