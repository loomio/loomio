# frozen_string_literal: true

module Crm
  # Queue concurrency leases can expire while a replay is still running.
  # Keep an advisory lock on the same checked-out database session used by
  # source queries, without holding a transaction open during HTTP requests.
  class RelayRunLock
    Lost = Class.new(StandardError)

    def initialize(pool: ActiveRecord::Base.connection_pool)
      @pool = pool
    end

    def synchronize(source:)
      @pool.with_connection do |connection|
        ownership = Ownership.new(connection, "loomio/crm_relay/#{source}")
        return unless ownership.acquire

        begin
          yield ownership
        ensure
          ownership.release
        end
      end
    end

    class Ownership
      def initialize(connection, key)
        @connection = connection
        @raw = connection.raw_connection
        @backend_pid = @raw.backend_pid
        @key = key
      end

      def acquire
        @raw.exec_params("SELECT pg_try_advisory_lock(hashtextextended($1, 0))::integer", [ @key ]).getvalue(0, 0).to_i == 1
      end

      def check!
        unless @connection.raw_connection.equal?(@raw) && same_session?
          raise Lost, "Loomio CRM relay database lock session changed"
        end
      end

      def release
        return unless same_session?

        @raw.exec_params("SELECT pg_advisory_unlock(hashtextextended($1, 0))", [ @key ])
      rescue PG::Error
        @connection.disconnect!
        raise
      end

      private

      def same_session?
        !@raw.finished? && @raw.backend_pid == @backend_pid
      end
    end
  end
end
