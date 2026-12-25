# frozen_string_literal: true

require "pathname"

# Resolves links and local assets for canonical static HTML views
# (Views::Groups::Show, Views::Topics::Show, Views::Polls::Export) so the exact
# same Vuetify-styled Phlex views work for SSR, in-app Print, and offline HTML archives.
class ExportLinkResolver
  include Routing

  def self.live
    new(archive: false)
  end

  def self.archive(current_path:, group_paths: {}, topic_paths: {}, poll_paths: {}, stylesheet_paths: [], img_dir: "assets/img")
    new(
      archive: true,
      current_path: current_path,
      group_paths: group_paths,
      topic_paths: topic_paths,
      poll_paths: poll_paths,
      stylesheet_paths: stylesheet_paths,
      img_dir: img_dir
    )
  end

  def initialize(archive:, current_path: nil, group_paths: {}, topic_paths: {}, poll_paths: {}, stylesheet_paths: [], img_dir: nil)
    @archive = archive
    @current_dir = current_path ? Pathname.new(current_path).dirname : nil
    @group_paths = group_paths
    @topic_paths = topic_paths
    @poll_paths = poll_paths
    @stylesheet_paths = Array(stylesheet_paths)
    @img_dir = img_dir
  end

  def archive?
    @archive
  end

  def stylesheet_hrefs
    return [] unless @archive

    @stylesheet_paths.filter_map { |path| relative_href(path) }
  end

  def img_href(filename)
    return "/img/#{filename}" unless @archive && @img_dir

    relative_href("#{@img_dir}/#{filename}")
  end

  def index_href
    return nil unless @archive

    relative_href("index.html")
  end

  def group_href(group, print: false)
    return nil unless group&.persisted?

    if @archive
      relative_href(@group_paths[group.id])
    elsif print
      group_url(group, print: 1)
    else
      group_url(group)
    end
  end

  def topic_href(topic, export: false)
    return nil unless topic&.persisted?

    if @archive
      relative_href(@topic_paths[topic.id])
    else
      topicable = topic.topicable
      if topicable.is_a?(Poll)
        poll_href(topicable, export: export)
      elsif topicable.is_a?(Discussion)
        discussion_href(topicable, export: export)
      end
    end
  end

  def discussion_href(discussion, export: false)
    return nil unless discussion&.persisted?

    if @archive
      relative_href(@topic_paths[discussion.topic_id])
    elsif export
      discussion_url(discussion, export: 1)
    else
      discussion_url(discussion)
    end
  end

  def poll_href(poll, export: false)
    return nil unless poll&.persisted?

    if @archive
      relative_href(@poll_paths[poll.id])
    elsif export
      poll_url(poll, print: 1)
    else
      poll_url(poll)
    end
  end

  private

  def relative_href(target_path)
    return nil if target_path.blank? || @current_dir.nil?

    Pathname.new(target_path).relative_path_from(@current_dir).to_s
  end
end
