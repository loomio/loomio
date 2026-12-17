class TaskService
  MARKDOWN_TASK_PATTERN = /^([ \t]*[-+*][ \t]+\[)([ xX\-~])(\][ \t]+)(.+)$/
  MARKDOWN_FENCE_PATTERN = /^[ \t]*(?:```|~~~)/
  MARKDOWN_MENTION_PATTERN = /(?:^|[^\p{L}\p{N}_])@([a-z0-9_]+(?:-[a-z0-9_]+)*)/i

  def self.update_done(task, actor, done)
    update_state(task, actor, done ? :done : :open)
  end

  def self.dismiss(task, actor)
    update_state(task, actor, :dismissed)
  end

  def self.update_state(task, _actor, state)
    record = task.record
    field = rich_text_field_for(record)
    format = format_for(record, field)

    ActiveRecord::Base.transaction do
      updated_content = update_content_item_state(record[field].to_s, format: format, position: task.position, state: state)
      record[field] = updated_content
      record.save!
      task.reload
    end

    publish_record(record)
    task
  end

  def self.parse_and_update(model, field)
    format = format_for(model, field)
    content = model[field].to_s
    has_items = format == 'md' ? content.match?(MARKDOWN_TASK_PATTERN) : content.include?('taskItem')

    unless has_items
      model.tasks.destroy_all if model.tasks.exists?
      return
    end

    update_model(model, parse_tasks(content, format))
  end

  def self.parse_tasks(content, format = 'html')
    return parse_markdown_tasks(content) if format.to_s == 'md'

    parse_html_tasks(content)
  end

  def self.update_model(model, tasks_data)
    existing_by_position = model.tasks.index_by(&:position)
    keep_positions = tasks_data.map { |t| t[:position] }

    removed_positions = existing_by_position.keys - keep_positions
    model.tasks.where(position: removed_positions).destroy_all if removed_positions.any?

    topic_id = resolve_topic_id(model)
    discarded_at = resolve_discarded_at(model)

    tasks_data.each do |data|
      mentioned_users = resolve_mentioned_users(model, data)
      existing = existing_by_position[data[:position]]
      dismissed = Boolean(data[:dismissed])
      done = !dismissed && Boolean(data[:done])

      if existing
        existing.update!(
          name: data[:name],
          topic_id: topic_id,
          discarded_at: discarded_at,
          users: mentioned_users,
          done_at: done ? (existing.done_at || Time.current) : nil,
          dismissed_at: dismissed ? (existing.dismissed_at || Time.current) : nil
        )
      else
        model.tasks.create!(
          position: data[:position],
          name: data[:name],
          topic_id: topic_id,
          discarded_at: discarded_at,
          users: mentioned_users,
          done_at: done ? Time.current : nil,
          dismissed_at: dismissed ? Time.current : nil
        )
      end
    end
  end

  def self.Boolean(val)
    ActiveModel::Type::Boolean.new.cast(val) == true
  end
  private_class_method :Boolean

  def self.rich_text_field_for(record)
    record.class.rich_text_fields.first
  end
  private_class_method :rich_text_field_for

  def self.format_for(record, field)
    format_method = :"#{field}_format"
    record.respond_to?(format_method) ? record.public_send(format_method).to_s : 'html'
  end
  private_class_method :format_for

  def self.parse_html_tasks(rich_text)
    return [] unless rich_text.to_s.include?('taskItem')

    Nokogiri::HTML::fragment(rich_text).search('li[data-type="taskItem"]').each_with_index.map do |el, position|
      item = el.dup
      item.search('ul[data-type="taskList"]').remove
      identifiers = item.search('span[data-mention-id]').filter_map { |node| node['data-mention-id'] }
      usernames = identifiers.select { |id| id.to_i.to_s != id }
      user_ids = identifiers.select { |id| id.to_i.to_s == id }
      dismissed = el['data-dismissed'] == 'true'
      {
        position: position,
        name: item.text.strip,
        user_ids: user_ids,
        usernames: usernames,
        done: !dismissed && el['data-checked'] == 'true',
        dismissed: dismissed
      }
    end
  end
  private_class_method :parse_html_tasks

  def self.parse_markdown_tasks(markdown)
    tasks = []
    position = 0
    in_fence = false

    String(markdown).each_line do |line|
      if line.match?(MARKDOWN_FENCE_PATTERN)
        in_fence = !in_fence
        next
      end
      next if in_fence

      match = line.match(MARKDOWN_TASK_PATTERN)
      next unless match

      marker = match[2]
      dismissed = marker == '-' || marker == '~'
      done = !dismissed && marker.downcase == 'x'
      text = match[4].strip
      usernames = text.scan(MARKDOWN_MENTION_PATTERN).flatten.map(&:downcase).uniq
      tasks << {
        position: position,
        name: text,
        user_ids: [],
        usernames: usernames,
        done: done,
        dismissed: dismissed
      }
      position += 1
    end

    tasks
  end
  private_class_method :parse_markdown_tasks

  def self.update_content_item_state(content, format:, position:, state:)
    if format == 'md'
      update_markdown_item_state(content, position: position, state: state)
    else
      doc = Nokogiri::HTML::DocumentFragment.parse(content)
      item = doc.css('li[data-type="taskItem"]')[position]
      if item
        case state
        when :done
          item['data-checked'] = 'true'
          item.remove_attribute('data-dismissed')
        when :dismissed
          item['data-checked'] = 'false'
          item['data-dismissed'] = 'true'
        else
          item['data-checked'] = 'false'
          item.remove_attribute('data-dismissed')
        end
      end
      doc.to_html
    end
  end
  private_class_method :update_content_item_state

  def self.update_markdown_item_state(markdown, position:, state:)
    current = 0
    in_fence = false
    marker = case state
             when :done then 'x'
             when :dismissed then '-'
             else ' '
             end

    String(markdown).each_line.map do |line|
      if line.match?(MARKDOWN_FENCE_PATTERN)
        in_fence = !in_fence
        next line
      end
      next line if in_fence

      match = line.match(MARKDOWN_TASK_PATTERN)
      next line unless match

      if current == position
        current += 1
        "#{match[1]}#{marker}#{match[3]}#{match[4]}#{line.end_with?("\n") ? "\n" : ''}"
      else
        current += 1
        line
      end
    end.join
  end
  private_class_method :update_markdown_item_state

  def self.resolve_mentioned_users(model, data)
    return [] if data[:user_ids].empty? && data[:usernames].empty?

    model.members.where(
      'users.id in (:ids) or users.username in (:names)',
      ids: data[:user_ids],
      names: data[:usernames]
    )
  end
  private_class_method :resolve_mentioned_users

  def self.resolve_topic_id(model)
    if model.respond_to?(:topic_id)
      model.topic_id
    elsif model.respond_to?(:topic)
      model.topic&.id
    end
  end
  private_class_method :resolve_topic_id

  def self.resolve_discarded_at(model)
    if model.respond_to?(:discarded_at)
      model.discarded_at
    elsif model.is_a?(Outcome)
      model.poll&.discarded_at
    end
  end
  private_class_method :resolve_discarded_at

  def self.publish_record(record)
    topic = record.respond_to?(:topic) ? record.topic : nil

    if record.group_id
      MessageChannelService.publish_models([record], group_id: record.group.id)
      MessageChannelService.publish_models([topic], group_id: record.group.id) if topic
    end

    if topic
      topic.guests.find_each do |user|
        MessageChannelService.publish_models([record], user_id: user.id)
        MessageChannelService.publish_models([topic], user_id: user.id)
      end
    end
  end
  private_class_method :publish_record
end
