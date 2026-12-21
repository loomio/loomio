require "test_helper"
require Rails.root.join("db/migrate/20261210000000_remove_unreleased_stance_versions")

class RemoveUnreleasedStanceVersionsTest < ActiveSupport::TestCase
  test "removes non-weight stance versions for open until_closed polls only" do
    admin = users(:admin)
    voter = users(:user)
    group = groups(:group)

    open_hidden = PollService.create(
      params: {
        group_id: group.id, title: "Open hidden", poll_type: "proposal",
        poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 2.days.from_now,
        hide_results: "off", weighted_voting: true
      },
      actor: admin
    )
    open_stance = open_hidden.stances.latest.find_by!(participant: voter)
    open_stance.choice = "Agree"
    open_stance.reason = "Hidden open reason"
    StanceService.create(stance: open_stance, actor: voter)
    StanceService.set_weight(stance: open_stance, weight: 2, actor: admin)
    open_hidden.update_columns(hide_results: Poll.hide_results.fetch("until_closed"))

    closed_hidden = PollService.create(
      params: {
        group_id: group.id, title: "Closed hidden", poll_type: "proposal",
        poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 2.days.from_now,
        hide_results: "off"
      },
      actor: admin
    )
    closed_stance = closed_hidden.stances.latest.find_by!(participant: voter)
    closed_stance.choice = "Agree"
    closed_stance.reason = "Closed hidden reason"
    StanceService.create(stance: closed_stance, actor: voter)
    closed_hidden.update_columns(hide_results: Poll.hide_results.fetch("until_closed"), closed_at: 1.hour.ago)

    visible_poll = PollService.create(
      params: {
        group_id: group.id, title: "Visible", poll_type: "proposal",
        poll_option_names: %w[Agree Disagree], opening_at: Time.current, closing_at: 2.days.from_now,
        hide_results: "off"
      },
      actor: admin
    )
    visible_stance = visible_poll.stances.latest.find_by!(participant: voter)
    visible_stance.choice = "Agree"
    visible_stance.reason = "Visible reason"
    StanceService.create(stance: visible_stance, actor: voter)

    assert_operator open_stance.reload.versions.count, :>, 0
    assert_operator open_stance.versions_count, :>, 0
    closed_count = closed_stance.reload.versions.count
    visible_count = visible_stance.reload.versions.count

    RemoveUnreleasedStanceVersions.new.migrate(:up)

    assert_empty open_stance.reload.versions
    assert_equal 0, open_stance.versions_count
    assert_equal 1, PaperTrail::Version.where(item_type: "Stance", item_id: open_stance.id, event: Stance::WEIGHT_EVENT).count

    assert_equal closed_count, closed_stance.reload.versions.count
    assert_equal visible_count, visible_stance.reload.versions.count
  end
end
