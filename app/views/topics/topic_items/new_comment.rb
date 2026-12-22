# frozen_string_literal: true

class Views::Topics::TopicItems::NewComment < Views::Application::Component
  def initialize(item:, current_user:, links: nil)
    @item = item
    @current_user = current_user
    @links = links
  end

  def view_template
    comment = @item.itemable
    author = author_or_deactivated(comment.author)
    archive = @links&.archive? == true

    article(class: "new-comment", id: "comment-#{comment.id}") do
      div(class: "topic-item px-3 pb-1") do
        div(id: "sequence-#{@item.sequence_id}", class: "d-flex lmo-action-dock-wrapper", style: "margin-left: 0px;") do
          div(class: "topic-item__avatar mr-3 mt-0") do
            render Views::Shared::Avatar.new(user: author, archive: archive)
          end
          div(class: "layout topic-item__body column") do
            div(class: "layout align-center wrap") do
              h3(class: "topic-item__title text-body-2", id: "topic_item-#{@item.id}") do
                span do
                  strong do
                    if !archive && author.persisted?
                      a(href: user_url(author)) { plain author.name }
                    else
                      plain author.name
                    end
                  end
                end
                span do
                  span("aria-hidden": "true") { plain " ·" }
                end
                span(class: "text--secondary text-body-2") do
                  time_ago(comment.created_at, @current_user)
                end
              end
            end
            div(class: "default-slot") do
              div(class: "lmo-markdown-wrapper text-body-1 text--primary topic-item__body new-comment__body") do
                raw MarkdownService.render_rich_text(comment.body, comment.body_format)
              end
            end
          end
        end
      end
    end
  end
end
