require 'test_helper'

class LocalesHelperTest < ActiveSupport::TestCase
  include LocalesHelper

  Request = Struct.new(:env, keyword_init: true)

  setup do
    @user = users(:user)
    @params = {}
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => '' }
  end

  # Provide methods that LocalesHelper calls
  def params
    @params
  end

  def current_user
    @user
  end

  def request
    Request.new(env: @request_env)
  end

  test "can set locale via query parameter" do
    @params = { locale: 'fr' }
    assert_equal :fr, preferred_locale.to_sym
  end

  test "preferred locale is scoped to the request block" do
    locale_before = I18n.locale
    @params = { locale: "fr" }

    use_preferred_locale { assert_equal :fr, I18n.locale }

    assert_equal locale_before, I18n.locale
  end

  test "does not set a bad locale via query param" do
    @params = { lang: 'notagoodone' }
    assert_equal I18n.default_locale, preferred_locale.to_sym
  end

  test "can set locale via user preference" do
    @user.update(selected_locale: 'fr')
    assert_equal :fr, preferred_locale.to_sym
  end

  test "has robust fallbacks from browser http headers" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'fr-fr;q=0.8' }
    assert_equal :fr, preferred_locale.to_sym
  end

  test "uses Belarusian for a Belarus browser locale" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'be-BY' }
    assert_equal :be, preferred_locale.to_sym
  end

  test "uses Korean for a South Korean browser locale" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'ko-KR,ko;q=0.9,en;q=0.8' }
    assert_equal :ko, preferred_locale.to_sym
  end

  test "uses Norwegian Bokmal for nb-NO and no browser locales" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'nb-NO,nb;q=0.9,en;q=0.8' }
    assert_equal :nb, preferred_locale.to_sym
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'no,en;q=0.8' }
    assert_equal :nb, preferred_locale.to_sym
  end

  test "uses Czech for a Czech browser locale" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'cs-CZ,cs;q=0.9,en;q=0.8' }
    assert_equal :cs, preferred_locale.to_sym
  end

  test "uses Baltic locales for Lithuanian, Estonian, and Latvian browsers" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'lt-LT,lt;q=0.9,en;q=0.8' }
    assert_equal :lt, preferred_locale.to_sym
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'et-EE,et;q=0.9,en;q=0.8' }
    assert_equal :et, preferred_locale.to_sym
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'lv-LV,lv;q=0.9,en;q=0.8' }
    assert_equal :lv, preferred_locale.to_sym
  end

  test "does not set a bad locale via http header" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'notagoodone' }
    assert_equal I18n.default_locale, preferred_locale.to_sym
  end

  test "orders browser locales by quality factor and ignores zero-weighted entries" do
    @request_env = { 'HTTP_ACCEPT_LANGUAGE' => 'de;q=0.5, es;q=0, fr-FR;q=0.9, it;q=0.9' }
    assert_equal %w[fr_FR it de], browser_detected_locales
    assert_equal :fr, preferred_locale.to_sym
  end

  test "uses default_locale by default" do
    assert_equal I18n.default_locale, preferred_locale.to_sym
  end
end
