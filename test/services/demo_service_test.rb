require "test_helper"

class DemoServiceTest < ActiveSupport::TestCase
  COMPACT_TEMPLATE_ROOT = Rails.root.join("test", "fixtures", "files", "demo_groups")

  setup do
    @canonical_host = ENV["CANONICAL_HOST"]
    @loomio_demo_groups = ENV["LOOMIO_DEMO_GROUPS"]
    @loomio_public_demo_groups = ENV["LOOMIO_PUBLIC_DEMO_GROUPS"]
    @features_demo_groups_size = ENV["FEATURES_DEMO_GROUPS_SIZE"]
    ENV["CANONICAL_HOST"] = "loomio.eu"
    ENV["LOOMIO_DEMO_GROUPS"] = "1"
    ENV["LOOMIO_PUBLIC_DEMO_GROUPS"] = "1"
    ENV["FEATURES_DEMO_GROUPS_SIZE"] = "1"
    DemoService.reset_queue!
  end

  teardown do
    ENV["CANONICAL_HOST"] = @canonical_host
    ENV["LOOMIO_DEMO_GROUPS"] = @loomio_demo_groups
    ENV["LOOMIO_PUBLIC_DEMO_GROUPS"] = @loomio_public_demo_groups
    ENV["FEATURES_DEMO_GROUPS_SIZE"] = @features_demo_groups_size
    DemoService.reset_queue!
  end

  test "one source supplies multiple complete demo clones" do
    DemoService.refill_queue("cooperatives")
    source = demo_source("cooperatives")
    first = Group.find(DemoService.demo_group_ids("cooperatives").fetch(0))

    assert_equal "demo", source.subscription.plan
    assert_equal "demo", first.subscription.plan
    refute first.members_can_add_members?
    refute first.members_can_add_guests?
    assert_equal source.id, first.info.dig("source_record_ids", "Group-#{first.id}")
    assert_equal source.discussions.count, first.discussions.count
    assert_equal source.polls.count, first.polls.count
    assert_equal source.comments.count, first.comments.count
    assert_equal source.tags.order(:name).pluck(:name), first.tags.order(:name).pluck(:name)
    assert first.discussions.all? { |discussion| discussion.topic.max_depth == 3 }
    source.discussions.each do |discussion|
      copied = first.discussions.find_by!(title: discussion.title)
      assert_equal discussion.tags, copied.tags
      assert_equal discussion.topic.tags, copied.topic.tags
    end
    source.polls.each do |poll|
      copied = first.polls.find_by!(title: poll.title)
      assert_equal poll.tags, copied.tags
    end

    DemoService.take_demo(users(:user), template_key: "cooperatives")
    DemoService.refill_queue("cooperatives")
    second = Group.find(DemoService.demo_group_ids("cooperatives").fetch(0))
    assert_equal source.id, second.info.dig("source_record_ids", "Group-#{second.id}")
    refute_equal first.id, second.id
    assert_equal source.id, demo_source("cooperatives").id
  end

  test "queued demo is claimed as group admin with invite and email restrictions" do
    with_compact_demo_templates do
      actor = users(:user)
      DemoService.refill_queue("cooperatives")
      prepared_id = DemoService.demo_group_ids("cooperatives").fetch(0)
      unread_before = NotificationDelivery.where(recipient: actor, channel: "in_app", viewed_at: nil).count

      group = DemoService.take_demo(actor, template_key: "cooperatives")

      assert_equal prepared_id, group.id
      assert_equal actor, group.creator
      assert_equal actor, group.subscription.owner
      assert group.members.exists?(actor.id)
      assert group.admins.exists?(actor.id)
      assert actor.ability.can?(:update, group)
      assert group.admins.exists?(User.find_by!(email: "jo@kestrel.example").id)
      refute group.members_can_add_members?
      refute group.members_can_add_guests?
      refute actor.ability.can?(:add_members, group)
      refute actor.ability.can?(:invite_people, group)
      refute actor.ability.can?(:add_guests, group)
      refute actor.ability.can?(:email_members, group)
      refute actor.ability.can?(:notify, group)
      refute group.info.fetch("demo_group_queued")
      assert_empty DemoService.demo_group_ids("cooperatives")
      assert_equal unread_before + 3, NotificationDelivery.where(recipient: actor, channel: "in_app", viewed_at: nil).count
      open_polls = group.polls.where(closed_at: nil).to_a
      assert_predicate open_polls, :any?
      open_polls.each do |poll|
        assert poll.stances.latest.exists?(participant: actor), "expected claiming user to have an immediate stance on open poll #{poll.title}"
      end
    end
  end

  test "an empty queue creates a clone and routes its notifications" do
    with_compact_demo_templates do
      actor = users(:user)
      unread_before = NotificationDelivery.where(recipient: actor, channel: "in_app", viewed_at: nil).count

      group = DemoService.take_demo(actor, template_key: "cooperatives")

      assert_equal "demo", group.subscription.plan
      assert_equal demo_source("cooperatives").id, group.info.dig("source_record_ids", "Group-#{group.id}")
      assert group.members.exists?(actor.id)
      assert group.admins.exists?(actor.id)
      refute actor.ability.can?(:add_members, group)
      refute actor.ability.can?(:add_guests, group)
      assert_equal unread_before + 3, NotificationDelivery.where(recipient: actor, channel: "in_app", viewed_at: nil).count
    end
  end

  test "expired demo cleanup keeps sources and public showcases and removes old clones" do
    with_compact_demo_templates do
      DemoService.refill_queue("cooperatives")
      showcase = DemoService.ensure_public_showcase!(template_key: "cooperatives", handle: "demo-cooperatives")
      source = demo_source("cooperatives")
      clone = Group.find(DemoService.demo_group_ids("cooperatives").fetch(0))
      source.update_columns(created_at: 8.days.ago)
      showcase.update_columns(created_at: 8.days.ago)
      clone.update_columns(created_at: 8.days.ago)

      DemoService.destroy_expired_demo_groups

      assert Group.exists?(source.id)
      assert Group.exists?(showcase.id)
      refute Group.exists?(clone.id)
    end
  end

  test "hourly refills pretranslate each source locale once using the demo quota" do
    with_compact_demo_templates do
      calls = []
      locales = AppConfig.locales.merge("supported" => %w[en de])

      AppConfig.stub(:locales, locales) do
        TranslationService.stub(:available?, true) do
          TranslationService.stub(:translate_group_content!, ->(group, locale, cache_only, throttle_scope: :user) { calls << [group.id, locale, cache_only, throttle_scope] }) do
            2.times { DemoService.refill_queue("cooperatives") }
          end
        end
      end

      assert_equal [[demo_source("cooperatives").id, "de", true, :demo]], calls
      assert_equal ["de"], demo_source("cooperatives").info.fetch("demo_group_locales")
    end
  end

  test "demo pretranslation pauses immediately when the demo quota is reached" do
    with_compact_demo_templates do
      attempted = []
      locales = AppConfig.locales.merge("supported" => %w[en de fr es])

      AppConfig.stub(:locales, locales) do
        TranslationService.stub(:available?, true) do
          TranslationService.stub(:translate_group_content!, ->(_group, locale, _cache_only, throttle_scope: :user) {
            attempted << [locale, throttle_scope]
            raise TranslationService::LimitReached, "Demo translation character limit reached"
          }) do
            DemoService.refill_queue("cooperatives")
          end
        end
      end

      assert_equal [["de", :demo]], attempted
      assert_empty Array(demo_source("cooperatives").info["demo_group_locales"])
    end
  end

  test "refill discards queued demos from an older template" do
    with_compact_demo_templates do
      DemoService.refill_queue("cooperatives")
      old_clone = Group.find(DemoService.demo_group_ids("cooperatives").fetch(0))
      old_clone.update!(info: old_clone.info.except("demo_group_digest"))

      DemoService.refill_queue("cooperatives")

      refute Group.exists?(old_clone.id)
      assert_equal 1, DemoService.demo_group_ids("cooperatives").length
      assert_equal demo_source("cooperatives").info.fetch("demo_group_digest"), Group.find(DemoService.demo_group_ids("cooperatives").fetch(0)).info.fetch("demo_group_digest")
    end
  end

  test "a changed template replaces its source and queue" do
    with_compact_demo_templates do
      DemoService.refill_queue("cooperatives")
      old_source = demo_source("cooperatives")
      old_clone_id = DemoService.demo_group_ids("cooperatives").fetch(0)
      old_source.update!(info: old_source.info.merge("demo_group_digest" => "obsolete"))
      old_clone = Group.find(old_clone_id)
      old_clone.update!(info: old_clone.info.merge("demo_group_digest" => "obsolete"))

      DemoService.refill_queue("cooperatives")

      refute Group.exists?(old_source.id)
      refute Group.exists?(old_clone_id)
      assert_equal DemoGroupTemplateService.template_digest("cooperatives"), demo_source("cooperatives").info.fetch("demo_group_digest")
    end
  end

  test "cached source translations are reused without translating clones" do
    with_compact_demo_templates do
      actor = users(:user)
      actor.selected_locale = "de"
      DemoService.refill_queue("cooperatives")
      source = demo_source("cooperatives")
      source.update!(info: source.info.merge("demo_group_locales" => ["de"]))
      assert_equal "de", actor.locale
      assert DemoService.send(:source_locale_ready?, Group.find(DemoService.demo_group_ids("cooperatives").fetch(0)), "de")
      calls = 0
      fake_translation = ->(model:, to:) do
        calls += 1
        Translation.new(translatable: model, language: to, fields: model.class.translatable_fields.to_h { |field| [field.to_s, "Translated #{field} #{model.id}"] })
      end

      TranslationService.stub(:available?, true) do
        TranslationService.stub(:cached, fake_translation) do
          TranslationService.stub(:create, ->(**) { flunk("clone requested a new translation") }) do
            group = DemoService.take_demo(actor, template_key: "cooperatives")
            assert_equal "Translated name #{source.id}", group.reload.name
            assert_operator calls, :>, 1
            start_tag = group.tags.find_by!(name: "Translated name #{source.tags.find_by!(name: 'Start here').id}")
            source_welcome = source.discussions.find_by!(title: "Welcome & Operating System: How we decide without managers")
            thread = group.discussions.find_by!(title: "Translated title #{source_welcome.id}")
            assert_equal [start_tag.name], thread.topic.reload.tags
          end
        end
      end
    end
  end

  test "missing translations leave the claimed demo in English" do
    with_compact_demo_templates do
      actor = users(:user)
      actor.selected_locale = "de"
      DemoService.refill_queue("cooperatives")
      source = demo_source("cooperatives")
      source.update!(info: source.info.merge("demo_group_locales" => ["de"]))

      TranslationService.stub(:available?, true) do
        TranslationService.stub(:cached, nil) do
          group = DemoService.take_demo(actor, template_key: "cooperatives")
          assert_equal "Warp & Weft Co-op", group.reload.name
        end
      end
    end
  end

  test "claiming a demo ignores trial invitation limits for shared demo personas" do
    with_compact_demo_templates do
      DemoService.refill_queue("cooperatives")
      jo = User.find_by!(email: "jo@kestrel.example")
      prior_recipient_ids = Array.new(UserInviter::DEFAULT_INVITATION_LIMIT) do |index|
        User.create!(name: "Prior Demo #{index}", email: "prior-demo-#{index}@example.test").id
      end
      Notification.create!(
        actor: jo,
        kind: "poll_reminder",
        subject: demo_source("cooperatives").polls.first,
        recipient_user_ids: prior_recipient_ids
      )
      actor = users(:user)
      unread_before = NotificationDelivery.where(recipient: actor, channel: "in_app", viewed_at: nil).count

      Current.set(request_ip: "203.0.113.10") do
        AppConfig.stub(:app_features, AppConfig.app_features.merge(subscriptions: true)) do
          group = DemoService.take_demo(actor, template_key: "cooperatives")
          assert group.members.exists?(actor.id)
        end
      end

      assert_equal unread_before + 3, NotificationDelivery.where(recipient: actor, channel: "in_app", viewed_at: nil).count
      assert_equal 0, TrialInvitationRecipient.where(ip_address: "203.0.113.10").count
    end
  end

  test "all four market templates provision and claim cleanly" do
    actor = users(:user)

    housing = DemoService.take_demo(actor, template_key: "housing")
    assert_equal "Loomhouse Lofts", housing.name
    agm_poll = housing.polls.find_by!(poll_type: "proposal", quorum_pct: 50)
    assert_equal 50, agm_poll.quorum_pct

    boards = DemoService.take_demo(actor, template_key: "boards")
    assert_equal "Common Thread Lending Trust", boards.name
    assert boards.admins.exists?(actor.id)
    boards_stv = boards.polls.find_by!(poll_type: "stv")
    assert_equal 50, boards_stv.quorum_pct

    member_orgs = DemoService.take_demo(actor, template_key: "member-orgs")
    assert_equal "All Hands Sailing Club", member_orgs.name
    stv_poll = member_orgs.polls.find_by!(poll_type: "stv")
    assert_equal 50, stv_poll.quorum_pct
    assert_operator member_orgs.comments.count, :>=, 6, "expected nested discussion comments in member-orgs demo"
    mention_comment = member_orgs.comments.find { |c| c.body.include?('data-mention-id="liam_allhands"') }
    assert mention_comment.present?, "expected HTML mention span in member-orgs demo"
    assert_equal "html", mention_comment.body_format
    assert_includes mention_comment.body, "@Liam MacLeod"
    assert_includes mention_comment.mentioned_users.pluck(:username), "liam_allhands"
    assert member_orgs.comments.none? { |c| Nokogiri::HTML5.fragment(c.body).text.include?("_allhands") }

    unions = DemoService.take_demo(actor, template_key: "unions")
    assert_equal "Gold Star Teachers Union", unions.name
    union_stv = unions.polls.find_by!(poll_type: "stv")
    assert_equal 50, union_stv.quorum_pct
    assert unions.polls.exists?(poll_type: "ranked_choice")
    assert unions.comments.any? { |c| c.body.include?('data-mention-id="devon_ntu"') && c.body.include?("@Devon Okafor") }
    assert unions.comments.none? { |c| Nokogiri::HTML5.fragment(c.body).text.include?("_ntu") }

    parties = DemoService.take_demo(actor, template_key: "parties")
    assert_equal "Open Loop Party", parties.name
    assert parties.polls.exists?(poll_type: "ranked_choice")
    assert parties.polls.exists?(poll_type: "meeting")
    assert parties.polls.exists?(quorum_pct: 51)
    assert_operator parties.comments.count, :>=, 5

    raw_handle = /@[a-z0-9]+_(?:allhands|celt|kestrel|glenwood|ntu|olp)\b/i
    [housing, boards, member_orgs, unions, parties].each do |demo|
      assert_equal "html", demo.description_format
      demo.discussions.each do |d|
        assert_equal "html", d.description_format
        refute_match raw_handle, Nokogiri::HTML5.fragment(d.description.to_s).text
      end
      demo.comments.each do |c|
        assert_equal "html", c.body_format
        refute_match raw_handle, Nokogiri::HTML5.fragment(c.body.to_s).text
      end
      demo.polls.each do |p|
        assert_equal "html", p.details_format
        p.outcomes.each { |o| assert_equal "html", o.statement_format }
      end
    end
  end

  test "demo provisioning updates stale persona names and avatars for existing example users" do
    with_compact_demo_templates do
      stale = User.create!(
        name: "Old Name",
        username: "devon_kestrel",
        email: "devon@kestrel.example",
        email_verified: true
      )
      stale.uploaded_avatar.attach(
        io: StringIO.new(Rails.root.join("config/demo_groups/assets/all-hands-avatar-jo.png").binread),
        filename: "avatar-03.jpg"
      )
      stale.update!(avatar_kind: "uploaded")

      DemoService.refill_queue("cooperatives")
      stale.reload

      assert_equal "Devon Okafor", stale.name
      assert_equal "all-hands-avatar-devon.png", stale.uploaded_avatar.filename.to_s
    end
  end

  test "public showcase groups refresh atomically at stable handles and stable record keys" do
    first = DemoService.ensure_public_showcase!(template_key: "housing", handle: "demo-housing")
    assert_equal "demo-housing", first.handle
    assert_equal "open", first.group_privacy
    assert first.info["demo_group_public"]
    assert first.discussions.all? { |d| !d.topic.private? }
    first_discussion_keys = first.discussions.pluck(:key).sort
    first_poll_keys = first.polls.pluck(:key).sort
    assert first_discussion_keys.all? { |k| k.start_with?("demo-housing-") }
    assert first_poll_keys.all? { |k| k.start_with?("demo-housing-") }

    second = DemoService.ensure_public_showcase!(template_key: "housing", handle: "demo-housing", force: true)
    refute_equal first.id, second.id
    assert_equal "demo-housing", second.reload.handle
    assert_equal first_discussion_keys, second.discussions.pluck(:key).sort
    assert_equal first_poll_keys, second.polls.pluck(:key).sort
    refute Group.exists?(first.id)
    assert_equal 0, GroupHandleRedirect.where(handle: "demo-housing").count
  end

  test "voting public showcase preserves standalone anonymous and blind polls across refreshes" do
    first = DemoService.ensure_public_showcase!(template_key: "voting", handle: "demo-voting")
    assert_equal "demo-voting", first.handle

    secret = Poll.find_by!(key: "demo-voting-secret-ballot")
    assert secret.anonymous?
    assert secret.active?
    assert_equal "until_closed", secret.hide_results
    assert_equal "Poll", secret.topic.topicable_type
    assert_equal 5, secret.anonymous_ballots.count
    assert_equal 9, secret.anonymous_poll_voters.count
    assert_equal 5, secret.anonymous_poll_voters.where(ballot_submitted: true).count

    stv = Poll.find_by!(key: "demo-voting-stv-election")
    assert stv.anonymous?
    assert stv.closed?
    assert_equal "stv", stv.poll_type
    assert_equal 7, stv.anonymous_ballots.count
    assert stv.outcomes.exists?

    blind = Poll.find_by!(key: "demo-voting-blind-priorities")
    refute blind.anonymous?
    assert blind.active?
    assert_equal "until_closed", blind.hide_results
    assert blind.shuffle_options?
    assert_equal "Poll", blind.topic.topicable_type

    budget_discussion = Discussion.find_by!(key: "demo-voting-blind-budget")
    budget_poll = Poll.find_by!(key: "demo-voting-blind-budget-poll")
    assert_equal budget_discussion.topic_id, budget_poll.topic_id
    assert budget_poll.closed?

    # Force-refresh destroys the old anonymous ballots and preserves all stable keys
    second = DemoService.ensure_public_showcase!(template_key: "voting", handle: "demo-voting", force: true)
    refute_equal first.id, second.id
    refute Group.exists?(first.id)
    assert_equal second.id, Poll.find_by!(key: "demo-voting-secret-ballot").group_id
    assert_equal second.id, Poll.find_by!(key: "demo-voting-stv-election").group_id
    assert_equal second.id, Poll.find_by!(key: "demo-voting-blind-priorities").group_id
    assert_equal second.id, Discussion.find_by!(key: "demo-voting-blind-budget").group_id

    # Claiming a private voting demo adds the user as an eligible voter on open anonymous & blind polls
    actor = users(:user)
    private_demo = DemoService.take_demo(actor, template_key: "voting")
    private_secret = private_demo.polls.find_by!(anonymous: true, closed_at: nil)
    assert private_secret.anonymous_poll_voters.exists?(voter: actor, ballot_submitted: false)
    assert actor.ability.can?(:vote_in, private_secret)
  end

  test "public showcase serves pre-cached source translations to signed-out non-English visitors and survives daily refresh" do
    showcase = DemoService.ensure_public_showcase!(template_key: "housing", handle: "demo-housing")
    source = demo_source("housing")
    assert source.present?
    assert_equal source.id, showcase.info.dig("source_record_ids", "Group-#{showcase.id}")
    assert showcase.polls.all? { |poll| poll.hide_results == "off" }

    source_tr = Translation.create!(
      translatable: source,
      language: "fr",
      fields: { "name" => "Loomhouse Lofts FR", "description" => "<p>Bienvenue</p>" }
    )

    # Signed-out French visitor gets the pre-cached translation without any API call
    I18n.with_locale(:fr) do
      cache = RecordCache.for_collection([showcase], nil)
      tr = cache.scope.dig(:translations_by_type_and_id, "Group", showcase.id)
      assert tr.present?
      assert_equal source_tr.id, tr.id
      assert_equal showcase.id, tr.translatable_id
      assert_equal "Loomhouse Lofts FR", tr.fields["name"]

      # Non-demo public groups do NOT get automatic signed-out translations
      normal_group = groups(:public_group)
      Translation.create!(translatable: normal_group, language: "fr", fields: { "name" => "Groupe Public" })
      normal_cache = RecordCache.for_collection([normal_group], nil)
      assert_nil normal_cache.scope.dig(:translations_by_type_and_id, "Group", normal_group.id)
    end

    # Signed-out English visitor gets no translation override
    I18n.with_locale(:en) do
      cache = RecordCache.for_collection([showcase], nil)
      assert_nil cache.scope.dig(:translations_by_type_and_id, "Group", showcase.id)
    end

    # Daily force-refresh replaces the public showcase group while keeping the cached source translation intact
    refreshed = DemoService.ensure_public_showcase!(template_key: "housing", handle: "demo-housing", force: true)
    assert Translation.exists?(source_tr.id)
    assert_equal source.id, refreshed.info.dig("source_record_ids", "Group-#{refreshed.id}")

    I18n.with_locale(:fr) do
      cache = RecordCache.for_collection([refreshed], nil)
      tr = cache.scope.dig(:translations_by_type_and_id, "Group", refreshed.id)
      assert_equal "Loomhouse Lofts FR", tr&.fields&.dig("name")
    end
  end

  private

  def with_compact_demo_templates(&block)
    DemoGroupTemplateService.stub(:template_root, COMPACT_TEMPLATE_ROOT, &block)
  end

  def demo_source(template_key = DemoService::DEFAULT_TEMPLATE_KEY)
    Group.where("info @> ?", { demo_group_source: true, demo_group_template: template_key }.to_json).last
  end
end
