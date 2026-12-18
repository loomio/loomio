module MarkdownService
  MARKDOWN_PUNCTUATION = Regexp.union("\\", "`", "*", "_", "[", "]", "{", "}", "(", ")", "#", "+", "-", ".", "!", "|", "<", ">", "~")

  MARKDOWN_OPTIONS = [
    no_intra_emphasis:    true,
    tables:               true,
    fenced_code_blocks:   true,
    autolink:             true,
    strikethrough:        true,
    space_after_headers:  true,
    superscript:          true,
    underline:            true
  ].freeze

  TASK_CHECKED_MARKER = "LOOMIOTASKCHECKEDMARKER"
  TASK_UNCHECKED_MARKER = "LOOMIOTASKUNCHECKEDMARKER"
  TASK_DISMISSED_MARKER = "LOOMIOTASKDISMISSEDMARKER"

  def self.render_markdown(text, format = 'md')
    text = text.to_s.dup
    text.gsub!('](/rails/active_storage', ']('+lmo_asset_host+'/rails/active_storage')
    text.gsub!('"/rails/active_storage', '"'+lmo_asset_host+'/rails/active_storage')

    if format == "md"
      text
    else
      html = mark_task_items_for_markdown(text)
      ReverseMarkdown.convert(html)
        .gsub("#{TASK_CHECKED_MARKER} ", '[x] ')
        .gsub(TASK_CHECKED_MARKER, '[x] ')
        .gsub("#{TASK_DISMISSED_MARKER} ", '[-] ')
        .gsub(TASK_DISMISSED_MARKER, '[-] ')
        .gsub("#{TASK_UNCHECKED_MARKER} ", '[ ] ')
        .gsub(TASK_UNCHECKED_MARKER, '[ ] ')
    end
  end

  # Keep a user-controlled inline label as text when it is inserted into a
  # larger Markdown document. Newlines are collapsed so the value cannot start
  # a new block, and Markdown punctuation loses its markup meaning.
  def self.escape_inline(text)
    text.to_s.gsub(/\r\n?|\n/, " ").gsub(MARKDOWN_PUNCTUATION) { |character| "\\#{character}" }
  end

  def self.render_html(text)
    return '' if text.nil?
    renderer = LoomioMarkdown.new(filter_html: true, hard_wrap: true, link_attributes: {rel: "nofollow ugc noreferrer noopener", target: :_blank})
    html = Redcarpet::Markdown.new(renderer, *MARKDOWN_OPTIONS).render(text)
    convert_markdown_task_items(html)
  end

  def self.render_html_with_mentions(text, users:, format: "md")
    html = format.to_s == "html" ? text.to_s : render_html(text.to_s)
    return html unless html.include?("@")

    lookup = Array(users).each_with_object({}) do |user, map|
      next if user.username.blank?

      map[user.username.downcase] = user
    end
    return html if lookup.empty?

    frag = Nokogiri::HTML5::DocumentFragment.parse(html)

    frag.css("code").each do |code|
      next if code.ancestors("pre, a").any?

      match = code.text.match(/\A@([a-z0-9_]+(?:-[a-z0-9_]+)*)\z/i)
      next unless match

      user = lookup[match[1].downcase]
      next unless user

      code.replace(build_mention_node(frag.document, user))
    end

    mention_pattern = /(?<![\p{L}\p{N}_])@([a-z0-9_]+(?:-[a-z0-9_]+)*)/i
    frag.xpath(".//text()").each do |text_node|
      content = text_node.text
      next unless content.include?("@")
      next if text_node.ancestors("code, pre, a, script, style").any?
      next if text_node.ancestors("span").any? { |span| span["data-mention-id"].present? }
      next unless content.match?(mention_pattern)

      replacement = Nokogiri::XML::NodeSet.new(frag.document)
      pos = 0
      matched_any = false
      content.scan(mention_pattern) do
        match = Regexp.last_match
        user = lookup[match[1].downcase]
        next unless user

        matched_any = true
        replacement << Nokogiri::XML::Text.new(content[pos...match.begin(0)], frag.document) if match.begin(0) > pos
        replacement << build_mention_node(frag.document, user)
        pos = match.end(0)
      end
      next unless matched_any

      replacement << Nokogiri::XML::Text.new(content[pos..], frag.document) if pos < content.length
      text_node.replace(replacement)
    end

    frag.to_s
  end

  def self.build_mention_node(document, user)
    span = Nokogiri::XML::Node.new("span", document)
    span["class"] = "mention"
    span["data-mention-id"] = user.username
    span.content = "@#{user.name}"
    span
  end
  private_class_method :build_mention_node

  def self.render_rich_text(text, format = "md")
    return "".html_safe unless text
    text = text.to_s.dup
    text.gsub!('](/rails/active_storage', ']('+lmo_asset_host+'/rails/active_storage')
    text.gsub!('"/rails/active_storage', '"'+lmo_asset_host+'/rails/active_storage')
    if format == "md"
      replace_checkboxes(MarkdownService.render_html(text))
    else
      replace_audios(replace_videos(replace_checkboxes(replace_iframes(text))))
    end.html_safe
  end

  # stripped of any user generated html
  # newlines converted to brs
  # Readable plain text for link previews and structured data: no headings,
  # paragraphs kept apart, whitespace collapsed, cut at a word boundary.
  def self.render_excerpt(text, format = 'md', length: 200)
    return "" if text.blank?
    html = format == 'md' ? render_html(text) : text.to_s
    fragment = Nokogiri::HTML5.fragment(html)
    fragment.css('h1, h2, h3, h4, h5, h6, script, style').remove
    fragment.css('p, div, li, br, blockquote, pre, tr, hr').each do |node|
      node.add_previous_sibling(' ')
      node.add_next_sibling(' ')
    end
    fragment.text.squish.truncate(length, separator: ' ')
  end

  def self.render_plain_text(text, format = 'md')
    return "".html_safe unless text
    ActionController::Base.helpers.strip_tags(render_rich_text(text, format)).gsub(/(?:\n\r?|\r\n?)/, '<br>').html_safe
  end

  def self.replace_videos(str)
    doc = Nokogiri::HTML5::DocumentFragment.parse(str)
    doc.search("video[src]").each do |node|
      paragraph = Nokogiri::XML::Node.new('p', doc.document)
      link = Nokogiri::XML::Node.new('a', doc.document)
      image = Nokogiri::XML::Node.new('img', doc.document)
      link['href'] = node['src']
      image['src'] = node['poster'].to_s
      link.add_child(image)
      link.add_child(Nokogiri::XML::Node.new('br', doc.document))
      link.add_child(Nokogiri::XML::Text.new(I18n.t('record_modal.watch_video'), doc.document))
      paragraph.add_child(link)
      node.replace(paragraph)
    end
    doc.to_s
  end

  def self.replace_audios(str)
    doc = Nokogiri::HTML5::DocumentFragment.parse(str)
    doc.search("audio[src]").each do |node|
      paragraph = Nokogiri::XML::Node.new('p', doc.document)
      link = Nokogiri::XML::Node.new('a', doc.document)
      link['href'] = node['src']
      link.add_child(Nokogiri::XML::Text.new(I18n.t('record_modal.listen_to_audio'), doc.document))
      paragraph.add_child(link)
      node.replace(paragraph)
    end
    doc.to_s
  end

  def self.replace_iframes(str)
    doc = Nokogiri::HTML5::DocumentFragment.parse(str)
    doc.search("iframe[src]").each do |node|
      link = Nokogiri::XML::Node.new('a', doc.document)
      if (id = youtube_video_id(node['src']))
        link['href'] = "https://www.youtube.com/watch?v=#{id}"
        image = Nokogiri::XML::Node.new('img', doc.document)
        image['src'] = "https://i.ytimg.com/vi/#{id}/hqdefault.jpg"
        image['alt'] = I18n.t('record_modal.watch_video')
        link.add_child(image)
      else
        link['href'] = node['src']
        link.add_child(Nokogiri::XML::Text.new(node['src'], doc.document))
      end
      node.replace(link)
    end
    doc.to_s
  end

  # YouTube thumbnails are determined by the video ID; rendering needs no
  # metadata request. Exact hosts and IDs keep arbitrary URLs out of previews.
  def self.youtube_video_id(url)
    uri = URI.parse(url)
    return unless uri.scheme.nil? || %w[http https].include?(uri.scheme)

    id = case uri.host&.downcase
    when 'youtu.be', 'www.youtu.be'
      uri.path.delete_prefix('/').delete_suffix('/')
    when 'youtube.com', 'www.youtube.com', 'm.youtube.com', 'youtube-nocookie.com', 'www.youtube-nocookie.com'
      if uri.path == '/watch'
        URI.decode_www_form(uri.query.to_s).to_h['v']
      else
        uri.path[%r{\A/(?:embed|shorts|live|v)/([^/]+)/?\z}, 1]
      end
    end
    id if /\A[a-zA-Z0-9_-]{11}\z/.match?(id.to_s)
  rescue URI::InvalidURIError, ArgumentError
    nil
  end
  private_class_method :youtube_video_id

  def self.replace_checkboxes(str)
    frag = Nokogiri::HTML::DocumentFragment.parse(str)
    frag.css('li[data-type="taskItem"]').each do |node|
      if node['data-dismissed'] == 'true'
        node.prepend_child '<span class="email-checkbox">⊘ </span>'
      elsif node['data-checked'] == 'true'
        node.prepend_child '<span class="email-checkbox">☑ </span>'
      else
        node.prepend_child '<span class="email-checkbox">☐ </span>'
      end
    end
    frag.to_s
  end

  def self.mark_task_items_for_markdown(html)
    return html unless html.include?('taskItem')

    frag = Nokogiri::HTML::DocumentFragment.parse(html)
    frag.css('li[data-type="taskItem"]').each do |node|
      marker = if node['data-dismissed'] == 'true'
        "#{TASK_DISMISSED_MARKER} "
      elsif node['data-checked'] == 'true'
        "#{TASK_CHECKED_MARKER} "
      else
        "#{TASK_UNCHECKED_MARKER} "
      end
      target = node.at_css('p') || node
      target.prepend_child(Nokogiri::XML::Text.new(marker, frag.document))
    end
    frag.to_s
  end
  private_class_method :mark_task_items_for_markdown

  def self.convert_markdown_task_items(html)
    return html unless html.include?('[')

    frag = Nokogiri::HTML::DocumentFragment.parse(html)
    frag.css('ul > li').each do |li|
      first_text = li.xpath('.//text()').find { |t| !t.text.strip.empty? }
      next unless first_text

      match = first_text.text.match(/\A(\s*)\[([ xX\-~])\]\s+/)
      next unless match

      first_text.content = "#{match[1]}#{first_text.text[match[0].length..]}"
      li['data-type'] = 'taskItem'
      marker = match[2]
      if marker == '-' || marker == '~'
        li['data-checked'] = 'false'
        li['data-dismissed'] = 'true'
      else
        li['data-checked'] = marker.downcase == 'x' ? 'true' : 'false'
      end
      li.parent['data-type'] = 'taskList' if li.parent&.name == 'ul'
    end
    frag.to_s
  end
  private_class_method :convert_markdown_task_items
end
