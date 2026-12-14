# frozen_string_literal: true

namespace :loomio_crm do
  desc "Enqueue a Loomio CRM sync (runs via the concurrency-1 worker, same as the hourly tick)"
  task sync_events: :environment do
    unless Crm::EventRelay.enabled?
      abort "Loomio CRM relay not configured (need LOOMIO_CRM_SOURCE, LOOMIO_CRM_URL, LOOMIO_CRM_API_TOKEN)"
    end
    job = CrmEventSyncJob.perform_later
    puts "Enqueued CrmEventSyncJob (#{job.job_id}). It is discarded if a sync is already running."
  end

  desc "Reset selected cursors and enqueue a re-sync via the worker (STREAMS=groups for a partial refresh)"
  task full_refresh: :environment do
    unless Crm::EventRelay.enabled?
      abort "Loomio CRM relay not configured (need LOOMIO_CRM_SOURCE, LOOMIO_CRM_URL, LOOMIO_CRM_API_TOKEN)"
    end
    source = Crm::Config.source
    available_streams = Crm::EventStream.new.stream_names
    requested_streams = ENV.fetch("STREAMS", "").split(",").map(&:strip).reject(&:blank?)
    streams = requested_streams.presence || available_streams
    unknown_streams = streams - available_streams
    abort "Unknown Loomio CRM streams: #{unknown_streams.join(', ')}" if unknown_streams.any?

    cursor_store = Crm::CacheCursorStore.new
    client = Crm::HttpClient.from_env
    event_stream = Crm::EventStream.new
    streams.each do |stream|
      checkpoint = client.reset_checkpoint!(source: source, stream: stream, version: cursor_store.version(stream: stream), cursor_type: event_stream.cursor_type(stream))
      cursor_store.store_checkpoint!(source: source, stream: stream, checkpoint: checkpoint)
    end
    job = CrmEventSyncJob.perform_later
    puts "Reset #{streams.join(', ')} for #{source}; enqueued CrmEventSyncJob (#{job.job_id})."
  end

  desc "Explicitly seed one verified CRM checkpoint (STREAM, CURSOR_ID, and CURSOR_SORT for a time cursor)"
  task bootstrap_checkpoint: :environment do
    source = Crm::Config.source
    stream = ENV.fetch("STREAM")
    event_stream = Crm::EventStream.new
    abort "Unknown stream: #{stream}" unless event_stream.stream_names.include?(stream)
    cursor_store = Crm::CacheCursorStore.new
    position = { id: Integer(ENV.fetch("CURSOR_ID")), sort: ENV["CURSOR_SORT"].presence && Integer(ENV["CURSOR_SORT"]) }
    checkpoint = Crm::HttpClient.from_env.bootstrap_checkpoint!(source: source, stream: stream, version: cursor_store.version(stream: stream), cursor_type: event_stream.cursor_type(stream), position: position)
    cursor_store.store_checkpoint!(source: source, stream: stream, checkpoint: checkpoint)
    puts "Stored verified #{source}/#{stream} checkpoint in CRM and cached it locally."
  end
end
