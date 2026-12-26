require 'test_helper'

class PollsControllerTest < ActionController::TestCase
  setup do
    hex = SecureRandom.hex(4)
    @user = User.create!(name: "polluser#{hex}", email: "polluser#{hex}@example.com", username: "polluser#{hex}", email_verified: true)
    @alien = User.create!(name: "another#{hex}", email: "another#{hex}@example.com", username: "another#{hex}", email_verified: true)
    @group = Group.new(name: "pollgroup#{hex}", group_privacy: 'closed', is_visible_to_public: true, discussion_privacy_options: 'public_or_private')
    @group.creator = @user
    @group.save!
    @group.add_member!(@user)

    @discussion = DiscussionService.create(params: { title: "Discussion #{hex}", group_id: @group.id, private: false }, actor: @user)

    @poll = PollService.create(params: {
      title: "Poll #{hex}",
      poll_type: 'proposal',
      topic_id: @discussion.topic.id,
      opening_at: Time.current, closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree abstain]
    }, actor: @user)
    ActionMailer::Base.deliveries.clear
  end

  test "shows a poll page titled with the poll title" do
    sign_in @user
    get :show, params: { key: @poll.key }
    assert_response 200
    assert_includes response.body, "<title>#{@poll.title}</title>"
    assert_select '#initial-data', count: 1
    data = JSON.parse(Nokogiri::HTML(response.body).at_css('#initial-data').text)
    window = data['requests'].find { |request| request['params'].key?('poll_key') }
    assert_includes window['records']['polls'].pluck('id'), @poll.id
    assert_includes window['records']['topics'].pluck('id'), @discussion.topic_id
  end

  test "does not show a poll page to users who cannot see the poll" do
    @discussion.topic.update!(private: true)
    sign_in @alien
    get :show, params: { key: @poll.key }
    assert_response 403
    assert_not_includes response.body, @poll.title
  end

  test "former group members cannot open or export their own private polls" do
    @discussion.topic.update!(private: true)
    MembershipService.revoke(membership: @group.membership_for(@user), actor: @user)
    sign_in @user.reload

    get :show, params: {key: @poll.key}
    assert_response :forbidden
    assert_not_includes response.body, @poll.title

    %i[html csv xlsx blt].each do |format|
      get :export, params: {key: @poll.key}, format: format
      assert_response :redirect
      assert_not_includes response.body, @poll.title
    end
  end

  test "displays html export" do
    sign_in @user
    get :export, params: { key: @poll.key }
    assert_response 200
    assert_includes response.body, @poll.title
  end

  test "displays csv export" do
    sign_in @user
    get :export, params: { key: @poll.key }, format: :csv
    assert_response 200
    assert_includes response.body, @poll.title
  end

  test "displays xlsx export" do
    sign_in @user
    get :export, params: { key: @poll.key }, format: :xlsx
    assert_response 200
    assert_equal XlsxExport::MIME_TYPE, response.media_type
    assert_includes response.headers["Content-Disposition"], ".xlsx"
  end

  test 'until-vote HTML and CSV exports include votes before the reader votes' do
    @poll.update!(hide_results: 'until_vote')
    voter = @poll.stances.latest.find_by!(participant_id: @user.id)
    voter.choice = @poll.poll_option_names.first
    voter.reason = 'Export before voting marker'
    StanceService.create(stance: voter, actor: @user)
    @group.add_member!(@alien)
    sign_in @alien

    [:html, :csv].each do |format|
      get :export, params: {key: @poll.key}, format: format
      assert_response :success
      assert_includes response.body, 'Export before voting marker'
    end

    @poll.update!(hide_results: 'until_closed')
    [:csv, :xlsx].each do |format|
      get :export, params: {key: @poll.key}, format: format
      assert_response :redirect
      refute_includes response.body, 'Export before voting marker'
    end
  end

  test "unsubscribe token does not authorize a private poll export" do
    @discussion.topic.update!(private: true)
    @user.update_columns(unsubscribe_token: 'poll-export-unsubscribe-token')

    get :export, params: {
      key: @poll.key,
      unsubscribe_token: @user.unsubscribe_token
    }, format: :csv

    assert_response :redirect
  end

  test "does not show export to users who cannot see the poll" do
    @discussion.topic.update!(private: true)
    sign_in @alien
    get :export, params: { key: @poll.key }
    assert_response 302
  end

  test "export_voters allows only poll admins on unclosed polls and never leaks participation status" do
    @group.add_admin!(@user)
    member = User.create!(name: "member#{SecureRandom.hex(4)}", email: "member#{SecureRandom.hex(4)}@example.com", username: "member#{SecureRandom.hex(4)}", email_verified: true)
    @group.add_member!(member)
    @group.membership_for(@user).update!(weight: BigDecimal("3"))
    @group.membership_for(member).update!(weight: BigDecimal("2"))

    poll = PollService.create(params: {
      title: "Weighted Draft",
      poll_type: "proposal",
      topic_id: @discussion.topic.id,
      anonymous: true,
      weighted_voting: true,
      closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: @user)

    sign_in @user
    get :export_voters, params: { key: poll.key }, format: :csv
    assert_response :success
    assert_includes response.body, "vote_weight_eligible"
    assert_not_includes response.body, "vote_cast"

    get :export_voters, params: { key: poll.key }, format: :xlsx
    assert_response :success
    assert_equal XlsxExport::MIME_TYPE, response.media_type

    sign_in member
    get :export_voters, params: { key: poll.key }, format: :csv
    assert_response :redirect
  end

  test "export_voters denies signed-out visitors on public polls" do
    @group.add_admin!(@user)
    poll = PollService.create(params: {
      title: "Public Weighted Draft",
      poll_type: "proposal",
      topic_id: @discussion.topic.id,
      anonymous: true,
      weighted_voting: true,
      closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: @user)

    get :export_voters, params: { key: poll.key }, format: :csv
    assert_response :redirect
  end

  test "export_voters denies named unweighted polls" do
    @group.add_admin!(@user)
    poll = PollService.create(params: {
      title: "Named Unweighted",
      poll_type: "proposal",
      topic_id: @discussion.topic.id,
      closing_at: 3.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: @user)

    sign_in @user
    get :export_voters, params: { key: poll.key }, format: :csv
    assert_response :redirect
  end
end
