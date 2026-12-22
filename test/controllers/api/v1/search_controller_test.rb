require 'test_helper'

class Api::V1::SearchControllerTest < ActionController::TestCase
  setup do
    @user = users(:user)
    @group = groups(:group)
    @group.add_member!(@user) unless @group.members.include?(@user)

    @discussion = discussions(:discussion)
    @discussion.update!(title: "findme discussion")
    @comment = Comment.new(parent: @discussion, body: "findme in comment")
    CommentService.create(comment: @comment, actor: @user)

    @poll = PollService.create(params: {
      title: "findme poll",
      poll_type: "proposal",
      topic_id: @discussion.topic.id,
      specified_voters_only: true,
      opening_at: Time.current, closing_at: 5.days.from_now,
      poll_option_names: [ "findme" ]
    }, actor: @user)
    @poll.update!(closed_at: 1.day.ago)

    @outcome = Outcome.new(
      poll: @poll,
      author: @user,
      statement: "findme outcome"
    )
    OutcomeService.create(outcome: @outcome, actor: @user)

    # Rebuild search documents after topic_items are created
    PgSearch::Document.delete_all
    [ Discussion, Comment, Poll, Outcome ].each(&:rebuild_pg_search_documents)
    PgSearch::Document.connection.execute <<~SQL
      INSERT INTO pg_search_words (word, document_count)
      VALUES
        ('democracia', 100),
        ('participativa', 100),
        ('whakawhanaungatanga', 100),
        ('демократия', 100),
        ('findme', 100),
        ('findguestdiscussion', 100),
        ('findprivatesubgroup', 100),
        ('confidential', 100)
      ON CONFLICT (word) DO UPDATE SET document_count = EXCLUDED.document_count
    SQL
  end

  test "returns visible records for group member" do
    sign_in @user

    get :index, params: { query: "findme" }
    results = JSON.parse(response.body)['search_results']

    assert results.any? { |r| r['searchable_type'] == 'Discussion' && r['searchable_id'] == @discussion.id }
    assert results.any? { |r| r['searchable_type'] == 'Comment' }
    assert results.any? { |r| r['searchable_type'] == 'Poll' }
    assert results.any? { |r| r['searchable_type'] == 'Outcome' }
  end

  test 'searching a group while signed out returns no results' do
    discussion = discussions(:public_discussion)
    discussion.update!(title: 'findme public discussion')

    get :index, params: { query: 'findme', group_id: discussion.group_id }

    assert_response :success
    assert_empty JSON.parse(response.body).fetch('search_results')
  end

  test 'poll comments stay searchable while until-closed vote reasons wait for closing' do
    @poll.update!(closed_at: nil, hide_results: 'until_closed')
    stance = @poll.stances.create!(participant: @user, inviter: @user, latest: true)
    stance.choice = @poll.poll_option_names.first
    stance.reason = 'confidential vote reason'
    StanceService.create(stance: stance, actor: @user)
    comment = CommentService.create(comment: Comment.new(parent: @poll, body: 'findme ordinary comment'), actor: @user)
    nested = CommentService.create(comment: Comment.new(parent: comment, body: 'findme nested comment'), actor: @user)
    ReindexPollWorker.perform_now(@poll.id)
    assert_not PgSearch::Document.exists?(searchable: stance)
    sign_in users(:admin)

    [{query: 'findme'}, {author_id: @user.id}].each do |params|
      get :index, params: params
      assert_response :success
      ids = response.parsed_body.fetch('search_results').filter_map { |row| row['searchable_id'] if row['searchable_type'] == 'Comment' }
      assert_includes ids, comment.id
      assert_includes ids, nested.id
      refute_includes response.body, 'confidential'
    end

    PollService.close(poll: @poll, actor: @user)
    ReindexPollWorker.perform_now(@poll.id)
    get :index, params: {query: 'confidential'}
    assert response.parsed_body.fetch('search_results').any? { |row| row['searchable_type'] == 'Stance' && row['searchable_id'] == stance.id }
  end

  test "standalone poll results do not advertise a discussion sequence" do
    poll = PollService.create(params: {
      title: "standalonefindme poll",
      poll_type: "proposal",
      group_id: @group.id,
      specified_voters_only: true,
      opening_at: Time.current, closing_at: 5.days.from_now,
      poll_option_names: [ "agree", "disagree" ]
    }, actor: @user)
    poll.update_pg_search_document

    sign_in @user
    get :index, params: { query: "standalonefindme" }

    result = JSON.parse(response.body).fetch('search_results').find do |record|
      record['searchable_type'] == 'Poll' && record['searchable_id'] == poll.id
    end
    assert_not_nil result
    assert_nil result['discussion_key']
    assert_nil result['discussion_title']
    assert_nil result['sequence_id']
    assert_equal poll.key, result['poll_key']
    assert_equal poll.title, result['poll_title']

    sign_in users(:alien)
    get :index, params: { query: "standalonefindme" }

    inaccessible_results = JSON.parse(response.body).fetch('search_results')
    refute inaccessible_results.any? { |record| record['searchable_id'] == poll.id }
  end

  test "does not return stale documents for a legacy discarded discussion" do
    @discussion.update_columns(discarded_at: Time.current)
    assert PgSearch::Document.where(discussion_id: @discussion.id).exists?

    sign_in @user
    get :index, params: { query: 'findmee' }

    results = JSON.parse(response.body)['search_results']
    refute results.any? { |result| result['discussion_key'] == @discussion.key }
  end

  test "does not return records from a discarded topic" do
    @discussion.topic.update_columns(discarded_at: Time.current)
    assert PgSearch::Document.where(topic_id: @discussion.topic.id).exists?

    sign_in @user
    get :index, params: { query: 'findmee' }

    results = JSON.parse(response.body)['search_results']
    refute results.any? { |result| result['discussion_key'] == @discussion.key }
  end

  test "parent members find public subgroup threads without gaining private thread access" do
    subgroup = groups(:parent_join_subgroup)
    subgroup.parent.update!(group_privacy: 'closed')
    subgroup.update!(group_privacy: 'closed', discussion_privacy_options: 'public_or_private')
    discussions = [false, true].map do |private|
      discussion = DiscussionService.create(
        params: {group_id: subgroup.id, title: 'findme subgroup thread', private: private},
        actor: users(:subgroup_user)
      )
      discussion.update_pg_search_document
      discussion
    end
    public_discussion, private_discussion = discussions
    assert_not subgroup.is_visible_to_parent_members?
    sign_in users(:member_normal)

    [{}, {group_id: subgroup.id}, {org_id: subgroup.parent_id}].each do |scope|
      get :index, params: scope.merge(query: 'findme')
      assert_response :success
      ids = JSON.parse(response.body).fetch('search_results').filter_map do |result|
        result['searchable_id'] if result['searchable_type'] == 'Discussion'
      end
      assert_includes ids, public_discussion.id, scope.inspect
      assert_not_includes ids, private_discussion.id, scope.inspect
    end
    assert_not users(:member_normal).can?(:show, private_discussion)
  end

  test "respects parent member access to private subgroup discussions" do
    subgroup = groups(:subgroup)
    subgroup.update_columns(
      is_visible_to_parent_members: true,
      parent_members_can_see_discussions: false
    )
    discussion = DiscussionService.create(
      params: {
        group_id: subgroup.id,
        title: "findprivatesubgroup",
        private: true
      },
      actor: users(:admin)
    )
    discussion.update_pg_search_document

    sign_in users(:member)
    get :index, params: { query: "findprivatesubgrop" }

    results = JSON.parse(response.body)['search_results']
    refute results.any? { |result| result['searchable_id'] == discussion.id }

    subgroup.update_columns(parent_members_can_see_discussions: true)
    get :index, params: { query: "findprivatesubgrop" }

    results = JSON.parse(response.body)['search_results']
    assert results.any? { |result| result['searchable_id'] == discussion.id }
  end

  test "returns direct discussions only to guests" do
    discussion = DiscussionService.build(
      params: {
        title: "findguestdiscussion",
        private: true,
        description_format: "html"
      },
      actor: users(:admin)
    )
    discussion.save!(validate: false)
    discussion.create_missing_created_topic_item!
    discussion.add_guest!(@user, discussion.author)
    discussion.update_pg_search_document

    sign_in @user
    get :index, params: { query: "findguestdiscussion" }

    results = JSON.parse(response.body)['search_results']
    assert results.any? { |result| result['searchable_id'] == discussion.id }

    sign_in users(:alien)
    get :index, params: { query: "findguestdiscussion" }

    results = JSON.parse(response.body)['search_results']
    refute results.any? { |result| result['searchable_id'] == discussion.id }

    sign_in @user
    get :index, params: { query: "findguestdiscusison" }

    results = JSON.parse(response.body)['search_results']
    assert results.any? { |result| result['searchable_id'] == discussion.id }

    sign_in users(:alien)
    get :index, params: { query: "findguestdiscusison" }

    results = JSON.parse(response.body)['search_results']
    refute results.any? { |result| result['searchable_id'] == discussion.id }
  end

  test "returns group filtered records" do
    sign_in @user

    get :index, params: { query: "findmee", group_id: @group.id }
    results = JSON.parse(response.body)['search_results']

    assert results.any? { |r| r['searchable_type'] == 'Discussion' && r['searchable_id'] == @discussion.id }
  end

  test "filters by group id" do
    sign_in @user
    other_group = groups(:alien_group)
    other_group.add_member!(@user) unless other_group.members.include?(@user)

    get :index, params: { query: "findme", group_id: other_group.id }
    results = JSON.parse(response.body)['search_results']

    assert_not results.any? { |r| r['searchable_id'] == @discussion.id }
  end

  test "handles empty query" do
    sign_in @user

    get :index, params: { query: "" }

    assert_response :success
    results = JSON.parse(response.body)['search_results']
    assert_equal 0, results.length
  end

  test "handles an order without a search query" do
    sign_in @user

    get :index, params: { order: "f" }

    assert_response :success
    assert_empty JSON.parse(response.body).fetch('search_results')
  end

  test "returns recent visible activity by author without a search query" do
    @poll.update!(details: 'Poll activity details')
    @poll.update_pg_search_document
    sign_in @user

    get :index, params: {
      author_id: @user.id,
      types: "Discussion,Comment,Poll",
      order: "authored_at_desc"
    }
    results = JSON.parse(response.body)['search_results']

    assert results.any? { |result| result['searchable_type'] == 'Comment' && result['searchable_id'] == @comment.id }
    assert results.any? { |result| result['searchable_type'] == 'Poll' && result['searchable_id'] == @poll.id }
    assert results.all? { |result| result['author_id'] == @user.id }
    assert results.all? { |result| %w[Discussion Comment Poll].include?(result['searchable_type']) }
    assert_equal results.map { |result| result['authored_at'] }.sort.reverse,
                 results.map { |result| result['authored_at'] }
    assert_equal 'findme in comment', results.find { |result| result['searchable_type'] == 'Comment' }['highlight']
    assert_equal 'Poll activity details', results.find { |result| result['searchable_type'] == 'Poll' }['highlight']
  end

  test "filters author activity through the current user's visible topics" do
    author = users(:alien)
    @group.add_member!(author)
    visible_discussion = DiscussionService.create(
      params: { group_id: @group.id, title: 'Visible author activity', private: true },
      actor: author
    )
    visible_discussion.update_pg_search_document

    inaccessible_discussion = discussions(:alien_discussion)
    inaccessible_discussion.update_pg_search_document
    inaccessible_comment = Comment.new(parent: inaccessible_discussion, body: 'Inaccessible author comment')
    CommentService.create(comment: inaccessible_comment, actor: author)
    inaccessible_poll = PollService.create(params: {
      title: 'Inaccessible author poll',
      poll_type: 'proposal',
      group_id: groups(:alien_group).id,
      specified_voters_only: true,
      opening_at: Time.current, closing_at: 5.days.from_now,
      poll_option_names: %w[agree disagree]
    }, actor: author)
    inaccessible_poll.update_pg_search_document

    sign_in @user
    get :index, params: {
      author_id: author.id,
      types: "Discussion,Comment,Poll"
    }
    results = JSON.parse(response.body)['search_results']

    assert results.any? { |result| result['searchable_type'] == 'Discussion' && result['searchable_id'] == visible_discussion.id }
    refute results.any? { |result| result['searchable_type'] == 'Discussion' && result['searchable_id'] == inaccessible_discussion.id }
    refute results.any? { |result| result['searchable_type'] == 'Comment' && result['searchable_id'] == inaccessible_comment.id }
    refute results.any? { |result| result['searchable_type'] == 'Poll' && result['searchable_id'] == inaccessible_poll.id }
  end

  test "only returns public author activity to signed-out users" do
    author = users(:admin)
    public_discussion = discussions(:public_discussion)
    public_discussion.update_pg_search_document
    @discussion.update_pg_search_document

    sign_out
    get :index, params: {
      author_id: author.id,
      types: "Discussion,Comment,Poll"
    }
    results = JSON.parse(response.body)['search_results']

    assert results.any? { |result| result['searchable_type'] == 'Discussion' && result['searchable_id'] == public_discussion.id }
    refute results.any? { |result| result['searchable_type'] == 'Discussion' && result['searchable_id'] == @discussion.id }
  end

  test "returns search results in json format" do
    sign_in @user

    get :index, params: { query: "findme" }, format: :json

    assert_response :success
    json = JSON.parse(response.body)
    assert_includes json.keys, 'search_results'
  end

  test "returns a result when multiple search terms are misspelled" do
    @discussion.update!(title: 'Democracia participativa')
    @discussion.update_pg_search_document

    sign_in @user
    get :index, params: { query: 'democracai partciipativa' }

    result = JSON.parse(response.body)['search_results'].find do |record|
      record['searchable_type'] == 'Discussion' && record['searchable_id'] == @discussion.id
    end
    assert_not_nil result
    assert_includes result['highlight'], '<b>Democracia</b>'
    assert_includes result['highlight'], '<b>participativa</b>'
  end

  test "supports fuzzy matching across writing systems" do
    @discussion.update!(title: 'Whakawhanaungatanga демократия')
    @discussion.update_pg_search_document

    sign_in @user
    get :index, params: { query: 'whakawhanaungatnga демократя' }

    results = JSON.parse(response.body)['search_results']
    assert results.any? { |record| record['searchable_type'] == 'Discussion' && record['searchable_id'] == @discussion.id }
  end

  test "ranks exact matches before fuzzy matches" do
    exact_discussion = DiscussionService.create(
      params: { group_id: @group.id, title: 'findmee discussion', private: true },
      actor: users(:admin)
    )
    exact_discussion.update_pg_search_document

    sign_in @user
    get :index, params: { query: 'findmee' }

    results = JSON.parse(response.body)['search_results']
    exact_index = results.index { |record| record['searchable_type'] == 'Discussion' && record['searchable_id'] == exact_discussion.id }
    fuzzy_index = results.index { |record| record['searchable_type'] == 'Discussion' && record['searchable_id'] == @discussion.id }
    assert_operator exact_index, :<, fuzzy_index
  end

  test "applies authored ordering across exact and fuzzy matches" do
    exact_discussion = DiscussionService.create(
      params: { group_id: @group.id, title: 'findmee discussion', private: true },
      actor: users(:admin)
    )
    exact_discussion.update_columns(created_at: 1.day.ago)
    exact_discussion.update_pg_search_document

    fuzzy_discussion = DiscussionService.create(
      params: { group_id: @group.id, title: 'findme discussion', private: true },
      actor: users(:admin)
    )
    fuzzy_discussion.update_columns(created_at: 1.day.from_now)
    fuzzy_discussion.update_pg_search_document

    sign_in @user
    get :index, params: { query: 'findmee', order: 'authored_at_desc' }

    result = JSON.parse(response.body)['search_results'].first
    assert_equal 'Discussion', result['searchable_type']
    assert_equal fuzzy_discussion.id, result['searchable_id']
  end

  test "applies type filters to fuzzy matches" do
    sign_in @user
    get :index, params: { query: 'findmee', type: 'Discussion' }

    results = JSON.parse(response.body)['search_results']
    assert results.any?
    assert results.all? { |record| record['searchable_type'] == 'Discussion' }
  end

  test "applies tag filters to fuzzy matches" do
    @discussion.created_topic_item.update!(tags: [ 'planning' ])
    [ Discussion, Comment, Poll, Outcome ].each(&:rebuild_pg_search_documents)

    sign_in @user
    get :index, params: { query: 'findmee', tag: 'planning' }
    matching_results = JSON.parse(response.body)['search_results']

    get :index, params: { query: 'findmee', tag: 'governance' }
    excluded_results = JSON.parse(response.body)['search_results']

    assert matching_results.any? { |record| record['searchable_id'] == @discussion.id }
    refute excluded_results.any? { |record| record['searchable_id'] == @discussion.id }
  end

  test "does not fuzzy match documents outside the user's groups" do
    alien_discussion = discussions(:alien_discussion)
    alien_discussion.update!(title: 'Confidential strategy')
    alien_discussion.update_pg_search_document

    sign_in @user
    get :index, params: { query: 'confidnetial' }

    results = JSON.parse(response.body)['search_results']
    refute results.any? { |record| record['searchable_id'] == alien_discussion.id }
  end

  test "does not use fuzzy matching for negated queries" do
    sign_in @user
    get :index, params: { query: 'findmee !poll' }

    assert_empty JSON.parse(response.body)['search_results']
  end

  test "direct search finds direct threads even when pg_search_documents has a stale group_id" do
    direct = DiscussionService.create(
      params: { title: 'Email forwarding direct thread', description: 'Direct thread body' },
      actor: @user
    )
    direct.update_pg_search_document
    PgSearch::Document.where(topic_id: direct.topic_id).update_all(group_id: @group.id)

    sign_in @user
    get :index, params: { query: 'forwarding', org_id: 0 }

    results = JSON.parse(response.body).fetch('search_results')
    assert results.any? { |record| record['searchable_type'] == 'Discussion' && record['searchable_id'] == direct.id }
  end

  test "escapes HTML in exact and fuzzy search highlights while bolding matched terms" do
    @discussion.update!(title: '<img src=x onerror="alert(1)" democracia', description: '')
    @discussion.update_pg_search_document

    sign_in @user

    # Exact search
    get :index, params: { query: 'democracia' }
    assert_response :success
    exact = JSON.parse(response.body).fetch('search_results').find { |r| r['searchable_type'] == 'Discussion' && r['searchable_id'] == @discussion.id }
    assert exact, "expected discussion in exact search results"
    refute_includes exact['highlight'], '<img'
    assert_includes exact['highlight'], '&lt;img src=x onerror=&quot;alert(1)&quot;'
    assert_includes exact['highlight'], '<b>democracia</b>'

    # Fuzzy search
    get :index, params: { query: 'democracai' }
    assert_response :success
    fuzzy = JSON.parse(response.body).fetch('search_results').find { |r| r['searchable_type'] == 'Discussion' && r['searchable_id'] == @discussion.id }
    assert fuzzy, "expected discussion in fuzzy search results"
    refute_includes fuzzy['highlight'], '<img'
    assert_includes fuzzy['highlight'], '&lt;img src=x onerror=&quot;alert(1)&quot;'
    assert_includes fuzzy['highlight'], '<b>democracia</b>'
  end

  test "caps long pasted search queries to bounded terms and length" do
    long_body = (1..20).map { |i| "policyterm#{i}" }.join(' ')
    @discussion.update!(description: long_body)
    @discussion.update_pg_search_document

    # Pasting a large block of text keeps the leading terms and ignores trailing words
    # beyond QUERY_TERMS_MAX instead of generating an unbounded tsquery chain.
    pasted = "#{long_body} " + (21..250).map { |i| "unmatchedterm#{i}" }.join(' ')
    sign_in @user

    get :index, params: { query: pasted }
    assert_response :success
    results = JSON.parse(response.body).fetch('search_results')
    assert results.any? { |r| r['searchable_type'] == 'Discussion' && r['searchable_id'] == @discussion.id }

    # Total length and token count stay bounded across long tokens and duplicates.
    long_tokens = (1..10).map { |i| "longprefix#{i}#{'x' * 50}" }.join(' ')
    query_obj = SearchQuery.new(
      relation: PgSearch::Document.none,
      candidate_relation: PgSearch::Document.none,
      query: long_tokens
    )
    normalized = query_obj.send(:query)
    assert_operator normalized.length, :<=, SearchQuery::QUERY_LENGTH_MAX
    assert_operator normalized.split.length, :<=, SearchQuery::QUERY_TERMS_MAX

    dup_query = SearchQuery.new(
      relation: PgSearch::Document.none,
      candidate_relation: PgSearch::Document.none,
      query: "Sport and sport AND physical Physical"
    )
    assert_equal "Sport and physical", dup_query.send(:query)
  end
end
