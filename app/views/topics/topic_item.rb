# frozen_string_literal: true

class Views::Topics::TopicItem < Views::Application::Component
  def initialize(item:, current_user:, topicable: nil, links: nil, export: false, for_export: false)
    @item = item
    @current_user = current_user
    @topicable = topicable
    @links = links
    @export = export
    @for_export = for_export
  end

  def view_template
    if @item.itemable.discarded?
      render Views::Topics::TopicItems::Removed.new(item: @item, current_user: @current_user)
    else
      case @item.kind
      when "new_comment"
        render Views::Topics::TopicItems::NewComment.new(item: @item, current_user: @current_user, links: @links)
      when "poll_created"
        render Views::Topics::TopicItems::PollCreated.new(
          item: @item,
          current_user: @current_user,
          show_title: @item.itemable != @topicable,
          links: @links,
          export: @export,
          for_export: @for_export
        )
      when "stance_created"
        render Views::Topics::TopicItems::StanceCreated.new(item: @item, current_user: @current_user, kind: :created, links: @links)
      when "stance_updated"
        render Views::Topics::TopicItems::StanceCreated.new(item: @item, current_user: @current_user, kind: :updated, links: @links)
      end
    end
  end
end
