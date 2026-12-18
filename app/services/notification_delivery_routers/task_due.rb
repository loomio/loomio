module NotificationDeliveryRouters
  class TaskDue < NotificationDeliveryRouter
    handles :task_due

    def recipients_by_channel
      eligible_ids = user_recipients.active.select { |user| user.can?(:show, subject_model) }.map(&:id)
      users = User.where(id: eligible_ids)
      volume = subject_topic || (subject_model.is_a?(Group) ? subject_model : subject_group) || User.active
      recipients(users, volume: volume).merge("chatbot" => Chatbot.none)
    end
  end
end
