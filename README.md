# Salable Ruby SDK

The official Ruby SDK for the [Salable](https://salable.app) API. It wraps the REST API for products, plans, subscriptions, and the rest of the Salable resources.

Package name: `salable-sdk`.

Requires **Ruby 3.3+**.

## Table of Contents

- [Getting Started](#getting-started)
  - [Installation](#installation)
  - [Initialisation](#initialisation)
  - [API versions](#api-versions)
  - [Options](#options)
- [CRUD Pattern](#crud-pattern)
- [Error Handling](#error-handling)
- [Query Parameters](#query-parameters)
- [Pagination](#pagination)
- [Contributing](#contributing)

## Getting Started

### Installation

Add the stable gem to your `Gemfile`:

```ruby
gem 'salable-sdk'
```

Then run `bundle install`. `gem install salable-sdk` installs the newest stable release.

### Initialisation

Create one `Salable::Client` with your secret API key and reuse it:

```ruby
require 'salable'

client = Salable::Client.new('your-api-key')
products = client.api.products.get.resume
```

Your API key is sent as a `Bearer` token on every request. Keep it out of source control.

The default client calls `https://salable.app`, times out after 30 seconds, retries 429, 503, and 504, and sends a `salable-ruby/<version>` User-Agent.

### API versions

`Salable::Client.new(...)` is the client for API `v1`, and it always will be. It never moves to a newer version, so upgrading the gem does not change which API version your code calls.

Each later API version is a separate client created from `Salable::Client`. When `v2` is published it will be `Salable::Client.v2(...)`:

```ruby
v1 = Salable::Client.new('your-api-key')
v2 = Salable::Client.v2('your-api-key')
```

A client has its own version's request builders and models on `api`, and sends that version on the `version` header of every request. The header always matches the generated code, so you cannot call one version of the API with another version's methods. Both clients can run side by side, so you can migrate call by call.

`v1` models are in `Salable::SDK::Models`. Later versions get their own namespace, for example `Salable::SDK::V2::Models`.

`Salable::API_VERSIONS` lists the versions in the gem you have installed. A client reports its own on `api_version`.

When an API version is deprecated, creating its client prints a warning once per process. The warning names the replacement and the date the version stops working. A later major release removes it.

### Options

Pass `base_url` for another origin. Pass `http_client` for your own Faraday connection. A connection passed as `http_client` replaces the default timeout, retries, and User-Agent, so set those on that connection if you still want them. It still sends the version header. The SDK does not change the connection you pass.

```ruby
require 'faraday'
require 'salable'

client = Salable::Client.new(
  'your-api-key',
  base_url: 'https://salable.app',
  http_client: Faraday::Connection.new(request: { timeout: 10 })
)
```

## CRUD Pattern

Every resource uses the same request-builder pattern. Call `resume` on the Fiber each method returns.

| Operation | Method | Example |
|-----------|--------|---------|
| List all  | `.get.resume` | `client.api.products.get.resume` |
| Get one   | `.by_id(id).get.resume` | `client.api.products.by_id(id).get.resume` |
| Create    | `.post(body).resume` | `client.api.products.post(body).resume` |
| Update    | `.by_id(id).put(body).resume` | `client.api.products.by_id(id).put(body).resume` |
| Delete    | `.by_id(id).delete.resume` | `client.api.products.by_id(id).delete.resume` |

Product import is `client.api.products.import.post(body)`. The HTTP path remains `/api/products/import`.

Create example:

```ruby
body = Salable::SDK::Models::CreateProductRequestSchema.new
body.name = 'My Product'
body.is_active = true

product = client.api.products.post(body).resume
```

## Error Handling

Non-2xx responses raise `Salable::ErrorResponseBody`, which extends Kiota's `ApiError`. `response_status_code` is the HTTP status.

```ruby
begin
  product = client.api.products.by_id('product-id').get.resume
rescue Salable::ErrorResponseBody => error
  warn "API error #{error.response_status_code}: #{error.title}"
end
```

| Status | Meaning |
|--------|---------|
| `400` | Bad request — check your request body |
| `401` | Unauthorised — check your API key |
| `403` | Forbidden — insufficient permissions |
| `404` | Resource not found |
| `429` | Rate limit exceeded. The default client retries this status. |
| `500` | Internal server error |

## Query Parameters

Query parameters use Kiota's `RequestConfiguration`. Types match the API: `limit` is a `String`, and `include_archived` is the string `'true'` or `'false'`, sent as `includeArchived`. Pass those strings directly, or use the generated constants: `Salable::SDK::Models::BooleanString[:True_escaped]` is `'true'`. Enum constants hold the API's own values, so `Salable::SDK::Models::Proration[:Always_invoice]` is `'always_invoice'`. A value that is a Ruby keyword (`true`, `false`, `end`) has `_escaped` on its constant name; the value sent is unchanged.

```ruby
query = Salable::SDK::Api::Products::ProductsRequestBuilder::ProductsRequestBuilderGetQueryParameters.new
query.limit = '20'
query.after = 'cursor-from-previous-page'

request = MicrosoftKiotaAbstractions::RequestConfiguration.new
request.query_parameters = query

products = client.api.products.get(request).resume
```

## Pagination

List responses include `next_cursor` and `previous_cursor`. Pass the previous page's `next_cursor` as `after` to read the next page. Pass `previous_cursor` as `before` to read the previous page.

```ruby
page = client.api.products.get.resume
if page && page.next_cursor
  query = Salable::SDK::Api::Products::ProductsRequestBuilder::ProductsRequestBuilderGetQueryParameters.new
  query.after = page.next_cursor
  request = MicrosoftKiotaAbstractions::RequestConfiguration.new
  request.query_parameters = query
  next_page = client.api.products.get(request).resume
end
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how the client is generated and how API versions are added, deprecated, and removed.
