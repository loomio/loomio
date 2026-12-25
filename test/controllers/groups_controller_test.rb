require 'test_helper'

class GroupsControllerTest < ActionController::TestCase
  setup do
    hex = SecureRandom.hex(4)
    @user = User.create!(name: "grpuser#{hex}", email: "grpuser#{hex}@example.com", username: "grpuser#{hex}", email_verified: true)
    @group = Group.new(name: "grpctrl#{hex}", handle: "grpctrl#{hex}", group_privacy: 'closed')
    @group.creator = @user
    @group.save!
    ActionMailer::Base.deliveries.clear
  end

  # Index tests
  test "index works" do
    get :index
    assert_response 200
  end

  test "static index pages matching groups by member count and clamps pages beyond the end" do
    prefix = "Pagination #{SecureRandom.hex(4)}"
    members = users(:member_normal, :guest_quiet, :guest_normal)
    groups = 3.times.map do |index|
      group = Group.create!(name: "#{prefix} #{index}", creator: @user, group_privacy: 'open', listed_in_explore: true)
      members.first(3 - index).each { |member| group.add_member!(member) }
      group
    end

    get :index, params: {q: prefix, limit: 2, page: 1, export: 1}
    assert_response :success
    assert_equal groups.first(2).map(&:name), css_select('.v-card__title').map(&:text)

    [2, 99].each do |page|
      get :index, params: {q: prefix, limit: 2, page: page, export: 1}
      assert_response :success
      assert_equal [groups.last.name], css_select('.v-card__title').map(&:text)
    end
  end

  test "index allows logged out when restriction disabled" do
    AppConfig.stub(:app_features, { restrict_explore_to_signed_in_users: false }) do
      get :index
      assert_response 200
    end
  end

  test "index prevents logged out when restriction enabled" do
    AppConfig.stub(:app_features, { restrict_explore_to_signed_in_users: true }) do
      get :index
      assert_response 401
    end
  end

  test "index allows signed in when restriction enabled" do
    sign_in @user
    AppConfig.stub(:app_features, { restrict_explore_to_signed_in_users: true }) do
      get :index
      assert_response 200
    end
  end

  # Show - secret group
  test "show secret group 200 for member" do
    @group.update(group_privacy: 'secret')
    @group.add_member!(@user)
    sign_in @user
    get :show, params: { key: @group.key }
    assert_response 200
    assert_equal @group, assigns(:group)
  end

  test "secret group handles and keys deny guests revoked members outsiders and unrelated instance admins" do
    group = groups(:group)
    group.update!(group_privacy: 'secret', description: 'Private group page description')
    actors = users(:guest_normal, :former_member_guest, :former_member_loud, :former_guest_loud, :alien, :server_admin)
    [nil, *actors].each do |actor|
      sign_out
      sign_in actor if actor
      [{id: group.handle}, {key: group.key}].each do |params|
        get :show, params: params

        assert_response :forbidden
        refute_includes response.body, group.description
      end
    end
  end

  test "show 404 for non-existent group" do
    get :show, params: { key: 'doesnotexist' }
    assert_response 404
    assert_nil assigns(:group)
  end

  # Show - closed group
  test "show closed group 200 for member" do
    @group.add_member!(@user)
    sign_in @user
    get :show, params: { key: @group.key }
    assert_response 200
    assert_equal @group, assigns(:group)
  end

  test "show closed group 200 for non-logged in" do
    get :show, params: { key: @group.key }
    assert_response 200
    assert_equal @group, assigns(:group)
    assert_select "link[rel='canonical'][href=?]", group_url(@group)
    assert_select "meta[property='og:url'][content=?]", group_url(@group)
  end

  test "secret group is noindex and canonicalized for a member" do
    @group.update!(group_privacy: 'secret')
    @group.add_member!(@user)
    sign_in @user

    get :show, params: { key: @group.key, sign_in: 1 }

    assert_response 200
    assert_select "link[rel='canonical'][href=?]", group_url(@group)
    assert_select "meta[name='robots'][content='noindex,follow']"
    assert_select '#initial-data', count: 1
    assert_select '#loading-placeholder', count: 1
  end

  test "show closed group 200 for non-member" do
    sign_in @user
    get :show, params: { key: @group.key }
    assert_response 200
    assert_equal @group, assigns(:group)
  end

  test "static export lists public discussions and excludes private discussions" do
    @group.update!(discussion_privacy_options: "public_or_private")
    @group.add_admin!(@user)
    public_discussions = 2.times.map do |index|
      DiscussionService.create(
        params: {
          title: "Public group page discussion #{index}",
          group_id: @group.id,
          private: false
        },
        actor: @user
      )
    end
    private_discussion = DiscussionService.create(
      params: {
        title: "Private group page discussion",
        group_id: @group.id,
        private: true
      },
      actor: @user
    )
    sign_in @user

    get :show, params: { id: @group.handle, export: 1 }

    assert_response :success
    public_discussions.each { |discussion| assert_includes response.body, discussion.title }
    refute_includes response.body, private_discussion.title
    assert_select '#initial-data', count: 0
  end

  test "print view renders group threads polls and members for members while hiding private data from outsiders" do
    @group.update!(discussion_privacy_options: "public_or_private")
    @group.add_admin!(@user)
    public_discussion = DiscussionService.create(
      params: { title: "Public print thread", group_id: @group.id, private: false },
      actor: @user
    )
    private_discussion = DiscussionService.create(
      params: { title: "Private print thread", group_id: @group.id, private: true },
      actor: @user
    )

    # Logged-out visitor on a closed group sees only public thread and no member directory
    get :show, params: { key: @group.key, print: 1 }
    assert_response :success
    assert_equal "noindex", response.headers["X-Robots-Tag"]
    assert_match(/\A<!doctype html>/i, response.body)
    assert_includes response.body, public_discussion.title
    assert_not_includes response.body, private_discussion.title
    assert_not_includes response.body, 'id="members"'

    # Group member sees both public and private threads plus members directory
    sign_in @user
    get :show, params: { key: @group.key, print: 1 }
    assert_response :success
    assert_includes response.body, public_discussion.title
    assert_includes response.body, private_discussion.title
    assert_includes response.body, 'id="members"'
    assert_includes response.body, @user.name
    assert_not_includes response.body, @user.email
  end

  test "show closed group 404 for non-existent" do
    get :show, params: { key: 'doesnotexist' }
    assert_response 404
    assert_nil assigns(:group)
  end

  # XML feeds
  test "signed in displays xml feed" do
    @group.add_member!(@user)
    sign_in @user
    get :show, params: { key: @group.key }, format: :xml
    assert_response 200
    assert_equal @group, assigns(:group)
  end

  test "displays xml feed" do
    get :show, params: { key: @group.key }, format: :xml
    assert_response 200
    assert_equal @group, assigns(:group)
  end

  test "displays xml error when group not found" do
    get :show, params: { key: :notakey }, format: :xml
    assert_response 404
  end

  # Export
  test "queues HTML export for admin" do
    sign_in @user
    @group.add_admin!(@user)
    assert_enqueued_with(job: GroupExportHtmlWorker, args: [@group.id, @user.id]) do
      get :export, params: { key: @group.key }, format: :html
    end
    assert_response :redirect
  end

  test "does not allow non-admins to see export" do
    sign_in @user
    get :export, params: { key: @group.key }, format: :html
    assert_response 302

    get :export, params: { key: @group.key }, format: :csv
    assert_response 302
  end

  test "does not allow admins to export a discarded group" do
    sign_in @user
    @group.add_admin!(@user)
    @group.discard!

    get :export, params: { key: @group.key }, format: :html

    assert_response 302
  end

  # Handle redirects
  test "show renders group by current handle" do
    @group.update!(handle: "current-handle-#{SecureRandom.hex(4)}")
    sign_in @user
    @group.add_member!(@user)
    get :show, params: { id: @group.handle }
    assert_response 200
    assert_equal @group, assigns(:group)
  end

  test "show redirects retired handle to current handle" do
    @group.add_admin!(@user)
    old_handle = @group.handle
    new_handle = "new-handle-#{SecureRandom.hex(4)}"
    GroupService.update_handle(group: @group, handle: new_handle, actor: @user)

    sign_in @user
    @group.add_member!(@user)
    get :show, params: { id: old_handle }
    assert_response 301
    assert_redirected_to group_handle_path(new_handle)
  end

  test "show redirect preserves query parameters" do
    @group.add_admin!(@user)
    old_handle = @group.handle
    new_handle = "new-handle-qs-#{SecureRandom.hex(4)}"
    GroupService.update_handle(group: @group, handle: new_handle, actor: @user)

    sign_in @user
    @group.add_member!(@user)
    get :show, params: { id: old_handle, foo: 'bar' }
    assert_response 301
    assert_redirected_to group_handle_path(new_handle, foo: 'bar')
  end

  test "old handle redirect returns 403 for secret group if unauthorized" do
    @group.add_admin!(@user)
    old_handle = @group.handle
    new_handle = "new-handle-secret-#{SecureRandom.hex(4)}"
    @group.update!(group_privacy: 'secret')
    GroupService.update_handle(group: @group, handle: new_handle, actor: @user)

    # user is not a member of the secret group
    alien = User.create!(name: "alienghr#{SecureRandom.hex(4)}", email: "alienghr#{SecureRandom.hex(4)}@example.com", username: "alienghr#{SecureRandom.hex(4)}", email_verified: true)
    sign_in alien
    get :show, params: { id: old_handle }
    assert_response 403
  end

  test "show returns 404 for unknown handle" do
    get :show, params: { id: "nonexistent-handle-#{SecureRandom.hex(4)}" }
    assert_response 404
  end
end
