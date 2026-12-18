class SendChecklistRemindersWorker < ApplicationJob
  def perform
    TaskService.send_due_reminders
  end
end
