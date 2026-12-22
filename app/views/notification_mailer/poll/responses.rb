# frozen_string_literal: true

class Views::NotificationMailer::Poll::Responses < Views::ApplicationMailer::Component

  def initialize(topic_item:, recipient:, for_export: false)
    @topic_item = topic_item
    @recipient = recipient
    @for_export = for_export
  end

  def view_template
    poll = @topic_item.itemable.poll

    if poll.results_visible_for?(@recipient, for_export: @for_export)
      div do
        if poll.anonymous?
          p { plain t(:"poll_common_action_panel.anonymous") }
        end
      end

      table(class: "email-layout-table", cellspacing: 0) do
        poll.stances.latest.with_reason.each do |stance|
          next unless stance.visible_reason.present?

          tr do
            td(valign: "top", style: "width: 36px; height: 36px") do
              render Views::Shared::Avatar.new(user: stance.participant)
            end
            td(class: "email-response-content") do
              table do
                tr do
                  td(valign: "top") do
                    strong { plain "#{stance.participant.name}:" }
                  end
                  td(valign: "top") do
                    render Views::NotificationMailer::Poll::StanceChoices.new(
                      poll: poll,
                      stance: stance,
                      recipient: @recipient
                    )
                  end
                end
              end
              div(class: "email-user-content") { raw TranslationService.formatted_text(stance, :reason, @recipient) }
            end
          end
        end
      end
    else
      p { plain t(poll.results_hidden_key) }
    end
  end
end
