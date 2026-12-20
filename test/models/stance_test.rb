require 'test_helper'

class StanceTest < ActiveSupport::TestCase
  setup do
    @admin = users(:admin)
    @group = groups(:group)
  end

  def poll_params(**overrides)
    {
      poll_type: 'poll',
      title: 'Test poll',
      poll_option_names: %w[Yes No],
      opening_at: Time.current,
      closing_at: 1.day.from_now,
      notify_on_open: false
    }.merge(overrides)
  end

  test "guest invitation is not redeemable after the user joins the poll group" do
    guest = User.create!(name: "Invited voter", email: "invited-voter-#{SecureRandom.hex(4)}@example.test")
    poll = PollService.create(params: poll_params(group_id: @group.id), actor: @admin)
    stance = Stance.create!(poll: poll, participant: guest, inviter: @admin)

    assert_includes Stance.redeemable, stance

    @group.add_member!(guest)

    refute_includes Stance.redeemable, stance
  end

  test "allows no stance choices for polls" do
    poll = PollService.create(params: poll_params, actor: @admin)
    stance = Stance.new(poll: poll, participant: @admin)
    assert stance.valid?
  end

  test "vote weight is nonnegative and rounds to the column precision" do
    poll = PollService.create(params: poll_params(weighted_voting: true), actor: @admin)
    stance = poll.stances.latest.find_by!(participant: @admin)
    stance.weight = 0

    assert stance.valid?
    stance.weight = 0.5
    assert stance.valid?
    stance.weight = '0.0001'
    stance.save!
    assert_equal 0, stance.reload.weight
    stance.update!(weight: 1_000_001)
    assert_raises ActiveRecord::StatementInvalid do
      stance.update_columns(weight: -1)
    end
  end

  test "unweighted stances clamp any supplied weight to one" do
    poll = PollService.create(params: poll_params, actor: @admin)
    stance = Stance.new(poll: poll, participant: @admin, weight: '2.33')

    assert stance.valid?
    assert_equal 1, stance.weight
    stance.weight = -1
    assert stance.valid?
    assert_equal 1, stance.weight
  end

  test "does not allow a stance for an anonymous poll" do
    poll = PollService.create(params: poll_params(anonymous: true), actor: @admin)
    stance = Stance.new(poll: poll, participant: @admin)

    assert_not stance.valid?
    assert stance.errors.added?(:poll, :invalid)
  end

  test "requires a stance choice for proposals" do
    poll = PollService.create(params: poll_params(
      poll_type: 'proposal',
      title: 'Test proposal',
      poll_option_names: %w[agree disagree abstain]
    ), actor: @admin)
    stance = Stance.new(poll: poll, participant: @admin, cast_at: Time.zone.now)
    assert_not stance.valid?
  end

  test "requires a certain number of stance choices for ranked choice" do
    poll = PollService.create(params: poll_params(
      poll_type: 'ranked_choice',
      title: 'Test ranked',
      poll_option_names: %w[apple orange banana]
    ), actor: @admin)
    stance = Stance.new(poll: poll, participant: @admin, choice: ['apple'])
    assert_not stance.valid?
  end

  test "proposal ballots contain exactly one choice with a score of one" do
    poll = PollService.create(params: poll_params(
      poll_type: "proposal",
      poll_option_names: %w[agree abstain disagree block]
    ), actor: @admin)

    [-1, 0, 2].each do |score|
      stance = cast_stance(poll, [[poll.poll_options.first, score]])
      assert_not stance.valid?, "expected proposal score #{score} to be invalid"
    end

    stance = cast_stance(poll, poll.poll_options.first(2).map { |option| [option, 1] })
    assert_not stance.valid?, "expected multiple proposal choices to be invalid"
    assert cast_stance(poll, [[poll.poll_options.first, 1]]).valid?
  end

  test "dot vote ballots reject negative scores and totals above the dot limit" do
    poll = PollService.create(params: poll_params(
      poll_type: "dot_vote",
      points_per_voter: 3,
      poll_option_names: %w[apple orange]
    ), actor: @admin)

    assert_not cast_stance(poll, [[poll.poll_options.first, -1]]).valid?
    assert_not cast_stance(poll, poll.poll_options.map { |option| [option, 2] }).valid?
    assert cast_stance(poll, [[poll.poll_options.first, 3]]).valid?
  end

  test "score polls reject negative scores even when legacy configuration allowed them" do
    poll = PollService.create(params: poll_params(
      poll_type: "score",
      poll_option_names: %w[apple orange]
    ), actor: @admin)
    poll.update_column(:score_min, -10)

    stance = cast_stance(poll.reload, [[poll.poll_options.first, -1]])

    assert_not stance.valid?
    assert stance.errors.added?(:stance_choices, :invalid)
  end

  test "rank ballots require the configured number of contiguous unique scores" do
    poll = PollService.create(params: poll_params(
      poll_type: "ranked_choice",
      choice_count_min: 3,
      poll_option_names: %w[apple orange banana]
    ), actor: @admin)
    options = poll.poll_options

    assert cast_stance(poll, options.zip([3, 2, 1])).valid?
    assert_not cast_stance(poll, options.zip([9999, 2, 1])).valid?
    assert_not cast_stance(poll, options.zip([3, 3, 1])).valid?
    assert_not cast_stance(poll, options.first(2).zip([2, 1])).valid?
  end

  test "STV ballots allow partial rankings with contiguous unique scores but not blank ballots" do
    poll = PollService.create(params: poll_params(
      poll_type: "stv",
      poll_option_names: %w[apple orange banana]
    ), actor: @admin)
    options = poll.poll_options

    assert cast_stance(poll, options.first(2).zip([1, 2])).valid?
    assert_not cast_stance(poll, []).valid?
    assert_not cast_stance(poll, options.first(2).zip([1, 9999])).valid?
    assert_not cast_stance(poll, options.first(2).zip([1, 1])).valid?
  end

  test "reason has a length validation" do
    poll = PollService.create(params: poll_params(limit_reason_length: true), actor: @admin)
    stance = cast_stance(poll, [[poll.poll_options.first, 1]])
    stance.reason_format = "html"
    stance.reason = "a" * 500
    assert stance.valid?, stance.errors.full_messages.to_sentence

    stance.reason += "a"
    assert_not stance.valid?
    assert_includes stance.errors[:reason], I18n.t(:"poll_common.too_long")

    poll.limit_reason_length = false
    assert stance.valid?, stance.errors.full_messages.to_sentence

    poll.limit_reason_length = true
    stance.cast_at = nil
    assert stance.valid?, stance.errors.full_messages.to_sentence
  end

  test "reason length validation counts like javascript string length" do
    poll = PollService.create(params: poll_params(limit_reason_length: true), actor: @admin)
    stance = cast_stance(poll, [[poll.poll_options.first, 1]])
    stance.reason_format = "html"
    stance.reason = "😄" * 250
    assert stance.valid?, stance.errors.full_messages.to_sentence

    stance.reason += "😄"
    assert_not stance.valid?
    assert_includes stance.errors[:reason], I18n.t(:"poll_common.too_long")
  end

  test "requires a reason for disagree and block options when configured" do
    poll = PollService.create(params: poll_params(
      poll_type: "proposal",
      poll_option_names: %w[agree abstain disagree block],
      stance_reason_required: "required_for_disagree_or_block"
    ), actor: @admin)

    %w[agree abstain].each do |icon|
      assert stance_for(poll, icon: icon).valid?, "expected #{icon} without a reason to be valid"
    end

    %w[disagree block].each do |icon|
      stance = stance_for(poll, icon: icon)
      assert_not stance.valid?, "expected #{icon} without a reason to be invalid"
      assert stance_for(poll, icon: icon, reason: "Because this concerns me").valid?
    end
  end

  test "requires a reason only for block options when configured" do
    poll = PollService.create(params: poll_params(
      poll_type: "proposal",
      poll_option_names: %w[agree abstain disagree block],
      stance_reason_required: "required_for_block"
    ), actor: @admin)

    %w[agree abstain disagree].each do |icon|
      assert stance_for(poll, icon: icon).valid?, "expected #{icon} without a reason to be valid"
    end

    stance = stance_for(poll, icon: "block")
    assert_not stance.valid?
    assert stance_for(poll, icon: "block", reason: "Because this concerns me").valid?
  end

  test "uses the option icon when deciding whether a reason is required" do
    poll = PollService.create(params: poll_params(
      poll_type: "proposal",
      poll_option_names: %w[agree disagree],
      stance_reason_required: "required_for_disagree_or_block"
    ), actor: @admin)
    objection = poll.poll_options.find_by!(icon: "disagree")
    objection.update!(name: "Objection")

    assert_not stance_for(poll, icon: "disagree").valid?
  end

  test "preserves the existing reason requirement modes" do
    poll = PollService.create(params: poll_params(
      poll_type: "proposal",
      poll_option_names: %w[agree disagree]
    ), actor: @admin)

    poll.stance_reason_required = "optional"
    assert stance_for(poll, icon: "disagree").valid?

    poll.stance_reason_required = "required"
    assert_not stance_for(poll, icon: "agree").valid?
    short_reason = stance_for(poll, icon: "agree", reason: "12345")
    short_reason.reason_format = "html"
    assert_not short_reason.valid?
    short_reason.reason = "123456"
    assert short_reason.valid?, short_reason.errors.full_messages.to_sentence
    draft = stance_for(poll, icon: "agree")
    draft.cast_at = nil
    assert draft.valid?, draft.errors.full_messages.to_sentence

    poll.stance_reason_required = "disabled"
    assert stance_for(poll, icon: "disagree").valid?
  end

  test "choice shorthand with string" do
    poll = PollService.create(params: poll_params(
      choice_count_max: 2,
      title: 'which pet?',
      poll_option_names: %w[dog cat]
    ), actor: @admin)
    poll.stances.latest.find_by!(participant: @admin).update!(choice: 'dog')
    poll.update_counts!
    assert_equal [1, 0], poll.scores_by_option
  end

  test "choice shorthand with array" do
    poll = PollService.create(params: poll_params(
      choice_count_max: 2,
      title: 'which pet?',
      poll_option_names: %w[dog cat]
    ), actor: @admin)
    poll.stances.latest.find_by!(participant: @admin).update!(choice: ['dog', 'cat'])
    poll.update_counts!
    assert_equal [1, 1], poll.scores_by_option
  end

  private

  def cast_stance(poll, option_scores)
    Stance.new(
      poll: poll,
      participant: @admin,
      cast_at: Time.zone.now,
      stance_choices_attributes: option_scores.map do |option, score|
        { poll_option_id: option.id, score: score }
      end
    )
  end

  def stance_for(poll, icon:, reason: nil)
    Stance.new(
      poll: poll,
      participant: @admin,
      reason: reason,
      cast_at: Time.zone.now,
      stance_choices_attributes: [{poll_option_id: poll.poll_options.find_by!(icon: icon).id, score: 1}]
    )
  end
end
