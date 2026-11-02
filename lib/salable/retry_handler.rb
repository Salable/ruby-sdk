# frozen_string_literal: true

require 'faraday'

module Salable
  # Retries connection failures and the transient statuses the Salable API uses.
  #
  # Successful writes and other client errors are not retried. max_retries is
  # the number of additional attempts after the first request.
  class RetryHandler < Faraday::Middleware
    RETRY_STATUSES = [429, 503, 504].freeze
    DEFAULT_MAX_RETRIES = 3
    DEFAULT_DELAY_SECONDS = 2

    def initialize(app = nil, options = {})
      super(app)
      options = {} unless options.is_a?(Hash)
      @max_retries = options.fetch(:max_retries, DEFAULT_MAX_RETRIES)
      @delay_seconds = options.fetch(:delay_seconds, DEFAULT_DELAY_SECONDS)
    end

    attr_reader :max_retries, :delay_seconds

    def call(env)
      attempts = 0
      loop do
        begin
          response = @app.call(env)
        rescue Faraday::TimeoutError, Faraday::ConnectionFailed
          raise if attempts >= @max_retries

          attempts += 1
          sleep @delay_seconds
          next
        end

        return response unless RETRY_STATUSES.include?(response.status) && attempts < @max_retries

        attempts += 1
        sleep @delay_seconds
      end
    end
  end
end
