# frozen_string_literal: true

require 'microsoft_kiota_abstractions'

module Salable
  # Sends the API key as a bearer token when the request host is allowed.
  class ApiKeyAccessTokenProvider
    include MicrosoftKiotaAbstractions::AccessTokenProvider

    def initialize(api_key, allowed_hosts)
      @api_key = api_key
      self.host_validator = MicrosoftKiotaAbstractions::AllowedHostsValidator.new(allowed_hosts)
    end

    # Kiota resumes the returned Fiber. A nil token leaves the request unauthenticated.
    def get_authorization_token(uri, _additional_properties = {})
      Fiber.new do
        next nil unless host_validator.url_host_valid?(uri.to_s)

        @api_key
      end
    end
  end
end
