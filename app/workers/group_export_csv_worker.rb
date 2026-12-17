class GroupExportCsvWorker < ApplicationJob
  SCOPES = %w[all members polls].freeze

  def perform(group_id, requestor_id, recipient_email = nil, scope = "all")
    group = Group.find_by(id: group_id)
    requestor = User.find_by(id: requestor_id)
    return unless group && requestor
    return unless GroupService.export_permitted?(group: group, actor: requestor, recipient_email: recipient_email)

    group_ids = GroupService.export_group_ids(group: group, actor: requestor, recipient_email: recipient_email)
    exporter = GroupExporter.new(group, group_ids: group_ids)

    data, filename, content_type = case scope.to_s
                                   when "members"
                                     [exporter.members_to_csv, exporter.members_file_name, "text/csv"]
                                   when "polls"
                                     [exporter.polls_to_csv, exporter.polls_file_name, "text/csv"]
                                   when "all"
                                     [exporter.to_csv_zip, exporter.zip_file_name, "application/zip"]
                                   else
                                     raise ArgumentError, "Unsupported CSV export scope: #{scope}"
                                   end

    blob = ActiveStorage::Blob.create_and_upload!(
      io: StringIO.new(data),
      filename: filename,
      content_type: content_type
    )
    UserMailer.group_export_ready(requestor.id, group.full_name, blob.signed_id, recipient_email).deliver
    ActiveStorage::PurgeJob.set(wait: 1.week).perform_later(blob)
  end
end
