class RefillDemoQueueWorker < ApplicationJob
  def perform(template_key = nil)
    DemoService.refill_queue(template_key)
  end
end
