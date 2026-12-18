module Boot
  # Preload main content using the group directory shared with signed-in boot.
  # Keep the API's query scopes, serializer exclusions and pagination metadata:
  # these responses enter the client through its normal record import path.
  class Page
    def initialize(user:, page:, params:, resource: nil, groups: nil)
      @user = user
      @page = page
      @params = params
      @resource = resource
      @groups = groups
      @requests = []
    end

    def payload
      case @resource
      when ::Group
        add_group(@resource)
      when ::Discussion, ::Poll
        @requests << Boot::Topic.new(topicable: @resource, user: @user, params: @params).payload.merge(path: '/api/v1/topic_items')
      end

      if @user.is_logged_in?
        case @page
        when 'dashboard'
          add_topics({offset: 0, limit: 25, filter: 'unlocked', exclude_direct: 1}, limit: 25)
          params = {status: 'vote', limit: 100, offset: 0}
          polls = PollQuery.filter(chain: PollQuery.relevant_to(user: @user), params: params, user: @user).order(created_at: :desc, id: :desc)
          add('polls', params, polls.limit(100), PollSerializer, total: polls.count)
        when 'direct'
          add_topics({offset: 0, limit: 25, filter: 'unlocked', direct: 1}, limit: 25)
          params = {status: 'vote', limit: 100, offset: 0}
          polls = PollQuery.filter(chain: PollQuery.relevant_to(user: @user), params: params, user: @user).order(created_at: :desc, id: :desc)
          add('polls', params, polls.limit(100), PollSerializer, total: polls.count)
        end
      end

      defaults = @params.slice(:locale, :membership_token, :stance_token, :topic_reader_token).to_h
      @requests.each { |request| request[:params].merge!(defaults) }
      {requests: @requests}
    end

    private

    def add_group(group)
      @user.ability.authorize!(:show, group)
      identifier = @params[:key] || @params[:id]
      if @groups
        @requests << {path: "/api/v1/groups/#{identifier}", params: {},
          records: @groups.serialize([group], exclude_types: []).merge(meta: {root: 'groups', total: nil})}
      else
        add("groups/#{identifier}", {}, [group], GroupSerializer, root: 'groups', total: nil)
      end
      return unless @page == 'group_discussions'

      page = @params[:page].to_i
      limit = [25, 50, 100].include?(@params[:limit].to_i) ? @params[:limit].to_i : 25
      offset = [page - 1, 0].max * limit
      params = {
        group_id: group.id,
        limit: limit,
        offset: offset
      }
      params[:subgroups] = @params[:subgroups] if %w[mine all].include?(@params[:subgroups])
      params[:filter] = @params[:t].presence || 'unlocked' unless @params[:t] == 'all'
      params[:tags] = @params[:tag] if @params[:tag]
      params[:sort] = @params[:sort] if %w[newest oldest].include?(@params[:sort])
      add_topics(params, limit: limit, offset: offset)
    end

    def add_topics(params, limit:, offset: 0)
      params = params.merge(exclude_types: 'group') if @user.is_logged_in?
      topics = TopicListQuery.new(user: @user, params: params).records
      add('topics', params, topics.limit(limit).offset(offset), TopicSerializer, total: topics.count)
    end

    def add(path, params, records, serializer, total:, root: path)
      params = params.merge(exclude_types: 'group') if @user.is_logged_in? && path == 'polls'
      records = records.to_a
      exclude_types = params.fetch(:exclude_types, '').split(' ')
      scope = {cache: RecordCache.for_collection(records, @user.id, exclude_types), current_user_id: @user.id, exclude_types: exclude_types}
      json = ActiveModel::ArraySerializer.new(records, each_serializer: serializer, root: root, scope: scope,
        meta: {root: root, total: total}).as_json
      @requests << {path: "/api/v1/#{path}", params: params, records: json}
    end
  end
end
