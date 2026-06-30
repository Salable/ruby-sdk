# Salable Ruby SDK

The official Ruby SDK for the [Salable](https://salable.app) API. An easy, type-safe wrapper that makes it simple to manage products, plans, subscriptions, and more.

## Getting Started

### Installation

Add to your `Gemfile`:

```ruby
gem 'salable-sdk'
```

Then run `bundle install`.

### Initialisation

```ruby
require 'salable'

client = Salable::Client.new('your-api-key')
```

> Your API key is sent as a `Bearer` token on every request. Keep it secure and out of version control.

## CRUD Pattern

| Operation | Method | Example |
|-----------|--------|---------|
| List all  | `.get` | `client.api.products.get` |
| Get one   | `.by_id(id).get` | `client.api.products.by_id(id).get` |
| Create    | `.post(body)` | `client.api.products.post(body)` |
| Update    | `.by_id(id).put(body)` | `client.api.products.by_id(id).put(body)` |
| Delete    | `.by_id(id).delete` | `client.api.products.by_id(id).delete` |

## Error Handling

All methods raise an exception for non-2xx responses:

```ruby
begin
  product = client.api.products.by_id('product-id').get
rescue => e
  puts "API error: #{e.message}"
end
```

## Query Parameters

```ruby
products = client.api.products.get(
  query_parameters: {
    limit: '20',
    after: 'cursor-from-previous-page'
  }
)
```
