class DemoService
  DEMO_GROUP_IDS_CACHE_KEY_PREFIX = "demo_group_ids"
  DEMO_QUEUE_LOCK_KEY = 1_573_705_781
  DEMO_PRETRANSLATE_LOCK_KEY = 1_573_705_782
  PUBLIC_SHOWCASE_REFRESH_INTERVAL = 24.hours

  PUBLIC_SHOWCASE_HANDLES = {
    "cooperatives" => "demo-cooperatives",
    "boards" => "demo-boards",
    "member_orgs" => "demo-member-orgs",
    "unions" => "demo-unions",
    "parties" => "demo-parties",
    "housing" => "demo-housing",
    "voting" => "demo-voting"
  }.freeze
  TEMPLATE_KEYS = PUBLIC_SHOWCASE_HANDLES.keys.freeze
  DEFAULT_TEMPLATE_KEY = "cooperatives"
  TEMPLATE_KEY = DEFAULT_TEMPLATE_KEY
  TEMPLATE_ALIASES = {
    "mobile" => "mobile",
    "member-orgs" => "member_orgs",
    "demo-cooperatives" => "cooperatives",
    "demo-boards" => "boards",
    "demo-member-orgs" => "member_orgs",
    "demo-unions" => "unions",
    "demo-parties" => "parties",
    "demo-housing" => "housing",
    "demo-voting" => "voting"
  }.freeze

  def self.normalize_template_key(template_key = nil)
    raw = template_key.to_s.strip
    return DEFAULT_TEMPLATE_KEY if raw.empty?

    normalized = TEMPLATE_ALIASES.fetch(raw, raw)
    unless TEMPLATE_KEYS.include?(normalized) || normalized == "mobile"
      raise ArgumentError, "unknown demo group template: #{raw}"
    end

    normalized
  end

  def self.public_handle_for(template_key)
    PUBLIC_SHOWCASE_HANDLES[normalize_template_key(template_key)]
  end

  # Keep provisioning out of the request path. Rails.cache is Redis-backed in
  # production, while the advisory lock serializes read-modify-write operations
  # across web and worker processes.
  def self.refill_queue(template_key = nil)
    return unless AppConfig.demo_groups_enabled?

    keys = template_key ? [ normalize_template_key(template_key) ] : TEMPLATE_KEYS
    keys.each { |key| refill_queue_for(key) }
  end

  def self.refill_queue_for(template_key, pretranslate: true)
    key = normalize_template_key(template_key)
    source = with_demo_queue_lock do
      src = ensure_source!(template_key: key, pretranslate: false)
      ids = demo_group_ids(key).select do |id|
        queued_group(id, template_key: key)&.info&.dig("demo_group_digest") == src.info.fetch("demo_group_digest")
      end
      expected = ENV.fetch("FEATURES_DEMO_GROUPS_SIZE", 2).to_i

      [ expected - ids.size, 0 ].max.times do
        ids << DemoGroupTemplateService.prepare_clone!(source: src).id
      end

      write_demo_group_ids(ids, key)
      src
    end
    pretranslate_source!(source) if pretranslate
    source
  end

  def self.take_demo(actor, template_key: nil)
    key = normalize_template_key(template_key)
    claimed_result = with_demo_queue_lock do
      ids = demo_group_ids(key)
      group = nil
      group = queued_group(ids.shift, template_key: key) until group || ids.empty?
      write_demo_group_ids(ids, key)

      ActiveRecord::Base.transaction do
        DemoGroupTemplateService.claim!(group: group, user: actor) if group
      end
    end
    result = claimed_result || with_demo_queue_lock do
      source = ensure_source!(template_key: key, pretranslate: false)
      group = DemoGroupTemplateService.prepare_clone!(source: source)
      DemoGroupTemplateService.claim!(group: group, user: actor)
    end
    DemoGroupTemplateService.route_notifications!(result.notifications)

    group = result.group
    if actor.locale != "en" && TranslationService.available? && source_locale_ready?(group, actor.locale)
      begin
        # Translate every record together so a quota or provider failure leaves
        # the whole walkthrough in English rather than in mixed languages.
        ApplicationRecord.transaction do
          TranslationService.translate_group_content!(group, actor.locale, false, cached_only: true)
        end
      rescue StandardError => error
        Rails.logger.warn("Demo translation skipped: #{error.class}: #{error.message}")
      end
    end

    Sentry.metrics.count("demo.start")
    group
  end

  def self.ensure_queue(template_key = nil)
    return unless AppConfig.demo_groups_enabled?

    keys = template_key ? [ normalize_template_key(template_key) ] : TEMPLATE_KEYS
    sources = keys.map do |key|
      with_demo_queue_lock do
        write_demo_group_ids(demo_group_ids(key).select { |id| queued_group?(id, template_key: key) }, key)
      end
      refill_queue_for(key, pretranslate: false)
    end
    ensure_public_showcases!(template_key: template_key) if AppConfig.public_demo_groups_enabled?
    sources.each do |source|
      break if pretranslate_source!(source) == :limit_reached
    end
  end

  # Maintain one live, publicly browsable showcase group per market at a stable
  # group handle (/demo-boards, /demo-housing, etc.), refreshed daily or when
  # the template YAML changes so closing dates and meeting times stay current.
  def self.ensure_public_showcases!(template_key: nil, force: false)
    return unless AppConfig.public_demo_groups_enabled?

    keys = template_key ? [ normalize_template_key(template_key) ] : TEMPLATE_KEYS
    keys.each do |key|
      handle = PUBLIC_SHOWCASE_HANDLES[key]
      next unless handle

      ensure_public_showcase!(template_key: key, handle: handle, force: force)
    end
  end

  def self.ensure_public_showcase!(template_key:, handle:, force: false)
    key = normalize_template_key(template_key)
    digest = DemoGroupTemplateService.template_digest(key)

    with_demo_queue_lock do
      existing = Group.where("info @> ?", { demo_group_public: true, demo_group_template: key }.to_json)
                      .order(id: :desc)
                      .to_a
      current = existing.first
      if !force && current&.handle == handle &&
         current.info["demo_group_digest"] == digest &&
         current.created_at > PUBLIC_SHOWCASE_REFRESH_INTERVAL.ago
        return current
      end

      # Never overwrite a real customer group that happens to own the handle.
      conflicting = Group.find_by(handle: handle)
      if conflicting && !conflicting.info["demo_group_public"]
        Rails.logger.warn("Skipping public demo showcase for #{key}: handle #{handle} belongs to group #{conflicting.id}")
        return nil
      end

      source = ensure_source!(template_key: key, pretranslate: false)
      fresh = DemoGroupTemplateService.prepare_public_showcase!(source: source)
      stable_keys = DemoGroupTemplateService.public_stable_keys(key)
      existing_ids = existing.map(&:id)
      ActiveRecord::Base.transaction do
        # Clear handles directly so GroupService does not create a
        # GroupHandleRedirect that would block immediate handle reuse.
        existing.each { |old| old.update_columns(handle: nil) if old.handle.present? }
        GroupHandleRedirect.where(handle: handle).delete_all
        assign_stable_showcase_keys!(
          fresh: fresh,
          existing: existing,
          existing_ids: existing_ids,
          stable_keys: stable_keys
        )
        fresh.update!(handle: handle)
      end
      existing.each { |old| destroy_demo_group!(old) }
      fresh
    end
  end

  def self.assign_stable_showcase_keys!(fresh:, existing:, existing_ids:, stable_keys:)
    references = fresh.info["demo_group_references"] || {}

    # Release stable keys held by outgoing showcase records first so the unique
    # index allows immediate reassignment to the fresh showcase in one transaction.
    existing.each do |old|
      old.discussions.find_each { |d| d.update_columns(key: "retiring-d-#{d.id}-#{SecureRandom.hex(4)}") }
      old.polls.find_each { |p| p.update_columns(key: "retiring-p-#{p.id}-#{SecureRandom.hex(4)}") }
    end

    references.fetch("discussions", {}).each do |yaml_key, discussion_id|
      target_key = stable_keys.dig(:discussions, yaml_key)
      next if target_key.blank?

      conflict = Discussion.unscoped.find_by(key: target_key)
      if conflict && !existing_ids.include?(conflict.topic&.group_id)
        Rails.logger.warn("Skipping stable demo discussion key #{target_key}: owned by discussion #{conflict.id}")
        next
      end
      Discussion.where(id: discussion_id).update_all(key: target_key)
    end

    references.fetch("polls", {}).each do |yaml_key, poll_id|
      target_key = stable_keys.dig(:polls, yaml_key)
      next if target_key.blank?

      conflict = Poll.unscoped.find_by(key: target_key)
      if conflict && !existing_ids.include?(conflict.topic&.group_id)
        Rails.logger.warn("Skipping stable demo poll key #{target_key}: owned by poll #{conflict.id}")
        next
      end
      Poll.where(id: poll_id).update_all(key: target_key)
    end
  end
  private_class_method :assign_stable_showcase_keys!

  def self.destroy_demo_group!(group)
    PurgeService.delete_anonymous_ballots_for_topics!(group.topics.ids)
    group.destroy!
  end
  private_class_method :destroy_demo_group!

  def self.destroy_expired_demo_groups
    Group.expired_demo.find_each do |group|
      destroy_demo_group!(group)
    end
  end

  def self.reset_queue!(template_key = nil)
    keys = template_key ? [ normalize_template_key(template_key) ] : (TEMPLATE_KEYS + [ "mobile" ])
    keys.each { |key| Rails.cache.delete(cache_key_for(key)) }
  end

  def self.demo_group_ids(template_key = DEFAULT_TEMPLATE_KEY)
    Array(Rails.cache.read(cache_key_for(normalize_template_key(template_key)))).map(&:to_i)
  end

  def self.write_demo_group_ids(ids, template_key = DEFAULT_TEMPLATE_KEY)
    Rails.cache.write(cache_key_for(normalize_template_key(template_key)), ids)
  end

  def self.cache_key_for(template_key)
    "#{DEMO_GROUP_IDS_CACHE_KEY_PREFIX}:#{template_key}"
  end
  private_class_method :cache_key_for

  def self.with_demo_queue_lock
    ActiveRecord::Base.connection.execute("SELECT pg_advisory_lock(#{DEMO_QUEUE_LOCK_KEY})")
    yield
  ensure
    ActiveRecord::Base.connection.execute("SELECT pg_advisory_unlock(#{DEMO_QUEUE_LOCK_KEY})")
  end

  def self.queued_group?(id, template_key:)
    queued_group(id, template_key: template_key).present?
  end
  private_class_method :queued_group?

  def self.queued_group(id, template_key:)
    group = Group.where(id: id).where("info @> ?", { demo_group_queued: true, demo_group_template: template_key }.to_json).first
    group if group&.info&.dig("demo_group_digest") == DemoGroupTemplateService.template_digest(template_key)
  end
  private_class_method :queued_group

  # The database marker survives cache eviction and process restarts. A changed
  # YAML digest replaces the source and its unclaimed queue, while claimed demos
  # remain usable with their already applied content.
  def self.ensure_source!(template_key:, pretranslate: true)
    digest = DemoGroupTemplateService.template_digest(template_key)
    sources = Group.where("info @> ?", { demo_group_source: true, demo_group_template: template_key }.to_json).order(id: :desc)
    source = sources.find { |group| group.info["demo_group_digest"] == digest }
    if source
      discard_old_queued_groups!(template_key: template_key, digest: digest)
      pretranslate_source!(source) if pretranslate
      return source
    end

    source = DemoGroupTemplateService.prepare_source!(template_key: template_key)
    sources.each do |old_source|
      Group.where("info @> ?", { demo_group_digest: old_source.info["demo_group_digest"] }.to_json).find_each do |group|
        next if group.id == old_source.id
        next if group.info["demo_group_queued"]

        group.update!(info: group.info.except("source_record_ids"))
      end
      destroy_demo_group!(old_source)
    end
    discard_old_queued_groups!(template_key: template_key, digest: digest)
    pretranslate_source!(source) if pretranslate
    source
  end
  private_class_method :ensure_source!

  def self.discard_old_queued_groups!(template_key:, digest:)
    Group.where("info @> ?", { demo_group_queued: true, demo_group_template: template_key }.to_json).find_each do |group|
      destroy_demo_group!(group) if group.info["demo_group_digest"] != digest
    end
  end
  private_class_method :discard_old_queued_groups!

  def self.with_demo_pretranslate_lock
    acquired = ActiveRecord::Base.connection.select_value("SELECT pg_try_advisory_lock(#{DEMO_PRETRANSLATE_LOCK_KEY})")
    return unless acquired

    begin
      yield
    ensure
      ActiveRecord::Base.connection.execute("SELECT pg_advisory_unlock(#{DEMO_PRETRANSLATE_LOCK_KEY})")
    end
  end
  private_class_method :with_demo_pretranslate_lock

  def self.pretranslate_source!(source)
    return unless TranslationService.available?

    with_demo_pretranslate_lock do
      source.reload
      ready = Array(source.info["demo_group_locales"])
      AppConfig.locales.fetch("supported").each do |locale|
        next if locale == "en" || !TranslationService.supported_locale?(locale)

        language = TranslationService.locale_for_google(locale)
        next if ready.include?(language)

        begin
          TranslationService.translate_group_content!(source, locale, true, throttle_scope: :demo)
          ready << language
          source.reload
          source.update!(info: source.info.merge("demo_group_locales" => ready))
        rescue TranslationService::LimitReached => error
          Rails.logger.warn("Demo pretranslation paused at #{locale}: #{error.message}")
          return :limit_reached
        rescue StandardError => error
          Rails.logger.warn("Demo pretranslation skipped for #{locale}: #{error.class}: #{error.message}")
        end
      end
    end
  end
  private_class_method :pretranslate_source!

  def self.source_locale_ready?(group, locale)
    source = Group.find_by(id: group.info.dig("source_record_ids", "Group-#{group.id}"))
    source&.info&.dig("demo_group_locales")&.include?(TranslationService.locale_for_google(locale))
  end
  private_class_method :source_locale_ready?
end
