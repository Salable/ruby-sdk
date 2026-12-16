# Contributing

The supported Ruby versions are 3.3, 3.4, and 4.0. Kiota's Ruby libraries require Ruby 3.3 or newer.

## Generated client

Do not edit files under `lib/salable/sdk/`. Kiota overwrites that tree. Changes that should survive regeneration belong in `lib/salable.rb`, `lib/salable/*.rb`, or in `openapi.yaml`.

`openapi.yaml` is the pinned description. The drift check generates from this file and fails if `lib/salable/sdk/` does not match it.

A dispatched release downloads the published spec, prepares it, regenerates the client, and commits that result as `fix: openapi spec updated`. To refresh the description locally:

```bash
curl -fsSL https://salable.app/openapi.yaml -o openapi.yaml
SOURCE=openapi.yaml ruby scripts/prepare-openapi.rb
```

`scripts/prepare-openapi.rb` is safe to run again. It names anonymous object schemas, types `limit` as an integer and `includeArchived` as a boolean, adds 403 and 404 error bodies, and adds discriminators where object unions already expose a unique `const` property.

Regenerate the client with [Kiota](https://github.com/microsoft/kiota) 1.35:

```bash
./scripts/generate.sh
```

The Ruby generator is still marked preview by Kiota. The generated entry class is `SalableClient`. A class named `Salable` would shadow the `Salable` module, so `Salable::SDK` inside that class would not resolve. `scripts/generate.sh` also rewrites two bits of generator output: operations with no response body call `send_no_response_content_async`, and the empty `salable::_s_d_k.rb` file is removed because its name is not a valid Windows path. Commit `openapi.yaml` and `lib/salable/sdk/` (including `lib/salable/sdk/kiota-lock.json`) together.

`import` is not a Ruby keyword. The `/api/products/import` navigator is `import` and the HTTP path stays `/api/products/import`.

## Checks

```bash
bundle install
bundle exec rubocop
bundle exec rake test
```

## Commits and versions

Use conventional commits. `feat` and `fix` drive minor and patch releases. A breaking spec change uses `feat!:` or a `BREAKING CHANGE:` footer.

Publish the preview from the `beta` branch. semantic-release tags that branch as `v1.0.0-beta.1`, `v1.0.0-beta.2`, and so on, and marks the GitHub Release as a prerelease. The gem version drops the hyphen, because RubyGems would publish `1.0.0-beta.1` as `1.0.0.pre.beta.1`. The gem is `1.0.0.beta.1`.

Applications install that prerelease only when they opt in:

```ruby
gem 'salable-sdk', '>= 1.0.0.beta.1', '< 2'
```

Merge `beta` into `main` only after the OpenAPI names have settled. A push to `main` tags the stable `1.0.0` line, which is the compatibility promise. Until that merge, do not push these commits to `main`.

semantic-release writes the gem version into `salable-sdk.gemspec`, tags the release, and builds the gem. The `rubygems` job in `.github/workflows/release.yml` pushes that gem with a GitHub Actions OpenID Connect trusted publisher. There is no RubyGems API key. The first push of a new gem also needs the repository variable `RUBYGEMS_OWNER`, set to the account ID shown on the pending trusted publishers page.

The publish job uses the `release` GitHub environment. On RubyGems, the trusted publisher has to match that workflow exactly: owner `Salable`, repository `ruby-sdk`, workflow filename `release.yml`, environment name `release`. `salable-sdk` is a new gem, so create a pending trusted publisher with gem name `salable-sdk` and leave the workflow repository fields blank. After the first push, RubyGems turns that pending publisher into the trusted publisher for the gem.
