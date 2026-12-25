# frozen_string_literal: true

class Views::Shared::Poll::Results::Meeting < Views::Shared::Component
  def initialize(poll:, recipient:, archive: false)
    @poll = poll
    @recipient = recipient
    @archive = archive
  end

  def view_template
    voters = @poll.anonymous? ? [] : @poll.voters_cast.to_a

    table(class: "email-meeting-chart", cellspacing: 0) do
      thead do
        tr do
          td { plain @recipient.time_zone }
          td { plain t(:"poll_common.votes") }
          voters.each do |user|
            td { render Views::Shared::Avatar.new(user: user, size: 24, archive: @archive) }
          end
        end
      end
      tbody do
        @poll.poll_options.each do |poll_option|
          tr do
            td(class: "email-meeting-chart-time") do
              pre { plain option_name(poll_option.name, @poll.poll_option_name_format, @recipient.time_zone, @recipient.date_time_pref) }
            end
            td(class: "email-table-center") do
              strong { plain((poll_option.total_score.to_f / 2).to_s.sub(/\.0\z/, "")) }
            end
            voters.each do |user|
              td do
                score = poll_option.scores_by_voter.fetch(user.id.to_s, 0)
                class_for_score = case score
                                  when 2 then "email-meeting-chart-cell--yes"
                                  when 1 then "email-meeting-chart-cell--maybe"
                                  end
                classes = ["email-meeting-chart-cell", class_for_score].compact.join(" ")
                div(class: classes) do
                  span { raw "&nbsp;".html_safe }
                end
              end
            end
          end
        end
      end
    end
  end
end
