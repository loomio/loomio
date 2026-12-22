# frozen_string_literal: true

class Views::Topics::TopicItems::StanceCreated < Views::Application::Component
  def initialize(item:, current_user:, kind: :created, links: nil)
    @item = item
    @current_user = current_user
    @kind = kind
    @links = links
  end

  def view_template
    stance = @item.itemable
    poll = stance.poll
    voter = author_or_deactivated(stance.participant)
    archive = @links&.archive? == true

    article(class: "stance-created#{' mt-2' if @kind == :created}", id: "sequence-#{@item.sequence_id}") do
      div(class: "topic-item #{@kind == :created ? 'pl-2' : 'px-3'} pb-1") do
        div(class: "#{@kind == :created ? 'v-layout' : 'layout'} lmo-action-dock-wrapper ml-5") do
          div(class: "topic-item__avatar mr-3 mt-0") do
            render Views::Shared::Avatar.new(user: voter, size: 24, archive: archive)
          end
          div(class: "#{@kind == :updated ? 'layout ' : ''}topic-item__body#{' column' if @kind == :updated}") do
            if stance.revoked_at
              plain t("poll_common_votes_panel.vote_removed")
            else
              render Views::Topics::StanceBody.new(stance: stance, voter: voter, poll: poll, current_user: @current_user, links: @links)
            end
          end
        end
      end
    end
  end
end
