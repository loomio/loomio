require 'test_helper'

class AccountCompletionTest < ActionDispatch::IntegrationTest
  setup do
    @forgery_before = ActionController::Base.allow_forgery_protection
    ActionController::Base.allow_forgery_protection = true
    @saved_env = %w[FEATURES_DISABLE_LOCAL_LOGIN FEATURES_DISABLE_EMAIL_LOGIN TURNSTILE_SECRET_KEY TERMS_URL LOOMIO_ENFORCE_TERMS_FOR_EXISTING_USERS].to_h { |key| [key, ENV.delete(key)] }
    ENV['TERMS_URL'] = 'https://example.com/terms'
  end

  teardown do
    ActionController::Base.allow_forgery_protection = @forgery_before
    @saved_env.each { |key, value| value.nil? ? ENV.delete(key) : ENV[key] = value }
  end

  test 'a consumed completion cookie cannot create another session after logout' do
    user, saved_cookie = stage_with_code
    complete_account
    assert_response :success
    assert_equal user.id, response.parsed_body['current_user_id']
    assert_empty AccountCompletionProof.where(user: user)
    delete '/api/v1/sessions', headers: csrf_headers, as: :json
    assert_response :success

    assert_replay_rejected(user, saved_cookie)
  end

  test 'logout revokes an unconsumed completion cookie' do
    user, saved_cookie = stage_with_code
    delete '/api/v1/sessions', headers: csrf_headers, as: :json
    assert_response :success
    assert_empty AccountCompletionProof.where(user: user)

    assert_replay_rejected(user, saved_cookie)
  end

  test 'signing in to another account revokes the earlier completion cookie' do
    user, saved_cookie = stage_with_code
    other = User.create!(email: 'other-completion@example.com', name: 'Other Person', email_verified: true, legal_accepted: true)
    token = LoginToken.create!(user: other)
    post '/api/v1/sessions', params: { user: { email: other.email, code: token.code } }, headers: csrf_headers, as: :json
    assert_response :success
    assert_equal other.id, response.parsed_body['current_user_id']
    assert_empty AccountCompletionProof.where(user: user)

    assert_replay_rejected(user, saved_cookie)
  end

  test 'a replacement completion proof revokes the previous cookie' do
    user, saved_cookie = stage_with_code
    token = LoginToken.create!(user: user)
    post '/api/v1/sessions', params: { user: { email: user.email, code: token.code } }, headers: csrf_headers, as: :json
    assert_response :success
    replacement_cookie = cookies['_loomio']

    assert_replay_rejected(user, saved_cookie)
    cookies['_loomio'] = replacement_cookie
    get '/dashboard'
    complete_account
    assert_response :success
  end

  test 'invalid completion retains the proof for a corrected submission' do
    user, = stage_with_code
    assert_no_difference ['Session.count', 'AccountCompletionProof.count'] do
      complete_account(name: '', legal_accepted: false)
    end
    assert_response :unprocessable_entity
    assert_nil user.reload.name
    assert_nil user.legal_accepted_at
    complete_account
    assert_response :success
    assert_empty AccountCompletionProof.where(user: user)
  end

  test 'previously active account can complete a missing name without asserting terms acceptance' do
    user = User.create!(email: 'returning-name@example.com', email_verified: true, current_sign_in_at: 1.week.ago)
    token = LoginToken.create!(user: user)
    get '/dashboard'

    assert_no_difference 'Session.count' do
      post '/api/v1/sessions', params: { user: { email: user.email, code: token.code } }, headers: csrf_headers, as: :json
    end
    assert_response :success
    assert_equal false, response.parsed_body['legal_acceptance_required']

    assert_difference 'Session.count', 1 do
      complete_account(name: 'Returning Person', legal_accepted: false)
    end
    assert_response :success
    assert_equal 'Returning Person', user.reload.name
    assert_nil user.legal_accepted_at
  end

  test 'inactive accounts cannot consume a completion proof' do
    user, = stage_with_code
    user.update!(deactivated_at: Time.current)
    assert_no_difference 'Session.count' do
      complete_account
    end
    assert_response :unauthorized
    assert_nil user.reload[:name]
  end

  test 'a legacy session can complete its own missing name after page boot' do
    user = User.create!(email: 'legacy-name@example.com', name: 'Legacy Person', email_verified: true, legal_accepted: true)
    token = LoginToken.create!(user: user)
    get '/dashboard'
    post '/api/v1/sessions', params: { user: { email: user.email, code: token.code } }, headers: csrf_headers, as: :json
    assert_response :success
    session_record = user.sessions.sole
    user.update_columns(name: nil, legal_accepted_at: nil)

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal user.id, response.parsed_body['current_user_id']
    profile = response.parsed_body.fetch('users').find { |record| record['id'] == user.id }
    assert_nil profile['name']
    assert_equal false, profile['legal_acceptance_required']

    [nil, '', " \t "].each do |name|
      post '/api/v1/profile/update_profile', params: { user: { name: name } }, headers: csrf_headers, as: :json
      assert_response :unprocessable_entity
      assert_nil user.reload.name
    end

    post '/api/v1/profile/update_profile', params: { user: { name: 'Unauthorized Person' } }, as: :json
    assert_response :unprocessable_entity
    assert_nil user.reload.name

    other = users(:alien)
    name_previous = other.name
    post '/api/v1/profile/update_profile', params: { user: { id: other.id, name: 'Injected Person' } }, headers: csrf_headers, as: :json
    assert_response :bad_request
    assert_nil user.reload.name
    assert_equal name_previous, other.reload.name

    assert_no_difference ['Session.count', 'AccountCompletionProof.count'] do
      post '/api/v1/profile/update_profile', params: { id: other.id, user: { name: 'Returning Person' } }, headers: csrf_headers, as: :json
    end
    assert_response :success
    assert_equal 'Returning Person', user.reload.name
    assert_nil user.legal_accepted_at
    assert_equal name_previous, other.reload.name
    assert Session.exists?(session_record.id)

    get '/api/v1/boot/site', as: :json
    assert_response :success
    profile = response.parsed_body.fetch('users').find { |record| record['id'] == user.id }
    assert_equal 'Returning Person', profile['name']
    assert_equal false, profile['legal_acceptance_required']
  end

  test 'expired or deleted SSO completion proofs clear pending_identity on next boot' do
    user, proof = stage_with_oauth

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal true, response.parsed_body.dig('pending_identity', 'incomplete')
    assert_equal user.email, response.parsed_body.dig('pending_identity', 'email')

    proof.update!(expires_at: 1.minute.ago)

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal({}, response.parsed_body['pending_identity'])
    assert_not AccountCompletionProof.exists?(proof.id)

    assert_no_difference 'Session.count' do
      complete_account
    end
    assert_response :unauthorized
  end

  test 'deleted completion proof clears stale SSO pending_user_id on boot' do
    _user, proof = stage_with_oauth
    AccountCompletionProof.where(id: proof.id).delete_all

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal({}, response.parsed_body['pending_identity'])
  end

  test 'completing an expired SSO proof returns 401 and clears pending_identity' do
    _user, proof = stage_with_oauth
    get '/dashboard'
    proof.update!(expires_at: 1.minute.ago)

    assert_no_difference 'Session.count' do
      complete_account
    end
    assert_response :unauthorized
    assert_not AccountCompletionProof.exists?(proof.id)

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal({}, response.parsed_body['pending_identity'])
  end

  test 'cancelling pending account completion revokes its proof and blocks replay' do
    user, proof = stage_with_oauth
    saved_cookie = cookies['_loomio']
    get '/dashboard'

    delete '/api/v1/registrations/complete', headers: csrf_headers, as: :json
    assert_response :success
    assert_not AccountCompletionProof.exists?(proof.id)

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal({}, response.parsed_body['pending_identity'])

    assert_replay_rejected(user, saved_cookie)
  end

  test 'cancelling pending account completion works in SSO-only mode and requires CSRF' do
    ENV['FEATURES_DISABLE_LOCAL_LOGIN'] = '1'
    _user, proof = stage_with_oauth
    get '/dashboard'

    delete '/api/v1/registrations/complete', as: :json
    assert_response :unprocessable_entity
    assert AccountCompletionProof.exists?(proof.id)

    delete '/api/v1/registrations/complete', headers: csrf_headers, as: :json
    assert_response :success
    assert_not AccountCompletionProof.exists?(proof.id)
  end

  test 'already completed user clears stale SSO completion state on boot' do
    user, proof = stage_with_oauth
    user.update!(name: 'Completed Elsewhere', legal_accepted_at: Time.current)

    get '/api/v1/boot/site', as: :json
    assert_response :success
    assert_equal({}, response.parsed_body['pending_identity'])
    assert_not AccountCompletionProof.exists?(proof.id)
  end

  private

  def stage_with_oauth
    saved_oauth = %w[OAUTH_APP_KEY OAUTH_APP_SECRET OAUTH_AUTH_URL OAUTH_TOKEN_URL OAUTH_PROFILE_URL OAUTH_SCOPE].to_h { |k| [k, ENV[k]] }
    ENV.update(
      'OAUTH_APP_KEY' => 'client', 'OAUTH_APP_SECRET' => 'secret',
      'OAUTH_AUTH_URL' => 'https://provider.example/authorize',
      'OAUTH_TOKEN_URL' => 'https://provider.example/token',
      'OAUTH_PROFILE_URL' => 'https://provider.example/profile',
      'OAUTH_SCOPE' => 'openid email profile'
    )
    email = "sso-expiry-#{SecureRandom.hex(4)}@example.com"
    stub_request(:post, ENV['OAUTH_TOKEN_URL']).to_return(status: 200, body: { access_token: 'token' }.to_json, headers: { 'Content-Type' => 'application/json' })
    stub_request(:get, ENV['OAUTH_PROFILE_URL']).to_return(status: 200, body: { sub: email, email: email, name: 'SSO Person' }.to_json, headers: { 'Content-Type' => 'application/json' })

    get '/oauth/oauth'
    state = Rack::Utils.parse_query(URI(response.location).query).fetch('state')
    get '/oauth/authorize', params: { code: 'code', state: state }
    assert_response :redirect

    user = User.find_by!(email: email)
    proof = AccountCompletionProof.find_by!(user: user)
    [user, proof]
  ensure
    saved_oauth.each { |k, v| v.nil? ? ENV.delete(k) : ENV[k] = v }
  end

  def csrf_headers
    { 'X-CSRF-TOKEN' => cookies['csrftoken'], 'Origin' => 'null' }
  end

  def stage_with_code
    user = User.create!(email: 'completion-replay@example.com', email_verified: false)
    token = LoginToken.create!(user: user)
    get '/dashboard'
    assert cookies['csrftoken'].present?
    assert_no_difference 'Session.count' do
      post '/api/v1/sessions', params: { user: { email: user.email, code: token.code } }, headers: csrf_headers, as: :json
    end
    assert_response :success
    assert response.parsed_body['incomplete']
    assert AccountCompletionProof.exists?(user: user)
    [user, cookies['_loomio']]
  end

  def complete_account(name: 'Complete Person', legal_accepted: true)
    post '/api/v1/registrations/complete', params: { user: { name: name, legal_accepted: legal_accepted } }, headers: csrf_headers, as: :json
  end

  def assert_replay_rejected(user, cookie)
    profile = user.reload.attributes.slice('name', 'legal_accepted_at')
    cookies['_loomio'] = cookie
    get '/dashboard'
    assert_no_difference 'Session.count' do
      complete_account(name: 'Replay Person')
    end
    assert_response :unauthorized
    assert_equal profile, user.reload.attributes.slice('name', 'legal_accepted_at')
  end
end
