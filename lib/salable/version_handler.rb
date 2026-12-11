# frozen_string_literal: true

require 'faraday'

module Salable
  # Sends the API version on every request from this connection.
  #
  # Registered closest to the adapter so a retry sends the same header again.
  class VersionHandler < Faraday::Middleware
    def initialize(app = nil, version = PINNED_API_VERSION)
      super(app)
      @version = version
    end

    def call(env)
      env[:request_headers]['version'] = @version
      @app.call(env)
    end
  end
end
