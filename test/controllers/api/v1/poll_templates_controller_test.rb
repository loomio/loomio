require 'test_helper'

class Api::V1::PollTemplatesControllerTest < ActionController::TestCase
  setup do
    @admin = users(:admin)
    @user = users(:user)
    @group = groups(:group)
  end

  def create_poll_template(attrs = {})
    PollTemplate.create!({
      group: @group,
      author: @admin,
      process_name: "Test Process",
      process_subtitle: "subtitle",
      poll_type: "proposal",
      default_duration_in_days: 7
    }.merge(attrs))
  end

  # === INDEX ===

  test "index returns poll templates for a group" do
    template = create_poll_template

    sign_in @admin
    get :index, params: { group_id: @group.id }
    assert_response :success

    json = JSON.parse(response.body)
    templates = json['poll_templates']
    assert templates.any? { |t| t['id'] == template.id }, "should include custom template"
  end

  test "index returns built-in default templates without private group templates for a thread guest" do
    private_template = create_poll_template(process_name: "Members Only Process")

    sign_in users(:guest_normal)
    get :index, params: { group_id: @group.id }
    assert_response :success

    templates = JSON.parse(response.body).fetch('poll_templates')
    assert templates.any?, "should include built-in default templates"
    assert templates.all? { |t| t['group_id'].nil? }
    refute templates.any? { |t| t['id'] == private_template.id }
  end

  test "index returns template by key_or_id" do
    template = create_poll_template

    sign_in @admin
    get :index, params: { group_id: @group.id, key_or_id: template.id.to_s }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal template.id, json['poll_templates'][0]['id']
  end

  test "built-in Question Round is absent from template discovery" do
    sign_in @admin

    get :index, params: {group_id: @group.id}
    assert_response :success
    refute_includes JSON.parse(response.body).fetch('poll_templates').pluck('key'), 'question'

    get :browse, params: {group_id: @group.id}
    assert_response :success
    refute_includes JSON.parse(response.body).pluck('key'), 'question'

    assert PollTemplateService.example_templates.any? { |template| template.key == 'question' }
  end

  test "browse returns poll options, group_id, stv, and gallery proposal templates" do
    stored = create_poll_template(
      process_name: "Board Motion",
      poll_options: [{ name: "Approve", icon: "agree" }, { name: "Reject", icon: "disagree" }]
    )

    sign_in @admin
    get :browse, params: { group_id: @group.id }
    assert_response :success

    rows = JSON.parse(response.body)
    stored_row = rows.find { |row| row["id"] == stored.id }
    assert_equal @group.id, stored_row["group_id"]
    assert_equal ["Approve", "Reject"], stored_row["poll_options"].pluck("name")

    keys = rows.filter_map { |row| row["key"] }
    assert_equal %w[proposal check consent consensus majority poll meeting ranked_choice score dot_vote stv event], keys
    %w[advice gradients_of_agreement practice_proposal try_loomio question count].each do |unlisted_key|
      refute_includes keys, unlisted_key
    end

    proposal_row = rows.find { |row| row["key"] == "proposal" }
    assert_equal ["Agree", "Abstain", "Disagree"], proposal_row["poll_options"].pluck("name")
    assert_equal true, proposal_row["in_group"]

    majority_row = rows.find { |row| row["key"] == "majority" }
    assert_equal ["Yes", "Abstain", "No"], majority_row["poll_options"].pluck("name")
    assert_equal false, majority_row["in_group"]

    # Removing a default template makes it show as not in_group in the gallery
    @group.update!(hidden_poll_templates: ["proposal"])
    stored.hide!(actor: @admin)
    get :browse, params: { group_id: @group.id }
    assert_response :success
    reloaded_rows = JSON.parse(response.body)
    assert_equal false, reloaded_rows.find { |row| row["key"] == "proposal" }["in_group"]
    reloaded_stored = reloaded_rows.find { |row| row["id"] == stored.id }
    assert_equal false, reloaded_stored["in_group"]
    assert_equal true, reloaded_stored["hidden"]
  end

  test "browse marks legacy defaults in_group and proposal available to add for grandfathered groups" do
    @group.update!(legacy_default_poll_templates: true, hidden_poll_templates: ["check"])

    sign_in @admin
    get :browse, params: { group_id: @group.id }
    assert_response :success

    rows = JSON.parse(response.body)
    assert_equal false, rows.find { |row| row["key"] == "proposal" }["in_group"]
    assert_equal false, rows.find { |row| row["key"] == "check" }["in_group"]
    assert_equal true, rows.find { |row| row["key"] == "consensus" }["in_group"]
    assert_equal true, rows.find { |row| row["key"] == "consent" }["in_group"]
    assert_equal true, rows.find { |row| row["key"] == "majority" }["in_group"]
  end

  # === SHOW ===

  test "show returns a template in user group" do
    template = create_poll_template

    sign_in @admin
    get :show, params: { id: template.id }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal template.id, json['poll_templates'][0]['id']
  end

  test "show returns not found for template not in user groups" do
    other_group = Group.create!(name: "Other #{SecureRandom.hex(4)}", creator: @admin)
    template = create_poll_template(group: other_group, author: @admin)

    sign_in @admin
    get :show, params: { id: template.id }

    assert_response :not_found
  end

  # === CREATE ===

  test "create creates a poll template as admin" do
    sign_in @admin

    assert_difference 'PollTemplate.count', 1 do
      post :create, params: {
        poll_template: {
          group_id: @group.id,
          process_name: "New Poll Process",
          process_subtitle: "New subtitle",
          poll_type: "proposal",
          default_duration_in_days: 5
        }
      }
    end

    assert_response :success
    template = PollTemplate.last
    assert_equal "New Poll Process", template.process_name
    assert_equal @admin.id, template.author_id
    assert_equal "group", template.voter_audience
    refute template.hidden?, "admin-created template should not be auto-hidden"
  end

  test "create and update persist voter_audience on a poll template" do
    sign_in @admin

    post :create, params: {
      poll_template: {
        group_id: @group.id,
        process_name: "Delegates vote",
        process_subtitle: "Only delegates vote",
        poll_type: "proposal",
        default_duration_in_days: 5,
        voter_audience: "delegates"
      }
    }

    assert_response :success
    template = PollTemplate.last
    assert_equal "delegates", template.voter_audience
    assert template.specified_voters_only
    json = JSON.parse(response.body)
    assert_equal "delegates", json["poll_templates"][0]["voter_audience"]

    patch :update, params: {
      id: template.id,
      poll_template: { voter_audience: "group" }
    }

    assert_response :success
    assert_equal "group", template.reload.voter_audience
    assert_not template.specified_voters_only
  end

  test "customizing a built-in template hides the original for the group" do
    @group.update!(hidden_poll_templates: [])
    sign_in @admin

    assert_difference 'PollTemplate.count', 1 do
      post :create, params: { poll_template: {
        group_id: @group.id, key: 'consent', poll_type: 'proposal',
        process_name: 'Our consent process', process_subtitle: 'Customized process',
        default_duration_in_days: 3
      } }
    end

    assert_response :success
    assert_nil PollTemplate.last.key
    assert_equal ['consent'], @group.reload.hidden_poll_templates
  end

  test "create saves STV settings in a poll template" do
    sign_in @admin

    post :create, params: {
      poll_template: {
        group_id: @group.id,
        process_name: "Board election",
        process_subtitle: "Elect three seats",
        poll_type: "stv",
        default_duration_in_days: 7,
        stv_seats: 3,
        stv_method: "meek",
        stv_quota: "hare"
      }
    }

    assert_response :success
    template = PollTemplate.last
    assert_equal [ 3, "meek", "hare" ], [ template.stv_seats, template.stv_method, template.stv_quota ]

    get :export, params: { id: template.id, group_id: @group.id }
    exported = JSON.parse(response.body).dig("loomio_template", "template")
    assert_equal [ 3, "meek", "hare" ], exported.values_at("stv_seats", "stv_method", "stv_quota")
  end

  # Groups save weighted voting in templates for established processes, and
  # polls started from the template copy it.
  test "create saves weighted voting in a poll template" do
    sign_in @admin

    post :create, params: {
      poll_template: {
        group_id: @group.id,
        process_name: "Board vote",
        process_subtitle: "Weighted by board seat",
        poll_type: "proposal",
        default_duration_in_days: 5,
        weighted_voting: true
      }
    }

    assert_response :success
    assert PollTemplate.last.weighted_voting?
    assert_equal true, JSON.parse(response.body).fetch('poll_templates').first.fetch('weighted_voting')
  end

  test "create allows weighted voting with anonymous voting on additive poll types and rejects it on STV" do
    sign_in @admin

    assert_difference 'PollTemplate.count', 1 do
      post :create, params: {
        poll_template: {
          group_id: @group.id,
          process_name: "Secret board vote",
          process_subtitle: "Anonymous",
          poll_type: "proposal",
          default_duration_in_days: 5,
          anonymous: true,
          weighted_voting: true
        }
      }
    end

    assert_response :success
    assert PollTemplate.last.anonymous?
    assert PollTemplate.last.weighted_voting?

    assert_no_difference 'PollTemplate.count' do
      post :create, params: {
        poll_template: {
          group_id: @group.id,
          process_name: "Weighted STV",
          process_subtitle: "STV",
          poll_type: "stv",
          default_duration_in_days: 5,
          anonymous: true,
          weighted_voting: true
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "create denies non-admin when setting disabled" do
    sign_in @user
    post :create, params: {
      poll_template: {
        group_id: @group.id,
        process_name: "Unauthorized",
        process_subtitle: "subtitle",
        poll_type: "proposal",
        default_duration_in_days: 7
      }
    }
    assert_response :forbidden
  end

  test "template creation permission does not extend to topic guests former members or other groups" do
    @group.update!(members_can_create_templates: true)
    %i[guest_normal guest_admin_normal former_member_loud alien].each do |role|
      sign_in users(role)
      assert_no_difference 'PollTemplate.count', role.to_s do
        post :create, params: {poll_template: {
          group_id: @group.id, process_name: 'Reusable proposal', process_subtitle: 'Group process',
          poll_type: 'proposal', default_duration_in_days: 3
        }}
      end
      assert_response :forbidden, role.to_s
    end
  end

  # === EXPORT ===

  test "export returns a portable poll template file" do
    template = create_poll_template(
      process_name: "Consent",
      poll_options: [{ name: "Agree" }, { name: "Object" }],
      anonymous: true,
      hide_results: "until_closed"
    )

    sign_in @user
    get :export, params: { id: template.id, group_id: @group.id }

    assert_response :success
    assert_equal "application/json", response.media_type
    assert_includes response.headers["Content-Disposition"], "#{@group.full_name.parameterize}-consent.json"
    data = JSON.parse(response.body).fetch("loomio_template")
    assert_equal 1, data["version"]
    assert_equal "poll_template", data["type"]
    assert_equal "Consent", data.dig("template", "process_name")
    assert_equal true, data.dig("template", "anonymous")
    assert_equal "until_closed", data.dig("template", "hide_results")
    assert_equal ["Agree", "Object"], data.dig("template", "poll_options").pluck("name")
    refute data["template"].key?("id")
    refute data["template"].key?("group_id")
    refute data["template"].key?("author_id")
  end

  test "export keeps weighted voting and attachment restrictions" do
    template = create_poll_template(process_name: "Weighted", weighted_voting: true, attachments_admin_only: true)

    sign_in @user
    get :export, params: { id: template.id, group_id: @group.id }

    assert_response :success
    assert_equal true, JSON.parse(response.body).dig("loomio_template", "template", "weighted_voting")
    assert_equal true, JSON.parse(response.body).dig("loomio_template", "template", "attachments_admin_only")
  end

  test "export supports built-in poll templates" do
    sign_in @admin
    template = PollTemplateService.default_templates.first

    get :export, params: { id: template.key, group_id: @group.id }

    assert_response :success
    data = JSON.parse(response.body).fetch("loomio_template")
    assert_equal template.process_name, data.dig("template", "process_name")
  end

  test "export does not expose a template from another group" do
    other_group = Group.create!(name: "Other #{SecureRandom.hex(4)}", creator: @user)
    template = create_poll_template(group: other_group, author: @user)

    sign_in @admin
    get :export, params: { id: template.id, group_id: @group.id }

    assert_response :not_found
  end

  # === UPDATE ===

  test "update modifies a poll template as admin" do
    template = create_poll_template

    sign_in @admin
    put :update, params: {
      id: template.id,
      poll_template: { process_name: "Updated Process" }
    }

    assert_response :success
    template.reload
    assert_equal "Updated Process", template.process_name
  end

  # === DESTROY ===

  test "destroy discards a poll template as admin" do
    template = create_poll_template

    sign_in @admin
    assert_no_difference 'PollTemplate.count' do
      delete :destroy, params: { id: template.id }
    end
    assert_response :success
    assert template.reload.discarded?
    assert_equal @admin.id, template.discarded_by
  end

  test "destroy denies non-admin non-author" do
    template = create_poll_template

    sign_in @user
    delete :destroy, params: { id: template.id }
    assert_response :forbidden
  end

  test "destroy denies non-member" do
    other_user = User.create!(name: "Outsider #{SecureRandom.hex(4)}", email: "outsider_#{SecureRandom.hex(4)}@example.com", email_verified: true)
    template = create_poll_template

    sign_in other_user
    delete :destroy, params: { id: template.id }
    assert_response :not_found
  end

  # === HIDE / UNHIDE ===

  test "hide hides a poll template as admin" do
    template = create_poll_template

    sign_in @admin
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    assert template.hidden?
    assert_equal @admin.id, template.hider_id
  end

  test "unhide restores a hidden poll template as admin" do
    template = create_poll_template
    template.hide!

    sign_in @admin
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    refute template.hidden?
    assert_nil template.hider_id
  end

  test "hide denies non-admin non-author" do
    template = create_poll_template

    sign_in @user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  test "unhide denies non-admin non-author" do
    template = create_poll_template
    template.hide!

    sign_in @user
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  test "hide denies non-member" do
    other_user = User.create!(name: "Outsider #{SecureRandom.hex(4)}", email: "outsider_#{SecureRandom.hex(4)}@example.com", email_verified: true)
    template = create_poll_template

    sign_in other_user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :not_found
  end

  # === HIDE / UNHIDE (default templates) ===

  test "hide hides a default template for the group" do
    sign_in @admin
    post :hide, params: { group_id: @group.id, key: "practice_proposal" }
    assert_response :success

    @group.reload
    assert_includes @group.hidden_poll_templates, "practice_proposal"
  end

  test "unhide restores a hidden default template" do
    @group.hidden_poll_templates = ["practice_proposal"]
    @group.save!

    sign_in @admin
    post :unhide, params: { group_id: @group.id, key: "practice_proposal" }
    assert_response :success

    @group.reload
    refute_includes @group.hidden_poll_templates, "practice_proposal"
  end

  test "hide denies non-admin" do
    sign_in @user
    post :hide, params: { group_id: @group.id, key: "practice_proposal" }
    assert_response :not_found
  end

  test "unhide denies non-admin" do
    @group.hidden_poll_templates = ["practice_proposal"]
    @group.save!

    sign_in @user
    post :unhide, params: { group_id: @group.id, key: "practice_proposal" }
    assert_response :not_found
  end

  # === POSITIONS ===

  test "positions updates default template ordering by key" do
    sign_in @admin
    post :positions, params: { group_id: @group.id, ids: ["poll", "check"] }
    assert_response :success

    @group.reload
    assert_equal 0, @group.poll_template_positions["poll"]
    assert_equal 1, @group.poll_template_positions["check"]
  end

  test "positions denies non-admin" do
    sign_in @user
    post :positions, params: { group_id: @group.id, ids: ["proposal"] }
    assert_response :not_found
  end

  # === SETTINGS ===

  test "settings updates categorize_poll_templates" do
    sign_in @admin
    post :settings, params: { group_id: @group.id, categorize_poll_templates: false }
    assert_response :success
  end

  test "settings denies non-admin" do
    sign_in @user
    post :settings, params: { group_id: @group.id, categorize_poll_templates: false }
    assert_response :not_found
  end

  # === MEMBERS_CAN_CREATE_TEMPLATES ===

  test "member can create poll template when setting enabled" do
    @group.update!(members_can_create_templates: true)

    sign_in @user
    assert_difference 'PollTemplate.count', 1 do
      post :create, params: {
        poll_template: {
          group_id: @group.id,
          process_name: "Member Poll Template",
          process_subtitle: "subtitle",
          poll_type: "proposal",
          default_duration_in_days: 7
        }
      }
    end

    assert_response :success
    template = PollTemplate.last
    assert_equal @user.id, template.author_id
    assert_not template.hidden?, "member-created template should not be auto-hidden"
  end

  test "admin-created poll template is not auto-hidden" do
    @group.update!(members_can_create_templates: true)

    sign_in @admin
    post :create, params: {
      poll_template: {
        group_id: @group.id,
        process_name: "Admin Poll Template",
        process_subtitle: "subtitle",
        poll_type: "proposal",
        default_duration_in_days: 7
      }
    }

    assert_response :success
    template = PollTemplate.last
    refute template.hidden?, "admin-created template should not be auto-hidden"
  end

  test "member can edit own poll template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @user)

    sign_in @user
    put :update, params: {
      id: template.id,
      poll_template: { process_name: "Updated by Member" }
    }

    assert_response :success
    template.reload
    assert_equal "Updated by Member", template.process_name
  end

  test "member cannot edit another member's poll template" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @admin)

    sign_in @user
    put :update, params: {
      id: template.id,
      poll_template: { process_name: "Unauthorized Edit" }
    }

    assert_response :forbidden
  end

  test "member can hide own poll template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @user)

    sign_in @user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    assert template.hidden?
  end

  test "member can unhide own poll template when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @user)
    template.hide!

    sign_in @user
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :success

    template.reload
    refute template.hidden?
  end

  test "member can discard own poll template through delete when setting enabled" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @user)

    sign_in @user
    assert_no_difference 'PollTemplate.count' do
      delete :destroy, params: { id: template.id }
    end
    assert_response :success
    assert template.reload.discarded?
    assert_equal @user.id, template.discarded_by
  end

  test "member cannot hide another member's poll template" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @admin)

    sign_in @user
    post :hide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  test "member cannot unhide another member's poll template" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @admin)
    template.hide!

    sign_in @user
    post :unhide, params: { id: template.id, group_id: @group.id }
    assert_response :forbidden
  end

  test "member cannot destroy another member's poll template" do
    @group.update!(members_can_create_templates: true)
    template = create_poll_template(author: @admin)

    sign_in @user
    assert_no_difference 'PollTemplate.count' do
      delete :destroy, params: { id: template.id }
    end
    assert_response :forbidden
  end
end
