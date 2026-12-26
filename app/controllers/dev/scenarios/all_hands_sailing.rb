# frozen_string_literal: true

require_relative Rails.root.join("docs/help/screenshot_content")

module Dev::Scenarios::AllHandsSailing
  # -------------------------------------------------------------------------
  # 1. Overview & Groups
  # -------------------------------------------------------------------------

  def setup_manual_all_hands_group
    ctx = create_all_hands_club
    sign_in ctx[:jo]
    redirect_to group_path(ctx[:group])
  end

  def setup_manual_all_hands_join_group
    ctx = create_all_hands_club
    ctx[:group].update!(
      group_privacy: "open",
      is_visible_to_public: true,
      discussion_privacy_options: "public_only",
      membership_granted_upon: "approval"
    )
    ctx[:group].topics.update_all(private: false)
    nadia = create_all_hands_extra_person("nadia")
    sign_in nadia
    redirect_to group_path(ctx[:group])
  end

  def setup_manual_all_hands_invitations
    ctx = create_all_hands_club
    subgroups = create_all_hands_subgroups(ctx)

    # Seed one active thread in Race & Safety Team so All groups dashboard spans groups
    DiscussionService.create(
      params: {
        group_id: subgroups[:race_safety].id,
        title: manual_content.dig("calendar", "events", "subgroup_rib_check", "title"),
        description: manual_content.dig("calendar", "events", "subgroup_rib_check", "details"),
        description_format: "html",
        private: true
      },
      actor: ctx[:people]["tessa"]
    )

    %w[nadia@harbourmail.example skipper.guest@harbourmail.example].each do |email|
      Membership.create!(
        user: User.new(email: email),
        group: ctx[:group],
        inviter: ctx[:jo],
        accepted_at: nil
      )
    end

    sign_in ctx[:jo]
    redirect_to group_path(ctx[:group])
  end

  def setup_manual_all_hands_membership_request
    ctx = create_all_hands_club
    ctx[:group].update!(membership_granted_upon: "approval", is_visible_to_public: true)
    nadia = create_all_hands_extra_person("nadia")

    if params[:view] == "request"
      sign_in nadia
      return redirect_to group_path(ctx[:group])
    end

    MembershipRequestService.create(
      membership_request: MembershipRequest.new(
        group: ctx[:group],
        introduction: manual_content.dig("playwright_inputs", "join_request_intro")
      ),
      actor: nadia
    )

    sign_in ctx[:jo]
    redirect_to group_path(ctx[:group])
  end

  def setup_manual_all_hands_delegates
    ctx = create_all_hands_club
    mark_all_hands_delegates(ctx)
    sign_in ctx[:jo]
    redirect_to group_path(ctx[:group])
  end

  def setup_manual_all_hands_delegate_poll
    ctx = create_all_hands_club
    mark_all_hands_delegates(ctx)
    sign_in ctx[:jo]
    redirect_to discussion_path(ctx[:discussions]["nationals_regatta_funding"])
  end

  def setup_manual_all_hands_subgroups
    ctx = create_all_hands_club
    subgroups = create_all_hands_subgroups(ctx)
    sign_in ctx[:jo]
    if params[:view] == "race_safety_permissions"
      redirect_to "/#{subgroups[:race_safety].handle}/settings/permissions"
    else
      redirect_to group_path(ctx[:group])
    end
  end

  def setup_manual_all_hands_private_submissions
    ctx = create_all_hands_club
    subgroups = create_all_hands_subgroups(ctx)
    scholarships = subgroups[:youth_scholarships]
    scholarships.update!(non_members_can_start_discussions: true, is_visible_to_public: true)

    # Seed one private application from another member so isolation is genuine
    DiscussionService.create(
      params: {
        group_id: scholarships.id,
        title: "2026 Youth Learn-to-Sail Application",
        description: "<p>Private scholarship application reviewed only by the committee.</p>",
        description_format: "html",
        private: true
      },
      actor: ctx[:people]["priya"]
    )

    if params[:view] == "submitter"
      nadia = create_all_hands_extra_person("nadia")
      sign_in nadia
      redirect_to group_path(scholarships)
    else
      sign_in ctx[:jo]
      redirect_to "/#{scholarships.handle}/settings/permissions"
    end
  end

  def setup_manual_all_hands_unreleased_email
    ctx = create_all_hands_club
    email_data = manual_content.dig("core_additions", "unreleased_email")
    create_pending_email(
      group: ctx[:group],
      headers: {
        to: manual_content.dig("meta", "group_email"),
        from: "#{email_data.fetch('from_name')} <#{email_data.fetch('from_email')}>",
        subject: email_data.fetch("subject")
      },
      body_html: "<p>#{email_data.fetch('body')}</p>",
      body_text: email_data.fetch("body")
    )

    sign_in ctx[:jo]
    redirect_to group_emails_path(ctx[:group])
  end

  def setup_manual_all_hands_calendar
    ctx = create_all_hands_club
    group = ctx[:group]
    jo = ctx[:jo]
    people = ctx[:people]
    group.update!(calendar_enabled: true)

    subgroups = create_all_hands_subgroups(ctx)
    race_safety = subgroups[:race_safety]
    race_safety.update!(calendar_enabled: true)

    cal = manual_content.fetch("calendar")
    ev = cal.fetch("events")
    zone = ActiveSupport::TimeZone["UTC"]
    base = Date.current
    all_invitees = people.values

    meeting_start = zone.local((base + 2.days).year, (base + 2.days).month, (base + 2.days).day, 18, 0)
    meeting_poll = create_all_hands_event(
      group: group,
      actor: jo,
      invitees: all_invitees,
      title: ev.dig("committee_meeting", "title"),
      location: ev.dig("committee_meeting", "location"),
      starts_at: meeting_start,
      ends_at: meeting_start + 2.hours,
      details: ev.dig("committee_meeting", "details")
    )

    ev.dig("committee_meeting", "rsvps").each do |rsvp|
      voter = people.fetch(rsvp.fetch("person"))
      next if voter == jo

      option = meeting_poll.poll_options.find_by!(icon: rsvp.fetch("icon"))
      stance = meeting_poll.stances.latest.find_by!(participant: voter)
      next unless stance

      StanceService.update(
        stance: stance,
        actor: voter,
        params: {
          none_of_the_above: false,
          reason: rsvp["reason"].presence,
          stance_choices_attributes: [ { poll_option_id: option.id, score: 1 } ]
        }.compact
      )
    end
    meeting_poll.update_counts!

    twilight_day = base + 5.days
    create_all_hands_event(
      group: group,
      actor: people["tessa"],
      invitees: all_invitees,
      title: ev.dig("twilight_race", "title"),
      location: ev.dig("twilight_race", "location"),
      starts_at: zone.local(twilight_day.year, twilight_day.month, twilight_day.day, 16, 45),
      ends_at: zone.local(twilight_day.year, twilight_day.month, twilight_day.day, 19, 0),
      details: ev.dig("twilight_race", "details")
    )

    working_bee_day = base + 9.days
    create_all_hands_event(
      group: group,
      actor: people["tessa"],
      invitees: all_invitees,
      title: ev.dig("working_bee", "title"),
      location: ev.dig("working_bee", "location"),
      starts_at: zone.local(working_bee_day.year, working_bee_day.month, working_bee_day.day, 9, 0),
      ends_at: zone.local(working_bee_day.year, working_bee_day.month, working_bee_day.day, 12, 30),
      details: ev.dig("working_bee", "details")
    )

    open_day = base + 1.month + 4.days
    create_all_hands_event(
      group: group,
      actor: people["priya"],
      invitees: all_invitees,
      title: ev.dig("open_day", "title"),
      location: ev.dig("open_day", "location"),
      starts_at: zone.local(open_day.year, open_day.month, open_day.day, 10, 0),
      ends_at: zone.local(open_day.year, open_day.month, open_day.day, 14, 0),
      details: ev.dig("open_day", "details")
    )

    agm_day = base + 2.months + 10.days
    create_all_hands_event(
      group: group,
      actor: jo,
      invitees: all_invitees,
      title: ev.dig("agm", "title"),
      location: ev.dig("agm", "location"),
      starts_at: zone.local(agm_day.year, agm_day.month, agm_day.day, 0, 0),
      ends_at: zone.local((agm_day + 1.day).year, (agm_day + 1.day).month, (agm_day + 1.day).day, 0, 0),
      all_day: true,
      details: ev.dig("agm", "details")
    )

    rib_day = base + 4.days
    create_all_hands_event(
      group: race_safety,
      actor: people["tessa"],
      invitees: [ jo, people["liam"], people["mei"] ],
      title: ev.dig("subgroup_rib_check", "title"),
      location: ev.dig("subgroup_rib_check", "location"),
      starts_at: zone.local(rib_day.year, rib_day.month, rib_day.day, 11, 0),
      ends_at: zone.local(rib_day.year, rib_day.month, rib_day.day, 12, 30),
      details: ev.dig("subgroup_rib_check", "details")
    )

    rev = cal.fetch("outcome_review")
    review_poll = PollService.create(
      params: {
        group_id: group.id,
        title: rev.fetch("title"),
        details: rev.fetch("details"),
        details_format: "html",
        poll_type: "proposal",
        poll_option_names: %w[agree abstain disagree],
        opening_at: Time.current,
        closing_at: 3.days.from_now
      },
      actor: jo
    )
    PollService.close(poll: review_poll, actor: jo)
    OutcomeService.create(
      outcome: Outcome.new(
        poll: review_poll,
        statement: all_hands_html(rev.fetch("statement")),
        statement_format: "html",
        review_on: base + 11.days
      ),
      actor: jo
    )

    ext = cal.fetch("external_calendar")
    ext_ev = ext.fetch("events")
    year_start = base.beginning_of_year
    tide_1 = base + 6.days
    tide_2 = base + 13.days
    champs_day = base + 1.month + 12.days

    group.group_external_calendars.create!(
      name: ext.fetch("name"),
      url: ext.fetch("url"),
      color: "teal",
      creator: jo,
      last_synced_at: 12.minutes.ago,
      cached_events: [
        { "uid" => ext_ev[0]["uid"], "name" => ext_ev[0]["name"], "start" => zone.local(year_start.year, 2, 14, 9, 0).iso8601, "end" => zone.local(year_start.year, 2, 14, 15, 0).iso8601, "timed" => true, "location" => ext_ev[0]["location"] },
        { "uid" => ext_ev[1]["uid"], "name" => ext_ev[1]["name"], "start" => zone.local(year_start.year, 4, 18, 9, 0).iso8601, "end" => zone.local(year_start.year, 4, 18, 15, 0).iso8601, "timed" => true, "location" => ext_ev[1]["location"] },
        { "uid" => ext_ev[2]["uid"], "name" => ext_ev[2]["name"], "start" => Date.new(year_start.year, 7, 11).iso8601, "end" => Date.new(year_start.year, 7, 12).iso8601, "timed" => false, "location" => ext_ev[2]["location"] },
        { "uid" => ext_ev[3]["uid"], "name" => ext_ev[3]["name"], "start" => zone.local(year_start.year, 10, 10, 9, 0).iso8601, "end" => zone.local(year_start.year, 10, 10, 14, 0).iso8601, "timed" => true, "location" => ext_ev[3]["location"] },
        { "uid" => ext_ev[4]["uid"], "name" => ext_ev[4]["name"], "start" => zone.local(tide_1.year, tide_1.month, tide_1.day, 9, 30).iso8601, "end" => zone.local(tide_1.year, tide_1.month, tide_1.day, 14, 0).iso8601, "timed" => true, "location" => ext_ev[4]["location"], "description" => ext_ev[4]["description"] },
        { "uid" => ext_ev[5]["uid"], "name" => ext_ev[5]["name"], "start" => zone.local(tide_2.year, tide_2.month, tide_2.day, 17, 0).iso8601, "end" => zone.local(tide_2.year, tide_2.month, tide_2.day, 19, 30).iso8601, "timed" => true, "location" => ext_ev[5]["location"], "description" => ext_ev[5]["description"] },
        { "uid" => ext_ev[6]["uid"], "name" => ext_ev[6]["name"], "start" => champs_day.iso8601, "end" => (champs_day + 2.days).iso8601, "timed" => false, "location" => ext_ev[6]["location"], "description" => ext_ev[6]["description"] }
      ]
    )

    sign_in jo
    case params[:view]
    when "event" then redirect_to poll_path(meeting_poll)
    when "dashboard" then redirect_to "/groups/calendar"
    when "features" then redirect_to "/#{group.handle}/settings/features"
    when "group" then redirect_to group_path(group)
    else redirect_to "/#{group.handle}/calendar"
    end
  end

  def setup_manual_all_hands_participation_report
    ctx = create_all_hands_club
    group = ctx[:group]
    jo = ctx[:jo]
    people = ctx[:people]

    group.update_column(:created_at, 9.months.ago)
    Topic.where(group_id: group.id).order(:id).each do |topic|
      occurred_at = 1.month.ago.change(hour: 12)
      topic.update_column(:created_at, occurred_at)
      topic.topicable.update_column(:created_at, occurred_at)
      Poll.where(topic_id: topic.id).update_all(created_at: occurred_at)
    end
    Comment.where(parent_type: "Discussion", parent_id: group.discussions.pluck(:id)).update_all(created_at: 1.month.ago.change(hour: 12))

    # Quiet deliveries while seeding historical activity
    group.members.update_all(volume_email_default: User.volume_email_defaults[:quiet], volume_push_default: User.volume_push_defaults[:quiet])
    group.memberships.update_all(volume_email: Membership.volume_emails[:quiet], volume_push: Membership.volume_pushes[:quiet])

    tags = manual_content.dig("base", "tags")
    report_tags = [
      tags.fetch("regatta_funding"),
      tags.fetch("safety_racing"),
      tags.fetch("club_fleet"),
      tags.fetch("elections_dues")
    ]

    profiles = [
      [ people["jo"], 8, "New Zealand", report_tags[0] ],
      [ people["ryan"], 8, "New Zealand", report_tags[0] ],
      [ people["tessa"], 7, "Finland", report_tags[1] ],
      [ people["mateo"], 7, "Spain", report_tags[1] ],
      [ people["mei"], 6, "New Zealand", report_tags[2] ],
      [ people["sam"], 5, "United Kingdom", report_tags[3] ],
      [ people["priya"], 4, "Australia", report_tags[2] ],
      [ people["hannah"], 4, "New Zealand", report_tags[3] ],
      [ people["devon"], 3, "Canada", report_tags[0] ],
      [ people["liam"], 2, "United Kingdom", report_tags[1] ]
    ]

    profiles.each do |user, _count, country, _tag|
      user.update_column(:country, country)
      group.membership_for(user).update!(delegate: true)
    end

    8.times.reverse_each do |index|
      active = profiles.select { |_u, count, _c, _t| count > index }
      occurred_at = (index + 1).months.ago.change(hour: 12)
      month_name = occurred_at.strftime("%B")
      thread_count = index < 2 ? 3 : (index < 4 ? 2 : 1)

      thread_count.times do |t_idx|
        author = active[t_idx % active.length][0]
        tag = report_tags[(index * 2 + t_idx) % report_tags.length]
        discussion = DiscussionService.create(
          params: {
            group_id: group.id,
            title: "#{tag} — #{month_name}",
            description: "Monthly #{tag} check-in and practical next steps.",
            tags: [ tag ]
          },
          actor: author
        )
        comments = active.map do |u, _c, _co, _t|
          CommentService.create(comment: Comment.new(parent: discussion, body: "Reviewed #{tag} notes for #{month_name}."), actor: u)
        end
        poll = PollService.create(
          params: {
            topic_id: discussion.topic_id,
            title: "#{tag} approval (#{month_name})",
            poll_type: "proposal",
            poll_option_names: %w[agree abstain disagree],
            opening_at: Time.current,
            closing_at: 1.week.from_now
          },
          actor: author
        )
        PollService.invite(poll: poll, params: { recipient_user_ids: active.map(&:first).map(&:id) }, actor: jo)
        agree = poll.poll_options.find_by!(icon: "agree")
        issued = active.map { |u, *| Stance.find_by!(poll: poll, participant: u, latest: true) }
        cast = active.each_with_index.filter_map do |(u, *), p_idx|
          next if p_idx.positive? && (p_idx + index + t_idx).remainder(5).zero?

          st = Stance.find_by!(poll: poll, participant: u, latest: true)
          StanceService.update(stance: st, actor: u, params: { choice: { agree.name => 1 }, reason: "Ready to proceed." })
          st
        end
        PollService.close(poll: poll, actor: author)
        outcome = OutcomeService.create(outcome: Outcome.new(poll: poll, statement: "Approved #{tag} actions for #{month_name}."), actor: author)
        reactions = comments.zip(active).map { |c, (u, *)| Reaction.create!(reactable: c, user: u, reaction: "+1") }

        discussion.topic.update_column(:created_at, occurred_at)
        discussion.update_column(:created_at, occurred_at)
        Comment.where(id: comments.map(&:id)).update_all(created_at: occurred_at)
        poll.update_column(:created_at, occurred_at)
        Stance.where(id: issued.map(&:id)).update_all(created_at: occurred_at)
        Stance.where(id: cast.map(&:id)).update_all(cast_at: occurred_at)
        outcome.update_column(:created_at, occurred_at)
        Reaction.where(id: reactions.map(&:id)).update_all(created_at: occurred_at)
      end
    end

    group.memberships.order(:id).each_with_index do |m, idx|
      m.update_column(:created_at, (8 - (idx % 8)).months.ago.change(hour: 10))
    end

    sign_in jo
    redirect_to "/report/?group_ids=#{group.id}&start_on=#{9.months.ago.strftime('%Y-%m')}"
  end

  # -------------------------------------------------------------------------
  # 2. Discussions
  # -------------------------------------------------------------------------

  def setup_manual_all_hands_discussion
    ctx = create_all_hands_club
    create_all_hands_subgroups(ctx) if params[:with_subgroups] == "1"
    thread_key = params[:thread].presence || "winter_safety_policy"
    discussion = ctx[:discussions].fetch(thread_key)

    # Optionally leave Jo uncast on a poll so voting form is visible
    if params[:uncast_jo].present? && (poll = ctx[:polls][params[:uncast_jo]])
      stance = poll.stances.latest.find_by(participant: ctx[:jo])
      StanceService.uncast(stance: stance, actor: ctx[:jo]) if stance&.cast_at?
    end

    sign_in ctx[:jo]
    redirect_to discussion_path(discussion)
  end

  def setup_manual_all_hands_thread_navigation
    ctx = create_all_hands_club
    create_all_hands_subgroups(ctx)
    discussion = ctx[:discussions].fetch("winter_safety_policy")
    discussion.update!(
      description: manual_content.dig("core_additions", "thread_navigation_description"),
      description_format: "html"
    )
    manual_content.dig("core_additions", "thread_navigation_comments").each do |entry|
      CommentService.create(
        comment: Comment.new(
          parent: discussion,
          body: all_hands_html(entry.fetch("body"), people: ctx[:people]),
          body_format: "html"
        ),
        actor: ctx[:people].fetch(entry.fetch("actor"))
      )
    end
    reader = TopicReader.for(user: ctx[:jo], topic: discussion.topic)
    reader.read_ranges = [ [ 0, 2 ] ]
    reader.last_read_at = 1.hour.ago
    reader.save!

    sign_in ctx[:jo]
    redirect_to discussion_path(discussion)
  end

  def setup_manual_all_hands_comment_edit
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("winter_safety_policy")
    edit_cfg = manual_content.dig("core_additions", "comment_edit")
    actor = ctx[:people].fetch(edit_cfg.fetch("actor"))
    comment = CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: all_hands_html(edit_cfg.fetch("before"), people: ctx[:people]),
        body_format: "html"
      ),
      actor: actor
    )
    CommentService.update(
      comment: comment,
      params: { body: all_hands_html(edit_cfg.fetch("after"), people: ctx[:people]), body_format: "html" },
      actor: actor
    )
    sign_in ctx[:jo]
    redirect_to discussion_path(discussion)
  end

  def setup_manual_all_hands_invite_thread
    ctx = create_all_hands_club
    subgroups = create_all_hands_subgroups(ctx)
    mark_all_hands_delegates(ctx)
    create_all_hands_chatbot(ctx[:group], ctx[:jo])

    if params[:view] == "subgroup"
      discussion = DiscussionService.create(
        params: {
          group_id: subgroups[:committee].id,
          title: ctx[:discussions]["winter_safety_policy"].title,
          description: ctx[:discussions]["winter_safety_policy"].description,
          description_format: "html",
          private: true
        },
        actor: ctx[:jo]
      )
      sign_in ctx[:jo]
      redirect_to discussion_path(discussion)
    else
      sign_in ctx[:jo]
      redirect_to discussion_path(ctx[:discussions]["winter_safety_policy"])
    end
  end

  def setup_manual_all_hands_move_items
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("nationals_regatta_funding")
    CommentService.create(
      comment: Comment.new(
        parent: discussion,
        body: all_hands_html(manual_content.dig("move_items", "side_comment"), people: ctx[:people]),
        body_format: "html"
      ),
      actor: ctx[:people]["devon"]
    )
    sign_in ctx[:jo]
    redirect_to discussion_path(discussion)
  end

  def setup_manual_all_hands_formatting
    ctx = create_all_hands_club
    sign_in ctx[:jo]
    if params[:view] == "at_link"
      redirect_to discussion_path(ctx[:discussions]["winter_safety_policy"])
    else
      redirect_to "/d/new?group_id=#{ctx[:group].id}"
    end
  end

  def setup_manual_all_hands_tasks
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("nationals_regatta_funding")
    items_html = manual_content.dig("tasks", "items").each_with_index.map do |item, idx|
      assignee = params[:view] == "list" ? ctx[:jo] : ctx[:people].fetch(item.fetch("assignee"))
      checked = item.fetch("done") ? "true" : "false"
      <<~LI.strip
        <li data-uid="9100#{idx + 1}" data-type="taskItem" data-checked="#{checked}" data-author-id="#{ctx[:jo].id}">
          <p>#{ERB::Util.html_escape(item.fetch('text'))} <span class="mention" data-mention-id="#{assignee.username}">@#{ERB::Util.html_escape(assignee.name)}</span></p>
        </li>
      LI
    end.join("\n")

    discussion.update!(
      description_format: "html",
      description: "<p>#{ERB::Util.html_escape(discussion.title)}</p><ul data-type=\"taskList\">#{items_html}</ul>"
    )

    sign_in ctx[:jo]
    redirect_to params[:view] == "thread" ? discussion_path(discussion) : "/tasks"
  end

  def setup_manual_all_hands_direct_discussions
    ctx = create_all_hands_club
    create_all_hands_subgroups(ctx)
    dd = manual_content.fetch("direct_discussions")
    discussion = DiscussionService.create(
      params: {
        title: dd.fetch("existing_title"),
        description: dd.fetch("existing_body"),
        description_format: "html",
        private: true,
        recipient_user_ids: [ ctx[:people]["ryan"].id ]
      },
      actor: ctx[:jo]
    )
    sign_in ctx[:jo]
    case params[:view]
    when "thread" then redirect_to discussion_path(discussion)
    when "dashboard" then redirect_to "/groups"
    else redirect_to "/direct"
    end
  end

  def setup_manual_all_hands_tags
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("nationals_regatta_funding")
    regatta_tag = manual_content.dig("base", "tags", "regatta_funding")
    safety_tag = manual_content.dig("base", "tags", "safety_racing")
    # Tag comments and poll inside T3 so the thread sidebar Tags filter is populated
    discussion.comments.first&.created_topic_item&.update!(tags: [ regatta_tag ])
    discussion.polls.first&.created_topic_item&.update!(tags: [ regatta_tag, safety_tag ])

    sign_in ctx[:jo]
    redirect_to params[:view] == "thread" ? discussion_path(discussion) : group_path(ctx[:group])
  end

  def setup_manual_all_hands_discussion_templates
    ctx = create_all_hands_club
    template = create_all_hands_discussion_template(ctx)
    sign_in ctx[:jo]
    case params[:view]
    when "form" then redirect_to "/discussion_templates/#{template.id}"
    when "use" then redirect_to "/d/new?template_id=#{template.id}&group_id=#{ctx[:group].id}"
    else redirect_to "/discussion_templates/?group_id=#{ctx[:group].id}"
    end
  end

  # -------------------------------------------------------------------------
  # 3. Proposals & Polls
  # -------------------------------------------------------------------------

  def setup_manual_all_hands_poll
    ctx = create_all_hands_club
    poll_key = params[:poll].presence || "nationals_funding_vote"
    poll = ctx[:polls].fetch(poll_key)

    if params[:draft] == "1"
      poll.update_columns(opening_at: nil, opened_at: nil, closed_at: nil)
    end

    if params[:uncast_jo] == "1"
      stance = poll.stances.latest.find_by(participant: ctx[:jo])
      StanceService.uncast(stance: stance, actor: ctx[:jo]) if stance&.cast_at?
    end

    if params[:outcome] == "1"
      PollService.close(poll: poll, actor: ctx[:jo]) unless poll.closed_at?
      out = manual_content.dig("core_additions", "outcomes", poll_key)
      OutcomeService.create(
        outcome: Outcome.new(
          poll: poll,
          statement: all_hands_html(out.fetch("statement")),
          statement_format: "html",
          review_on: out["review_in_days"] ? out["review_in_days"].days.from_now.to_date : nil
        ),
        actor: ctx[:jo]
      )
    end

    sign_in ctx[:jo]
    case params[:view]
    when "edit" then redirect_to "/p/#{poll.key}/edit"
    when "new" then redirect_to "/p/new?group_id=#{ctx[:group].id}"
    else redirect_to poll_path(poll)
    end
  end

  def setup_manual_all_hands_proposal_workflow
    ctx = create_all_hands_club
    key = params.require(:workflow) # sense_check | advice | consent | consensus
    template_key = { "sense_check" => "check", "advice" => "advice", "consent" => "consent", "consensus" => "consensus" }.fetch(key)
    cfg = manual_content.dig("manual_polls", key)
    discussion = ctx[:discussions].fetch(cfg.fetch("discussion"))
    actor = cfg["actor"] ? ctx[:people].fetch(cfg["actor"]) : ctx[:jo]

    template = (PollTemplateService.default_templates + PollTemplateService.example_templates)
      .find { |item| item.key == template_key }
    poll_params = {
      group_id: ctx[:group].id,
      title: cfg.fetch("title"),
      details: cfg.fetch("details"),
      details_format: "html",
      poll_type: template.poll_type,
      poll_template_key: template.key,
      choice_count_min: template.choice_count_min,
      choice_count_max: template.choice_count_max,
      points_per_voter: template.points_per_voter,
      stance_reason_required: template.stance_reason_required,
      opening_at: Time.current,
      closing_at: 1.week.from_now
    }
    if template.poll_options.any?
      poll_params[:poll_options_attributes] = template.poll_options.each_with_index.map do |opt, prio|
        opt.slice("name", "icon", "meaning", "prompt").merge(priority: prio)
      end
    end
    poll = PollService.create(params: poll_params, actor: actor)
    voter_users = cfg.fetch("votes").map { |v| ctx[:people].fetch(v.fetch("person")) }
    voter_users << ctx[:jo] unless voter_users.include?(ctx[:jo])
    PollService.invite(poll: poll, params: { recipient_user_ids: voter_users.map(&:id) }, actor: actor)

    if params[:mode] == "results"
      cfg.fetch("votes").each do |v|
        voter = ctx[:people].fetch(v.fetch("person"))
        option = poll.poll_options.find_by(icon: v.fetch("icon")) || poll.poll_options.first
        StanceService.update(
          stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
          actor: voter,
          params: { choice: { option.name => 1 }, reason: v.fetch("reason") }
        )
      end
    end

    sign_in ctx[:jo]
    redirect_to poll_path(poll)
  end

  def setup_manual_all_hands_poll_type
    ctx = create_all_hands_club
    poll_type = params.require(:poll_type) # poll | score | dot_vote | ranked_choice

    if poll_type == "dot_vote"
      poll = ctx[:polls].fetch("equipment_dot_vote")
      meanings = manual_content.dig("manual_polls", "allocate_meanings") || {}
      poll.poll_options.each do |opt|
        opt.update!(meaning: meanings[opt.name]) if meanings[opt.name].present?
      end
      if params[:mode] == "vote"
        stance = poll.stances.latest.find_by(participant: ctx[:jo])
        StanceService.uncast(stance: stance, actor: ctx[:jo]) if stance&.cast_at?
      end
      sign_in ctx[:jo]
      return redirect_to params[:mode] == "form" ? "/p/#{poll.key}/edit" : poll_path(poll)
    end

    key = { "poll" => "choose", "score" => "score", "ranked_choice" => "rank" }.fetch(poll_type)
    cfg = manual_content.dig("manual_polls", key)
    discussion = ctx[:discussions].fetch(cfg.fetch("discussion"))
    actor = ctx[:people].fetch(cfg.fetch("actor"))

    options_attrs = cfg.fetch("options").each_with_index.map do |opt, prio|
      { name: opt.fetch("name"), meaning: opt["meaning"], priority: prio }
    end

    poll = PollService.create(
      params: {
        group_id: ctx[:group].id,
        title: cfg.fetch("title"),
        details: cfg.fetch("details"),
        details_format: "html",
        poll_type: poll_type,
        poll_options_attributes: options_attrs,
        choice_count_min: cfg["choice_count_min"] || (poll_type == "ranked_choice" ? options_attrs.length : nil),
        choice_count_max: cfg["choice_count_max"],
        score_min: cfg["score_min"],
        score_max: cfg["score_max"],
        opening_at: Time.current,
        closing_at: 1.week.from_now
      }.compact,
      actor: actor
    )

    voters = cfg.fetch("votes").map { |v| ctx[:people].fetch(v.fetch("person")) }
    voters << ctx[:jo] unless voters.include?(ctx[:jo])
    PollService.invite(poll: poll, params: { recipient_user_ids: voters.map(&:id) }, actor: actor)

    if params[:mode] == "results"
      cfg.fetch("votes").each do |v|
        voter = ctx[:people].fetch(v.fetch("person"))
        choice = case poll_type
                 when "poll"
                   v.fetch("choices").index_with { 1 }
                 when "score"
                   cfg.fetch("options").map { |o| o.fetch("name") }.zip(v.fetch("scores")).to_h
                 when "ranked_choice"
                   n = v.fetch("ranking").length
                   v.fetch("ranking").each_with_index.to_h { |name, idx| [ name, n - idx ] }
                 end
        StanceService.update(
          stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
          actor: voter,
          params: { choice: choice, reason: v.fetch("reason") }
        )
      end
    end

    sign_in ctx[:jo]
    redirect_to params[:mode] == "form" ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  def setup_manual_all_hands_time_poll
    ctx = create_all_hands_club
    cfg = manual_content.dig("manual_polls", "time_poll")
    discussion = ctx[:discussions].fetch(cfg.fetch("discussion"))
    actor = ctx[:people].fetch(cfg.fetch("actor"))
    voters = %w[jo tessa liam mei mateo].map { |k| ctx[:people].fetch(k) }

    meeting_day = 1.week.from_now.beginning_of_day
    times = [
      meeting_day + 17.hours + 30.minutes,
      meeting_day + 1.day + 18.hours,
      meeting_day + 2.days + 17.hours + 30.minutes,
      meeting_day + 3.days + 10.hours
    ]
    poll = PollService.create(
      params: {
        group_id: ctx[:group].id,
        title: cfg.fetch("title"),
        details: all_hands_html(cfg.fetch("details")),
        details_format: "html",
        poll_type: "meeting",
        poll_option_names: times.map(&:iso8601),
        meeting_duration: cfg.fetch("meeting_duration"),
        opening_at: Time.current,
        closing_at: 4.days.from_now
      },
      actor: actor
    )
    PollService.invite(poll: poll, params: { recipient_user_ids: voters.map(&:id) }, actor: actor)

    scores = [
      [ 2, 2, 1, 0 ],
      [ 2, 1, 2, 0 ],
      [ 1, 2, 2, 0 ],
      [ 0, 2, 1, 2 ],
      [ 0, 1, 2, 2 ]
    ]
    cast_voters = params[:mode] == "vote" ? voters.drop(1) : voters
    cast_scores = params[:mode] == "vote" ? scores.drop(1) : scores
    cast_voters.zip(cast_scores).each do |voter, vals|
      StanceService.update(
        stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
        actor: voter,
        params: {
          choice: poll.poll_options.zip(vals).to_h { |opt, s| [ opt.name, s ] },
          reason: cfg.fetch("vote_reason")
        }
      )
    end

    if %w[closed outcome].include?(params[:mode])
      PollService.close(poll: poll, actor: ctx[:jo])
    end

    if params[:mode] == "outcome"
      winning_option = poll.poll_options.second
      OutcomeService.create(
        outcome: Outcome.new(
          poll: poll,
          poll_option_id: winning_option.id,
          statement: all_hands_html(cfg.fetch("outcome_statement")),
          statement_format: "html",
          custom_fields: {
            "event_name" => cfg.fetch("meeting_name"),
            "event_location" => cfg.fetch("meeting_location")
          }
        ),
        actor: ctx[:jo]
      )
    end

    sign_in ctx[:jo]
    redirect_to params[:mode] == "form" ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  def setup_manual_all_hands_stv
    ctx = create_all_hands_club
    poll = ctx[:polls].fetch("committee_stv_election")

    if params[:mode] == "vote"
      stance = poll.stances.latest.find_by(participant: ctx[:jo])
      StanceService.uncast(stance: stance, actor: ctx[:jo]) if stance&.cast_at?
    elsif params[:mode] == "results"
      tenth = manual_content.dig("core_additions", "stv_tenth_ballot")
      mateo = ctx[:people].fetch(tenth.fetch("person"))
      StanceService.update(
        stance: poll.stances.latest.find_by!(participant: mateo),
        actor: mateo,
        params: { choice: tenth.fetch("choice"), reason: tenth.fetch("reason") }
      )
      PollService.close(poll: poll, actor: ctx[:jo])
    end

    sign_in ctx[:jo]
    redirect_to params[:mode] == "form" ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  def setup_manual_all_hands_anonymous_stv
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("committee_election_2026")
    base_stv = manual_content.dig("base", "polls", "committee_stv_election")
    voters = ctx[:people].values

    poll = PollService.create(
      params: {
        group_id: ctx[:group].id,
        title: base_stv.fetch("title"),
        details: all_hands_html(base_stv.fetch("details")),
        details_format: "html",
        poll_type: "stv",
        poll_option_names: base_stv.fetch("options"),
        stv_seats: base_stv.fetch("stv_seats"),
        stv_method: "scottish",
        stv_quota: "droop",
        quorum_pct: base_stv.fetch("quorum_pct"),
        anonymous: true,
        hide_results: "until_closed",
        opening_at: Time.current,
        closing_at: 9.days.from_now,
        notify_on_open: false
      },
      actor: ctx[:jo]
    )
    PollService.invite(poll: poll, params: { recipient_user_ids: voters.map(&:id), notify_recipients: false }, actor: ctx[:jo])

    if %w[recorded closed].include?(params[:mode])
      all_votes = base_stv.fetch("votes") + [ manual_content.dig("core_additions", "stv_tenth_ballot") ]
      votes_to_cast = params[:mode] == "recorded" ? all_votes.first(6) : all_votes.first(9)
      options_by_name = poll.poll_options.index_by(&:name)
      votes_to_cast.each do |vote|
        voter = ctx[:people].fetch(vote.fetch("person"))
        choices_attrs = vote.fetch("choice").map do |opt_name, rank|
          { poll_option_id: options_by_name.fetch(opt_name).id, score: rank }
        end
        ballot = poll.anonymous_ballots.new(anonymous_ballot_choices_attributes: choices_attrs)
        AnonymousBallotService.create(anonymous_ballot: ballot, actor: voter)
      end
      PollService.close(poll: poll, actor: ctx[:jo]) if params[:mode] == "closed"
    end

    sign_in ctx[:jo]
    redirect_to params[:mode] == "setting" ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  def setup_manual_all_hands_quorum
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("nationals_regatta_funding")
    base_poll = manual_content.dig("base", "polls", "nationals_funding_vote")
    q_cfg = manual_content.dig("manual_polls", "quorum")
    committee = %w[mateo ryan jo mei priya].map { |k| ctx[:people].fetch(k) }

    poll = PollService.create(
      params: {
        group_id: ctx[:group].id,
        title: base_poll.fetch("title"),
        details: all_hands_html(base_poll.fetch("details")),
        details_format: "html",
        poll_type: "proposal",
        poll_option_names: %w[agree abstain disagree],
        quorum_pct: q_cfg.fetch("quorum_pct"),
        specified_voters_only: true,
        opening_at: Time.current,
        closing_at: 5.days.from_now
      },
      actor: ctx[:jo]
    )
    PollService.invite(poll: poll, params: { recipient_user_ids: committee.map(&:id), notify_recipients: false }, actor: ctx[:jo])

    count = params.fetch(:votes, 0).to_i.clamp(0, q_cfg.fetch("votes").length)
    q_cfg.fetch("votes").first(count).each do |v|
      voter = ctx[:people].fetch(v.fetch("person"))
      opt = poll.poll_options.find_by!(icon: v.fetch("icon"))
      StanceService.update(
        stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
        actor: voter,
        params: { choice: { opt.name => 1 }, reason: v.fetch("reason") }
      )
    end

    sign_in ctx[:jo]
    redirect_to params[:view] == "edit" ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  def setup_manual_all_hands_vote_share
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("committee_election_2026")
    base_poll = manual_content.dig("base", "polls", "annual_dues_2026")
    vs_cfg = manual_content.dig("manual_polls", "vote_share")
    committee = %w[ryan jo hannah liam tessa].map { |k| ctx[:people].fetch(k) }

    poll = PollService.create(
      params: {
        group_id: ctx[:group].id,
        title: base_poll.fetch("title"),
        details: all_hands_html(base_poll.fetch("details")),
        details_format: "html",
        poll_type: "proposal",
        poll_option_names: %w[agree abstain disagree],
        quorum_pct: vs_cfg.fetch("quorum_pct"),
        specified_voters_only: true,
        opening_at: Time.current,
        closing_at: 9.days.from_now
      },
      actor: ctx[:jo]
    )
    PollService.invite(poll: poll, params: { recipient_user_ids: committee.map(&:id), notify_recipients: false }, actor: ctx[:jo])

    poll.poll_options.find_by!(icon: "agree").update!(
      test_operator: "gte",
      test_percent: vs_cfg.fetch("agree_min_pct"),
      test_against: "score_percent"
    )

    count = params.fetch(:votes, 0).to_i.clamp(0, vs_cfg.fetch("votes").length)
    vs_cfg.fetch("votes").first(count).each do |v|
      voter = ctx[:people].fetch(v.fetch("person"))
      opt = poll.poll_options.find_by!(icon: v.fetch("icon"))
      StanceService.update(
        stance: Stance.find_by!(poll: poll, participant: voter, latest: true),
        actor: voter,
        params: { choice: { opt.name => 1 }, reason: v.fetch("reason") }
      )
    end

    sign_in ctx[:jo]
    redirect_to params[:view] == "edit" ? "/p/#{poll.key}/edit" : poll_path(poll)
  end

  def setup_manual_all_hands_weighted_voting
    ctx = create_all_hands_club
    group = ctx[:group]
    wv_cfg = manual_content.dig("manual_polls", "weighted_voting")
    discussion = ctx[:discussions].fetch(wv_cfg.fetch("discussion"))

    weighted_voters = []
    wv_cfg.fetch("weights").each do |person_key, info|
      member = ctx[:people].fetch(person_key)
      weighted_voters << member
      membership = group.memberships.active.find_by!(user: member)
      membership.update!(title: info.fetch("title"), weight: info.fetch("weight"))
      MembershipService.update_user_titles(membership.id)
    end

    poll = PollService.create(
      params: {
        group_id: group.id,
        title: wv_cfg.fetch("title"),
        details: wv_cfg.fetch("details"),
        details_format: "html",
        poll_type: "proposal",
        poll_option_names: %w[agree abstain disagree],
        specified_voters_only: true,
        weighted_voting: true,
        quorum_pct: 60,
        opening_at: Time.current,
        closing_at: 1.week.from_now
      },
      actor: ctx[:jo]
    )
    PollService.invite(poll: poll, params: { recipient_user_ids: weighted_voters.map(&:id), notify_recipients: false }, actor: ctx[:jo])

    if %w[partial 1].include?(params[:votes])
      # Total weight = 6 (mateo 2, jo 2, ryan 1, mei 1, priya 0, hannah 0)
      # Partial: mateo (2, Agree) vs mei (1, Disagree), priya (0, Disagree), hannah (0, Disagree)
      plan = [
        [ "mateo", "agree" ],
        [ "ryan", "agree" ],
        [ "jo", "disagree" ],
        [ "mei", "disagree" ],
        [ "priya", "disagree" ],
        [ "hannah", "disagree" ]
      ]
      plan.reject! { |k, _| %w[jo ryan].include?(k) } if params[:votes] == "partial"
      plan.each do |person_key, icon|
        voter = ctx[:people].fetch(person_key)
        opt = poll.poll_options.find_by!(icon: icon)
        StanceService.update(
          stance: poll.stances.latest.find_by!(participant: voter),
          actor: voter,
          params: { choice: { opt.name => 1 } }
        )
      end
    end

    sign_in ctx[:jo]
    case params[:view]
    when "group" then redirect_to group_path(group)
    when "edit" then redirect_to "/p/#{poll.key}/edit"
    else redirect_to poll_path(poll)
    end
  end

  def setup_manual_all_hands_auditing
    ctx = create_all_hands_club
    group = ctx[:group]
    wv_cfg = manual_content.dig("manual_polls", "weighted_voting")

    weighted_voters = []
    wv_cfg.fetch("weights").each do |person_key, info|
      member = ctx[:people].fetch(person_key)
      weighted_voters << member
      membership = group.memberships.active.find_by!(user: member)
      membership.update!(title: info.fetch("title"), weight: info.fetch("weight"))
      MembershipService.update_user_titles(membership.id)
    end

    # Include a third weight-2 keelboat voter so voter counts (7 issued / 4 cast / 3 not voted)
    # and vote weights (8 issued / 6 cast / 2 not voted) are clearly distinct at a glance.
    liam = ctx[:people].fetch("liam")
    weighted_voters << liam
    liam_membership = group.memberships.active.find_by!(user: liam)
    liam_membership.update!(title: wv_cfg.dig("weights", "mateo", "title"), weight: 2)
    MembershipService.update_user_titles(liam_membership.id)

    if params[:mode] == "pre_vote"
      poll = PollService.create(
        params: {
          group_id: group.id,
          title: wv_cfg.fetch("title"),
          details: wv_cfg.fetch("details"),
          details_format: "html",
          poll_type: "proposal",
          poll_option_names: %w[agree abstain disagree],
          specified_voters_only: true,
          anonymous: true,
          hide_results: "until_closed",
          weighted_voting: true,
          quorum_pct: 60,
          opening_at: 2.days.from_now,
          closing_at: 9.days.from_now,
          notify_on_open: false
        },
        actor: ctx[:jo]
      )
      PollService.invite(poll: poll, params: { recipient_user_ids: weighted_voters.map(&:id), notify_recipients: false }, actor: ctx[:jo])
      sign_in ctx[:jo]
      return redirect_to poll_path(poll)
    end

    poll = PollService.create(
      params: {
        group_id: group.id,
        title: wv_cfg.fetch("title"),
        details: wv_cfg.fetch("details"),
        details_format: "html",
        poll_type: "proposal",
        poll_option_names: %w[agree abstain disagree],
        specified_voters_only: true,
        anonymous: true,
        hide_results: "until_closed",
        weighted_voting: true,
        quorum_pct: 60,
        opening_at: Time.current,
        closing_at: 7.days.from_now,
        notify_on_open: false
      },
      actor: ctx[:jo]
    )

    initial_voters = weighted_voters.reject { |u| u == ctx[:people].fetch("hannah") }
    late_voter = ctx[:people].fetch("hannah")

    PollService.invite(poll: poll, params: { recipient_user_ids: initial_voters.map(&:id), notify_recipients: false }, actor: ctx[:jo])
    opened_time = 3.days.ago
    group.memberships.update_all(created_at: 45.days.ago, accepted_at: 45.days.ago)
    poll.update_columns(opened_at: opened_time, opening_at: opened_time)
    poll.anonymous_poll_voters.update_all(invited_at: opened_time)

    PollService.invite(poll: poll, params: { recipient_user_ids: [ late_voter.id ], notify_recipients: false }, actor: ctx[:jo])
    poll.anonymous_poll_voters.where(voter_id: late_voter.id).update_all(invited_at: 1.day.ago)

    # 5 of 7 voters cast anonymous weighted ballots (meets 60% voter threshold = 5):
    # mateo (2, Agree), liam (2, Agree), ryan (1, Agree), mei (1, Disagree), priya (0, Agree)
    # -> 6 cast weight, 2 uncast weight (jo 2, hannah 0)
    [
      [ "mateo", "agree" ],
      [ "liam", "agree" ],
      [ "ryan", "agree" ],
      [ "mei", "disagree" ],
      [ "priya", "agree" ]
    ].each do |person_key, icon|
      voter = ctx[:people].fetch(person_key)
      opt = poll.poll_options.find_by!(icon: icon)
      ballot = poll.anonymous_ballots.new(anonymous_ballot_choices_attributes: [ { poll_option_id: opt.id, score: 1 } ])
      AnonymousBallotService.create(anonymous_ballot: ballot, actor: voter)
    end

    PollService.close(poll: poll, actor: ctx[:jo])
    sign_in ctx[:jo]
    redirect_to params[:view] == "votes" ? "/p/#{poll.key}/votes" : poll_path(poll)
  end

  def setup_manual_all_hands_poll_manage_voters
    ctx = create_all_hands_club
    create_all_hands_subgroups(ctx)
    mark_all_hands_delegates(ctx)
    create_all_hands_chatbot(ctx[:group], ctx[:jo])

    discussion = ctx[:discussions].fetch("winter_safety_policy")
    base_poll = manual_content.dig("base", "polls", "winter_safety_motion")
    poll = PollService.create(
      params: {
        group_id: ctx[:group].id,
        title: base_poll.fetch("title"),
        details: all_hands_html(base_poll.fetch("details")),
        details_format: "html",
        poll_type: "proposal",
        poll_option_names: %w[agree abstain disagree],
        specified_voters_only: true,
        opening_at: Time.current,
        closing_at: 6.days.from_now
      },
      actor: ctx[:jo]
    )
    PollService.invite(
      poll: poll,
      params: { recipient_user_ids: [ ctx[:people]["tessa"].id, ctx[:people]["liam"].id, ctx[:people]["mei"].id ], notify_recipients: false },
      actor: ctx[:jo]
    )
    agree = poll.poll_options.find_by!(icon: "agree")
    StanceService.update(
      stance: poll.stances.latest.find_by!(participant: ctx[:people]["tessa"]),
      actor: ctx[:people]["tessa"],
      params: { choice: { agree.name => 1 }, reason: "Ready to roll this out for May 1." }
    )
    sign_in ctx[:jo]
    redirect_to poll_path(poll)
  end

  def setup_manual_all_hands_poll_templates
    ctx = create_all_hands_club
    template = create_all_hands_poll_template(ctx)
    sign_in ctx[:jo]
    case params[:view]
    when "edit" then redirect_to "/poll_templates/#{template.id}/edit"
    when "list" then redirect_to "/p/new?group_id=#{ctx[:group].id}"
    else redirect_to "/poll_templates/new?group_id=#{ctx[:group].id}"
    end
  end

  # -------------------------------------------------------------------------
  # 4. Profile, Notifications, Translation & Integrations
  # -------------------------------------------------------------------------

  def setup_manual_all_hands_profile
    ctx = create_all_hands_club
    sign_in ctx[:jo]
    redirect_to params[:view] == "settings" ? "/settings" : "/profile"
  end

  def setup_manual_all_hands_signed_out
    create_all_hands_club
    sign_out
    redirect_to dashboard_path
  end

  def setup_manual_all_hands_bookmarks
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("committee_election_2026")
    comment = ctx[:discussions].fetch("nationals_regatta_funding").comments.first
    poll = ctx[:polls].fetch("equipment_dot_vote")
    stance = ctx[:polls].fetch("nationals_funding_vote").stances.latest.find_by!(participant: ctx[:people]["ryan"])

    safety_poll = ctx[:polls].fetch("winter_safety_motion")
    PollService.close(poll: safety_poll, actor: ctx[:jo])
    out = manual_content.dig("core_additions", "outcomes", "winter_safety_motion")
    outcome = OutcomeService.create(
      outcome: Outcome.new(poll: safety_poll, statement: all_hands_html(out.fetch("statement")), statement_format: "html"),
      actor: ctx[:jo]
    )

    [ discussion, comment, poll, stance, outcome ].each do |bookmarkable|
      Bookmark.create!(user: ctx[:jo], bookmarkable: bookmarkable)
    end

    sign_in ctx[:jo]
    redirect_to "/bookmarks"
  end

  def setup_manual_all_hands_notifications
    ctx = create_all_hands_club
    jo = ctx[:jo]
    tessa = ctx[:people].fetch("tessa")
    sam = ctx[:people].fetch("sam")
    mateo = ctx[:people].fetch("mateo")

    elec_discussion = ctx[:discussions].fetch("committee_election_2026")
    funding_poll = ctx[:polls].fetch("nationals_funding_vote")
    safety_discussion = ctx[:discussions].fetch("winter_safety_policy")

    mention_comment = Comment.new(
      parent: safety_discussion,
      body: all_hands_html(manual_content.dig("core_additions", "in_app_mention_comment", "body"), people: ctx[:people]),
      body_format: "html"
    )
    CommentService.create(comment: mention_comment, actor: tessa)

    jo.notifications.delete_all
    [
      { kind: "new_discussion", subject: elec_discussion, actor: sam, title: elec_discussion.title, created_at: 2.hours.ago },
      { kind: "poll_announced", subject: funding_poll, actor: mateo, title: funding_poll.title, poll_type: I18n.t("poll_types.proposal"), created_at: 1.hour.ago },
      { kind: "user_mentioned", subject: mention_comment, actor: tessa, title: safety_discussion.title, created_at: 5.minutes.ago }
    ].each do |attrs|
      create_delivered_notification(
        kind: attrs.fetch(:kind),
        subject: attrs.fetch(:subject),
        actor: attrs.fetch(:actor),
        recipient: jo,
        created_at: attrs.fetch(:created_at),
        translation_values: {
          name: attrs.fetch(:actor).name,
          title: attrs.fetch(:title),
          poll_type: attrs[:poll_type]
        }.compact
      )
    end

    sign_in jo
    redirect_to discussion_path(safety_discussion)
  end

  def setup_manual_all_hands_email_settings
    ctx = create_all_hands_club
    create_all_hands_subgroups(ctx)
    sign_in ctx[:jo]
    create_all_hands_push_subscription if params[:push] == "1"
    redirect_to "/email_preferences"
  end

  def setup_manual_all_hands_digest_email
    ctx = create_all_hands_club
    group = ctx[:group]
    jo = ctx[:jo]
    discussion = ctx[:discussions].fetch("winter_safety_policy")

    Topic.where(group_id: group.id).where.not(id: discussion.topic_id).update_all(last_activity_at: 2.days.ago)
    reader = TopicReader.for(topic: discussion.topic, user: jo)
    reader.viewed!([ [ 0, discussion.topic.reload.last_sequence_id ] ])

    notification_items = []
    manual_content.dig("core_additions", "digest_comments").each_with_index do |entry, idx|
      actor = ctx[:people].fetch(entry.fetch("actor"))
      kind = idx.zero? ? "user_mentioned" : "comment_replied_to"
      CommentService.create(
        comment: Comment.new(
          parent: discussion,
          body: all_hands_html(entry.fetch("body"), people: ctx[:people]),
          body_format: "html"
        ),
        actor: actor
      ) do |ti|
        notification_items << [ ti, actor, kind ]
      end
    end

    NotificationDelivery.where(
      recipient: jo,
      notification: Notification.where(kind: "user_mentioned")
    ).delete_all

    notification_items.each do |topic_item, actor, kind|
      notification = Notification.create!(kind: kind, subject: topic_item, actor: actor)
      NotificationDelivery.create!(
        notification: notification,
        recipient: jo,
        channel: "in_app",
        delivered_at: Time.current,
        translation_values: { name: actor.name, title: discussion.title }
      )
    end

    DigestMailer.digest(jo.id, 1.hour.ago).deliver_now
    last_email(to: jo)
  end

  def setup_manual_all_hands_proposal_invitation_email
    ctx = create_all_hands_club
    poll = ctx[:polls].fetch("nationals_funding_vote")
    recipient = ctx[:people].fetch("priya")

    ActionMailer::Base.deliveries.clear
    deliver_all_hands_notification_email(
      kind: "poll_announced",
      subject: poll,
      actor: ctx[:people].fetch("mateo"),
      recipient: recipient
    )
    last_email(to: recipient)
  end

  def setup_manual_all_hands_merge_accounts
    ctx = create_all_hands_club
    jo = ctx[:jo]
    retire = create_all_hands_user(
      name: jo.name,
      username: "jo_harbourmail",
      email: manual_content.dig("profile", "merge_retire_email"),
      avatar: manual_content.dig("base", "people", "jo", "avatar")
    )

    if params[:view] == "email"
      MergeUsersService.send_merge_verification_email(actor: retire, target_email: jo.email)
      sign_in jo
      return last_email(to: jo)
    end

    sign_in retire
    redirect_to "/profile"
  end

  def setup_manual_all_hands_translated_comment
    ctx = create_all_hands_club
    discussion = ctx[:discussions].fetch("nationals_regatta_funding")
    tx = manual_content.fetch("translation_example")
    target = manual_app_locale
    is_es = target.to_s.downcase.start_with?("es")
    source_locale = is_es ? tx.fetch("source_locale_for_es") : tx.fetch("source_locale_default")
    source_body = is_es ? tx.fetch("source_body_pt_br") : tx.fetch("source_body_es")
    translated_body = tx.fetch("translated_body")

    comment = CommentService.create(
      comment: Comment.new(parent: discussion, body: source_body),
      actor: ctx[:people].fetch(tx.fetch("actor"))
    )
    comment.update_columns(
      body: source_body,
      content_locale: TranslationService.locale_for_google(source_locale)
    )
    Translation.create!(
      translatable: comment,
      language: TranslationService.locale_for_google(target),
      fields: { "body" => translated_body }
    )

    sign_in ctx[:jo]
    redirect_to discussion_path(discussion)
  end

  def setup_manual_all_hands_chatbot
    ctx = create_all_hands_club
    create_all_hands_chatbot(ctx[:group], ctx[:jo])
    sign_in ctx[:jo]

    case params[:view]
    when "poll"
      redirect_to poll_path(ctx[:polls].fetch("nationals_funding_vote"))
    else
      redirect_to group_path(ctx[:group])
    end
  end

  private

  def manual_locale
    params[:locale].presence || ENV["DOCS_SCREENSHOT_LOCALE"].presence || ENV["DOCS_SCREENSHOT_APP_LOCALE"].presence || "en"
  end

  def manual_app_locale
    params[:locale].presence || ENV["DOCS_SCREENSHOT_APP_LOCALE"].presence || "en"
  end

  def manual_theme
    theme = params[:theme].presence || (Rails.env.test? ? ENV["DOCS_SCREENSHOT_THEME"].presence : nil)
    %w[light dark].include?(theme) ? theme : "light"
  end

  def manual_content
    @manual_content ||= Docs::ScreenshotContent.load(manual_locale)
  end

  # Builds the canonical All Hands Sailing Club group directly from the merged
  # member_orgs.yml + locale overlay so every screenshot shares the exact demo
  # cast, assets, tags, 5 core threads, and 5 core polls in the active locale.
  def create_all_hands_club(use_manual_description: true)
    base = manual_content.fetch("base")
    group_cfg = base.fetch("group")
    meta = manual_content.fetch("meta")

    people = base.fetch("people").transform_values do |p|
      create_all_hands_user(
        name: p.fetch("name"),
        username: p.fetch("username"),
        email: p.fetch("email"),
        avatar: p["avatar"]
      )
    end
    jo = people.fetch("jo")
    jo.update!(
      short_bio: all_hands_html(manual_content.dig("profile", "jo_introduction")),
      short_bio_format: "html",
      location: manual_content.dig("profile", "jo_location")
    )

    desc = use_manual_description ? manual_content.dig("group", "manual_description") : group_cfg.fetch("description")
    group = Group.new(
      name: manual_content.dig("group", "name") || group_cfg.fetch("name"),
      handle: meta.fetch("group_handle"),
      description: all_hands_html(desc),
      description_format: "html",
      group_privacy: "closed",
      membership_granted_upon: "invitation",
      discussion_privacy_options: "public_or_private",
      creator: jo
    )
    GroupService.create(group: group, actor: jo)
    attach_all_hands_asset!(group.cover_photo, group_cfg.fetch("cover_photo"))
    attach_all_hands_asset!(group.logo, group_cfg.fetch("logo"))

    base.fetch("people").each do |key, p|
      person = people.fetch(key)
      group.add_member!(person) unless group.members.include?(person)
      group.memberships.find_by!(user: person).update!(title: p["title"])
    end
    group.add_admin!(jo)

    tag_map = base.fetch("tags")
    tag_map.values.each_with_index do |tag_name, idx|
      group.tags.create!(name: tag_name, color: Tag::COLORS.fetch(idx))
    end

    discussions = {}
    comments_by_key = {}
    base.fetch("discussions").each do |key, d|
      description, blobs = prepare_all_hands_inline_images(d.fetch("description"))
      description_html = all_hands_html(description, d.fetch("description_format", "md"), people: people)
      discussion = DiscussionService.create(
        params: {
          group_id: group.id,
          private: false,
          max_depth: 3,
          tags: Array(d["tags"]),
          polls_one_at_a_time: false,
          title: d.fetch("title"),
          description: description_html,
          description_format: "html",
          allow_reactions: true
        },
        actor: people.fetch(d.fetch("actor"))
      )
      attach_all_hands_files!(discussion, Array(d["files"]))
      attach_all_hands_image_blobs!(discussion, blobs)
      discussion.topic.update!(pinned_at: Time.current) if d["pinned"]
      discussions[key] = discussion

      Array(d["comments"]).each do |c|
        parent = c["reply_to"] ? comments_by_key.fetch(c["reply_to"]) : discussion
        comment = Comment.new(
          parent: parent,
          body: all_hands_html(c.fetch("body"), people: people),
          body_format: "html"
        )
        CommentService.create(comment: comment, actor: people.fetch(c.fetch("actor")))
        comments_by_key[c["key"]] = comment if c["key"]
        Array(c["reactions"]).each do |r|
          Reaction.create!(reactable: comment, user: people.fetch(r.fetch("person")), reaction: r.fetch("emoji"))
        end
      end
    end

    polls = {}
    base.fetch("polls").each do |key, p|
      discussion = discussions.fetch(p.fetch("discussion"))
      actor = people.fetch(p.fetch("actor"))
      cfg_keys = %w[agree_target anonymous points_per_voter choice_count_max meeting_duration choice_count_min stv_method stv_quota stv_seats quorum_pct hide_results]
      poll_cfg = p.slice(*cfg_keys).symbolize_keys
      poll = PollService.create(
        params: {
          group_id: group.id,
          topic_id: discussion.topic_id,
          poll_type: p.fetch("poll_type"),
          title: p.fetch("title"),
          details: all_hands_html(p.fetch("details"), people: people),
          details_format: "html",
          poll_option_names: p.fetch("options"),
          opening_at: Time.current,
          closing_at: p.fetch("closing_in_days").days.from_now,
          notify_on_open: false
        }.merge(poll_cfg),
        actor: actor
      )
      Array(p["votes"]).each do |v|
        voter = people.fetch(v.fetch("person"))
        stance = poll.stances.uncast.find_by!(participant: voter, latest: true)
        choice = v.fetch("choice")
        stance.choice = choice.is_a?(Hash) ? choice : poll.poll_options.order(:priority).to_a.fetch(p.fetch("options").index(choice)).name
        stance.reason = v["reason"].to_s
        StanceService.create(stance: stance, actor: voter)
      end
      polls[key] = poll
    end

    poll_comments = {}
    Array(base["poll_comments"]).each do |pc|
      poll = polls.fetch(pc.fetch("poll"))
      parent = pc["reply_to"] ? poll_comments.fetch(pc["reply_to"]) : poll.stances.latest.find_by!(participant: people.fetch(pc.fetch("parent_vote_by")))
      comment = Comment.new(
        parent: parent,
        body: all_hands_html(pc.fetch("body"), people: people),
        body_format: "html"
      )
      CommentService.create(comment: comment, actor: people.fetch(pc.fetch("actor")))
      poll_comments[pc.fetch("key")] = comment
    end

    base.fetch("polls").each do |key, p|
      poll = polls.fetch(key)
      if p["revised_details"] || p["revised_title"]
        revised_details = p["revised_details"] ? all_hands_html(p["revised_details"], people: people) : poll.details
        PollService.update(
          poll: poll,
          params: { title: p.fetch("revised_title", poll.title), details: revised_details, details_format: "html" },
          actor: people.fetch(p.fetch("actor"))
        )
      end
      Array(p["vote_changes"]).each do |vc|
        voter = people.fetch(vc.fetch("person"))
        stance = poll.stances.latest.find_by!(participant: voter)
        choice = vc.fetch("choice")
        mapped = choice.is_a?(Hash) ? choice : poll.poll_options.order(:priority).to_a.fetch(p.fetch("options").index(choice)).name
        StanceService.update(stance: stance, params: { choice: mapped, reason: vc["reason"].to_s }, actor: voter)
      end
    end

    { group: group, jo: jo, people: people, discussions: discussions, polls: polls }
  end

  def create_all_hands_user(name:, username:, email:, avatar: nil)
    user = User.create!(
      name: name,
      username: username,
      email: email,
      password: "password",
      detected_locale: manual_app_locale,
      selected_locale: manual_app_locale,
      email_verified: true,
      legal_accepted: true,
      experiences: { changePicture: true, hideOnboarding: true, theme: manual_theme }
    )
    if avatar.present?
      path = Rails.root.join(avatar)
      if path.file?
        user.uploaded_avatar.attach(io: StringIO.new(path.binread), filename: path.basename.to_s)
        user.update!(avatar_kind: "uploaded")
      end
    end
    user
  end

  def create_all_hands_extra_person(key)
    p = manual_content.dig("manual_people", key)
    create_all_hands_user(name: p.fetch("name"), username: p.fetch("username"), email: p.fetch("email"), avatar: p["avatar"])
  end

  def create_all_hands_subgroups(ctx)
    subs = manual_content.fetch("subgroups")
    result = {}
    {
      committee: %w[jo ryan sam tessa mateo mei],
      race_safety: %w[jo tessa liam mei mateo],
      youth_scholarships: %w[jo ryan priya hannah]
    }.each do |key, member_keys|
      cfg = subs.fetch(key.to_s)
      subgroup = Group.new(
        name: cfg.fetch("name"),
        handle: cfg.fetch("handle"),
        description: all_hands_html(cfg.fetch("description")),
        description_format: "html",
        parent: ctx[:group],
        group_privacy: "closed",
        creator: ctx[:jo]
      )
      GroupService.create(group: subgroup, actor: ctx[:jo])
      subgroup.add_admin!(ctx[:jo])
      member_keys.each do |m_key|
        person = ctx[:people].fetch(m_key)
        subgroup.add_member!(person) unless subgroup.members.include?(person)
      end
      result[key] = subgroup
    end
    result
  end

  def mark_all_hands_delegates(ctx)
    delegate_ids = %w[jo ryan sam tessa mateo mei].map { |k| ctx[:people].fetch(k).id }
    ctx[:group].memberships.where(user_id: delegate_ids).update_all(delegate: true)
  end

  def create_all_hands_chatbot(group, actor)
    cb = manual_content.fetch("chatbots")
    chatbot = Chatbot.new(
      group: group,
      author: actor,
      kind: "webhook",
      webhook_kind: "slack",
      name: cb.fetch("webhook_name"),
      server: cb.fetch("webhook_url"),
      event_kinds: %w[new_discussion poll_created outcome_created],
      notification_only: false
    )
    chatbot.save!(validate: false)
    chatbot
  end

  def create_all_hands_event(actor:, invitees:, title:, location:, starts_at:, ends_at:, details:, group:, all_day: false)
    options = [
      { name: "Going", icon: "agree" },
      { name: "Maybe", icon: "abstain" },
      { name: "Not attending", icon: "disagree" }
    ]
    poll = PollService.create(
      params: {
        group_id: group.id,
        title: title,
        details: details,
        details_format: "html",
        poll_type: "event",
        time_zone: "UTC",
        event_starts_at: starts_at,
        event_ends_at: ends_at,
        event_all_day: all_day,
        event_location: location,
        opening_at: Time.current,
        closing_at: ends_at,
        poll_options_attributes: options.each_with_index.map { |opt, idx| opt.merge(priority: idx) },
        specified_voters_only: true
      },
      actor: actor
    )
    PollService.invite(
      poll: poll,
      actor: actor,
      params: { recipient_user_ids: invitees.map(&:id), notify_recipients: false }
    )
    poll
  end

  def create_all_hands_discussion_template(ctx)
    DiscussionTemplateService.ensure_templates_materialized(ctx[:group])
    tpl = manual_content.dig("templates", "discussion_template")
    poll_template_ids = %w[check consent].map do |key|
      source = PollTemplateService.built_in_templates.find { |t| t.key == key }
      PollTemplate.create!(
        group: ctx[:group], author: ctx[:jo], poll_type: source.poll_type,
        process_name: source.process_name, process_subtitle: source.process_subtitle,
        process_introduction: source.process_introduction, process_introduction_format: source.process_introduction_format,
        title: source.title, title_placeholder: source.title_placeholder,
        details: source.details, details_format: source.details_format,
        reason_prompt: source.reason_prompt, outcome_statement: source.outcome_statement,
        default_duration_in_days: source.default_duration_in_days,
        choice_count_min: source.choice_count_min, choice_count_max: source.choice_count_max,
        points_per_voter: source.points_per_voter, stance_reason_required: source.stance_reason_required,
        poll_options: source.poll_options, tags: source.tags
      ).id
    end

    DiscussionTemplate.create!(
      group: ctx[:group],
      author: ctx[:jo],
      position: -1,
      process_name: tpl.fetch("name"),
      process_subtitle: tpl.fetch("description"),
      process_introduction: tpl.fetch("help"),
      process_introduction_format: "html",
      title: tpl.fetch("default_title"),
      title_placeholder: tpl.fetch("default_title"),
      description: tpl.fetch("body"),
      description_format: "html",
      tags: [ tpl.fetch("tag") ],
      recipient_audience: "group",
      poll_template_keys_or_ids: poll_template_ids,
      polls_one_at_a_time: true
    )
  end

  def create_all_hands_poll_template(ctx)
    tpl = manual_content.dig("templates", "poll_template")
    PollTemplate.create!(
      group: ctx[:group],
      author: ctx[:jo],
      poll_type: "proposal",
      process_name: tpl.fetch("name"),
      process_subtitle: tpl.fetch("subtitle"),
      process_introduction: "<p>#{ERB::Util.html_escape(tpl.fetch('help'))}</p>",
      process_introduction_format: "html",
      title: tpl.fetch("example_title"),
      title_placeholder: tpl.fetch("example_title"),
      details: tpl.fetch("example_details"),
      details_format: "html",
      tags: [ tpl.fetch("tag") ],
      quorum_pct: 50,
      shuffle_options: false,
      stance_reason_required: "optional",
      default_duration_in_days: 5,
      poll_options: tpl.fetch("options").map { |o| o.transform_keys(&:to_sym) }
    )
  end

  def all_hands_html(text, format = "md", people: nil)
    if people
      MarkdownService.render_html_with_mentions(text.to_s, users: people.values, format: format)
    elsif format == "html"
      text.to_s
    else
      MarkdownService.render_html(text.to_s)
    end
  end

  def attach_all_hands_asset!(attachment, relative_path)
    path = Rails.root.join(relative_path)
    attachment.attach(io: StringIO.new(path.binread), filename: path.basename.to_s)
  end

  def attach_all_hands_files!(record, relative_paths)
    return if relative_paths.empty?

    relative_paths.each do |rel|
      path = Rails.root.join(rel)
      blob = ActiveStorage::Blob.create_and_upload!(io: StringIO.new(path.binread), filename: path.basename.to_s)
      ActiveStorage::Attachment.create!(name: "files", record: record, blob: blob)
    end
    record.reload.save!
  end

  def prepare_all_hands_inline_images(text)
    blobs = []
    return [ text, blobs ] unless text.to_s.include?("demo-asset:")

    updated = text.to_s.gsub(/demo-asset:(config\/demo_groups\/assets\/[a-zA-Z0-9._-]+)/) do
      path = Rails.root.join(Regexp.last_match(1))
      blob = ActiveStorage::Blob.create_and_upload!(io: StringIO.new(path.binread), filename: path.basename.to_s)
      blobs << blob
      Rails.application.routes.url_helpers.rails_blob_path(blob, only_path: true)
    end
    [ updated, blobs ]
  end

  def attach_all_hands_image_blobs!(record, blobs)
    return if blobs.empty?

    blobs.each do |blob|
      ActiveStorage::Attachment.find_or_create_by!(name: "image_files", record: record, blob: blob)
    end
    record.reload
  end

  def deliver_all_hands_notification_email(kind:, subject:, actor:, recipient:)
    notification = Notification.create!(kind: kind, subject: subject, actor: actor)
    delivery = NotificationDelivery.create!(notification: notification, recipient: recipient, channel: "email")
    NotificationMailer.notification(delivery.id).deliver_now
    delivery.update!(delivered_at: Time.current)
  end

  def create_all_hands_push_subscription
    PushSubscriptionService.create_or_update!(
      session: Current.session,
      params: {
        endpoint: "https://updates.push.services.mozilla.com/wpush/v2/#{SecureRandom.hex(12)}",
        p256dh_key: SecureRandom.base64(32),
        auth_key: SecureRandom.base64(16),
        name: "Firefox on laptop"
      },
      user_agent: "Mozilla/5.0 Firefox/142.0"
    )
  end
end
