# frozen_string_literal: true

require "test_helper"

class DisposableEmailDomainsTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper

  setup do
    clear_disposable_cache
    DisposableEmailDomains.reset!
  end

  teardown do
    clear_disposable_cache
    DisposableEmailDomains.reset!
  end

  test "blocks domains from the bundled list, subdomains, and extra list" do
    assert DisposableEmailDomains.blocked?("timemoh222@obcma.com")
    assert DisposableEmailDomains.blocked?("user@sub.obcma.com")
    assert DisposableEmailDomains.blocked?("user@spoilmail.com")
    refute DisposableEmailDomains.blocked?("person@loomio.org")
    refute DisposableEmailDomains.blocked?("not-an-email")
  end

  test "refresh! caches upstream domains, preserves extra domains, and handles 304 conditional requests" do
    etags_sent = []
    responses = [
      ok_response("freshburner.example\n# comment\ninvalid domain\n", etag: '"etag-1"'),
      not_modified_response
    ]

    DisposableEmailDomains.stub(:fetch_remote, ->(etag: nil) { etags_sent << etag; responses.shift }) do
      result = DisposableEmailDomains.refresh!(min_domains: 1)
      assert_equal({ status: :updated, count: 1 }, result)
      assert_equal [ nil ], etags_sent
      assert DisposableEmailDomains.blocked?("anyone@freshburner.example")
      assert DisposableEmailDomains.blocked?("anyone@spoilmail.com")
      refute DisposableEmailDomains.blocked?("anyone@mailinator.com")

      second = DisposableEmailDomains.refresh!(min_domains: 1)
      assert_equal({ status: :not_modified }, second)
      assert_equal [ nil, '"etag-1"' ], etags_sent
      assert DisposableEmailDomains.blocked?("anyone@freshburner.example")
    end
  end

  test "refresh! omits If-None-Match when the cached domain payload has been evicted" do
    Rails.cache.write(DisposableEmailDomains::ETAG_CACHE_KEY, '"stale-etag"')
    etags_sent = []

    DisposableEmailDomains.stub(:fetch_remote, ->(etag: nil) { etags_sent << etag; ok_response("rehydrated.example\n", etag: '"etag-2"') }) do
      result = DisposableEmailDomains.refresh!(min_domains: 1)
      assert_equal({ status: :updated, count: 1 }, result)
      assert_equal [ nil ], etags_sent
      assert DisposableEmailDomains.blocked?("a@rehydrated.example")
    end
  end

  test "refresh! rejects suspiciously small payloads without overwriting the cache" do
    response = ok_response("<html>error</html>\nonlyone.example\n")

    DisposableEmailDomains.stub(:fetch_remote, ->(etag: nil) { response }) do
      result = DisposableEmailDomains.refresh!(min_domains: 10)
      assert_equal({ status: :invalid, count: 1 }, result)
      assert_nil Rails.cache.read(DisposableEmailDomains::CACHE_KEY)
      assert DisposableEmailDomains.blocked?("timemoh222@obcma.com")
    end
  end

  test "refresh! swallows network errors and keeps serving bundled domains" do
    DisposableEmailDomains.stub(:fetch_remote, ->(etag: nil) { raise SocketError, "offline" }) do
      result = DisposableEmailDomains.refresh!
      assert_equal({ status: :error, error: "SocketError" }, result)
      assert DisposableEmailDomains.blocked?("timemoh222@obcma.com")
    end
  end

  test "process picks up a refreshed cache version after CACHE_CHECK_INTERVAL" do
    refute DisposableEmailDomains.blocked?("anyone@brandnewtemp.example")

    payload = "brandnewtemp.example\n"
    Rails.cache.write(DisposableEmailDomains::CACHE_KEY, payload)
    Rails.cache.write(DisposableEmailDomains::VERSION_CACHE_KEY, Digest::SHA256.hexdigest(payload))

    # Still within interval: stays on existing in-memory set
    refute DisposableEmailDomains.blocked?("anyone@brandnewtemp.example")

    future = Process.clock_gettime(Process::CLOCK_MONOTONIC) + DisposableEmailDomains::CACHE_CHECK_INTERVAL + 1
    DisposableEmailDomains.stub(:monotonic_now, future) do
      assert DisposableEmailDomains.blocked?("anyone@brandnewtemp.example")
    end
  end

  test "RefreshDisposableEmailDomainsJob only refreshes when LOOMIO_DISPOSABLE_EMAIL_GUARD is enabled" do
    prev = ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"]
    called = 0

    DisposableEmailDomains.stub(:refresh!, -> { called += 1; { status: :not_modified } }) do
      ENV.delete("LOOMIO_DISPOSABLE_EMAIL_GUARD")
      RefreshDisposableEmailDomainsJob.perform_now
      assert_equal 0, called

      ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"] = "1"
      RefreshDisposableEmailDomainsJob.perform_now
      assert_equal 1, called
    end
  ensure
    prev ? ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"] = prev : ENV.delete("LOOMIO_DISPOSABLE_EMAIL_GUARD")
  end

  test "loomio_hourly_tick enqueues RefreshDisposableEmailDomainsJob at hour 3 only when guard is enabled" do
    prev = ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"]

    ENV.delete("LOOMIO_DISPOSABLE_EMAIL_GUARD")
    assert_no_enqueued_jobs(only: RefreshDisposableEmailDomainsJob) do
      EventBus.broadcast("loomio_hourly_tick", 3)
    end

    ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"] = "1"
    assert_no_enqueued_jobs(only: RefreshDisposableEmailDomainsJob) do
      EventBus.broadcast("loomio_hourly_tick", 2)
    end

    assert_enqueued_with(job: RefreshDisposableEmailDomainsJob) do
      EventBus.broadcast("loomio_hourly_tick", 3)
    end
  ensure
    prev ? ENV["LOOMIO_DISPOSABLE_EMAIL_GUARD"] = prev : ENV.delete("LOOMIO_DISPOSABLE_EMAIL_GUARD")
  end

  private

  def clear_disposable_cache
    Rails.cache.delete(DisposableEmailDomains::CACHE_KEY)
    Rails.cache.delete(DisposableEmailDomains::VERSION_CACHE_KEY)
    Rails.cache.delete(DisposableEmailDomains::ETAG_CACHE_KEY)
  end

  def ok_response(body, etag: nil)
    response = Net::HTTPOK.new("1.1", "200", "OK")
    response.instance_variable_set(:@body, body)
    response.instance_variable_set(:@read, true)
    response["etag"] = etag if etag
    response
  end

  def not_modified_response
    Net::HTTPNotModified.new("1.1", "304", "Not Modified")
  end
end
