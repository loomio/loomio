# frozen_string_literal: true

require "test_helper"

class CrmAndTrialFoldTest < ActiveSupport::TestCase
  test "disposable email guard is opt-in via LOOMIO_DISPOSABLE_EMAIL_GUARD" do
    DisposableEmailDomains.reset!
    prev = ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"]

    ENV.delete("LOOMIO_DISPOSABLE_EMAIL_GUARD")
    refute SpamRules.blocked?("someone@mailinator.com", target: :email, action: :signup)

    ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"] = "1"
    assert SpamRules.blocked?("someone@mailinator.com", target: :email, action: :signup)
    refute SpamRules.blocked?("someone@mailinator.com", target: :email, action: :login)
  ensure
    prev ? ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"] = prev : ENV.delete("LOOMIO_DISPOSABLE_EMAIL_GUARD")
  end

  test "Crm::Config prefers LOOMIO_CRM_* and falls back to LOOMIO_CMS_*" do
    keys = %w[LOOMIO_CRM_URL LOOMIO_CRM_API_TOKEN LOOMIO_CRM_SOURCE LOOMIO_CMS_URL LOOMIO_CMS_API_TOKEN LOOMIO_CMS_SOURCE]
    saved = keys.to_h { |k| [ k, ENV[k] ] }
    keys.each { |k| ENV.delete(k) }

    refute Crm::Config.enabled?

    ENV["LOOMIO_CMS_URL"] = "https://cms.loomio.com"
    ENV["LOOMIO_CMS_API_TOKEN"] = "cms-tok"
    ENV["LOOMIO_CMS_SOURCE"] = "loomio.com"
    assert Crm::Config.enabled?
    assert_equal "https://cms.loomio.com", Crm::Config.url

    ENV["LOOMIO_CRM_URL"] = "https://crm.loomio.com"
    assert_equal "https://crm.loomio.com", Crm::Config.url
  ensure
    saved.each { |k, v| v ? ENV[k] = v : ENV.delete(k) }
  end

  test "Crm::EventStream groups stream does not include group description" do
    group = groups(:group)
    group.update!(creator: users(:user), description: "Private customer group content")
    batch = Crm::EventStream.new.batch(stream_name: "groups", after_id: 0, limit: 50)
    event = batch.events.find { |e| e[:group_id] == group.id }
    assert event, "expected group event"
    refute event[:meta_json].key?("description"), "group description must not be sent to CRM"
    assert event[:meta_json]["participant_key"].present?, "group creator should have an opaque participant_key"
  end

  test "Crm::EventStream omits users and sessions streams and strips member PII from activity streams" do
    stream = Crm::EventStream.new
    refute_includes stream.stream_names, "users"
    refute_includes stream.stream_names, "sessions"

    batch = stream.batch(stream_name: "discussions", after_id: 0, limit: 50)
    assert batch.events.any?, "expected discussion events in fixtures"
    batch.events.each do |event|
      assert_nil event[:person_email]
      assert_nil event[:person_name]
      assert event[:meta_json]["participant_key"].present?
    end

    membership_batch = stream.batch(stream_name: "membership_invitations", after_id: 0, limit: 50)
    assert membership_batch.events.any?, "expected membership events in fixtures"
    membership_batch.events.each do |event|
      assert_nil event[:person_email]
      assert_nil event[:person_name]
      refute event[:meta_json].key?("invitee_email")
      refute event[:meta_json].key?("invitee_name")
      assert event[:meta_json]["participant_key"].present?
    end
  end

  test "TrialService starts a trial on new parent groups when LOOMIO_SUBSCRIPTIONS and LOOMIO_TRIAL_DAYS are set" do
    saved = { "LOOMIO_SUBSCRIPTIONS" => ENV["LOOMIO_SUBSCRIPTIONS"], "LOOMIO_TRIAL_DAYS" => ENV["LOOMIO_TRIAL_DAYS"], "TRIAL_DAYS" => ENV["TRIAL_DAYS"] }
    ENV["LOOMIO_SUBSCRIPTIONS"] = "1"
    ENV["LOOMIO_TRIAL_DAYS"] = "7"

    group = Group.create!(name: "New Trial Org", creator: users(:user))
    TrialService.start_trial!(group)
    assert_equal "trial", group.reload.subscription.plan
    assert_equal "active", group.subscription.state
    assert_equal TrialService::DEFAULT_MAX_MEMBERS, group.subscription.max_members
    assert_equal false, group.subscription.allow_email_invitations
    assert_in_delta 7.days.from_now.to_i, group.subscription.expires_at.to_i, 60
  ensure
    saved.each { |k, v| v ? ENV[k] = v : ENV.delete(k) }
  end
end
