class TaskService
  MARKDOWN_TASK_PATTERN = /^([ \t]*[-+*][ \t]+\[)([ xX\-~])(\][ \t]+)(.+)$/
  MARKDOWN_FENCE_PATTERN = /^[ \t]*(?:```|~~~)/
  MARKDOWN_MENTION_PATTERN = /(?:^|[^\p{L}\p{N}_])@([a-z0-9_]+(?:-[a-z0-9_]+)*)/i
  ISO_DATE_PATTERN = /\b(\d{4}-\d{2}-\d{2})\b/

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
    reminders_enabled = reminders_enabled?(model)
    today = Date.current

    tasks_data.each do |data|
      mentioned_users = resolve_mentioned_users(model, data)
      existing = existing_by_position[data[:position]]
      dismissed = Boolean(data[:dismissed])
      done = !dismissed && Boolean(data[:done])
      due_on = resolve_due_on(
        data[:name],
        existing: existing,
        reminders_enabled: reminders_enabled,
        today: today
      )

      if existing
        due_on_changed = existing.due_on != due_on
        existing.update!(
          name: data[:name],
          topic_id: topic_id,
          discarded_at: discarded_at,
          due_on: due_on,
          users: mentioned_users,
          done_at: done ? (existing.done_at || Time.current) : nil,
          dismissed_at: dismissed ? (existing.dismissed_at || Time.current) : nil
        )
        existing.tasks_users.update_all(reminded_at: nil, updated_at: Time.current) if due_on_changed
      else
        model.tasks.create!(
          position: data[:position],
          name: data[:name],
          topic_id: topic_id,
          discarded_at: discarded_at,
          due_on: due_on,
          users: mentioned_users,
          done_at: done ? Time.current : nil,
          dismissed_at: dismissed ? Time.current : nil
        )
      end
    end
  end

  def self.send_due_reminders(now: Time.current)
    TasksUser.where(reminded_at: nil)
             .joins(:task, :user)
             .where(tasks: { discarded_at: nil, done_at: nil, dismissed_at: nil })
             .where("tasks.due_on IS NOT NULL AND tasks.due_on <= ?", now.utc.to_date + 1.day)
             .where(users: { deactivated_at: nil })
             .preload(:user, task: :record)
             .find_each do |task_user|
      task = task_user.task
      user = task_user.user
      record = task&.record
      next unless record && user&.active?

      fire_at = reminder_fire_at(task.due_on, user)
      next if now < fire_at

      if task_user.updated_at >= fire_at
        TasksUser.where(id: task_user.id, reminded_at: nil).update_all(reminded_at: now)
        next
      end

      next if record.respond_to?(:discarded?) && record.discarded?
      next unless reminders_enabled?(record)
      next unless NotificationService.group_enabled?(record)

      topic = record.respond_to?(:topic) ? record.topic : nil
      next if topic && (topic.discarded_at.present? || topic.locked_at.present?)
      next unless user.can?(:show, record)

      claimed = TasksUser.where(id: task_user.id, reminded_at: nil).update_all(reminded_at: now)
      next unless claimed == 1

      NotificationService.create!(
        kind: "task_due",
        subject: record,
        actor: record.respond_to?(:author) ? record.author : nil,
        recipient_user_ids: [ user.id ],
        recipient_message: task.name
      )
    end
  end

  def self.parse_iso_dates(text)
    String(text).scan(ISO_DATE_PATTERN).filter_map do |match|
      Date.iso8601(match[0])
    rescue Date::Error
      nil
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

  def self.reminders_enabled?(model)
    return model.tasks_enabled? if model.is_a?(Group)

    group = model.group if model.respond_to?(:group)
    return true if group.blank?

    Group.where(id: group.id, tasks_enabled: true).exists?
  end
  private_class_method :reminders_enabled?

  def self.resolve_due_on(text, existing:, reminders_enabled:, today:)
    return nil unless reminders_enabled

    dates = parse_iso_dates(text)
    return existing.due_on if existing&.due_on && dates.include?(existing.due_on)

    dates.find { |date| date >= today }
  end
  private_class_method :resolve_due_on

  def self.reminder_fire_at(due_on, user)
    tz = Time.find_zone(user.time_zone.presence) || Time.find_zone("UTC")
    tz.local(due_on.year, due_on.month, due_on.day, 7, 0, 0)
  end
  private_class_method :reminder_fire_at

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
