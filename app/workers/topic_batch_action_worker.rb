# Executes large Tier 3 topic batch operations (> 100 topics) in ID-ordered
# chunks and notifies the initiating user over ActionCable with the reciprocal
# undo descriptor once every chunk has committed.
class TopicBatchActionWorker < ApplicationJob
  queue_as :default

  def perform(action, actor_id, payload)
    actor = User.find(actor_id)
    payload = payload.with_indifferent_access

    result = case action.to_s
    when "update_tags"
      selection = TopicSelection.from_params(payload, actor: actor)
      TopicService.update_tags_batch(selection: selection, params: payload, actor: actor, allow_async: false)
    when "discard"
      selection = TopicSelection.from_params(payload, actor: actor)
      TopicService.discard_batch(selection: selection, actor: actor, allow_async: false)
    when "undiscard"
      selection = TopicSelection.from_params(payload, actor: actor, include_discarded: true)
      TopicService.undiscard_batch(selection: selection, params: payload, actor: actor, allow_async: false)
    when "move"
      selection = TopicSelection.from_params(payload, actor: actor)
      TopicService.move_batch(selection: selection, params: payload, actor: actor, allow_async: false)
    else
      raise ArgumentError, "Unsupported batch topic action: #{action}"
    end

    ActionCable.server.broadcast("user_#{actor.id}", {
      batch_action: {
        action: action.to_s,
        status: "completed",
        updated_count: result.updated_count,
        undo: result.undo
      }
    })
  rescue CanCan::AccessDenied, ActiveRecord::RecordInvalid, ActiveRecord::RecordNotFound => e
    ActionCable.server.broadcast("user_#{actor_id}", {
      batch_action: {
        action: action.to_s,
        status: "failed",
        error: e.message
      }
    })
  end
end
