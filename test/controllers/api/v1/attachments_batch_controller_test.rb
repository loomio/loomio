require 'test_helper'

class Api::V1::AttachmentsBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:member_normal)
    @discussion = discussions(:discussion)
    @group = @discussion.group
    sign_in_as(@admin)
  end

  test 'batch destroy removes attachments by explicit IDs and via select_all with exclusions' do
    att_one = attach_file(@discussion, 'budget-2026.png')
    att_two = attach_file(@discussion, 'budget-summary.png')
    att_three = attach_file(@discussion, 'budget-notes.png')

    delete '/api/v1/attachments', params: {
      attachment_ids: [att_one.id]
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 1, body.dig('meta', 'updated_count')
    assert_equal [att_one.id], body.dig('meta', 'deleted_attachment_ids')
    refute ActiveStorage::Attachment.exists?(att_one.id)
    assert ActiveStorage::Attachment.exists?(att_two.id)

    delete '/api/v1/attachments', params: {
      select_all: true,
      filter_params: { group_id: @group.id, q: 'budget' },
      excluded_attachment_ids: [att_three.id]
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 1, body.dig('meta', 'updated_count')
    assert_equal [att_two.id], body.dig('meta', 'deleted_attachment_ids')
    refute ActiveStorage::Attachment.exists?(att_two.id)
    assert ActiveStorage::Attachment.exists?(att_three.id)
  end

  test 'batch destroy enforces all-or-nothing authorization for non-admins and non-adminable groups' do
    att_group = attach_file(@discussion, 'admin-file.png')
    other_group = Group.create!(name: 'Other File Group')
    other_group.add_member!(@admin)
    other_group.membership_for(@admin).update!(admin: false)
    att_other = attach_file(other_group, 'other-file.png')

    # Mixing an adminable group's file with a non-adminable group's file rejects the whole batch
    delete '/api/v1/attachments', params: {
      attachment_ids: [att_group.id, att_other.id]
    }, as: :json
    assert_response :forbidden
    assert ActiveStorage::Attachment.exists?(att_group.id)
    assert ActiveStorage::Attachment.exists?(att_other.id)

    # Regular member cannot delete attachments in their group
    sign_in_as(@member)
    delete '/api/v1/attachments', params: {
      attachment_ids: [att_group.id]
    }, as: :json
    assert_response :forbidden
    assert ActiveStorage::Attachment.exists?(att_group.id)
  end

  private

  def sign_in_as(user)
    user.update!(password: 'TestPassword123!', legal_accepted_at: Time.current)
    post '/api/v1/sessions', params: { user: { email: user.email, password: 'TestPassword123!' } }, as: :json
    assert_response :success
    refute response.parsed_body['incomplete']
  end

  def attach_file(record, filename)
    blob = File.open(Rails.root.join('spec', 'fixtures', 'images', 'strongbad.png')) do |file|
      ActiveStorage::Blob.create_and_upload!(io: file, filename: filename, content_type: 'image/png')
    end
    record.files.attach(blob)
    record.save!
    record.files.order(:id).last
  end
end
