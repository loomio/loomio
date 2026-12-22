require "test_helper"
require "zip"

class GroupExportWorkerTest < ActiveSupport::TestCase
  setup do
    @group = groups(:orphan_group)
    @group.discard!(actor: users(:admin))
    @requestor = users(:admin)
    @recipient_email = "records@example.com"
  end

  test "JSON export of a discarded group is sent to the selected email" do
    GroupExportWorker.perform_now(@group.id, @requestor.id, @recipient_email)

    assert_equal [ @recipient_email ], ActionMailer::Base.deliveries.last.to
  end

  test "CSV export of a discarded group is sent to the selected email as a zip archive" do
    GroupExportCsvWorker.perform_now(@group.id, @requestor.id, @recipient_email)

    assert_equal [ @recipient_email ], ActionMailer::Base.deliveries.last.to
    blob = ActiveStorage::Blob.order(:id).last
    assert_equal 'application/zip', blob.content_type
    assert blob.filename.to_s.end_with?('.zip')
  end

  test "CSV and HTML exports exclude secret subgroups the group admin does not belong to" do
    group = groups(:group)
    requestor = users(:member_normal)
    group.add_admin!(requestor)
    secret_subgroup = Group.create!(name: "Secret Ops Subgroup", parent: group, group_privacy: "secret")

    GroupExportCsvWorker.perform_now(group.id, requestor.id)
    csv_blob = ActiveStorage::Blob.order(:id).last
    assert_equal 'application/zip', csv_blob.content_type
    groups_csv = nil
    Zip::InputStream.open(StringIO.new(csv_blob.download)) do |io|
      while (entry = io.get_next_entry)
        groups_csv = io.read if entry.name == "groups.csv"
      end
    end
    assert_not_includes groups_csv, secret_subgroup.name

    GroupExportHtmlWorker.perform_now(group.id, requestor.id)
    html_blob = ActiveStorage::Blob.order(:id).last
    assert_equal "application/zip", html_blob.content_type
    assert html_blob.filename.to_s.end_with?(".zip")
    all_html = +""
    Zip::InputStream.open(StringIO.new(html_blob.download)) do |io|
      while (entry = io.get_next_entry)
        all_html << io.read.force_encoding("UTF-8") if entry.name.end_with?(".html")
      end
    end
    assert_not_includes all_html, secret_subgroup.name

    GroupExportXlsxWorker.perform_now(group.id, requestor.id)
    xlsx_blob = ActiveStorage::Blob.order(:id).last
    assert_equal XlsxExport::MIME_TYPE, xlsx_blob.content_type
    assert xlsx_blob.filename.to_s.end_with?(".xlsx")
    all_xml = +""
    Zip::InputStream.open(StringIO.new(xlsx_blob.download)) do |io|
      while (entry = io.get_next_entry)
        all_xml << io.read.force_encoding("UTF-8")
      end
    end
    assert_not_includes all_xml, secret_subgroup.name
  end

  test "JSON export includes the coordinator's groups when the job runs" do
    group = groups(:group)
    requestor = users(:member_normal)
    group.add_admin!(requestor)

    GroupExportWorker.perform_now(group.id, requestor.id)

    assert_equal [requestor.email], ActionMailer::Base.deliveries.last.to
    assert_includes ActiveStorage::Blob.order(:id).last.download, group.description
  end

  {
    "JSON" => GroupExportWorker,
    "CSV" => GroupExportCsvWorker,
    "XLSX" => GroupExportXlsxWorker,
    "HTML" => GroupExportHtmlWorker
  }.each do |format, worker|
    test "#{format} export is not generated after coordinator access is revoked" do
      group = groups(:group)
      requestor = users(:member_normal)
      group.add_admin!(requestor)
      MembershipService.revoke(membership: group.memberships.find_by!(user: requestor), actor: users(:admin))

      assert_no_difference ["ActionMailer::Base.deliveries.length", "ActiveStorage::Blob.count"] do
        worker.perform_now(group.id, requestor.id)
      end
    end

    test "#{format} export to a chosen email is not generated after instance admin access is removed" do
      @requestor.update!(is_admin: false)

      assert_no_difference ["ActionMailer::Base.deliveries.length", "ActiveStorage::Blob.count"] do
        worker.perform_now(@group.id, @requestor.id, @recipient_email)
      end
    end

    test "#{format} export to a chosen email is not generated for a group coordinator" do
      group = groups(:group)
      requestor = users(:member_normal)
      group.add_admin!(requestor)

      assert_no_difference ["ActionMailer::Base.deliveries.length", "ActiveStorage::Blob.count"] do
        worker.perform_now(group.id, requestor.id, @recipient_email)
      end
    end
  end

  test "CSV members and polls exports upload single CSV files and email links" do
    group = groups(:group)
    requestor = users(:member_normal)
    group.add_admin!(requestor)
    group.membership_for(requestor).update!(title: "Secretary", delegate: true, weight: 2)
    poll = PollService.create(params: {
      title: "Annual review",
      poll_type: "proposal",
      group_id: group.id,
      closing_at: 2.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: requestor)

    GroupExportCsvWorker.perform_now(group.id, requestor.id, nil, "members")
    members_blob = ActiveStorage::Blob.order(:id).last
    assert_equal "text/csv", members_blob.content_type
    assert members_blob.filename.to_s.end_with?(".csv")
    assert_includes members_blob.download, "Vote weight"
    assert_includes members_blob.download, "Secretary"

    GroupExportCsvWorker.perform_now(group.id, requestor.id, nil, "polls")
    polls_blob = ActiveStorage::Blob.order(:id).last
    assert_equal "text/csv", polls_blob.content_type
    assert polls_blob.filename.to_s.end_with?(".csv")
    assert_includes polls_blob.download, "Outcome statement"
    assert_includes polls_blob.download, poll.title
  end

  test "HTML export renders a browsable zip archive and emails its link" do
    group = groups(:group)
    group.add_admin!(@requestor)
    poll = PollService.create(params: {
      title: "HTML worker poll",
      poll_type: "proposal",
      group_id: group.id,
      opening_at: Time.current,
      closing_at: 2.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: @requestor)
    Outcome.create!(poll: poll, author: @requestor, statement: "Approved in HTML export", latest: true)
    secret_subgroup = Group.create!(name: "Secret Archive Subgroup", parent: group, group_privacy: "secret")

    assert_enqueued_with(job: ActiveStorage::PurgeJob, at: 1.week.from_now) do
      GroupExportHtmlWorker.perform_now(group.id, @requestor.id)
    end

    mail = ActionMailer::Base.deliveries.last
    assert_equal [@requestor.email], mail.to
    blob = ActiveStorage::Blob.order(:id).last
    assert_equal "application/zip", blob.content_type
    assert blob.filename.to_s.end_with?(".zip")
    assert_includes mail.body.encoded, blob.signed_id

    all_html = +""
    has_index = false
    Zip::InputStream.open(StringIO.new(blob.download)) do |io|
      while (entry = io.get_next_entry)
        has_index = true if entry.name.end_with?("/index.html")
        all_html << io.read.force_encoding("UTF-8") if entry.name.end_with?(".html")
      end
    end
    assert has_index, "Expected index.html inside HTML archive zip"
    assert_includes all_html, group.full_name
    assert_includes all_html, "Approved in HTML export"
    assert_not_includes all_html, secret_subgroup.name
  end

  test "HTML export is not generated after admin access is revoked" do
    group = groups(:group)
    requestor = users(:user)
    group.add_admin!(requestor)
    assert requestor.can?(:export, group)
    group.memberships.find_by!(user: requestor).update!(admin: false)
    deliveries_count = ActionMailer::Base.deliveries.length

    GroupExportHtmlWorker.perform_now(group.id, requestor.id)

    assert_equal deliveries_count, ActionMailer::Base.deliveries.length
  end
end
