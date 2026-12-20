require 'test_helper'

class Api::V1::BookmarksBatchControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @member = users(:member_normal)
    @discussion = discussions(:discussion)
    @group = @discussion.group
    sign_in_as(@admin)
  end

  test 'batch discard soft-deletes bookmarks with reciprocal undo and supports select_all' do
    c1 = create_comment(@admin, 'First bookmarkable comment')
    c2 = create_comment(@admin, 'Second bookmarkable comment')
    c3 = create_comment(@admin, 'Third bookmarkable comment')

    b1 = Bookmark.create!(user: @admin, bookmarkable: c1)
    b2 = Bookmark.create!(user: @admin, bookmarkable: c2)
    b3 = Bookmark.create!(user: @admin, bookmarkable: c3)

    delete '/api/v1/bookmarks/discard', params: {
      bookmark_ids: [b1.id, b2.id]
    }, as: :json
    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 2, body.dig('meta', 'updated_count')
    assert b1.reload.discarded?
    assert b2.reload.discarded?
    refute b3.reload.discarded?

    undo = body.dig('meta', 'undo')
    assert_equal 'bookmarks/undiscard', undo['endpoint']
    assert_equal [b1.id, b2.id].sort, undo.dig('params', 'bookmark_ids')

    patch "/api/v1/#{undo['endpoint']}", params: undo['params'], as: :json
    assert_response :success
    refute b1.reload.discarded?
    refute b2.reload.discarded?

    # Select all within group with exclusion
    delete '/api/v1/bookmarks/discard', params: {
      select_all: true,
      filter_params: { group_id: @group.id },
      excluded_bookmark_ids: [b3.id]
    }, as: :json
    assert_response :success
    assert b1.reload.discarded?
    assert b2.reload.discarded?
    refute b3.reload.discarded?
  end

  test 'batch discard rejects another users bookmark all-or-nothing' do
    c1 = create_comment(@admin, 'Shared comment')
    mine = Bookmark.create!(user: @admin, bookmarkable: c1)
    theirs = Bookmark.create!(user: @member, bookmarkable: c1)

    delete '/api/v1/bookmarks/discard', params: {
      bookmark_ids: [mine.id, theirs.id]
    }, as: :json
    assert_response :forbidden
    refute mine.reload.discarded?
    refute theirs.reload.discarded?
  end

  private

  def sign_in_as(user)
    user.update!(password: 'TestPassword123!', legal_accepted_at: Time.current)
    post '/api/v1/sessions', params: { user: { email: user.email, password: 'TestPassword123!' } }, as: :json
    assert_response :success
    refute response.parsed_body['incomplete']
  end

  def create_comment(author, body)
    comment = Comment.new(body: body, parent: @discussion, author: author)
    CommentService.create(comment: comment, actor: author)
    comment
  end
end
