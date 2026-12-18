class TaskService
  MARKDOWN_TASK_PATTERN = /^([ \t]*[-+*][ \t]+\[)([ xX\-~])(\][ \t]+)(.+)$/
  MARKDOWN_FENCE_PATTERN = /^[ \t]*(?:```|~~~)/
  MARKDOWN_MENTION_PATTERN = /(?:^|[^\p{L}\p{N}_])@([a-z0-9_]+(?:-[a-z0-9_]+)*)/i
  ISO_DATE_PATTERN = /\b(\d{4}-\d{2}-\d{2})\b/
  MARKDOWN_TASK_SQL_PATTERN = '(?m)^[ \t]*[-+*][ \t]+\[[ xX\-~]\][ \t]+'
  TASK_TARGETS = [
    [ Comment, :body ],
    [ Discussion, :description ],
    [ Poll, :details ],
    [ Outcome, :statement ],
    [ Group, :description ]
  ].freeze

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
    existing_by_position = model.tasks.includes(:tasks_users).index_by(&:position)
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
      reminder_dates = resolve_reminder_dates(
        data[:name],
        existing: existing,
        reminders_enabled: reminders_enabled,
        today: today
      )

      if existing
        existing_user_ids = existing.tasks_users.map(&:user_id).sort
        new_user_ids = mentioned_users.map(&:id).sort
        unchanged = existing.name == data[:name] &&
                    existing.topic_id == topic_id &&
                    existing.discarded_at == discarded_at &&
                    existing.reminder_dates == reminder_dates &&
                    existing.done? == done &&
                    existing.dismissed? == dismissed &&
                    existing_user_ids == new_user_ids
        next if unchanged

        reminder_dates_changed = existing.reminder_dates != reminder_dates
        existing.update!(
          name: data[:name],
          topic_id: topic_id,
          discarded_at: discarded_at,
          reminder_dates: reminder_dates,
          users: mentioned_users,
          done_at: done ? (existing.done_at || Time.current) : nil,
          dismissed_at: dismissed ? (existing.dismissed_at || Time.current) : nil
        )
        existing.tasks_users.update_all(updated_at: Time.current) if reminder_dates_changed
      else
        model.tasks.create!(
          position: data[:position],
          name: data[:name],
          topic_id: topic_id,
          discarded_at: discarded_at,
          reminder_dates: reminder_dates,
          users: mentioned_users,
          done_at: done ? Time.current : nil,
          dismissed_at: dismissed ? Time.current : nil
        )
      end
    end
  end

  def self.send_due_reminders(now: Time.current)
    cutoff_date = now.utc.to_date + 1.day

    TasksUser.joins(:task, :user)
             .where(tasks: { discarded_at: nil, done_at: nil, dismissed_at: nil })
             .where("cardinality(tasks.reminder_dates) > 0 AND tasks.reminder_dates[1] <= ?", cutoff_date)
             .where("tasks_users.reminded_on IS NULL OR tasks_users.reminded_on < tasks.reminder_dates[cardinality(tasks.reminder_dates)]")
             .where(users: { deactivated_at: nil })
             .preload(:user, task: :record)
             .find_each do |task_user|
      task = task_user.task
      user = task_user.user
      record = task&.record
      next unless record && user&.active?

      pending_dates = task.reminder_dates.select { |date| task_user.reminded_on.nil? || date > task_user.reminded_on }
      due_dates = pending_dates.select { |date| now >= reminder_fire_at(date, user) }
      next if due_dates.empty?

      latest_due = due_dates.last
      eligible_dates = due_dates.select { |date| task_user.updated_at < reminder_fire_at(date, user) }

      if eligible_dates.empty?
        TasksUser.where(id: task_user.id, reminded_on: task_user.reminded_on).update_all(reminded_on: latest_due)
        next
      end

      next if record.respond_to?(:discarded?) && record.discarded?
      next unless reminders_enabled?(record)
      next unless NotificationService.group_enabled?(record)

      topic = record.respond_to?(:topic) ? record.topic : nil
      next if topic && (topic.discarded_at.present? || topic.locked_at.present?)
      next unless user.can?(:show, record)

      claimed = TasksUser.where(id: task_user.id, reminded_on: task_user.reminded_on).update_all(reminded_on: latest_due)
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

  def self.rewrite_legacy_due_dates!(today: Date.current)
    TASK_TARGETS.each do |model_class, field|
      column = model_class.arel_table[field]
      model_class.where(column.matches("%data-due-on=%", nil, true)).find_each do |record|
        next if record.respond_to?(:discarded?) && record.discarded?
        next unless reminders_enabled?(record)

        topic = resolve_topic(record)
        next if topic && (topic.discarded_at.present? || topic.locked_at.present?)

        doc = Nokogiri::HTML::DocumentFragment.parse(record[field].to_s)
        changed = false

        doc.css('li[data-type="taskItem"][data-due-on]').each do |li|
          next if li['data-checked'] == 'true' || li['data-dismissed'] == 'true'

          due_date = begin
            Date.iso8601(li['data-due-on'].to_s)
          rescue Date::Error
            nil
          end
          next unless due_date && due_date > today

          remind_days = li['data-remind'].present? ? li['data-remind'].to_i : nil
          remind_date = (remind_days && remind_days > 0) ? (due_date - remind_days.days) : nil
          remind_date = nil unless remind_date && remind_date > today && remind_date < due_date

          own_item = li.dup
          own_item.search('ul[data-type="taskList"]').remove
          own_text = own_item.text

          parts = []
          parts << "due #{due_date.iso8601}" unless own_text.include?(due_date.iso8601)
          parts << "reminder #{remind_date.iso8601}" if remind_date && !own_text.include?(remind_date.iso8601)

          if parts.any?
            nested_lists = li.css('ul[data-type="taskList"]')
            target = li.css('p').reject { |p| (p.ancestors & nested_lists).any? }.last || li
            separator = target.text.end_with?(" ", "\u00A0") ? "" : " "
            target.add_child(Nokogiri::XML::Text.new("#{separator}(#{parts.join(', ')})", doc))
          end

          li.remove_attribute('data-due-on')
          li.remove_attribute('data-remind')
          changed = true
        end

        record.update_column(field, doc.to_html) if changed
      end
    end
  end

  def self.rebuild_all!
    valid_types = TASK_TARGETS.map { |klass, _| klass.name }
    Task.where.not(record_type: valid_types).destroy_all

    TASK_TARGETS.each do |model_class, field|
      format_col = :"#{field}_format"
      column = model_class.arel_table[field]
      ids = Task.where(record_type: model_class.name).distinct.pluck(:record_id)
      ids |= model_class.where(column.matches("%taskItem%", nil, true)).pluck(:id)
      if model_class.column_names.include?(format_col.to_s)
        ids |= model_class.where(format_col => "md").where(column.matches_regexp(MARKDOWN_TASK_SQL_PATTERN)).pluck(:id)
      end
      next if ids.empty?

      model_class.where(id: ids).find_each do |record|
        parse_and_update(record, field)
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

    members = resolve_members(model)
    return [] unless members

    members.where(
      'users.id in (:ids) or users.username in (:names)',
      ids: data[:user_ids],
      names: data[:usernames]
    ).to_a
  end
  private_class_method :resolve_mentioned_users

  def self.resolve_topic(model)
    return nil if model.is_a?(Group)
    return model.parent&.topic if model.is_a?(Comment)
    return model.poll&.topic if model.is_a?(Outcome)

    model.topic if model.respond_to?(:topic)
  end
  private_class_method :resolve_topic

  def self.resolve_members(model)
    return model.members if model.is_a?(Group)

    resolve_topic(model)&.members
  end
  private_class_method :resolve_members

  def self.resolve_topic_id(model)
    resolve_topic(model)&.id
  end
  private_class_method :resolve_topic_id

  def self.reminders_enabled?(model)
    return model.tasks_enabled? if model.is_a?(Group)

    group = resolve_topic(model)&.group
    return true if group.blank?

    Group.where(id: group.id, tasks_enabled: true).exists?
  end
  private_class_method :reminders_enabled?

  def self.resolve_reminder_dates(text, existing:, reminders_enabled:, today:)
    return [] unless reminders_enabled

    existing_dates = existing&.reminder_dates || []
    parse_iso_dates(text)
      .select { |date| date >= today || existing_dates.include?(date) }
      .uniq
      .sort
  end
  private_class_method :resolve_reminder_dates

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
