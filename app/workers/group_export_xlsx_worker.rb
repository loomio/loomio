class GroupExportXlsxWorker < ApplicationJob
  def perform(group_id, requestor_id, recipient_email = nil)
    group = Group.find_by(id: group_id)
    requestor = User.find_by(id: requestor_id)
    return unless group && requestor
    return unless GroupService.export_permitted?(group: group, actor: requestor, recipient_email: recipient_email)

    group_ids = GroupService.export_group_ids(group: group, actor: requestor, recipient_email: recipient_email)
    exporter = GroupExporter.new(group, group_ids: group_ids)
    blob = ActiveStorage::Blob.create_and_upload!(
      io: StringIO.new(exporter.to_xlsx),
      filename: exporter.xlsx_file_name,
      content_type: XlsxExport::MIME_TYPE
    )
    UserMailer.group_export_ready(requestor.id, group.full_name, blob.signed_id, recipient_email).deliver
    ActiveStorage::PurgeJob.set(wait: 1.week).perform_later(blob)
  end
end
