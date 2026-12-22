# frozen_string_literal: true

class Views::Shared::Poll::ResultsPanel < Views::Shared::Component
  def initialize(poll:, current_user:, for_export: false, archive: false, email: false)
    @poll = poll
    @current_user = current_user
    @for_export = for_export
    @archive = archive
    @email = email
  end

  def view_template
    return unless @poll.opened? || @poll.closed?

    if @poll.has_options && (@poll.anonymous? || @poll.vote_count_cast > 0 || @poll.closed_at)
      div do
        if @poll.results_visible_for?(@current_user, for_export: @for_export)
          h3 { plain t(@poll.closed_at ? :"poll_common.results" : :"poll_common.current_results") }
          case @poll.poll_type
          when "meeting"
            render Views::Shared::Poll::Results::Meeting.new(poll: @poll, recipient: @current_user, archive: @archive)
          when "stv"
            render Views::Shared::Poll::Results::Stv.new(poll: @poll, recipient: @current_user)
          else
            render Views::Shared::Poll::Results::Simple.new(poll: @poll, recipient: @current_user, archive: @archive, email: @email)
          end
        else
          h3 { plain t(@poll.results_hidden_key) }
        end
      end
    end

    render Views::Shared::Poll::Participation.new(poll: @poll)
  end
end
