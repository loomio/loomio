# frozen_string_literal: true

class Views::Shared::Component < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include PollHelper
  include FormattedDateHelper
  include Phlex::Rails::Helpers::T
  include EmailHelper
end
