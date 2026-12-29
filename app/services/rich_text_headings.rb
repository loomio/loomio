# Shared heading extractor for rich-text bodies (HTML and Markdown).
# Used by both the Jump-to sidebar (max_level: 3) and @-mention thread/group
# target pickers (max_level: 6) so anchor IDs and bold-line fallback headings
# stay identical across Rails and Vue (extract_headings.mjs).
module RichTextHeadings
  BOLD_HEADING_MAX_LENGTH = 80
  BOLD_HEADING_DISALLOWED_SELECTOR = 'a, img, br, input, table'.freeze
  HTML_CANDIDATE_PATTERN = /<h[1-6]\b|<strong\b|<b\b/i.freeze
  MD_CANDIDATE_PATTERN = /(?:^\s*#|\*\*|__|^[ \t]*[=-]{2,}[ \t]*$|<h[1-6]\b|<strong\b|<b\b)/im.freeze

  TOPIC_ITEM_HEADING_KINDS = %w[new_comment poll_created outcome_created].freeze

  module_function

  def extract(raw_body, format = 'html', max_level: 6)
    return [] if raw_body.blank? || format == 'none'

    raw_text = raw_body.to_s
    pattern = format == 'md' ? MD_CANDIDATE_PATTERN : HTML_CANDIDATE_PATTERN
    return [] unless raw_text.match?(pattern)

    html = format == 'md' ? MarkdownService.render_html(raw_text) : raw_text
    fragment = Nokogiri::HTML::DocumentFragment.parse(html)
    real_nodes = fragment.css('h1, h2, h3, h4, h5, h6').select do |node|
      node.name[1].to_i <= max_level && node.text.squish.present?
    end

    candidates = if real_nodes.any?
      real_nodes
    elsif max_level >= 3
      fragment.children.select { |node| bold_line_heading?(node, fragment) }
    else
      []
    end

    seen_ids = {}
    entries = candidates.filter_map do |node|
      level = node.name == 'p' ? 3 : node.name[1].to_i
      text = node.text.squish
      next if text.blank?

      anchor_id = node['id'].presence || text[0, 60].strip.parameterize
      next if anchor_id.blank? || seen_ids[anchor_id]

      seen_ids[anchor_id] = true
      { id: anchor_id, text: text, level: level }
    end

    return [] if entries.empty?

    min_level = entries.map { |entry| entry[:level] }.min
    entries.each { |entry| entry[:depth] = entry[:level] - min_level }
  end

  def for_topic_items(topic, max_level: 6, exclude_unpinned: false)
    items = topic.items
      .where(kind: TOPIC_ITEM_HEADING_KINDS)
      .where('sequence_id > 0')
    items = items.where(unpinned_at: nil) if exclude_unpinned
    items = items.order(:position_key, :id).includes(:itemable, user: :uploaded_avatar_attachment)

    items.filter_map do |item|
      itemable = item.itemable
      next if itemable.nil?
      next if itemable.respond_to?(:discarded?) && itemable.discarded?
      next if itemable.is_a?(Comment) && itemable.parent.is_a?(Poll) && itemable.parent.discarded?

      raw_body, format = rich_text_for(itemable)
      headings = extract(raw_body, format, max_level: max_level)
      next if headings.empty?

      { topic_item: item, itemable: itemable, headings: headings }
    end
  end

  def rich_text_for(itemable)
    case itemable
    when Discussion then [itemable.description, itemable.description_format]
    when Poll then [itemable.details, itemable.details_format]
    when Comment then [itemable.body, itemable.body_format]
    when Outcome then [itemable.statement, itemable.statement_format]
    else [nil, 'none']
    end
  end

  def heading_or_excerpt(raw, format = 'html', length: 70)
    return '' if raw.blank?

    html = format == 'md' ? MarkdownService.render_html(raw) : raw.to_s
    fragment = Nokogiri::HTML5.fragment(html)
    fragment.css('script, style').remove

    if (heading = fragment.css('h1, h2, h3').find { |node| node.text.squish.present? })
      return heading.text.squish.truncate(length, separator: ' ')
    end
    if (bold_heading = fragment.children.find { |node| bold_line_heading?(node, fragment) })
      return bold_heading.text.squish.truncate(length, separator: ' ')
    end

    fragment.css('h4, h5, h6, p, div, li, br, blockquote, pre, tr, hr').each do |node|
      node.add_previous_sibling(' ')
      node.add_next_sibling(' ')
    end
    fragment.text.squish.truncate(length, separator: ' ')
  end

  def standalone_bold_paragraph?(node, root)
    return false unless node&.name == 'p' && node.parent == root
    return false if node.at_css(BOLD_HEADING_DISALLOWED_SELECTOR)

    meaningful = node.children.reject { |child| child.text? && child.text.strip.empty? }
    return false if meaningful.empty?
    return false unless meaningful.all? { |child| child.element? && %w[strong b].include?(child.name) }

    text = node.text.squish
    return false if text.blank? || text.length > BOLD_HEADING_MAX_LENGTH
    return false unless text.match?(/[\p{L}\p{N}]/)
    return false if text.match?(/[.!]\z/)

    true
  end

  def bold_line_heading?(node, root)
    return false unless standalone_bold_paragraph?(node, root)

    prev_node = node.previous_element
    return false if prev_node && standalone_bold_paragraph?(prev_node, root)

    next_node = node.next_element
    return false if next_node.nil?
    return false if standalone_bold_paragraph?(next_node, root)

    true
  end
end
