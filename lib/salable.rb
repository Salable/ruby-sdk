require 'microsoft_kiota_abstractions'
require 'microsoft_kiota_faraday'
require_relative 'salable/sdk/salable_client'

module Salable
  class Client
    attr_reader :api

    def initialize(api_key)
      auth_provider = MicrosoftKiotaAbstractions::Authentication::ApiKeyAuthenticationProvider.new(
        "Bearer #{api_key}",
        'Authorization',
        MicrosoftKiotaAbstractions::Authentication::ApiKeyLocation::HEADER
      )
      adapter = MicrosoftKiotaFaraday::FaradayRequestAdapter.new(auth_provider)
      client = Salable::SDK::SalableClient.new(adapter)
      @api = client.api
    end
  end
end
