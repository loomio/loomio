class Api::V1::MentionsController < ApplicationController
  # return mentionables to the client

  def index
    mentionables = []
    load_and_authorize(:topic, :members_autocomplete, optional: true)
    load_and_authorize(:group, :members_autocomplete, optional: true)
    group = context_group
    group_id = group&.id

    if group_id
      Group
        .enabled
        .where(id: group_id)
        .where.not(handle: nil)
        .mention_search(params_query)
        .order("parent_id nulls first, name").limit(10)
        .each do |group|
        mentionables << group_mention(group) if current_user.can?(:notify, group)
      end
    end

    mentionable_users_ordered.each do |user|
      mentionables << user_mention(user)
    end

    org_group_ids = group ? Group.enabled.where(id: group.parent_or_self.id_and_subgroup_ids).pluck(:id) : []

    mentionable_topics(group, org_group_ids).each do |topic|
      mentionables << topic_mention(topic, group_id)
    end

    mentionable_group_links(group, org_group_ids).each do |linked_group|
      mentionables << group_link_mention(linked_group, group_id)
    end

    render json: mentionables, root: false
  end

  def count
    load_and_authorize(:topic, :members_autocomplete, optional: true)
    load_and_authorize(:group, :members_autocomplete, optional: true)
    mentionable = load_and_authorize_mentionable
    group_id = @topic&.group_id || @group&.id

    user_ids = mentionable_users
      .verified
      .where(username: params_handles)
      .pluck(:id)

    group_ids = Group
      .enabled
      .where(id: group_id, handle: params_handles)
      .select { |group| current_user.can?(:notify, group) }
      .map(&:id)

    if mentionable && (@topic.nil? || mentionable.topic&.id == @topic.id)
      user_ids -= mentionable.already_mentioned_user_ids
      group_ids -= mentionable.already_mentioned_group_ids
    end

    group_user_ids = Membership
      .active
      .accepted
      .where(group_id: group_ids)
      .where.not(user_id: current_user.id)
      .pluck(:user_id)

    count = User.active.where(id: user_ids.concat(group_user_ids).uniq).count
    render json: { count: }
  end

  def thread_targets
    authenticate_user!
    return if performed?

    target_topic = Topic.find(params.require(:target_topic_id))
    current_user.ability.authorize!(:show, target_topic)
    topicable = target_topic.topicable
    return render json: [], root: false if topicable.nil? || topicable.discarded?

    headings = extract_topic_headings(topicable)
    polls_and_pinned = extract_topic_polls_and_pinned(target_topic)
    covered_sequence_ids = polls_and_pinned.filter_map { |row| row[:sequence_id] }
    comments = extract_topic_comments(target_topic, excluded_sequence_ids: covered_sequence_ids)

    render json: headings + polls_and_pinned + comments, root: false
  end

  def group_targets
    authenticate_user!
    return if performed?

    target_group = Group.enabled.find(params.require(:target_group_id))
    current_user.ability.authorize!(:show, target_group)

    headings = extract_rich_text_headings(
      target_group.description,
      target_group.description_format,
      group_link_url(target_group)
    )
    render json: headings, root: false
  end

  private

  MENTIONABLE_PARAMS = %i[comment discussion poll outcome stance].freeze

  def load_and_authorize_mentionable
    MENTIONABLE_PARAMS.each do |name|
      next unless params[:"#{name}_id"].present? || params[:"#{name}_key"].present?
      return load_and_authorize(name, :show)
    end
    nil
  end

  def params_query
    String(params[:q]).strip.delete("\u0000")
  end

  def params_handles
    String(params[:handles_cmr])
      .split(",")
      .map { |handle| handle.strip.delete("\u0000") }
      .reject(&:blank?)
      .uniq
      .first(100)
  end

  def mentionable_users
    return @topic.members if @topic
    return @group.members if @group

    User.none
  end

  def mentionable_users_ordered
    users = mentionable_users.mention_search(params_query).with_attached_uploaded_avatar
    users = users.where.not(id: current_user.id) if params_query.blank?
    return users.limit(50).to_a unless @topic

    user_ids_recent = @topic.items
      .where.not(user_id: nil)
      .group(:user_id)
      .order(Arel.sql("MAX(sequence_id) DESC"))
      .limit(50)
      .pluck(:user_id)
    users_recent_by_id = users.where(id: user_ids_recent).index_by(&:id)
    users_ordered = user_ids_recent.filter_map { |id| users_recent_by_id[id] }
    users_remaining_count = 50 - users_ordered.length
    return users_ordered unless users_remaining_count.positive?

    users_ordered.concat(
      users.where.not(id: users_ordered.map(&:id)).limit(users_remaining_count)
    )
  end

  def context_group
    return @topic.group if @topic&.group_id.present?
    return @group if @group

    nil
  end

  # Restrict linkable groups to enabled groups in the same organization that
  # current_user can view so private subgroups are never leaked. Filtered in
  # SQL (matching Ability::Group :show) to avoid per-group membership queries.
  def mentionable_group_links(group, org_group_ids)
    return [] if group.nil? || org_group_ids.empty?

    member_group_ids = current_user.group_ids
    scope = Group.enabled
      .where(id: org_group_ids)
      .includes(:parent)
      .with_attached_logo
    scope = if member_group_ids.any?
      scope.where(
        "groups.is_visible_to_public = TRUE OR groups.id IN (:ids) OR (groups.is_visible_to_parent_members = TRUE AND groups.parent_id IN (:ids))",
        ids: member_group_ids
      )
    else
      scope.where(is_visible_to_public: true)
    end
    current_group_order = Group.sanitize_sql_array(["CASE WHEN groups.id = ? THEN 0 ELSE 1 END", group.id])

    if params_query.present?
      escaped_query = ActiveRecord::Base.sanitize_sql_like(params_query)
      scope = scope
        .where("groups.name ILIKE :contains OR groups.full_name ILIKE :contains", contains: "%#{escaped_query}%")
        .order(
          Arel.sql(Group.sanitize_sql_array([
            "CASE WHEN groups.name ILIKE ? THEN 0 WHEN groups.name ILIKE ? THEN 1 ELSE 2 END",
            "#{escaped_query}%",
            "% #{escaped_query}%"
          ])),
          Arel.sql(current_group_order),
          Arel.sql("groups.parent_id NULLS FIRST"),
          :name
        )
    else
      scope = scope.order(
        Arel.sql(current_group_order),
        Arel.sql("groups.parent_id NULLS FIRST"),
        :name
      )
    end

    scope.limit(15).to_a
  end

  # Restrict thread mentions to enabled groups in the same organization and
  # filter through TopicQuery.visible_to so guests and subgroup members never
  # see private threads they cannot access. Direct threads only include
  # themselves so users can link to headings and items within the thread.
  def mentionable_topics(group, org_group_ids)
    unless group
      return current_topic_only_mention
    end

    return [] if org_group_ids.empty?

    topics = TopicQuery.visible_to(user: current_user, group_ids: org_group_ids)
      .joins("LEFT OUTER JOIN discussions ON discussions.id = topics.topicable_id AND topics.topicable_type = 'Discussion' AND discussions.discarded_at IS NULL")
      .joins("LEFT OUTER JOIN polls ON polls.id = topics.topicable_id AND topics.topicable_type = 'Poll' AND polls.discarded_at IS NULL")
      .where("discussions.id IS NOT NULL OR polls.id IS NOT NULL")
      .includes(:group)

    title_sql = "COALESCE(discussions.title, polls.title)"
    current_topic_order = @topic ? Topic.sanitize_sql_array(["CASE WHEN topics.id = ? THEN 0 ELSE 1 END", @topic.id]) : "1"
    current_group_order = Topic.sanitize_sql_array(["CASE WHEN topics.group_id = ? THEN 0 ELSE 1 END", group.id])

    if params_query.present?
      escaped_query = ActiveRecord::Base.sanitize_sql_like(params_query)
      topics = topics
        .where("#{title_sql} ILIKE :contains", contains: "%#{escaped_query}%")
        .order(
          Arel.sql(Topic.sanitize_sql_array([
            "CASE WHEN #{title_sql} ILIKE ? THEN 0 WHEN #{title_sql} ILIKE ? THEN 1 ELSE 2 END",
            "#{escaped_query}%",
            "% #{escaped_query}%"
          ])),
          Arel.sql(current_topic_order),
          Arel.sql(current_group_order),
          Arel.sql("topics.last_activity_at DESC NULLS LAST"),
          id: :desc
        )
    else
      topics = topics.order(
        Arel.sql(current_topic_order),
        Arel.sql(current_group_order),
        Arel.sql("topics.last_activity_at DESC NULLS LAST"),
        id: :desc
      )
    end

    topics.limit(20).to_a
  end

  def current_topic_only_mention
    return [] unless @topic

    topicable = @topic.topicable
    return [] if topicable.nil? || topicable.discarded?
    return [@topic] if params_query.blank?

    topicable.title.to_s.downcase.include?(params_query.downcase) ? [@topic] : []
  end

  BOLD_HEADING_MAX_LENGTH = 80
  BOLD_HEADING_DISALLOWED_SELECTOR = 'a, img, br, input, table'.freeze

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

  def extract_topic_headings(topicable)
    raw_body = topicable.is_a?(Discussion) ? topicable.description : topicable.details
    format = topicable.is_a?(Discussion) ? topicable.description_format : topicable.details_format
    extract_rich_text_headings(raw_body, format, topic_mention_url(topicable))
  end

  def extract_rich_text_headings(raw_body, format, base_url)
    return [] if raw_body.blank?

    html = format == 'md' ? MarkdownService.render_html(raw_body) : raw_body.to_s
    seen_ids = {}
    q_down = params_query.downcase
    fragment = Nokogiri::HTML::DocumentFragment.parse(html)
    real_nodes = fragment.css('h1, h2, h3, h4, h5, h6').select { |node| node.text.squish.present? }
    candidates = if real_nodes.any?
      real_nodes
    else
      fragment.children.select { |node| bold_line_heading?(node, fragment) }
    end

    candidates.filter_map do |node|
      level = node.name == 'p' ? 3 : node.name[1].to_i
      text = node.text.squish
      next if text.blank?

      anchor_id = node['id'].presence || text[0, 60].strip.parameterize
      next if anchor_id.blank? || seen_ids[anchor_id]

      seen_ids[anchor_id] = true
      next if q_down.present? && !text.downcase.include?(q_down)

      {
        type: 'heading',
        id: anchor_id,
        level: level,
        name: text.truncate(120),
        url: "#{base_url}##{anchor_id}"
      }
    end
  end

  def extract_topic_polls_and_pinned(target_topic)
    q_down = params_query.downcase

    target_topic.items
      .where("kind = 'poll_created' OR pinned = TRUE")
      .order(:sequence_id)
      .includes(:itemable, :user)
      .filter_map do |item|
        itemable = item.itemable
        next if itemable.nil?
        next if itemable.respond_to?(:discarded?) && itemable.discarded?

        if item.kind == 'poll_created' && itemable.is_a?(Poll)
          title = itemable.title.to_s.squish
          next if title.blank? || (q_down.present? && !title.downcase.include?(q_down))

          {
            type: 'poll',
            id: item.id,
            sequence_id: item.sequence_id,
            name: title.truncate(120),
            url: topic_item_target_url(target_topic, item.sequence_id)
          }
        elsif item.pinned?
          next if itemable.is_a?(Stance) && !itemable.poll.results_available?

          title = custom_pinned_title(item) ||
            pinned_item_fallback_title(itemable).presence ||
            item.pinned_title.to_s.squish.presence ||
            item.user&.name.to_s.strip
          next if title.blank?
          if q_down.present? && !title.downcase.include?(q_down) && !pinned_item_searchable_text(itemable).downcase.include?(q_down)
            next
          end

          {
            type: 'pinned',
            id: item.id,
            sequence_id: item.sequence_id,
            name: title.truncate(120),
            url: topic_item_target_url(target_topic, item.sequence_id)
          }
        end
      end
  end

  def custom_pinned_title(item)
    saved = item.pinned_title.to_s.squish
    return nil if saved.blank?

    author_name = (item.itemable.respond_to?(:author_name) ? item.itemable.author_name : nil) || item.user&.name
    return nil if author_name.present? && saved.casecmp?(author_name.to_s.squish)

    saved
  end

  def rich_text_heading_or_excerpt(raw, format = 'html', length: 70)
    return "" if raw.blank?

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

  def pinned_item_fallback_title(itemable)
    case itemable
    when Comment then rich_text_heading_or_excerpt(itemable.body, itemable.body_format, length: 70)
    when Poll then itemable.title.to_s.squish
    when Outcome then rich_text_heading_or_excerpt(itemable.statement, itemable.statement_format, length: 70)
    when Stance then rich_text_heading_or_excerpt(itemable.reason, itemable.reason_format, length: 70)
    else ""
    end
  end

  def pinned_item_searchable_text(itemable)
    case itemable
    when Comment then itemable.body_visible_text.to_s
    when Poll then itemable.title.to_s
    when Outcome then rich_text_heading_or_excerpt(itemable.statement, itemable.statement_format, length: 500)
    when Stance then rich_text_heading_or_excerpt(itemable.reason, itemable.reason_format, length: 500)
    else ""
    end
  end

  def extract_topic_comments(target_topic, excluded_sequence_ids: [])
    q_down = params_query.downcase
    scope = target_topic.items
      .where(kind: 'new_comment', itemable_type: 'Comment')
      .joins("INNER JOIN comments ON comments.id = topic_items.itemable_id AND comments.discarded_at IS NULL")
      .joins("LEFT OUTER JOIN users ON users.id = comments.user_id")
      .includes(:user, :itemable)
    scope = scope.where.not(sequence_id: excluded_sequence_ids) if excluded_sequence_ids.any?

    if q_down.present?
      escaped = ActiveRecord::Base.sanitize_sql_like(params_query)
      scope = scope.where("comments.body ILIKE :contains OR users.name ILIKE :contains", contains: "%#{escaped}%")
      limit = 10
    else
      limit = 5
    end

    scope.order(sequence_id: :desc).limit(limit).filter_map do |item|
      comment = item.itemable
      next unless comment&.kept?

      author_name = comment.author_name.to_s.strip
      if q_down.present?
        visible = comment.body_visible_text.to_s.downcase
        next unless visible.include?(q_down) || author_name.downcase.include?(q_down)
      end

      excerpt = rich_text_heading_or_excerpt(comment.body, comment.body_format, length: 70)
      next if excerpt.blank? && author_name.blank?

      {
        type: 'comment',
        id: item.id,
        sequence_id: item.sequence_id,
        author_name: author_name.presence,
        name: excerpt.presence || author_name,
        url: topic_item_target_url(target_topic, item.sequence_id)
      }
    end
  end

  def group_mention(group)
    {
      type: 'group',
      id: group.id,
      handle: group.handle,
      name: group.full_name,
      logo_url: group.self_or_parent_logo_url(128)
    }
  end

  def group_link_mention(group, current_group_id)
    {
      type: 'group_link',
      id: group.id,
      key: group.key,
      name: group.name,
      full_name: group.full_name,
      url: group_link_url(group),
      logo_url: group.self_or_parent_logo_url(128),
      is_current: @topic.nil? && @group.present? && group.id == current_group_id
    }
  end

  def group_link_url(group)
    group_url(group, use_key: true)
  end

  def user_mention(user)
    {
      type: 'user',
      id: user.id,
      handle: user.username,
      name: user.name,
      thumb_url: user.thumb_url,
      avatar_kind: user.avatar_kind,
      avatar_initials: user.avatar_initials
    }
  end

  def topic_mention(topic, current_group_id)
    topicable = topic.topicable
    {
      type: 'thread',
      id: topic.id,
      key: topicable.key,
      topicable_type: topic.topicable_type,
      name: topicable.title,
      url: topic_mention_url(topicable),
      group_id: topic.group_id,
      group_name: topic.group&.name,
      is_current_group: topic.group_id.present? && topic.group_id == current_group_id,
      is_current: @topic.present? && topic.id == @topic.id
    }
  end

  def topic_mention_url(topicable)
    case topicable
    when Discussion then discussion_url(topicable)
    when Poll then poll_url(topicable)
    end
  end

  def topic_item_target_url(topic, sequence_id)
    topicable = topic.topicable
    if topicable.title.to_s.parameterize.present?
      case topicable
      when Discussion then discussion_url(topicable, sequence_id: sequence_id)
      when Poll then poll_url(topicable, sequence_id: sequence_id)
      end
    else
      "#{topic_mention_url(topicable)}?sequence_id=#{sequence_id}"
    end
  end
end
