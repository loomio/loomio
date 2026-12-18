require 'test_helper'

class Api::V1::DiscussionTemplatesControllerTest < ActionController::TestCase
  setup do
    @admin = users(:admin)
    @user = users(:user)
    @group = groups(:group)
  end

  # === INDEX ===

  test "show returns 404 for a deleted discussion template" do
    template = DiscussionTemplate.create!(group: @group, author: @admin, process_name: "Deleted", process_subtitle: "Unavailable")
    template.discard!(actor: @admin)
    sign_in @admin

    get :show, params: {id: template.id}

    assert_response :not_found
    refute JSON.parse(response.body).key?('discussion_templates')
  end

  test "index materializes default templates for group with no custom templates" do
    sign_in @admin
    get :index, params: { group_id: @group.id }
    assert_response :success

    json = JSON.parse(response.body)
    templates = json['discussion_templates']
    assert templates.length > 0, "should return materialized templates"
    assert templates.all? { |t| t['id'].present? }, "all templates should have IDs"
  end

  test "index returns custom templates merged with materialized defaults" do
    DiscussionTemplateService.ensure_templates_materialized(@group)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Custom Process",
      process_subtitle: "Custom subtitle"
    )

    sign_in @admin
    get :index, params: { group_id: @group.id }
    assert_response :success

    json = JSON.parse(response.body)
    templates = json['discussion_templates']
    assert templates.any? { |t| t['id'] == template.id }, "should include custom template"
    assert templates.length > 1, "should include materialized defaults"
  end

  test "index returns defaults when no group_id" do
    sign_in @admin
    get :index
    assert_response :success

    json = JSON.parse(response.body)
    templates = json['discussion_templates']
    assert templates.length > 0, "should return default templates"
    assert templates.all? { |t| t['key'].present? }, "all should be default templates with keys"
  end

  test "index returns single template by id" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Find Me",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    get :index, params: { group_id: @group.id, id: template.id }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 1, json['discussion_templates'].length
    assert_equal template.id, json['discussion_templates'][0]['id']
  end

  test "index cannot find template in a secret group" do
    other_group = Group.create!(name: "Other Group #{SecureRandom.hex(4)}", creator: @user)
    other_group.update!(group_privacy: 'secret')

    template = DiscussionTemplate.create!(
      group: other_group,
      author: @user,
      process_name: "Secret",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    get :index, params: { id: template.id }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 0, json['discussion_templates'].length
  end

  test "index works without sign in and returns defaults" do
    get :index
    assert_response :success

    json = JSON.parse(response.body)
    templates = json['discussion_templates']
    assert templates.length > 0, "should return default templates for logged-out user"
  end

  test "index returns kept closed group templates to a verified nonmember" do
    @group.update!(group_privacy: 'closed', non_members_can_start_discussions: true)
    kept = DiscussionTemplate.create!(group: @group, author: @admin, process_name: 'Guest intake', process_subtitle: 'Available')
    hidden = DiscussionTemplate.create!(group: @group, author: @admin, process_name: 'Old intake', process_subtitle: 'Unavailable', hidden_at: Time.current)
    sign_in users(:alien)

    get :index, params: { group_id: @group.id }

    assert_response :success
    ids = JSON.parse(response.body)['discussion_templates'].pluck('id')
    assert_includes ids, kept.id
    assert_not_includes ids, hidden.id
  end

  test "index does not expose templates to signed out users or secret group nonmembers" do
    @group.update!(non_members_can_start_discussions: true)
    template = DiscussionTemplate.create!(group: @group, author: @admin, process_name: 'Guest intake', process_subtitle: 'Available')

    get :index, params: { group_id: @group.id }
    assert_response :success
    assert_not_includes JSON.parse(response.body)['discussion_templates'].pluck('id'), template.id

    @group.update!(group_privacy: 'secret', non_members_can_start_discussions: true)
    sign_in users(:alien)
    get :index, params: { group_id: @group.id }
    assert_response :success
    assert_not_includes JSON.parse(response.body)['discussion_templates'].pluck('id'), template.id
  end

  test "index does not expose closed group templates to an unverified nonmember" do
    @group.update!(group_privacy: 'closed', non_members_can_start_discussions: true)
    template = DiscussionTemplate.create!(group: @group, author: @admin, process_name: 'Guest intake', process_subtitle: 'Available')
    alien = users(:alien)
    alien.update!(email_verified: false)
    sign_in alien

    get :index, params: { group_id: @group.id }

    assert_response :success
    assert_not_includes JSON.parse(response.body)['discussion_templates'].pluck('id'), template.id
  end

  # === SHOW ===

  test "show returns a template in user group" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Showable",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    get :show, params: { id: template.id }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal template.id, json['discussion_templates'][0]['id']
  end

  test "show returns a kept closed group template to a verified nonmember" do
    @group.update!(group_privacy: 'closed', non_members_can_start_discussions: true)
    template = DiscussionTemplate.create!(group: @group, author: @admin, process_name: 'Guest intake', process_subtitle: 'Available')
    sign_in users(:alien)

    get :show, params: { id: template.id }

    assert_response :success
    assert_equal template.id, JSON.parse(response.body).dig('discussion_templates', 0, 'id')
  end

  test "show returns 404 for template in a secret group" do
    other_group = Group.create!(name: "Other #{SecureRandom.hex(4)}", creator: @user)
    other_group.update!(group_privacy: 'secret')
    template = DiscussionTemplate.create!(
      group: other_group,
      author: @user,
      process_name: "Hidden",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    get :show, params: { id: template.id }
    assert_response :not_found
  end

  # === CREATE ===

  test "create creates a discussion template" do
    DiscussionTemplateService.ensure_templates_materialized(@group)

    sign_in @admin

    assert_difference 'DiscussionTemplate.count', 1 do
      post :create, params: {
        discussion_template: {
          group_id: @group.id,
          process_name: "New Process",
          process_subtitle: "New subtitle",
          title: "Default title",
          description: "Template description",
          description_format: "html",
          max_depth: 2,
          newest_first: false
        }
      }
    end

    assert_response :success
    json = JSON.parse(response.body)
    assert_equal "New Process", json['discussion_templates'][0]['process_name']
    assert_equal false, json['discussion_templates'][0]['polls_one_at_a_time']
  end

  test "create denies non-admin" do
    sign_in @user
    post :create, params: {
      discussion_template: {
        group_id: @group.id,
        process_name: "Unauthorized",
        process_subtitle: "subtitle"
      }
    }
    assert_response :forbidden
  end

  # === EXPORT ===

  test "creating a template from discussion content respects group template permissions" do
    [false, true].each do |enabled|
      @group.update!(members_can_create_templates: enabled)
      %i[admin member_normal guest_admin_normal guest_normal alien former_member_loud server_admin].each do |role|
        sign_in users(role)
        allowed = role == :admin || (enabled && role == :member_normal)
        assert_difference 'DiscussionTemplate.count', allowed ? 1 : 0 do
          post :create, params: {discussion_template: {
            group_id: @group.id, process_name: 'Monthly review', process_subtitle: 'Review the month',
            title: 'Monthly review', description: discussions(:discussion).description,
            description_format: 'html', tags: ['Review'], public: false,
            polls_one_at_a_time: false, comment_length_max: 400, attachments_admin_only: true
          }}
        end
        assert_response allowed ? :success : :forbidden
        if allowed
          data = JSON.parse(response.body).fetch('discussion_templates').sole
          assert_equal ['Review'], data.fetch('tags')
          assert_equal false, data.fetch('public')
          assert_equal 400, data.fetch('comment_length_max')
          assert_equal true, data.fetch('attachments_admin_only')
        end
      end
    end
  end

  test "export returns a portable discussion template file" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Consent",
      process_subtitle: "Seek consent",
      description: "A shared process",
      poll_template_keys_or_ids: ["proposal", 123], attachments_admin_only: true
    )

    sign_in @user
    get :export, params: { id: template.id }

    assert_response :success
    assert_equal "application/json", response.media_type
    assert_includes response.headers["Content-Disposition"], "#{@group.full_name.parameterize}-consent.json"
    data = JSON.parse(response.body).fetch("loomio_template")
    assert_equal 1, data["version"]
    assert_equal "discussion_template", data["type"]
    assert_equal "Consent", data.dig("template", "process_name")
    assert_equal ["proposal"], data.dig("template", "poll_template_keys_or_ids")
    assert_equal true, data.dig("template", "attachments_admin_only")
    refute data["template"].key?("id")
    refute data["template"].key?("group_id")
    refute data["template"].key?("author_id")
  end

  test "export does not expose a template from another group" do
    other_group = Group.create!(name: "Other #{SecureRandom.hex(4)}", creator: @user)
    template = DiscussionTemplate.create!(
      group: other_group,
      author: @user,
      process_name: "Private process",
      process_subtitle: "Private subtitle"
    )

    sign_in @admin
    get :export, params: { id: template.id }

    assert_response :not_found
  end

  # === UPDATE ===

  test "update modifies a discussion template" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Original",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    put :update, params: {
      id: template.id,
      discussion_template: { process_name: "Updated" }
    }

    assert_response :success
    template.reload
    assert_equal "Updated", template.process_name
  end

  test "update preserves task items without materializing tasks in a discussion template" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Original",
      process_subtitle: "subtitle"
    )
    description = "<li data-type='taskItem' data-checked='false'>do the thing</li>"

    sign_in @admin
    put :update, params: {
      id: template.id,
      discussion_template: { description: description }
    }

    assert_response :success
    template.reload
    assert_includes template.description, 'data-type="taskItem"'
    assert_includes template.description, "do the thing"
    assert_empty template.tasks
  end

  # === DESTROY ===

  test "destroy discards a discussion template" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Deletable",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    assert_no_difference 'DiscussionTemplate.count' do
      delete :destroy, params: { id: template.id }
    end
    assert_response :success
    assert template.reload.discarded?
    assert_equal @admin.id, template.discarded_by
  end

  test "destroy denies non-admin non-author" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Protected",
      process_subtitle: "subtitle"
    )

    sign_in @user
    delete :destroy, params: { id: template.id }
    assert_response :forbidden
  end

  # === HIDE / UNHIDE ===

  test "hide hides a discussion template" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Discardable",
      process_subtitle: "subtitle"
    )

    sign_in @admin
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    assert template.hidden?
    assert_equal @admin.id, template.hider_id
  end

  test "unhide restores a hidden discussion template" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Restorable",
      process_subtitle: "subtitle"
    )
    template.hide!

    sign_in @admin
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    refute template.hidden?
    assert_nil template.hider_id
  end

  test "hide denies non-admin non-author" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Protected",
      process_subtitle: "subtitle"
    )

    sign_in @user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  # === POSITIONS ===

  test "positions updates template ordering" do
    DiscussionTemplateService.ensure_templates_materialized(@group)
    t1 = DiscussionTemplate.create!(group: @group, author: @admin, process_name: "First", process_subtitle: "s", position: 0)
    t2 = DiscussionTemplate.create!(group: @group, author: @admin, process_name: "Second", process_subtitle: "s", position: 1)

    sign_in @admin
    post :positions, params: { group_id: @group.id, ids: [t2.id, t1.id] }
    assert_response :success

    t1.reload
    t2.reload
    assert_equal 0, t2.position
    assert_equal 1, t1.position
  end

  test "positions denies non-admin" do
    sign_in @user
    post :positions, params: { group_id: @group.id, ids: [1] }
    assert_response :not_found
  end

  # === MATERIALIZATION ===

  test "ensure_templates_materialized creates DB records from YAML defaults" do
    assert_equal 0, @group.discussion_templates.count

    DiscussionTemplateService.ensure_templates_materialized(@group)

    templates = @group.discussion_templates.reload
    assert templates.count > 0, "should create template records"
    assert templates.all? { |t| t.id.present? }, "all should have IDs"
  end

  test "ensure_templates_materialized is idempotent" do
    DiscussionTemplateService.ensure_templates_materialized(@group)
    count = @group.discussion_templates.count

    DiscussionTemplateService.ensure_templates_materialized(@group)
    assert_equal count, @group.discussion_templates.count
  end

  test "ensure_templates_materialized marks non-visible defaults as hidden" do
    DiscussionTemplateService.ensure_templates_materialized(@group)

    visible_keys = DiscussionTemplateService::VISIBLE_BY_DEFAULT
    @group.discussion_templates.each do |t|
      if visible_keys.include?(t.key)
        refute t.hidden?, "#{t.key} should be visible by default"
      else
        assert t.hidden?, "#{t.key} should be hidden by default"
      end
    end
  end

  test "ensure_templates_materialized respects existing hidden_discussion_templates from group info" do
    @group[:info]['hidden_discussion_templates'] = ['blank']
    @group.save!

    DiscussionTemplateService.ensure_templates_materialized(@group)

    blank = @group.discussion_templates.find_by(key: 'blank')
    assert blank.hidden?, "blank should be hidden based on group info"

    practice = @group.discussion_templates.find_by(key: 'practice_thread')
    refute practice.hidden?, "practice_thread should not be hidden"
  end

  test "ensure_templates_materialized skips if group already has templates" do
    DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Existing",
      process_subtitle: "subtitle"
    )

    assert_no_difference '@group.discussion_templates.count' do
      DiscussionTemplateService.ensure_templates_materialized(@group)
    end
  end

  # === MEMBERS_CAN_CREATE_TEMPLATES ===

  test "member can create template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    DiscussionTemplateService.ensure_templates_materialized(@group)

    sign_in @user
    assert_difference 'DiscussionTemplate.count', 1 do
      post :create, params: {
        discussion_template: {
          group_id: @group.id,
          process_name: "Member Template",
          process_subtitle: "subtitle"
        }
      }
    end

    assert_response :success
    template = DiscussionTemplate.last
    assert_equal @user.id, template.author_id
    assert_not template.hidden?, "member-created template should not be auto-hidden"
  end

  test "admin-created template is not auto-hidden" do
    @group.update!(members_can_create_templates: true)
    DiscussionTemplateService.ensure_templates_materialized(@group)

    sign_in @admin
    post :create, params: {
      discussion_template: {
        group_id: @group.id,
        process_name: "Admin Template",
        process_subtitle: "subtitle"
      }
    }

    assert_response :success
    template = DiscussionTemplate.last
    refute template.hidden?, "admin-created template should not be auto-hidden"
  end

  test "member can edit own template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @user,
      process_name: "Member's Template",
      process_subtitle: "subtitle"
    )

    sign_in @user
    put :update, params: {
      id: template.id,
      discussion_template: { process_name: "Updated by Member" }
    }

    assert_response :success
    template.reload
    assert_equal "Updated by Member", template.process_name
  end

  test "member cannot edit another member's template" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Admin's Template",
      process_subtitle: "subtitle"
    )

    sign_in @user
    put :update, params: {
      id: template.id,
      discussion_template: { process_name: "Unauthorized Edit" }
    }

    assert_response :forbidden
  end

  test "member can hide own template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @user,
      process_name: "Member Discardable",
      process_subtitle: "subtitle"
    )

    sign_in @user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    assert template.hidden?
  end

  test "member can discard own template through delete when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @user,
      process_name: "Member Deletable",
      process_subtitle: "subtitle"
    )

    sign_in @user
    assert_no_difference 'DiscussionTemplate.count' do
      delete :destroy, params: { id: template.id }
    end
    assert_response :success
    assert template.reload.discarded?
    assert_equal @user.id, template.discarded_by
  end

  test "member can unhide own template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @user,
      process_name: "Member Unhideable",
      process_subtitle: "subtitle"
    )
    template.hide!

    sign_in @user
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    refute template.hidden?
  end

  test "member cannot hide another member's template" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Admin's Kept Template",
      process_subtitle: "subtitle"
    )

    sign_in @user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  test "member cannot unhide another member's template" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Admin's Hidden Template",
      process_subtitle: "subtitle"
    )
    template.hide!

    sign_in @user
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  test "member cannot destroy another member's template" do
    @group.update!(members_can_create_templates: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Admin's Template",
      process_subtitle: "subtitle"
    )

    sign_in @user
    assert_no_difference 'DiscussionTemplate.count' do
      delete :destroy, params: { id: template.id }
    end
    assert_response :forbidden
  end

  test "non-member cannot access hide" do
    other_user = User.create!(name: "Outsider #{SecureRandom.hex(4)}", email: "outsider_#{SecureRandom.hex(4)}@example.com", email_verified: true)
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Protected Template",
      process_subtitle: "subtitle"
    )

    sign_in other_user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :not_found
  end

  test "member cannot create template when setting disabled" do
    @group.update!(members_can_create_templates: false)

    sign_in @user
    post :create, params: {
      discussion_template: {
        group_id: @group.id,
        process_name: "Unauthorized",
        process_subtitle: "subtitle"
      }
    }
    assert_response :forbidden
  end

  # === DEFAULT_TO_DIRECT_DISCUSSION ===

  test "create with default_to_direct_discussion true" do
    DiscussionTemplateService.ensure_templates_materialized(@group)

    sign_in @admin
    post :create, params: {
      discussion_template: {
        group_id: @group.id,
        process_name: "Direct Process",
        process_subtitle: "subtitle",
        default_to_direct_discussion: true
      }
    }
    assert_response :success

    json = JSON.parse(response.body)
    template = json['discussion_templates'][0]
    assert_equal true, template['default_to_direct_discussion']
  end

  test "index includes direct templates in group index and restricts direct index to direct templates" do
    DiscussionTemplateService.ensure_templates_materialized(@group)
    direct = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Direct Template",
      process_subtitle: "subtitle",
      default_to_direct_discussion: true
    )
    hidden_direct = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Hidden Direct Template",
      process_subtitle: "subtitle",
      default_to_direct_discussion: true,
      hidden_at: Time.current
    )

    sign_in @admin
    get :index, params: { group_id: @group.id }
    assert_response :success

    group_templates = JSON.parse(response.body)['discussion_templates']
    serialized = group_templates.find { |t| t['id'] == direct.id }
    assert serialized, "should include direct template in group index"
    assert_equal true, serialized['default_to_direct_discussion']

    get :index
    assert_response :success

    direct_templates = JSON.parse(response.body)['discussion_templates']
    assert_includes direct_templates.pluck('id'), direct.id
    assert_includes direct_templates.pluck('id'), hidden_direct.id
    assert direct_templates.all? { |t| t['key'] == 'blank' || t['default_to_direct_discussion'] }

    sign_in @user
    get :index
    assert_response :success

    member_ids = JSON.parse(response.body)['discussion_templates'].pluck('id')
    assert_includes member_ids, direct.id
    assert_not_includes member_ids, hidden_direct.id
  end

  test "update default_to_direct_discussion" do
    template = DiscussionTemplate.create!(
      group: @group,
      author: @admin,
      process_name: "Toggle Direct",
      process_subtitle: "subtitle",
      default_to_direct_discussion: false
    )

    sign_in @admin
    put :update, params: {
      id: template.id,
      discussion_template: { default_to_direct_discussion: true }
    }

    assert_response :success
    template.reload
    assert_equal true, template.default_to_direct_discussion
  end
end
