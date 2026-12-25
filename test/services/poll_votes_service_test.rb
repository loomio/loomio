require "test_helper"

class PollVotesServiceTest < ActiveSupport::TestCase
  setup do
    @group = groups(:group)
    @admin = users(:admin)
    @member = users(:user)
    @other = users(:member_normal)
    @alien = users(:alien)
  end

  test "anonymous_roll and list share the exact same visibility boundaries for admins, members, and public visitors" do
    @group.update!(is_visible_to_public: true, discussion_privacy_options: "public_or_private")
    @group.membership_for(@admin).update!(weight: BigDecimal("3.5"))
    @group.membership_for(@member).update!(weight: BigDecimal("1.5"))
    @group.membership_for(@other).update!(weight: BigDecimal("2.0"))

    poll = PollService.create(params: {
      title: "Shared service poll", poll_type: "proposal", group_id: @group.id, private: false,
      anonymous: true, weighted_voting: true, specified_voters_only: true,
      recipient_user_ids: [@admin.id, @member.id, @other.id],
      poll_option_names: %w[agree disagree], opening_at: Time.current, closing_at: 3.days.from_now,
      notify_on_open: false
    }, actor: @admin)

    # Open poll blocks both list and anonymous_roll.
    assert_raises(CanCan::AccessDenied) { PollVotesService.list(poll: poll, actor: @admin) }
    assert_raises(CanCan::AccessDenied) { PollVotesService.anonymous_roll(poll: poll, actor: @admin) }

    # Cast 1 vote (below threshold) and close: admin and member both see only their own weight.
    cast_ballot(poll, @member)
    PollService.close(poll: poll, actor: @admin)
    poll.reload

    [@admin, @member].each do |viewer|
      listed = PollVotesService.list(poll: poll, actor: viewer, params: { stance_filter: "cast" })
      rolled = PollVotesService.anonymous_roll(poll: poll, actor: viewer)
      assert_equal false, listed[:meta][:show_voter_weights]
      assert_equal false, rolled[:meta][:show_voter_weights]
      assert_equal 3, listed[:voters].size, "stance_filter must be ignored below threshold"

      [listed[:voters], rolled[:voters]].each do |rows|
        by_id = rows.index_by { |row| row[:voter_id] }
        assert by_id.fetch(viewer.id).key?(:weight)
        other_id = viewer == @admin ? @member.id : @admin.id
        assert_not by_id.fetch(other_id).key?(:weight)
        assert rows.none? { |row| row.key?(:vote_cast) }
      end
    end

    # Public visitor never sees weights, emails, or group details.
    public_roll = PollVotesService.anonymous_roll(poll: poll, actor: LoggedOutUser.new)
    assert_equal false, public_roll[:meta][:show_voter_details]
    assert_equal false, public_roll[:meta][:show_voter_weights]
    assert public_roll[:voters].none? { |row| row.key?(:weight) || row.key?(:voter_email) || row.key?(:inviter_name) }
  end

  test "preopen_roll authorizes only poll admins on unclosed polls and excludes voting status" do
    @group.membership_for(@admin).update!(weight: BigDecimal("4.25"))
    @group.membership_for(@member).update!(weight: BigDecimal("1.75"))
    poll = PollService.create(params: {
      title: "Draft roll", poll_type: "proposal", group_id: @group.id,
      anonymous: true, weighted_voting: true, specified_voters_only: true,
      recipient_user_ids: [@admin.id, @member.id],
      poll_option_names: %w[agree disagree], closing_at: 3.days.from_now, notify_on_open: false
    }, actor: @admin)

    assert_raises(CanCan::AccessDenied) { PollVotesService.preopen_roll(poll: poll, actor: @member) }
    assert_raises(CanCan::AccessDenied) { PollVotesService.preopen_roll(poll: poll, actor: @alien) }

    roll = PollVotesService.preopen_roll(poll: poll, actor: @admin)
    assert_equal true, roll[:meta][:show_voter_weights]
    assert_equal true, roll[:meta][:show_voter_email]
    assert_equal [@admin.id, @member.id].sort, roll[:voters].map { |row| row[:voter_id] }.sort
    assert roll[:voters].none? { |row| row.key?(:vote_cast) }
    assert_equal BigDecimal("6"), roll[:voters].sum { |row| BigDecimal(row[:weight]) }
  end

  private

  def cast_ballot(poll, voter)
    AnonymousBallotService.create(
      anonymous_ballot: poll.anonymous_ballots.build(
        anonymous_ballot_choices_attributes: [{ poll_option_id: poll.poll_options.first.id, score: 1 }]
      ),
      actor: voter
    )
  end
end
