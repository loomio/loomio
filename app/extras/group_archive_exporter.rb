# frozen_string_literal: true

require "zip"

# Builds a self-contained, browsable offline HTML archive (.zip) of a group and
# its exportable subgroups, discussions, polls, and active members, reusing the
# canonical Vuetify-styled SSR/Print views (Views::Groups::Show,
# Views::Topics::Show, and Views::Polls::Export) with bundled app CSS and icons.
class GroupArchiveExporter
  STANCE_ICON_FILES = %w[agree.svg abstain.svg disagree.svg block.svg yes.svg no.svg].freeze

  attr_reader :group, :group_ids, :exported_at

  def initialize(group, actor: nil, group_ids: nil, recipient: nil, exported_at: Time.current)
    @group = group
    @exported_at = exported_at
    @recipient = recipient || actor || LoggedOutUser.new(locale: "en", time_zone: "UTC", date_time_pref: "iso")
    @group_ids = if group_ids
                   Array(group_ids)
                 elsif actor
                   GroupService.export_group_ids(group: group, actor: actor)
                 else
                   @group.all_groups.pluck(:id)
                 end
  end

  def zip_file_name
    "#{@group.full_name} HTML archive #{@exported_at.iso8601}".parameterize + ".zip"
  end

  def to_zip
    groups = load_groups
    topics_by_group = load_topics_by_group
    polls_by_group = load_polls_by_group
    memberships_by_group = load_memberships_by_group

    all_topics = topics_by_group.values.flatten
    all_polls = polls_by_group.values.flatten
    discussion_topics = all_topics.select { |topic| topic.topicable.is_a?(Discussion) }

    group_paths = build_group_paths(groups)
    poll_paths = build_poll_paths(all_polls)
    topic_paths = build_topic_paths(all_topics, poll_paths)

    root_dir = "#{@group.full_name.parameterize.presence || 'loomio-group'}-archive"
    bundled_css = collect_bundled_stylesheets
    stylesheet_paths = bundled_css.map(&:first)

    buffer = Zip::OutputStream.write_buffer do |zip|
      bundled_css.each do |asset_path, css_content|
        write_entry(zip, "#{root_dir}/#{asset_path}", css_content)
      end

      STANCE_ICON_FILES.each do |filename|
        src_path = Rails.root.join("public/img", filename)
        next unless File.exist?(src_path)

        write_entry(zip, "#{root_dir}/assets/img/#{filename}", File.binread(src_path))
      end

      groups.each do |grp|
        path = group_paths.fetch(grp.id)
        links = resolver_for(path, group_paths, topic_paths, poll_paths, stylesheet_paths)
        subgroups = grp.id == @group.id ? groups.reject { |g| g.id == @group.id } : []
        html = render_component(
          Views::Groups::Show.new(
            group: grp,
            recipient: @recipient,
            links: links,
            export: true,
            exported_at: @exported_at,
            topics: topics_by_group.fetch(grp.id, []),
            polls: polls_by_group.fetch(grp.id, []),
            memberships: memberships_by_group.fetch(grp.id, []),
            subgroups: subgroups,
            include_members: true,
            show_sections: true,
            unpaginated: true
          )
        )
        write_entry(zip, "#{root_dir}/#{path}", html)
      end

      discussion_topics.each do |topic|
        path = topic_paths.fetch(topic.id)
        links = resolver_for(path, group_paths, topic_paths, poll_paths, stylesheet_paths)
        html = render_component(
          Views::Topics::Show.new(
            topic: topic,
            recipient: @recipient,
            pagination: nil,
            links: links,
            export: true,
            exported_at: @exported_at,
            exclude_open_anonymous: true,
            for_export: true,
            metadata: { title: topic.topicable.title }
          )
        )
        write_entry(zip, "#{root_dir}/#{path}", html)
      end

      all_polls.each do |poll|
        path = poll_paths.fetch(poll.id)
        links = resolver_for(path, group_paths, topic_paths, poll_paths, stylesheet_paths)
        html = render_component(
          Views::Polls::Export.new(
            poll: poll,
            recipient: @recipient,
            links: links,
            export: true,
            exported_at: @exported_at,
            for_export: true
          )
        )
        write_entry(zip, "#{root_dir}/#{path}", html)
      end
    end

    buffer.string
  end

  private

  def collect_bundled_stylesheets
    sheets = []

    vuetify_layers = Rails.root.join("public/vuetify-layers.css")
    sheets << ["assets/vuetify-layers.css", File.read(vuetify_layers)] if File.exist?(vuetify_layers)

    themeauto = Rails.root.join("app/assets/stylesheets/vtfy/themeauto.css")
    sheets << ["assets/themeauto.css", File.read(themeauto)] if File.exist?(themeauto)

    if (vue_app_css = compiled_vue_app_css)
      sheets << ["assets/app.css", vue_app_css]
    end

    email_css = Rails.root.join("app/assets/stylesheets/email.css")
    sheets << ["assets/email.css", File.read(email_css)] if File.exist?(email_css)

    sheets << ["assets/archive.css", Views::Application::Layout::ARCHIVE_CSS]
    sheets
  end

  def compiled_vue_app_css
    vue_index_path = Rails.root.join("public/vue/index.html")
    return nil unless File.exist?(vue_index_path)

    doc = Nokogiri::HTML(File.read(vue_index_path))
    href = doc.css('head link[rel="stylesheet"]').map { |n| n["href"] }.find { |h| h&.start_with?("/vue/assets/") }
    return nil unless href

    css_path = Rails.root.join("public", href.delete_prefix("/"))
    return nil unless File.exist?(css_path)

    File.read(css_path)
  end

  def load_groups
    groups = Group.includes(:parent).where(id: @group_ids).order(:name, :id).to_a
    root, others = groups.partition { |g| g.id == @group.id }
    root + others
  end

  def load_topics_by_group
    topics = Topic.where(group_id: @group_ids, discarded_at: nil)
      .with_topicable
      .order(Arel.sql("topics.last_activity_at DESC NULLS LAST"), id: :desc)
      .to_a

    ActiveRecord::Associations::Preloader.new(records: topics, associations: [:group, :topicable]).call
    topics.reject! do |topic|
      topic.topicable.nil? ||
        (topic.topicable.is_a?(Poll) && topic.topicable.anonymous? && !topic.topicable.closed?)
    end
    ActiveRecord::Associations::Preloader.new(records: topics.map(&:topicable), associations: :author).call
    topics.group_by(&:group_id)
  end

  def load_polls_by_group
    polls = Poll.kept
      .includes(:author, :poll_options, { current_outcome: :author }, { topic: [:group, :topicable] })
      .joins(:topic)
      .where(topics: { group_id: @group_ids, discarded_at: nil })
      .where("polls.anonymous = false OR polls.closed_at IS NOT NULL")
      .order(created_at: :desc, id: :desc)
      .to_a

    polls.group_by { |poll| poll.topic.group_id }
  end

  def load_memberships_by_group
    Membership.active
      .includes(:user)
      .where(group_id: @group_ids)
      .order(admin: :desc, created_at: :asc, id: :asc)
      .to_a
      .group_by(&:group_id)
  end

  def build_group_paths(groups)
    groups.each_with_object({}) do |grp, paths|
      paths[grp.id] = if grp.id == @group.id
                        "index.html"
                      else
                        "groups/#{safe_slug(grp.key, grp.name)}.html"
                      end
    end
  end

  def build_poll_paths(polls)
    polls.each_with_object({}) do |poll, paths|
      paths[poll.id] = "polls/#{safe_slug(poll.key, poll.title)}.html"
    end
  end

  def build_topic_paths(topics, poll_paths)
    topics.each_with_object({}) do |topic, paths|
      topicable = topic.topicable
      if topicable.is_a?(Poll)
        paths[topic.id] = poll_paths[topicable.id] if poll_paths.key?(topicable.id)
      elsif topicable.is_a?(Discussion)
        paths[topic.id] = "threads/#{safe_slug(topicable.key, topicable.title)}.html"
      end
    end
  end

  def safe_slug(key, title)
    slug = title.to_s.parameterize.slice(0, 60).to_s.sub(/\A-+|-+\z/, "")
    slug.empty? ? key.to_s : "#{key}-#{slug}"
  end

  def resolver_for(current_path, group_paths, topic_paths, poll_paths, stylesheet_paths)
    ExportLinkResolver.archive(
      current_path: current_path,
      group_paths: group_paths,
      topic_paths: topic_paths,
      poll_paths: poll_paths,
      stylesheet_paths: stylesheet_paths
    )
  end

  def render_component(component)
    ApplicationController.renderer.render(component, layout: false)
  end

  def write_entry(zip, path, content)
    zip.put_next_entry(path)
    zip.write(content)
  end
end
