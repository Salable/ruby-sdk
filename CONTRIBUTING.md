# Contributing

The supported Ruby versions are 3.3, 3.4, and 4.0. Kiota's Ruby libraries require Ruby 3.3 or newer.

## API versions

`versions.json` lists the API versions this gem ships. The PR and release workflows build exactly what it lists:

```json
{
  "about": "...",
  "fields": { "version": "...", "spec": "...", "status": "...", "sunset": "..." },
  "versions": [
    { "version": "v1", "spec": "https://salable.app/openapi.yaml", "status": "deprecated", "sunset": "2027-06-30" },
    { "version": "v2", "spec": "https://salable.app/openapi.v2.yaml", "status": "active" }
  ]
}
```

`about` and `fields` are documentation: they describe each property and when to change it, and the scripts ignore them. Only `versions` is read.

| Field | Meaning |
|-------|---------|
| `version` | `v` and a number. It is the value sent on the `version` header. `v1` is the plain client, `Salable::Client.new(...)`. Any other version is a factory on it: `v2` gives `Salable::Client.v2(...)`. |
| `spec` | URL of that version's OpenAPI description, or a path relative to the repository root. |
| `status` | `active` or `deprecated`. At least one entry must be active. |
| `sunset` | Optional `YYYY-MM-DD`. Quoted in the deprecation warning. |

To change what is published, edit this file and let the workflows run. No other file needs to change to add or deprecate a version.

`Salable::Client.new(...)` is `v1` permanently. Do not repoint it at a newer version: a gem upgrade would then change which API version existing code calls, with no error where the shapes happen to match.

| Change | Edit | Commit type |
|--------|------|-------------|
| Add a version | Add an entry | `feat:` |
| Deprecate a version | Set `status` to `deprecated`, and `sunset` if there is a date | `feat:` |
| Remove a version | Delete the entry | `feat!:` |

Removing a version also means moving the hand-written tests and the README examples off it. Once `v1` is removed, `Salable::Client.new(...)` raises and names the replacement; `Salable::Client` remains as the home of the `Salable::Client.v2(...)` entry points.

## Generated client

`lib/salable/sdk/` is not committed, and git ignores it. Do not edit those files. `scripts/generate.sh` rebuilds the whole directory from `versions.json`:

- `lib/salable/sdk/`: the Kiota client for `v1`, in the namespace `Salable::SDK`.
- `lib/salable/sdk/v2/`, `lib/salable/sdk/v3/`, and so on: one Kiota client per later version, in `Salable::SDK::V2`, `Salable::SDK::V3`.
- `lib/salable/sdk/versions.rb`: the `Salable::Client` class for `v1`, the `Salable::Client.v2(...)` entry points and `Salable::ClientV2` classes for later versions, and `Salable::API_VERSIONS`.

Everything the versions share (authentication, retries, the User-Agent, the version header) is hand-written in `lib/salable/base_client.rb` and does not name a version. Changes that should survive regeneration belong there or in the other `lib/salable/*.rb` files. Changes to the API surface belong in the published spec; the SDK generates from it unmodified.

The specs are not committed either. `generate.sh` downloads each one into `specs/` on every run. It needs [Kiota](https://github.com/microsoft/kiota) 1.40, `jq`, and `curl`:

```bash
./scripts/generate.sh
```

The gem is built from the files on disk, so it includes the generated client even though git ignores it.

The Ruby generator is still marked preview by Kiota. The generated entry class is `SalableClient`. A class named `Salable` would shadow the `Salable` module, so `Salable::SDK` inside that class would not resolve. `scripts/generate.sh` also rewrites three bits of generator output in every version: operations with no response body call `send_no_response_content_async`, the empty file named after the namespace (`salable::_s_d_k.rb`) is removed because its name is not a valid Windows path, and numeric fields are read and written as floats.

`import` is not a Ruby keyword. The `/api/products/import` navigator is `import` and the HTTP path stays `/api/products/import`.

## Checks

Generate first. `require 'salable'` fails with a clear message when the generated client is absent.

```bash
./scripts/generate.sh
bundle install
bundle exec rubocop
bundle exec rake test
```

The PR workflow runs the same steps on Ruby 3.3, 3.4, and 4.0 and builds the gem.

One test checks every built version without naming any: each has an entry point, the right request builders, and sends its own `version` header.

## Commits and versions

Use conventional commits. `feat` and `fix` drive minor and patch releases. A breaking spec change uses `feat!:` or a `BREAKING CHANGE:` footer.

Publish the preview from the `beta` branch. semantic-release tags that branch as `v1.0.0-beta.1`, `v1.0.0-beta.2`, and so on, and marks the GitHub Release as a prerelease. The gem version drops the hyphen, because RubyGems would publish `1.0.0-beta.1` as `1.0.0.pre.beta.1`. The gem is `1.0.0.beta.1`.

Applications install that prerelease only when they opt in:

```ruby
gem 'salable-sdk', '>= 1.0.0.beta.1', '< 2'
```

`1.0.0` is published from `main`. A push to `main` tags the next stable version. The `beta` branch remains the prerelease line.

A push to `main` or `beta` runs the Release SDK workflow. The Salable API pipeline dispatches it when the published spec changes, and you can also run it by hand from the Actions tab. Every run downloads the spec for each version in `versions.json` once, runs the pull request checks on every supported Ruby version against those specs, then generates, tests, and releases from the same files. A dispatched run adds an empty `fix: openapi spec updated` commit so a patch version is cut.

## Publishing

semantic-release writes the gem version into `salable-sdk.gemspec`, tags the release, and builds the gem. The last steps of the `release` job in `.github/workflows/release.yml` push that gem with a GitHub Actions OpenID Connect trusted publisher. There is no RubyGems API key. The first push of a new gem also needs the repository variable `RUBYGEMS_OWNER`, set to the account ID shown on the pending trusted publishers page.

The `release` job uses the `release` GitHub environment. On RubyGems, the trusted publisher has to match that workflow exactly: owner `Salable`, repository `ruby-sdk`, workflow filename `release.yml`, environment name `release`. `salable-sdk` is a new gem, so create a pending trusted publisher with gem name `salable-sdk` and leave the workflow repository fields blank. After the first push, RubyGems turns that pending publisher into the trusted publisher for the gem.
