# frozen_string_literal: true

require 'faraday'
require 'uri'
require 'microsoft_kiota_abstractions'
require 'microsoft_kiota_faraday'
require 'microsoft_kiota_serialization_form'
require 'microsoft_kiota_serialization_json'
require 'microsoft_kiota_serialization_multipart'
require 'microsoft_kiota_serialization_text'

require_relative 'api_key_access_token_provider'
require_relative 'json_fallback_parse_node_factory'
require_relative 'retry_handler'
require_relative 'version_handler'
require_relative 'sdk/salable_client'

module Salable
  # Reusable client for the Salable API.
  #
  # Resource calls use the Kiota request builders on {#api}. Those methods
  # return a Fiber. Call #resume on the Fiber to perform the request.
  #
  # The default client calls https://salable.app, times out after 30 seconds,
  # retries 429, 503, and 504, and sends a salable-ruby/<version> User-Agent.
  # Every request sends the API version on the version header. The default is
  # v1. Pass version to send another version string.
  # A connection passed as http_client replaces the default timeout, retries,
  # and User-Agent. It still sends the version header, and that connection is
  # not modified. adapter sits under that default middleware and is for
  # tests. Do not pass both.
  class Client
    PRODUCT_NAME = 'salable-ruby'

    attr_reader :api, :api_version, :http_client

    # rubocop:disable-next Metrics/ParameterLists -- version is the public override on the existing constructor
    def initialize(api_key, base_url: nil, http_client: nil, adapter: nil, adapter_args: [].freeze, version: nil)
      validate_construction!(api_key, http_client, adapter)

      @api_version = self.class.resolve_api_version(version)
      origin = self.class.validate_base_url(base_url.nil? ? DEFAULT_BASE_URL : base_url)
      @http_client = if http_client.nil?
                       self.class.default_http_client(
                         adapter: adapter,
                         adapter_args: adapter_args,
                         version: @api_version
                       )
                     else
                       self.class.connection_sending_version(http_client, @api_version)
                     end

      token_provider = ApiKeyAccessTokenProvider.new(api_key, self.class.allowed_hosts(origin))
      auth_provider = MicrosoftKiotaAbstractions::BaseBearerTokenAuthenticationProvider.new(token_provider)
      request_adapter = MicrosoftKiotaFaraday::FaradayRequestAdapter.new(
        auth_provider,
        JsonFallbackParseNodeFactory.new,
        nil,
        @http_client
      )
      request_adapter.set_base_url(origin)
      self.class.register_serializers

      generated = SDK::SalableClient.new(request_adapter)
      @api = generated.api
    end

    def self.validate_base_url(base_url)
      uri = begin
        URI.parse(base_url.to_s)
      rescue URI::InvalidURIError, ArgumentError
        nil
      end
      host = uri&.host
      scheme = uri&.scheme
      unless host && !host.empty? && %w[http https].include?(scheme)
        raise ArgumentError, %(salable: invalid base URL "#{base_url}")
      end

      base_url.to_s.sub(%r{/+\z}, '')
    end

    def self.allowed_hosts(base_url)
      hosts = ['salable.app']
      host = URI.parse(base_url).host&.downcase
      hosts << host if host && !hosts.include?(host)
      hosts
    end

    def self.resolve_api_version(version)
      return PINNED_API_VERSION if version.nil?
      raise ArgumentError, 'salable: api version is empty' unless version.is_a?(String)

      chosen = version.strip
      raise ArgumentError, 'salable: api version is empty' if chosen.empty?

      chosen
    end

    def self.default_http_client(adapter: nil, adapter_args: [].freeze, version: PINNED_API_VERSION)
      user_agent = MicrosoftKiotaFaraday::Middleware::UserAgentOption.new
      user_agent.product_name = PRODUCT_NAME
      user_agent.product_version = Salable.version

      options = {
        request: {
          timeout: DEFAULT_TIMEOUT,
          open_timeout: DEFAULT_TIMEOUT,
          context: { user_agent.get_key => user_agent }
        }
      }

      Faraday::Connection.new(nil, options) do |builder|
        if adapter.nil?
          builder.adapter Faraday.default_adapter
          builder.ssl.verify = true
          builder.ssl.verify_mode = OpenSSL::SSL::VERIFY_PEER
        else
          builder.adapter adapter, *adapter_args
        end
        builder.use MicrosoftKiotaFaraday::Middleware::ParametersNameDecodingHandler
        builder.use MicrosoftKiotaFaraday::Middleware::UserAgentHandler
        builder.use RetryHandler, {
          max_retries: RetryHandler::DEFAULT_MAX_RETRIES,
          delay_seconds: RetryHandler::DEFAULT_DELAY_SECONDS
        }
        # Closest to the adapter, so a retry sends the header again.
        builder.use VersionHandler, version
      end
    end

    # Returns a connection that sends version without changing the caller's connection.
    def self.connection_sending_version(connection, version)
      options = {
        request: {
          timeout: connection.options.timeout,
          open_timeout: connection.options.open_timeout
        }
      }
      Faraday::Connection.new(nil, options) do |builder|
        connection.builder.handlers.each { |handler| replay(builder, handler) }
        adapter = connection.builder.adapter
        adapter ? replay(builder, adapter, adapter: true) : builder.adapter(Faraday.default_adapter)
        builder.use VersionHandler, version
      end
    end

    def self.replay(builder, handler, adapter: false)
      args = handler.instance_variable_get(:@args)
      kwargs = handler.instance_variable_get(:@kwargs)
      block = handler.instance_variable_get(:@block)
      if adapter
        builder.adapter(handler.klass, *args, **kwargs, &block)
      else
        builder.use(handler.klass, *args, **kwargs, &block)
      end
    end
    private_class_method :replay

    def self.register_serializers
      builder = MicrosoftKiotaAbstractions::ApiClientBuilder
      [
        MicrosoftKiotaSerializationJson::JsonSerializationWriterFactory,
        MicrosoftKiotaSerializationText::TextSerializationWriterFactory,
        MicrosoftKiotaSerializationForm::FormSerializationWriterFactory,
        MicrosoftKiotaSerializationMultipart::MultipartSerializationWriterFactory
      ].each { |factory| builder.register_default_serializer(factory) }

      [
        MicrosoftKiotaSerializationJson::JsonParseNodeFactory,
        MicrosoftKiotaSerializationText::TextParseNodeFactory,
        MicrosoftKiotaSerializationForm::FormParseNodeFactory
      ].each { |factory| builder.register_default_deserializer(factory) }
    end

    private

    def validate_construction!(api_key, http_client, adapter)
      raise ArgumentError, 'salable: api key is required' unless api_key.is_a?(String) && !api_key.strip.empty?
      if !http_client.nil? && !adapter.nil?
        raise ArgumentError, 'salable: pass either an HTTP client or an adapter, not both'
      end
      return if http_client.nil? || http_client.is_a?(Faraday::Connection)

      raise TypeError, 'salable: http client must be a Faraday::Connection'
    end
  end

  # Non-2xx responses raise this generated error. response_status_code is the HTTP status.
  ErrorResponseBody = SDK::Models::ErrorResponseBody
end
