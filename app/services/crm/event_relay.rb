# frozen_string_literal: true

module Crm
  class EventRelay
    DEFAULT_BATCH_SIZE = Crm::Config::DEFAULT_BATCH_SIZE
    DEFAULT_MAX_BATCHES_PER_STREAM = Crm::Config::DEFAULT_MAX_BATCHES_PER_STREAM

    Result = Struct.new(:streams, :events, keyword_init: true)

    def self.enabled?
      Crm::Config.enabled?
    end

    def self.from_env
      source = Crm::Config.source || raise(KeyError, "LOOMIO_CRM_SOURCE is not configured")
      new(
        source: source,
        client: HttpClient.from_env,
        batch_size: Crm::Config.batch_size,
        max_batches_per_stream: Crm::Config.max_batches_per_stream
      )
    end

    def initialize(source:, client:, cursor_store: CacheCursorStore.new, event_stream: EventStream.new,
                   batch_size: DEFAULT_BATCH_SIZE, max_batches_per_stream: DEFAULT_MAX_BATCHES_PER_STREAM, logger: Rails.logger,
                   run_lock: RelayRunLock.new)
      @source = source
      @client = client
      @cursor_store = cursor_store
      @event_stream = event_stream
      @batch_size = batch_size
      @max_batches_per_stream = max_batches_per_stream
      @logger = logger
      @run_lock = run_lock
    end

    def call(streams: event_stream.stream_names)
      result = run_lock.synchronize(source: source) do |ownership|
        stream_count = 0
        event_count = 0

        streams.each do |stream|
          sent = sync_stream(stream, ownership: ownership)
          stream_count += 1
          event_count += sent
        end

        Result.new(streams: stream_count, events: event_count)
      end
      return result if result

      logger.info("Loomio CRM event sync skipped: another relay is running")
      Result.new(streams: 0, events: 0)
    end

    private

    attr_reader :source, :client, :cursor_store, :event_stream, :batch_size, :max_batches_per_stream, :logger, :run_lock

    def sync_stream(stream, ownership:)
      sent = 0
      batches = 0
      checkpoint = cursor_store.fetch_checkpoint(source: source, stream: stream, client: client, cursor_type: event_stream.cursor_type(stream))

      loop do
        break if max_batches_per_stream.positive? && batches >= max_batches_per_stream

        ownership.check!
        last_sort = checkpoint.fetch("position")["sort"]
        last_id = checkpoint.fetch("position").fetch("id")
        batch = event_stream.batch(stream_name: stream, after_id: last_id, after_sort: last_sort, limit: batch_size)
        ownership.check!
        break if batch.events.empty?

        metadata = checkpoint.slice("version", "cursor_type", "generation").merge(
          "from" => checkpoint.fetch("position"),
          "to" => { "id" => batch.last_id, "sort" => batch.last_sort }
        )
        begin
          response = client.post_events!(source: source, stream: stream, events: batch.events, checkpoint: metadata)
          ownership.check!
          checkpoint = response.fetch("checkpoint")
          cursor_store.store_checkpoint!(source: source, stream: stream, checkpoint: checkpoint)
        rescue StandardError
          cursor_store.reset!(source: source, stream: stream)
          raise
        end

        sent += batch.events.length
        batches += 1
      end

      logger.info("Loomio CRM event sync stream=#{stream} sent=#{sent}") if sent.positive?
      sent
    end
  end
end
