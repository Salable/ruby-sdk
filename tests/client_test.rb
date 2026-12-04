# frozen_string_literal: true

require 'json'
require 'minitest/autorun'
require 'faraday'

require 'salable'

class ClientTest < Minitest::Test
  def test_rejects_empty_api_key
    ['', '   '].each do |api_key|
      error = assert_raises(ArgumentError) { Salable::Client.new(api_key) }
      assert_match(/api key is required/, error.message)
    end
  end

  def test_rejects_invalid_base_url
    ['not a url', 'ftp://example.com'].each do |base_url|
      error = assert_raises(ArgumentError) { Salable::Client.new('key', base_url: base_url) }
      assert_match(/invalid base URL/, error.message)
    end
  end

  def test_rejects_adapter_and_http_client_together
    error = assert_raises(ArgumentError) do
      Salable::Client.new('key', http_client: Faraday::Connection.new, adapter: :test)
    end
    assert_match(/not both/, error.message)
  end

  def test_rejects_non_faraday_http_client
    error = assert_raises(TypeError) { Salable::Client.new('key', http_client: Object.new) }
    assert_match(/Faraday::Connection/, error.message)
  end

  def test_default_client_has_timeout
    client = Salable::Client.new('key')

    assert_equal Salable::DEFAULT_TIMEOUT, client.http_client.options.timeout
    assert_equal Salable::DEFAULT_TIMEOUT, client.http_client.options.open_timeout
  end

  def test_custom_http_client_replaces_default_stack
    custom = Faraday::Connection.new { |builder| builder.adapter :test }
    handler = custom.builder.handlers.map(&:klass)
    client = Salable::Client.new('key', http_client: custom)

    assert_equal handler, custom.builder.handlers.map(&:klass)
    refute_same custom, client.http_client
    assert_includes middleware_classes(client.http_client).map(&:class), Salable::VersionHandler
  end

  def test_rejects_empty_api_version
    error = assert_raises(ArgumentError) { Salable::Client.new('key', version: '  ') }
    assert_match(/api version is empty/, error.message)
  end

  def test_default_client_sends_pinned_version
    seen = {}
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/api/products') do |env|
      seen[:version] = env[:request_headers]['version']
      seen[:auth] = env[:request_headers]['Authorization']
      [200, { 'Content-Type' => 'application/json' }, '{"data":[],"hasMore":false}']
    end
    client = Salable::Client.new('secret-key', adapter: :test, adapter_args: [stubs])

    client.api.products.get.resume

    assert_equal Salable::PINNED_API_VERSION, client.api_version
    assert_equal Salable::PINNED_API_VERSION, seen[:version]
    assert_equal 'Bearer secret-key', seen[:auth]
  end

  def test_version_sends_chosen_string
    seen = {}
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/api/products') do |env|
      seen[:version] = env[:request_headers]['version']
      seen[:auth] = env[:request_headers]['Authorization']
      [200, { 'Content-Type' => 'application/json' }, '{"data":[],"hasMore":false}']
    end
    client = Salable::Client.new('secret-key', version: 'v2', adapter: :test, adapter_args: [stubs])

    client.api.products.get.resume

    assert_equal 'v2', client.api_version
    assert_equal 'v2', seen[:version]
    assert_equal 'Bearer secret-key', seen[:auth]
  end

  def test_two_clients_send_their_own_versions
    seen = []
    first_stubs = Faraday::Adapter::Test::Stubs.new
    second_stubs = Faraday::Adapter::Test::Stubs.new
    [first_stubs, second_stubs].each do |stubs|
      stubs.get('/api/products') do |env|
        seen << [env[:request_headers]['version'], env[:request_headers]['Authorization']]
        [200, { 'Content-Type' => 'application/json' }, '{"data":[],"hasMore":false}']
      end
    end
    first = Salable::Client.new('first-key', adapter: :test, adapter_args: [first_stubs])
    second = Salable::Client.new('second-key', version: 'v2', adapter: :test, adapter_args: [second_stubs])

    first.api.products.get.resume
    second.api.products.get.resume

    assert_equal [['v1', 'Bearer first-key'], ['v2', 'Bearer second-key']], seen
  end

  def test_custom_http_client_sends_version_header
    seen = {}
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/api/products') do |env|
      seen[:version] = env[:request_headers]['version']
      seen[:auth] = env[:request_headers]['Authorization']
      [200, { 'Content-Type' => 'application/json' }, '{"data":[],"hasMore":false}']
    end
    custom = Faraday::Connection.new { |builder| builder.adapter :test, stubs }
    handlers = custom.builder.handlers.map(&:object_id)
    client = Salable::Client.new('secret-key', version: 'v2', http_client: custom)

    client.api.products.get.resume

    assert_equal handlers, custom.builder.handlers.map(&:object_id)
    assert_equal 'v2', seen[:version]
    assert_equal 'Bearer secret-key', seen[:auth]
  end

  def test_version_falls_back_for_local_checkout
    assert_equal '0.0.0', Salable.version
  end

  def test_version_reads_published_gem_version
    original = Gem.loaded_specs['salable-sdk']
    Gem.loaded_specs['salable-sdk'] = Gem::Specification.new('salable-sdk', '1.2.3')

    assert_equal '1.2.3', Salable.version
  ensure
    Gem.loaded_specs['salable-sdk'] = original
  end

  def test_default_client_retries_gateway_and_rate_limit
    client = Salable::Client.new('key')
    handler = middleware_classes(client.http_client).grep(Salable::RetryHandler).fetch(0)
    user_agent = client.http_client.options.context['userAgent']

    assert_equal [429, 503, 504], Salable::RetryHandler::RETRY_STATUSES
    assert_equal 3, handler.max_retries
    assert_equal 2, handler.delay_seconds
    assert_equal 'salable-ruby', user_agent.product_name
    assert_equal Salable.version, user_agent.product_version
  end

  def test_retry_handler_retries_transient_statuses_only
    calls = 0
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/retry') do
      calls += 1
      status = calls < 3 ? 503 : 200
      [status, { 'Content-Type' => 'text/plain' }, 'ok']
    end
    response = retry_connection(stubs).get('/retry')

    assert_equal 200, response.status
    assert_equal 3, calls

    calls = 0
    denied = Faraday::Adapter::Test::Stubs.new
    denied.get('/nope') do
      calls += 1
      [404, { 'Content-Type' => 'application/json' }, '{}']
    end
    response = retry_connection(denied).get('/nope')

    assert_equal 404, response.status
    assert_equal 1, calls
  end

  def test_retry_handler_retries_connection_failures
    attempts = 0
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/flaky') { [200, {}, 'ok'] }
    flaky = Class.new(Faraday::Middleware) do
      define_method(:call) do |env|
        attempts += 1
        raise Faraday::ConnectionFailed, 'reset' if attempts == 1

        @app.call(env)
      end
    end
    connection = Faraday::Connection.new do |builder|
      builder.adapter :test, stubs
      builder.use Salable::RetryHandler, { max_retries: 3, delay_seconds: 0 }
      builder.use flaky
    end

    response = connection.get('/flaky')

    assert_equal 200, response.status
    assert_equal 2, attempts
  end

  def test_token_provider_allows_default_and_custom_hosts
    provider = Salable::ApiKeyAccessTokenProvider.new('secret-key', ['salable.app', 'staging.example.com'])

    assert_equal 'secret-key', provider.get_authorization_token('https://salable.app/api').resume
    assert_equal 'secret-key', provider.get_authorization_token('https://staging.example.com/api').resume
    assert_nil provider.get_authorization_token('https://evil.example/api').resume
    assert_nil provider.get_authorization_token('http://staging.example.com/api').resume
  end

  def test_products_list_sends_bearer_token_user_agent_and_query
    seen = {}
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/api/products') do |env|
      seen[:auth] = env[:request_headers]['Authorization']
      seen[:user_agent] = env[:request_headers]['User-Agent']
      seen[:url] = env[:url]
      [200, { 'Content-Type' => 'application/json' },
       '{"data":[],"hasMore":false,"nextCursor":"cursor-1","previousCursor":null}']
    end
    client = Salable::Client.new('secret-key', adapter: :test, adapter_args: [stubs])
    query = Salable::SDK::Api::Products::ProductsRequestBuilder::ProductsRequestBuilderGetQueryParameters.new
    query.limit = 20
    query.after = 'cursor-from-previous-page'
    request = MicrosoftKiotaAbstractions::RequestConfiguration.new
    request.query_parameters = query

    products = client.api.products.get(request).resume

    assert_equal 'cursor-1', products.next_cursor
    assert_equal 'Bearer secret-key', seen[:auth]
    assert_includes seen[:user_agent], 'salable-ruby/'
    assert_equal 'https', seen[:url].scheme
    assert_equal 'salable.app', seen[:url].host
    assert_equal '/api/products', seen[:url].path
    assert_includes seen[:url].query, 'limit=20'
    assert_includes seen[:url].query, 'after=cursor-from-previous-page'
  end

  def test_custom_base_url_receives_bearer_token
    seen = {}
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/api/products') do |env|
      seen[:auth] = env[:request_headers]['Authorization']
      seen[:url] = env[:url]
      [200, { 'Content-Type' => 'application/json' }, '{"data":[],"hasMore":false}']
    end
    client = Salable::Client.new(
      'secret-key',
      base_url: 'https://staging.example.com/',
      adapter: :test,
      adapter_args: [stubs]
    )

    client.api.products.get.resume

    assert_equal 'Bearer secret-key', seen[:auth]
    assert_equal 'staging.example.com', seen[:url].host
    assert_equal '/api/products', seen[:url].path
  end

  def test_products_create_sends_json_body
    seen = {}
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.post('/api/products') do |env|
      seen[:content_type] = env[:request_headers]['Content-Type']
      seen[:content_encoding] = env[:request_headers]['Content-Encoding']
      seen[:body] = env[:body]
      [201, { 'Content-Type' => 'application/json' },
       '{"data":{"id":"prod_123","name":"Demo Product","isActive":true}}']
    end
    client = Salable::Client.new('secret-key', adapter: :test, adapter_args: [stubs])
    body = Salable::SDK::Models::CreateProductRequestSchema.new
    body.name = 'Demo Product'
    body.is_active = true

    created = client.api.products.post(body).resume

    assert_equal 'prod_123', created.data.id
    assert_match(%r{\Aapplication/json}, seen[:content_type])
    assert_nil seen[:content_encoding]
    payload = JSON.parse(seen[:body])
    assert_equal 'Demo Product', payload['name']
    assert_equal true, payload['isActive']
  end

  def test_products_create_reads_json_labeled_text_plain
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.post('/api/products') do
      [201, { 'Content-Type' => 'text/plain; charset=utf-8' },
       '{"data":{"id":"prod_text","name":"Demo Product","isActive":true}}']
    end
    client = Salable::Client.new('secret-key', adapter: :test, adapter_args: [stubs])
    body = Salable::SDK::Models::CreateProductRequestSchema.new
    body.name = 'Demo Product'
    body.is_active = true

    created = client.api.products.post(body).resume

    assert_equal 'prod_text', created.data.id
  end

  def test_api_error_is_error_response_body
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.get('/api/products/missing') do
      [404, { 'Content-Type' => 'application/json' }, '{"title":"Not found","detail":"missing product"}']
    end
    client = Salable::Client.new('secret-key', adapter: :test, adapter_args: [stubs])

    error = assert_raises(Salable::ErrorResponseBody) do
      client.api.products.by_id('missing').get.resume
    end

    assert_equal 404, error.response_status_code
    assert_equal 'Not found', error.title
    assert_equal 'missing product', error.detail
  end

  def test_delete_completes_without_a_response_body
    stubs = Faraday::Adapter::Test::Stubs.new
    stubs.delete('/api/products/prod_123') { [204, {}, ''] }
    client = Salable::Client.new('secret-key', adapter: :test, adapter_args: [stubs])

    assert_nil client.api.products.by_id('prod_123').delete.resume
  end

  private

  def middleware_classes(connection)
    handler = connection.builder.app
    classes = []
    while handler
      classes << handler
      handler = handler.instance_variable_get(:@app)
    end
    classes
  end

  def retry_connection(stubs)
    Faraday::Connection.new do |builder|
      builder.adapter :test, stubs
      builder.use Salable::RetryHandler, { max_retries: 3, delay_seconds: 0 }
    end
  end
end
