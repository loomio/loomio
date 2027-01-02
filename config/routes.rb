def dev_actions_for(namespace)
  controller = "Dev::#{namespace.to_s.humanize}Controller".constantize.new
  controller.public_methods - Dev::BaseController.new.public_methods
end

def dev_routes_for(namespace)
  namespace namespace do
    get '/' => :index
    dev_actions_for(namespace).map { |action| get action }
  end
end

require 'mission_control/jobs/engine'

Rails.application.routes.draw do
  get 'calendar/group.ics', to: 'calendar_feeds#show', as: :calendar_feed
  get "/up", to: proc { [200, {}, ["ok"]] }, as: :rails_health_check

  admin_session_constraint = lambda do |request|
    session_record = Session.active.includes(:user).find_by(id: request.cookie_jar.signed[:session_id])
    user = session_record&.user

    user&.active? && user.is_admin?
  end

  constraints admin_session_constraint do
    mount MissionControl::Jobs::Engine => '/admin/jobs'
  end

  mount CollabServer.server => '/collab_server'

  if !Rails.env.production?
    namespace :dev do
      dev_routes_for(:discussions)
      dev_routes_for(:polls)
      dev_routes_for(:scenarios)

      get '/', to: 'scenarios#index'
      get 'last_email', to: 'scenarios#last_email'
      dev_actions_for(:scenarios).map { |action| get action, to: "scenarios##{action}" }
    end
  end

  root to: 'root#index'

  namespace :admin do
    root to: "dashboard#show"

    resources :spam_rules, except: [ :destroy ] do
      post :test_pattern, on: :collection, as: :check
      patch :disable, on: :member
      patch :restore, on: :member
    end

    resources :groups, only: %i[index show edit update] do
      collection do
        get :import
        post :import_json
        post :add_admin
        post :remove_admin
        get :export_users
        get :export_users_report
      end
      member do
        post :move
        post :handle
        post :discard
        post :undiscard
        post :warn_and_discard
        post :mark_as_spam
        post :export_group
      end
    end

    resources :users, only: %i[index show edit update] do
      post :bulk_action, on: :collection
      member do
        post :login_as
        post :merge
        put :redact
        put :deactivate
        put :reactivate
        delete :delete_spam
        post :delete_identity
        post :clear_email_suppressions
        post :check_email_provider
      end
    end

    resources :subscriptions, only: %i[index show edit update]
    resources :help_questions, only: %i[index]
  end

  namespace :api, defaults: {format: :json} do
    namespace :v1 do
      post "subscriptions/approve_email_invitations", to: "subscriptions#approve_email_invitations"
      post "groups/mark_spam", to: "crm_groups#mark_spam"
    end

    namespace :s1 do
      post 'webhook', to: 'webhook#create'
      post 'subscriptions/verify', to: 'subscriptions#verify'
    end

    # The user and server APIs share routes with their legacy b2 and b3 paths.
    # Bump the numeric suffix when a release breaks one of these APIs.
    user_api_routes = lambda do
      resources :groups, only: [:show, :index]
      resources :discussions, only: [:create, :show, :index, :update, :destroy]
      resources :polls, only: [:create, :show, :index, :update, :destroy]
      resources :threads, only: [:index, :show] do
        get :items, on: :member
        get :markdown, on: :member
      end
      resources :memberships, only: [:index, :create]
      resources :comments, only: [:create, :update, :destroy]
      resources :reports, only: [:index]
      resources :search, only: [:index]
      resources :chatbots, only: [:index, :create, :update, :destroy] do
        post :check, on: :collection
      end
    end

    server_api_routes = lambda do
      resources :groups, only: [ :index ]
      resources :memberships, only: [ :index, :create, :update, :destroy ]
      get    'users/identity/:identity_type/:uid',            to: 'users#show_by_identity'
      patch  'users/identity/:identity_type/:uid',            to: 'users#update_by_identity'
      delete 'users/identity/:identity_type/:uid',            to: 'users#destroy_by_identity'
      post   'users/identity/:identity_type/:uid/deactivate', to: 'users#deactivate_by_identity'
      post   'users/identity/:identity_type/:uid/reactivate', to: 'users#reactivate_by_identity'
      post   'users/identity/:identity_type/:uid/redact',     to: 'users#redact_by_identity'

      resources :users, only: [ :index, :show, :create, :update, :destroy ] do
        member do
          post :deactivate
          post :reactivate
          post :redact
        end

        collection do
          post :deactivate
          post :reactivate
        end
      end
    end

    namespace :user0, &user_api_routes
    scope 'b2', module: 'user0', as: 'b2', &user_api_routes
    namespace :server0, &server_api_routes
    scope 'b3', module: 'server0', as: 'b3', &server_api_routes

    namespace :v1 do
      namespace :mobile do
        get :config, to: 'config#show'
        post :token, to: 'tokens#create'
        post 'web-session-tickets', to: 'web_session_tickets#create'
        post 'relay-authorizations', to: 'relay_authorizations#create'
        post 'relay-authorizations/verify', to: 'relay_authorizations#verify'
        get 'push-registration', to: 'push_registrations#show'
        post 'push-registration/test', to: 'push_registrations#test'
        resources :activity, only: [:index, :update]
        get :device, to: 'devices#show'
        delete :device, to: 'devices#destroy'
      end

      resources :reports, only: [:index]
      resources :trials, only: [:create]
      resources :attachments, only: [:index, :destroy] do
        delete :destroy, on: :collection
      end
      resources :push_subscriptions, only: [:index, :create, :destroy] do
        delete :destroy, on: :collection
        post :reconcile, on: :collection
        post :send_test, on: :collection
      end
      resources :chatbots, only: [:create, :destroy, :index, :update] do
        post :check, on: :collection
      end

      resources :boot, only: [] do
        get :site, on: :collection
        get :user, on: :collection
        get :version, on: :collection
      end

      resources :demos, only: [] do
        post :clone, on: :collection
      end

      resources :link_previews, only: [:create]

      resources :tasks, only: [:index] do
        collection do
          post :update_done
        end

        member do
          post :mark_as_done
          post :mark_as_not_done
          post :dismiss
        end
      end

      resources :groups, only: [:index, :show, :create, :update, :destroy] do
        collection do
          get :calendar
        end
        member do
          get :calendar
          post :calendar_subscription
          post :reset_calendar_subscription
          delete :unsubscribe_calendar
          get :token
          post :reset_token
          get :subgroups
          post :export
          post :export_csv
          post :export_xlsx
          post :export_members_csv
          post :export_polls_csv
          post :export_html
          post :onboarding
          post 'upload_photo/:kind', action: :upload_photo
          delete 'remove_photo/:kind', action: :remove_photo
        end
        collection do
          get :count_explore_results
          get :suggest_handle
        end
        resources :external_calendars, controller: 'group_external_calendars', only: [:index, :create, :update, :destroy] do
          post :sync, on: :member
        end
      end

      resources :memberships, only: [:index, :create, :update, :destroy] do
        collection do
          get :weights
          patch :set_weights
          patch :reset_weights
          post :user_name
          post :join_group
          get :for_user
          get :people
          get :autocomplete, action: :index
          get :my_memberships
          get :invitables
          get :uncast
          post :resend
          patch :set_role
          patch :set_title
          patch :set_delegate
          delete :revoke
          post :add_to_subgroup
        end
        member do
          patch :set_role
          post :make_admin
          post :remove_admin
          post :make_moderator
          post :remove_moderator
          post :make_delegate
          post :remove_delegate
          post :save_experience
          post :resend
          get :notification_history
          patch :set_volume
        end
      end

      resources :group_follows, only: [:create, :destroy]

      resources :membership_requests, only: [:create] do
        collection do
          get :mine
          get :pending
          get :previous
          post :approve
          post :decline
          post :ignore
          post :unignore
        end
        post :approve, on: :member
        post :decline, on: :member
        post :ignore, on: :member
      end

      resources :mentions, only: :index do
        get :count, on: :collection
        get :thread_targets, on: :collection
        get :group_targets, on: :collection
      end

      resources :profile, only: [:show, :index] do
        collection do
          get  :time_zones
          get  :all_time_zones
          get  :me
          get  :groups
          post :send_merge_verification_email
          get  :contactable
          get  :avatar_uploaded
          get  :email_api_key
          post :reset_email_api_key
          post :update_profile
          post :set_time_zone
          post :set_volume
          post :upload_avatar
          post :use_provider_avatar
          post :save_experience
          delete :destroy
          post :deactivate
        end
        post :remind, on: :member
      end

      resources :login_tokens, only: [:create]
      resources :passkey_credentials, only: [:index, :create, :destroy] do
        collection do
          post :registration_options
          post :authentication_options
          post :authenticate
        end
      end

      resources :topic_items, only: :index do
        patch :tags, on: :member
        get :tagged, on: :collection
        get :count, on: :collection
        patch :pin, on: :member
        patch :unpin, on: :member
        get :descendant_authors, on: :member
        get :comment, on: :collection
        get :position_keys, on: :collection
        get :timeline, on: :collection
      end

      resources :discussions, only: [:show, :create, :update]

      resources :discussion_templates, only: [:create, :index, :show, :update, :destroy] do
        collection do
          get :browse_tags
          get :browse
          post :hide
          post :unhide
          post :positions
        end
        get :export, on: :member
      end

      resources :topic_readers, only: [:index] do
        member do
          post :remove_admin
          post :make_admin
          post :resend
          post :revoke
        end
      end

      resources :pending_emails, only: [:index] do
        collection do
          get :aliases
          post :block
          delete :destroy_alias
        end

        member do
          post :allow
          post :block
        end
      end

      resources :tags, only: [:create, :update, :destroy]

      resources :search, only: :index

      resources :topics, only: [:index, :update] do
        collection do
          patch :dismiss
          patch :recall
          patch :set_volume
          patch :pin
          patch :unpin
          patch :lock
          patch :unlock
          patch :tags
          post :move_access
          patch :move
          delete :discard
          patch :undiscard
        end
        get :markdown, on: :member
        get :history, on: :member
        patch :mark_as_read, on: :member
        patch :mark_as_seen, on: :member
        patch :dismiss, on: :member
        patch :recall, on: :member
        patch :set_volume, on: :member
        patch :tags, on: :member
        patch :pin, on: :member
        patch :unpin, on: :member
        patch :lock, on: :member
        patch :unlock, on: :member
        patch :move, on: :member
        get :move_access, on: :member
        patch :move_comments, on: :member
        delete :discard, on: :member
      end

      resources :polls, only: [:show, :index, :create, :update] do
        collection do
          get :closed
          post :remind_preview
          post :remind
          post :close
          delete :discard
          patch :undiscard
        end
        member do
          post :cancel_event
          get :votes
          post :remind
          delete :discard
          post :close
          post :open
          post :reopen
          patch :set_voter_weight
          get :voters
          get :legacy_vote_reasons
        end
      end

      resources :poll_templates, only: [:index, :create, :update, :show, :destroy] do
        collection do
          get :browse
          post :hide
          post :unhide
          post :positions
          post :settings
        end
        get :export, on: :member
      end

      resource :outcomes, only: [:create, :update]

      resources :stances, only: [:index, :create, :update] do
        member do
          patch :uncast
          patch :redact
          patch :unredact
          patch :set_weight
        end

        collection do
          get :invite
          get :users
          get :my_stances
          post :revoke
          patch :reset_weights
        end
      end

      resources :anonymous_ballots, only: [:create]

      resources :outcomes,    only: [:create, :update]

      resources :comments,    only: [:create, :update, :destroy] do
        delete :discard, on: :member
        post :undiscard, on: :member
      end
      resources :reactions,   only: [:create, :update, :index, :destroy]
      resources :bookmarks,   only: [:create, :update, :index, :destroy] do
        collection do
          delete :discard
          patch :undiscard
        end
      end

      resource :translations, only: [] do
        get :inline, to: 'translations#inline'
      end

      resources :notifications, only: :index do
        post :viewed, on: :collection
      end

      resources :announcements, only: [:create] do
        collection do
          get :available_audiences
          get :audience
          get :count
          get :new_member_count
          get :search
          get :history
          get :users_notified_count
        end
      end

      resources :contact_messages, only: :create

      resource :help_assistant, only: [:show], controller: :help_assistant do
        post :messages
        post :report
      end

      resources :versions, only: [] do
        get :show, on: :collection
      end

      namespace(:sessions)        { get :unauthorized }
      resource :sessions, only: [:create, :destroy]
      resource :registrations, only: :create do
        post :complete, on: :collection
        delete :complete, action: :cancel_complete, on: :collection
      end
      # identities command route removed (dead code)
    end
  end

  get '/pie_chart', to: 'pie_chart#show'
  post '/direct_uploads', to: 'direct_uploads#create'
  # Shadow the stock ActiveStorage direct-upload route (draw_routes stays on so
  # blob/representation download routes keep working) with our guarded
  # controller, so its auth + size + content-type checks can't be bypassed by
  # targeting the engine path directly.
  post '/rails/active_storage/direct_uploads', to: 'direct_uploads#create'

  get '/users/sign_in', to: redirect('/groups')
  get '/users/sign_up', to: redirect('/groups')
  delete '/users/sign_out', to: 'api/v1/sessions#destroy', as: :destroy_user_session

  get '/mobile/authorize', to: 'mobile/authorizations#show', as: :mobile_authorize
  post '/mobile/authorize', to: 'mobile/authorizations#create'
  post '/mobile/web-session', to: 'mobile/web_sessions#create', as: :mobile_web_session

  resources :poll_templates, only: [] do
    collection do
      get :dump_i18n
    end
  end

  resources :discussion_templates, only: [] do
    collection do
      get :dump_i18n
    end
  end

  # old email webhook removed — use Action Mailbox instead

  namespace :email_actions do
    get :unsubscribe
    get :catch_up
    put :set_catch_up
    put :set_group_volume
    put :set_discussion_volume
    get 'mark_digest_as_read', action: 'mark_digest_as_read', as: :mark_digest_as_read
    get 'mark_summary_email_as_read', action: 'mark_digest_as_read', as: :mark_summary_email_as_read
    get 'mark_discussion_as_read/:discussion_id/:topic_item_id/:unsubscribe_token', action: 'mark_discussion_as_read', as: :mark_discussion_as_read
    get 'mark_notification_as_read/:id/:unsubscribe_token', action: 'mark_notification_as_read', as: :mark_notification_as_read
  end

  get '/robots'     => 'robots#show'
  get '/sitemap' => 'sitemaps#index', as: :sitemap, constraints: { format: :xml }
  get '/sitemap/groups' => 'sitemaps#groups', as: :sitemap_groups, constraints: { format: :xml }
  get '/sitemap/topics/:page' => 'sitemaps#topics', as: :sitemap_topics, constraints: { format: :xml }
  get '/manifest'   => 'manifest#show', format: :json
  get '/start_group', to: redirect('/try')

  get 'try'                                => 'application#index', as: :start_trial
  get 'home'                               => 'application#home',  as: :home
  get 'groups'                             => 'application#index', as: :dashboard
  get 'groups/:filter'                     => 'application#index', constraints: { filter: /polls|polls_to_vote_on|members|people|files|calendar|tasks|bookmarks/ }
  get 'dashboard/direct_discussions'       => redirect('/direct')
  get 'dashboard'                          => redirect { |_params, request|
    query = Rack::Utils.parse_nested_query(request.query_string)
    if query.delete('direct').present? || query['t'] == 'direct'
      query.delete('t') if query['t'] == 'direct'
      query.any? ? "/direct?#{query.to_query}" : "/direct"
    else
      request.query_string.present? ? "/groups?#{request.query_string}" : "/groups"
    end
  }
  get 'dashboard/:filter'                  => redirect { |params, request|
    base = "/groups/#{params[:filter]}"
    request.query_string.present? ? "#{base}?#{request.query_string}" : base
  }
  get 'direct'                             => 'application#index', as: :direct_discussions
  get 'direct/:section'                    => 'application#index', constraints: { section: /polls|people|calendar|tasks/ }
  get 'inbox'                              => redirect { |_params, request|
    query = Rack::Utils.parse_nested_query(request.query_string).merge('unread' => '1')
    "/groups?#{query.to_query}"
  }, as: :inbox
  get 'polls'                              => 'application#index', as: :polls
  get 'report'                             => 'application#index', as: :report
  get 'explore'                            => 'groups#index',      as: :explore, constraints: lambda { |_| ENV['FEATURES_EXPLORE_PUBLIC_GROUPS'] }
  get 'profile/api_access'                 => redirect('/settings/api'), as: :profile_api_access
  get 'profile'                            => 'application#index', as: :profile
  get 'settings/api'                       => 'api_access#show',   as: :settings_api
  get 'settings/passkeys'                  => 'application#index', as: :settings_passkeys
  get 'settings/profile'                   => 'application#index', as: :settings_profile
  get 'settings/notifications'             => 'application#index', as: :settings_notifications
  get 'settings'                           => 'application#index', as: :settings
  get 'contact'                            => 'application#index', as: :contact
  get 'help'                               => 'application#index', as: :help
  get 'email_preferences'                  => 'application#index', as: :email_preferences
  get 'apps/registered'                    => 'application#index'
  get 'apps/authorized'                    => 'application#index'
  get 'apps/registered/:id'                => 'application#index'
  get 'apps/registered/:id/:slug'          => 'application#index'
  get 'g/:key/emails'                      => 'application#index', as: :group_emails
  get 'g/:key/membership_requests'         => 'application#index', as: :group_membership_requests
  get 'g/:key/members/requests'            => 'application#index', as: :group_members_requests
  get 'g/:key/members/weights'             => 'application#index', as: :group_member_weights
  get 'g/:key/memberships'                 => 'application#index', as: :group_memberships
  get 'g/:key/calendar'                    => 'application#index', as: :group_calendar
  get 'g/:key/settings'                    => 'application#index', as: :group_settings
  get 'g/:key/settings/:settings_section'  => 'application#index', constraints: { settings_section: /profile|privacy|permissions|features|tags|integrations|export|email/ }
  get 'g/:key/previous_polls'              => 'application#index', as: :group_previous_polls
  get 'g/:key/memberships/:username'       => 'application#index', as: :group_memberships_username
  get 'g/:key/tags(/:tag_name)'            => 'application#index', as: :group_tags
  get 'g/new'                              => 'application#index', as: :new_group
  get 'd/new'                              => 'application#index', as: :new_discussion
  get 'p/new(/:type)'                      => 'application#index', as: :new_poll
  get 'tasks'                              => 'application#index', as: :tasks
  get 'bookmarks'                          => 'application#index', as: :bookmarks
  get 'notifications'                      => 'application#index', as: :notifications
  get 'poll_templates/browse'              => 'application#index'
  get 'poll_templates/new'                 => 'application#index'
  get 'poll_templates/:id'                 => 'application#index'
  get 'poll_templates/:id/edit'            => 'application#index'
  get 'discussion_templates/browse'        => 'application#index'
  get 'discussion_templates/new'           => 'application#index'
  get 'discussion_templates/:id'           => 'application#index'
  get 'discussion_templates/:id/edit'      => 'application#index'
  get 'thread_templates/browse'            => 'application#index'
  get 'thread_templates/new'               => 'application#index'
  get 'thread_templates/:id'               => 'application#index'
  get 'thread_templates/:id/edit'          => 'application#index'
  get 'g/:key/export'                      => 'groups#export',               as: :group_export
  get 'p/:key/export'                      => 'polls#export',                as: :poll_export
  get 'p/:key/export_voters'               => 'polls#export_voters',         as: :poll_export_voters
  get 'd/:key/export'                      => 'discussions#export',          as: :discussion_export
  get 'g/:key(/:slug)'                     => 'groups#show',                 as: :group
  get 'd/:key(/:slug)(/:sequence_id)'      => 'discussions#show',            as: :discussion
  get 'p/:key(/:slug)(/:sequence_id)'      => 'polls#show',                  as: :poll
  get 'u/undefined'                        => redirect('404.html')
  get 'u/anonymous'                        => redirect('404.html')
  get 'u/:username/'                       => 'users#show',                  as: :user
  get 'u/:username/:section'               => 'users#show',                  constraints: { section: /threads|polls|groups/ }

  get '/login_tokens/:token'               => 'login_tokens#show',           as: :login_token
  get '/invitations/:token'                => 'memberships#show',            as: :membership
  get '/join/:model/:token'                => 'memberships#join',            as: :join
  get '/invitations/consume'               => 'memberships#consume'

  get '/donate'                            => redirect('410.html')
  get '/users/invitation/accept'           => redirect('410.html')
  get '/notifications/dropdown_items'      => redirect('410.html')
  get '/u/:key(/:stub)'                    => redirect('410.html')
  get '/g/:key/membership_requests/new'    => redirect('410.html')
  get '/comments/:id'                      => redirect('410.html')

  get '/merge_users/confirm' => 'merge_users#confirm'
  post '/merge_users/merge' => 'merge_users#merge'

  # for IE / other browsers which insist on requesting things which don't exist
  get '/favicon.ico'                       => 'application#ok'
  get '/wp-login.php'                      => 'application#ok'
  get '/crowdfunding_celebration'          => 'application#crowdfunding'
  get '/crowdfunding'                      => 'application#crowdfunding'
  get '/about-loomio'                      => 'application#about_loomio', as: :about_loomio


  Identity::PROVIDERS.each do |provider|
    constraints ->(_request) { ENV["#{provider.upcase}_APP_KEY"].present? } do
      scope provider do
        get :oauth,                         to: "identities/#{provider}#oauth",       as: :"#{provider}_oauth"
        get :authorize,                     to: "identities/#{provider}#create",      as: :"#{provider}_authorize"
        delete '/',                         to: "identities/#{provider}#destroy",     as: :"#{provider}_unauthorize"
      end
    end
  end

  constraints ->(_request) { ENV['SAML_APP_KEY'].present? } do
    scope :saml do
      post :oauth,                          to: 'identities/saml#create',   as: :saml_oauth_callback
      get :metadata,                        to: 'identities/saml#metadata', as: :saml_metadata
    end
  end

  get '/subscriptions', to: 'subscription_portal#index', as: :subscription_portal
  get '/subscriptions/manage/:group_id', to: 'subscription_portal#manage', as: :manage_subscription
  get '/subscriptions/:group_id', to: 'subscription_portal#show', as: :subscription_portal_group

  mount LoomioSubs::Engine, at: "/" if Object.const_defined?('LoomioSubs')

  get ":id", to: 'groups#show', as: :group_handle
  get ":id/:section", to: 'groups#show', constraints: { section: /polls|members|files|calendar|tasks|bookmarks|settings/ }
  get ":id/settings/:settings_section", to: 'groups#show', constraints: { settings_section: /profile|privacy|permissions|features|tags|integrations|export|email/ }
end
