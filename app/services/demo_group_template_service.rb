class DemoGroupTemplateService
  require "digest"
  TEMPLATE_KEY_PATTERN = /\A[a-z0-9_-]+\z/
  TEMPLATE_ROOT = Rails.root.join("config", "demo_groups")
  RENDER_VERSION = "html-v3"
  POLL_CONFIGURATION_KEYS = %w[
    agree_target
    anonymous
    points_per_voter
    choice_count_max
    meeting_duration
    choice_count_min
    stv_method
    stv_quota
    stv_seats
    quorum_pct
    quorum_operator
    hide_results
    shuffle_options
  ].freeze

  Result = Data.define(:group, :discussions, :polls, :notifications)

  def self.create!(template_key:, user:)
    new(template_key: template_key, user: user).create!
  end

  def self.prepare!(template_key:, public_showcase: false)
    new(template_key: template_key, user: nil, public_showcase: public_showcase).prepare!
  end

  def self.template_root
    TEMPLATE_ROOT
  end

  def self.template_digest(template_key)
    path = template_root.join("#{template_key}.yml")
    digest = Digest::SHA256.file(path)
    digest.update(RENDER_VERSION)
    yaml = YAML.safe_load_file(path)
    %w[cover_photo logo].each do |key|
      asset = yaml[key].presence && Rails.root.join(yaml[key])
      digest.file(asset) if asset&.exist?
    end
    digest.hexdigest
  end

  # The source retains the YAML content and stable record IDs used by the
  # translation cache. Queue entries are clones with recipient state added later.
  def self.prepare_source!(template_key:)
    result = prepare!(template_key: template_key)
    group = result.group
    group.update!(info: group.info.merge(
      "demo_group_source" => true,
      "demo_group_queued" => false,
      "demo_group_digest" => template_digest(template_key)
    ))
    group
  end

  def self.prepare_public_showcase!(source: nil, template_key: nil)
    if source
      clone = RecordCloner.new(recorded_at: source.created_at).create_clone_group(source)
      mapped = map_clone_references(source: source, clone: clone)
      template_name = source.info.fetch("demo_group_template")
      preserved_poll_keys = preserved_public_hide_results_keys(template_name)
      preserved_poll_ids = preserved_poll_keys.filter_map { |k| mapped.dig("polls", k) }
      clone.update!(
        group_privacy: "open",
        is_visible_to_public: true,
        discussion_privacy_options: "public_only",
        listed_in_explore: false,
        membership_granted_upon: source.membership_granted_upon,
        members_can_add_members: false,
        members_can_add_guests: false,
        subscription: Subscription.create!(plan: "demo", owner: source.creator),
        info: clone.info.merge(
          "demo_group_public" => true,
          "demo_group_queued" => false,
          "demo_group_template" => template_name,
          "demo_group_digest" => source.info.fetch("demo_group_digest"),
          "demo_group_references" => mapped
        )
      )
      clone.topics.update_all(private: false)
      # Keep anonymous poll invariants (always until_closed) and explicitly
      # opted-in blind-voting showcase polls intact; open other polls for browsing.
      polls_to_reveal = clone.polls.where(anonymous: false).where.not(hide_results: "off")
      polls_to_reveal = polls_to_reveal.where.not(id: preserved_poll_ids) if preserved_poll_ids.any?
      polls_to_reveal.update_all(hide_results: "off")
      return clone
    end

    result = prepare!(template_key: template_key, public_showcase: true)
    group = result.group
    group.update!(info: group.info.merge(
      "demo_group_public" => true,
      "demo_group_queued" => false,
      "demo_group_digest" => template_digest(template_key)
    ))
    group
  end

  def self.map_clone_references(source:, clone:)
    source_ids = clone.info.fetch("source_record_ids")
    clone_ids = source_ids.to_h { |key, id| [ "#{key.split('-').first}-#{id}", key.split('-').last.to_i ] }
    references = source.info.fetch("demo_group_references")
    mapped = references.deep_dup
    mapped["discussions"] = references.fetch("discussions").transform_values { |id| clone_ids.fetch("Discussion-#{id}") }
    mapped["polls"] = references.fetch("polls").transform_values { |id| clone_ids.fetch("Poll-#{id}") }
    mapped
  end

  def self.preserved_public_hide_results_keys(template_key)
    path = template_root.join("#{template_key}.yml")
    return [] unless path.file?

    yaml = YAML.safe_load_file(path, aliases: false)
    Array(yaml["polls"]).select { |p| p["keep_hide_results_public"] }.map { |p| p.fetch("key") }
  end

  def self.public_stable_keys(template_key)
    path = template_root.join("#{template_key}.yml")
    return { discussions: {}, polls: {} } unless path.file?

    yaml = YAML.safe_load_file(path, aliases: false)
    prefix = "demo-#{template_key.to_s.tr('_', '-')}"
    discussions = Array(yaml["discussions"]).to_h do |d|
      k = d.fetch("key")
      [ k, (d["public_key"].presence || "#{prefix}-#{k.tr('_', '-')}") ]
    end
    polls = Array(yaml["polls"]).to_h do |p|
      k = p.fetch("key")
      [ k, (p["public_key"].presence || "#{prefix}-#{k.tr('_', '-')}") ]
    end
    { discussions: discussions, polls: polls }
  end

  def self.prepare_clone!(source:)
    clone = RecordCloner.new(recorded_at: source.created_at).create_clone_group(source)
    mapped = map_clone_references(source: source, clone: clone)
    clone.update!(
      membership_granted_upon: source.membership_granted_upon,
      members_can_add_members: false,
      members_can_add_guests: false,
      subscription: Subscription.create!(plan: "demo", owner: source.creator),
      info: clone.info.merge(
        "demo_group_template" => source.info.fetch("demo_group_template"),
        "demo_group_digest" => source.info.fetch("demo_group_digest"),
        "demo_group_queued" => true,
        "demo_group_references" => mapped
      )
    )
    clone
  end

  def self.claim!(group:, user:)
    template_key = group.info.fetch("demo_group_template")
    new(template_key: template_key, user: user).claim!(group)
  end

  def self.route_notifications!(notifications)
    notifications.each { |notification| NotificationDeliveryRouter.for(notification).route! }
  end

  def initialize(template_key:, user:, public_showcase: false)
    @template_key = template_key.to_s
    @user = user
    @public_showcase = public_showcase
  end

  # Provisioning intentionally creates a fresh group on every run. This preserves
  # completed votes and read notifications in earlier demos instead of silently
  # rewriting user activity when an operator requests another clean walkthrough.
  def create!
    raise ArgumentError, "user must be persisted" unless user&.persisted?

    result = ApplicationRecord.transaction { create_records!(recipient: user) }
    self.class.route_notifications!(result.notifications)
    result
  end

  # Queue entries contain all expensive demo content but no recipient-specific
  # membership, topic readers, or notifications. The template facilitator owns
  # the group until it is atomically claimed by a user.
  def prepare!
    ApplicationRecord.transaction { create_records!(recipient: nil) }
  end

  # Claim all recipient-specific database state together. Notification delivery
  # is routed by the caller after this transaction commits.
  def claim!(group)
    raise ArgumentError, "user must be persisted" unless user&.persisted?

    ApplicationRecord.transaction do
      group.lock!
      raise ArgumentError, "demo group is not queued" unless group.info["demo_group_queued"]

      references = group.info.fetch("demo_group_references")
      people = load_references!(User, references.fetch("people"))
      discussions = load_references!(group.discussions, references.fetch("discussions"))
      polls = load_references!(group.polls, references.fetch("polls"))

      group.update!(
        creator: user,
        members_can_add_members: false,
        members_can_add_guests: false,
        info: group.info.merge(
          "demo_group_queued" => false,
          "demo_group_recipient_id" => user.id
        )
      )
      group.subscription.update!(owner: user)
      MembershipService.add_member(group: group, user: user)
      group.add_admin!(user)
      # Provision voting stances synchronously so the recipient can vote on
      # open polls right away instead of waiting for the background queue.
      PollService.group_members_added(group.id)
      notifications = create_notifications!(load_template.fetch("notifications"), people, discussions, polls)

      Result.new(group: group, discussions: discussions, polls: polls, notifications: notifications)
    end
  end

  private

  def create_records!(recipient:)
    template = load_template
    people = create_people!(template.fetch("people"))
    facilitator = people.fetch(template.fetch("facilitator"))
    group = create_group!(template, actor: recipient || facilitator, people: people, queued: recipient.nil? && !public_showcase)
    add_people!(group, people, template.fetch("people"), facilitator)
    group.add_admin!(recipient) if recipient
    create_tags!(group, template.fetch("tags", []))

    discussion_definitions = template.fetch("discussions")
    discussions = create_discussions!(discussion_definitions, group, people)
    nested_comments = discussion_definitions.flat_map do |definition|
      Array(definition["comments"]).map { |comment| comment.merge("discussion" => definition.fetch("key")) }
    end
    comments = nested_comments + template.fetch("comments", [])
    comments_by_key = {}
    create_comments!(comments.reject { |definition| definition["deferred"] }, discussions, people, comments_by_key)
    polls = create_polls!(template.fetch("polls"), group, people, discussions)
    create_poll_comments!(template.fetch("poll_comments", []), polls, people)
    revise_polls_and_votes!(template.fetch("polls"), polls, people)
    close_polls!(template.fetch("polls"), polls, people)
    create_comments!(comments.select { |definition| definition["deferred"] }, discussions, people, comments_by_key)
    stagger_timestamps!(group: group, discussions: discussions.values, polls: polls.values)
    store_references!(group, people: people, discussions: discussions, polls: polls)
    notifications = if recipient
      create_notifications!(template.fetch("notifications"), people, discussions, polls)
    else
      []
    end

    Result.new(group: group, discussions: discussions, polls: polls, notifications: notifications)
  end

  attr_reader :template_key, :user, :public_showcase

  def load_template
    unless template_key.match?(TEMPLATE_KEY_PATTERN)
      raise ArgumentError, "invalid demo group template key"
    end

    path = self.class.template_root.join("#{template_key}.yml")
    raise ArgumentError, "unknown demo group template: #{template_key}" unless path.file?

    YAML.safe_load_file(path, aliases: false)
  end

  def create_people!(definitions)
    definitions.to_h do |attributes|
      person = User.find_or_create_by!(email: attributes.fetch("email")) do |new_person|
        new_person.name = attributes.fetch("name")
        new_person.username = attributes.fetch("username")
        new_person.email_verified = true
        new_person.detected_locale = "en"
        new_person.experiences = { hideOnboarding: true }
      end
      if person.email.end_with?(".example") && person.name != attributes.fetch("name")
        person.update!(name: attributes.fetch("name"))
      end
      attach_person_avatar!(person, attributes["avatar"]) if attributes["avatar"].present?
      [ attributes.fetch("key"), person ]
    end
  end

  def attach_person_avatar!(person, relative_path)
    path = template_asset_path(relative_path)
    return if person.uploaded_avatar.attached? && person.uploaded_avatar.filename.to_s == path.basename.to_s

    person.uploaded_avatar.attach(io: StringIO.new(path.binread), filename: path.basename.to_s)
    person.update!(avatar_kind: "uploaded")
  end

  def add_people!(group, people, definitions, facilitator)
    definitions.each do |definition|
      person = people.fetch(definition.fetch("key"))
      group.add_member!(person)
      group.memberships.find_by!(user: person).update!(title: definition["title"])
    end
    group.add_admin!(facilitator)
  end

  def create_tags!(group, names)
    names.each_with_index do |name, index|
      group.tags.create!(name: name, color: Tag::COLORS.fetch(index))
    end
  end

  def create_group!(template, actor:, people:, queued:)
    group = Group.new(
      name: template.fetch("name"),
      description: render_html(template.fetch("description"), people: people),
      description_format: "html",
      group_privacy: public_showcase ? "open" : template.fetch("group_privacy"),
      membership_granted_upon: template.fetch("membership_granted_upon"),
      discussion_privacy_options: public_showcase ? "public_only" : "private_only",
      members_can_add_members: false,
      members_can_add_guests: false,
      creator: actor,
      subscription: Subscription.new(plan: "demo", owner: actor),
      info: {
        "demo_group_template" => template_key,
        "demo_group_queued" => queued,
        "demo_group_public" => public_showcase,
        "demo_group_recipient_id" => user&.id
      }
    )

    GroupService.create(group: group, actor: actor, skip_authorize: true).tap do |created_group|
      raise ActiveRecord::RecordInvalid, created_group unless created_group.persisted?

      attach_group_asset!(created_group.cover_photo, template.fetch("cover_photo"))
      attach_group_asset!(created_group.logo, template.fetch("logo"))
    end
  end

  def stagger_timestamps!(group:, discussions:, polls:)
    anchor = group.created_at
    standalone_poll_topics = polls.select { |p| p.topic.topicable_type == "Poll" }.map(&:topic)
    ordered_topics = discussions.map(&:topic) + standalone_poll_topics

    ordered_topics.each_with_index do |topic, index|
      items = topic.items.order(:sequence_id, :id).to_a
      next if items.empty?

      end_time = index.zero? ? anchor - 1.hour : anchor - (index * 28 + 3).hours
      span = [ (items.size - 1) * 35.minutes, 18.hours ].min
      start_time = end_time - span

      items.each_with_index do |item, item_index|
        timestamp = if items.size > 1
          start_time + (span * item_index / (items.size - 1).to_f)
        else
          end_time
        end

        item.update_columns(created_at: timestamp, updated_at: timestamp)
        apply_itemable_timestamp!(item, timestamp)
      end

      topic.update_columns(
        created_at: start_time,
        updated_at: end_time,
        last_activity_at: end_time
      )
    end

    discussions.each(&:reload)
    polls.each(&:reload)
  end

  def apply_itemable_timestamp!(item, timestamp)
    itemable = item.itemable
    return unless itemable

    case itemable
    when Discussion
      itemable.update_columns(created_at: timestamp, updated_at: timestamp) if item.kind == "new_discussion"
    when Poll
      if item.kind == "poll_created"
        itemable.update_columns(created_at: timestamp, updated_at: timestamp, opened_at: timestamp)
      elsif item.kind == "poll_closed_by_user" || item.kind == "poll_expired"
        itemable.update_columns(closed_at: timestamp, updated_at: timestamp)
      else
        itemable.update_columns(updated_at: timestamp)
      end
    when Outcome
      itemable.update_columns(created_at: timestamp, updated_at: timestamp)
      itemable.poll&.update_columns(closed_at: timestamp, updated_at: timestamp)
    when Comment, Stance
      itemable.update_columns(created_at: timestamp, updated_at: timestamp)
    end
  end

  def store_references!(group, people:, discussions:, polls:)
    references = {
      "people" => people.transform_values(&:id),
      "discussions" => discussions.transform_values(&:id),
      "polls" => polls.transform_values(&:id)
    }
    group.update!(info: group.info.merge("demo_group_references" => references))
  end

  def load_references!(relation, references)
    records = relation.where(id: references.values).index_by(&:id)
    references.to_h { |key, id| [ key, records.fetch(id) ] }
  end

  def attach_group_asset!(attachment, relative_path)
    path = template_asset_path(relative_path)
    attachment.attach(io: StringIO.new(path.binread), filename: path.basename.to_s)
  end

  def template_asset_path(relative_path)
    path = Rails.root.join(relative_path).cleanpath
    unless path.to_s.start_with?(Rails.root.to_s + File::SEPARATOR) && path.file?
      raise ArgumentError, "invalid demo group asset path"
    end

    path
  end

  def create_discussions!(definitions, group, people)
    definitions.to_h do |definition|
      raw_description, image_blobs = prepare_inline_images(definition.fetch("description"))
      raw_format = definition.fetch("description_format", "md")
      description = render_html(raw_description, format: raw_format, people: people)
      discussion = DiscussionService.create(
        params: {
          group_id: group.id,
          private: !public_showcase,
          max_depth: 3,
          tags: definition.fetch("tags", []),
          polls_one_at_a_time: false,
          title: definition.fetch("title"),
          description: description,
          description_format: "html"
        },
        actor: people.fetch(definition.fetch("actor"))
      )
      raise ActiveRecord::RecordInvalid, discussion unless discussion.persisted?
      attach_files!(discussion, definition.fetch("files", []))
      attach_image_blobs!(discussion, image_blobs)

      [ definition.fetch("key"), discussion ]
    end
  end

  def create_comments!(definitions, discussions, people, comments_by_key)
    definitions.each do |definition|
      parent = if definition["reply_to"]
        comments_by_key.fetch(definition.fetch("reply_to"))
      else
        discussions.fetch(definition.fetch("discussion"))
      end
      raw_body, image_blobs = prepare_inline_images(definition.fetch("body"))
      comment = Comment.new(
        parent: parent,
        body: render_html(raw_body, people: people),
        body_format: "html"
      )
      CommentService.create(comment: comment, actor: people.fetch(definition.fetch("actor")))
      raise ActiveRecord::RecordInvalid, comment unless comment.persisted?
      attach_files!(comment, definition.fetch("files", []))
      attach_image_blobs!(comment, image_blobs)
      comments_by_key[definition.fetch("key")] = comment if definition["key"]
      definition.fetch("reactions", []).each do |reaction|
        Reaction.create!(
          reactable: comment,
          user: people.fetch(reaction.fetch("person")),
          reaction: reaction.fetch("emoji")
        )
      end
    end
  end

  def attach_files!(record, relative_paths)
    return if relative_paths.empty?

    relative_paths.each do |relative_path|
      path = template_asset_path(relative_path)
      blob = ActiveStorage::Blob.create_and_upload!(io: StringIO.new(path.binread), filename: path.basename.to_s)
      ActiveStorage::Attachment.create!(name: "files", record: record, blob: blob)
    end
    record.reload.save!
  end

  def prepare_inline_images(content)
    blobs = []
    return [ content, blobs ] unless content.to_s.include?("demo-asset:")

    updated = content.to_s.gsub(/demo-asset:(config\/demo_groups\/assets\/[a-zA-Z0-9._-]+)/) do
      relative_path = Regexp.last_match(1)
      path = template_asset_path(relative_path)
      blob = ActiveStorage::Blob.create_and_upload!(io: StringIO.new(path.binread), filename: path.basename.to_s)
      blobs << blob
      Rails.application.routes.url_helpers.rails_blob_path(blob, only_path: true)
    end
    [ updated, blobs ]
  end

  def attach_image_blobs!(record, blobs)
    return if blobs.empty?

    blobs.each do |blob|
      ActiveStorage::Attachment.find_or_create_by!(name: "image_files", record: record, blob: blob)
    end
    record.reload
  end

  def create_polls!(definitions, group, people, discussions)
    definitions.to_h do |definition|
      discussion = definition["discussion"] ? discussions.fetch(definition.fetch("discussion")) : nil
      actor = people.fetch(definition.fetch("actor"))
      poll_config = definition.slice(*POLL_CONFIGURATION_KEYS).symbolize_keys
      if public_showcase && poll_config[:hide_results].present? && !poll_config[:anonymous] && !definition["keep_hide_results_public"]
        poll_config[:hide_results] = "off"
      end
      params = {
        group_id: group.id,
        poll_type: definition.fetch("poll_type"),
        title: definition.fetch("title"),
        details: render_html(definition.fetch("details"), people: people),
        details_format: "html",
        poll_option_names: poll_option_names(definition),
        opening_at: Time.current,
        closing_at: definition.fetch("closing_in_days").days.from_now,
        notify_on_open: false
      }.merge(poll_config)
      if discussion
        params[:topic_id] = discussion.topic_id
      else
        params[:private] = !public_showcase
        params[:tags] = definition.fetch("tags", [])
      end
      poll = PollService.create(params: params, actor: actor)
      raise ActiveRecord::RecordInvalid, poll unless poll.persisted?

      cast_votes!(poll, people, definition)
      [ definition.fetch("key"), poll ]
    end
  end

  def poll_option_names(definition)
    return definition.fetch("options") unless definition.key?("meeting_times")

    meeting_day = 1.week.from_now.beginning_of_day
    definition.fetch("meeting_times").map do |time|
      (meeting_day + time.fetch("day_offset").days + time.fetch("hour").hours).iso8601
    end
  end

  def cast_votes!(poll, people, definition)
    definition.fetch("votes").each do |vote|
      person = people.fetch(vote.fetch("person"))
      if poll.anonymous?
        cast_anonymous_vote!(poll, person, vote, definition)
      else
        stance = poll.stances.uncast.find_by!(participant: person, latest: true)
        stance.choice = vote_choice(poll, vote, definition)
        stance.reason = vote["reason"].to_s
        StanceService.create(stance: stance, actor: person)
      end
    end
  end

  def cast_anonymous_vote!(poll, person, vote, definition)
    choice = vote_choice(poll, vote, definition)
    options_by_name = poll.poll_options.index_by(&:name)
    choice_attrs = case choice
    when Hash
      choice.map { |name, score| { poll_option_id: options_by_name.fetch(name).id, score: score.to_i } }
    when Array
      choice.map { |name| { poll_option_id: options_by_name.fetch(name).id, score: 1 } }
    else
      [ { poll_option_id: options_by_name.fetch(choice).id, score: 1 } ]
    end
    ballot = poll.anonymous_ballots.build(
      none_of_the_above: false,
      anonymous_ballot_choices_attributes: choice_attrs
    )
    AnonymousBallotService.create(anonymous_ballot: ballot, actor: person)
  end

  def create_poll_comments!(definitions, polls, people)
    comments = {}
    definitions.each do |definition|
      poll = polls.fetch(definition.fetch("poll"))
      parent = if definition["reply_to"]
        comments.fetch(definition.fetch("reply_to"))
      else
        poll.stances.latest.find_by!(participant: people.fetch(definition.fetch("parent_vote_by")))
      end
      comment = Comment.new(
        parent: parent,
        body: render_html(definition.fetch("body"), people: people),
        body_format: "html"
      )
      CommentService.create(comment: comment, actor: people.fetch(definition.fetch("actor")))
      raise ActiveRecord::RecordInvalid, comment unless comment.persisted?
      comments[definition.fetch("key")] = comment
    end
  end

  def render_html(content, people:, format: "md")
    MarkdownService.render_html_with_mentions(content, users: people.values, format: format)
  end

  # Seed a visible change of mind only after the objection has replies. The
  # stance service then preserves the earlier vote as history instead of
  # replacing it, which lets demo visitors follow how the concern was resolved.
  def revise_polls_and_votes!(definitions, polls, people)
    definitions.each do |definition|
      poll = polls.fetch(definition.fetch("key"))
      if definition["revised_details"] || definition["revised_title"]
        revised_details = definition["revised_details"] ? render_html(definition.fetch("revised_details"), people: people) : poll.details
        PollService.update(
          poll: poll,
          params: {
            title: definition.fetch("revised_title", poll.title),
            details: revised_details,
            details_format: "html"
          },
          actor: people.fetch(definition.fetch("actor"))
        )
      end
      definition.fetch("vote_changes", []).each do |change|
        person = people.fetch(change.fetch("person"))
        stance = poll.stances.latest.find_by!(participant: person)
        StanceService.update(
          stance: stance,
          params: { choice: vote_choice(poll, change, definition), reason: change["reason"].to_s },
          actor: person
        )
      end
    end
  end

  def close_polls!(definitions, polls, people)
    definitions.each do |definition|
      next unless definition.fetch("closed", false)

      close_poll!(polls.fetch(definition.fetch("key")), people.fetch(definition.fetch("actor")), definition, people)
    end
  end

  def vote_choice(poll, vote, definition)
    unless vote.key?("scores")
      choice = vote.fetch("choice")
      return choice if choice.is_a?(Hash)

      index = definition.fetch("options").index(choice)
      return index ? poll.poll_options.order(:priority).to_a.fetch(index).name : choice
    end

    scores = vote.fetch("scores")
    raise ArgumentError, "meeting vote must score every option" unless scores.length == poll.poll_options.length

    poll.poll_options.zip(scores).to_h { |option, score| [ option.name, score ] }
  end

  def close_poll!(poll, actor, definition, people)
    PollService.close(poll: poll, actor: actor)
    return unless definition["outcome"]

    OutcomeService.create(
      outcome: Outcome.new(
        poll: poll,
        statement: render_html(definition.fetch("outcome"), people: people),
        statement_format: "html"
      ),
      actor: actor
    )
  end

  # Route synchronously so the unread items exist as soon as the task returns.
  # Quiet email volume prevents demo provisioning from sending mail; normal push
  # volume still exercises registered browser and native notification channels.
  # Demo personas are shared across every visitor's walkthrough, so seeded
  # notifications skip the per-actor and per-IP trial invitation limits.
  def create_notifications!(definitions, people, discussions, polls)
    definitions.map do |definition|
      subject = if definition.key?("discussion")
        discussions.fetch(definition.fetch("discussion")).created_topic_item
      else
        polls.fetch(definition.fetch("poll"))
      end
      topic = subject.topic
      TopicReader.find_or_create_for!(user: user, topic: topic).set_volume!(email: :quiet, push: :normal)

      notification = NotificationService.create!(
        kind: definition.fetch("kind"),
        subject: subject,
        actor: people.fetch(definition.fetch("actor")),
        recipient_user_ids: [ user.id ],
        skip_invitation_limit: true
      )
      notification
    end
  end
end
