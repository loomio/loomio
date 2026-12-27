# frozen_string_literal: true

require "erb"

class PieChartSvg
  SIZE = 512

  Svg = Struct.new(:content) do
    def render
      content
    end
    alias_method :to_s, :render
  end

  def self.from_primitives(scores, colors)
    total = scores.sum
    slices = scores.each_with_index.map do |value, index|
      percent = total.zero? ? 0.0 : (value.to_f / total) * 100
      { value: percent, color: colors[index] }
    end
    draw(slices)
  end

  def self.from_poll(poll)
    draw(pie_slices(poll))
  end

  def self.arc_path(start_angle, end_angle)
    radius = SIZE / 2
    rad = Math::PI / 180
    x1 = radius + (radius * Math.cos(-start_angle * rad))
    x2 = radius + (radius * Math.cos(-end_angle * rad))
    y1 = radius + (radius * Math.sin(-start_angle * rad))
    y2 = radius + (radius * Math.sin(-end_angle * rad))
    large_arc = (end_angle - start_angle) > 180 ? 1 : 0
    [ "M", radius, radius, "L", x1, y1, "A", radius, radius, 0, large_arc, 0, x2, y2, "z" ].join(" ")
  end

  def self.pie_slices(poll)
    results = PollService.calculate_results(poll, poll.poll_options)
    results.filter { |r| r[poll.chart_column] }.map do |r|
      { value: r[poll.chart_column], color: r[:color] }
    end
  end

  def self.draw(slices)
    positive = slices.select { |slice| slice[:value] > 0 }
    radius = SIZE / 2

    elements = case positive.length
    when 0
      [ %(<circle cx="#{radius}" cy="#{radius}" r="#{radius}" fill="grey" />) ]
    when 1
      color = ERB::Util.html_escape(positive.first[:color])
      [ %(<circle cx="#{radius}" cy="#{radius}" r="#{radius}" fill="#{color}" />) ]
    else
      start = 90
      slices.map do |slice|
        angle = (360 * slice[:value]) / 100
        path = arc_path(start, start + angle)
        color = ERB::Util.html_escape(slice[:color])
        start += angle
        %(<path d="#{path}" stroke-width="0" fill="#{color}" />)
      end
    end

    Svg.new(
      %(<svg width="#{SIZE}" height="#{SIZE}" xmlns="http://www.w3.org/2000/svg">\n#{elements.join("\n")}\n</svg>\n)
    )
  end
end
