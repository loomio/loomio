class AttachmentService
  def self.destroy_batch(selection:, actor:)
    attachments = selection.authorize!(:destroy)
    return { records: [], meta: { updated_count: 0, deleted_attachment_ids: [] } } if attachments.empty?

    deleted_ids = attachments.map(&:id)
    records = attachments.map(&:record).compact.uniq

    attachments.each(&:purge_later)
    records.each(&:save!)

    {
      records: records,
      meta: {
        updated_count: deleted_ids.size,
        deleted_attachment_ids: deleted_ids
      }
    }
  end
end
