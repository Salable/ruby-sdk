#!/usr/bin/env bash
# Build one Kiota client per API version listed in versions.json, plus the entry
# points that select them. v1 is the plain client, Salable::Client.new(...), in the
# namespace Salable::SDK. Every later version is a factory on it,
# Salable::Client.v2(...), in Salable::SDK::V2. That mapping is permanent:
# Salable::Client.new never moves to a newer version. See CONTRIBUTING.md.
#
# Each entry's spec is a URL or a path relative to the repository root. To build a
# version from another spec without editing the map, set SALABLE_SPEC_<VERSION>,
# for example SALABLE_SPEC_V1=./openapi.yaml.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

kiota="${KIOTA:-kiota}"
map="versions.json"

# versions.json documents its own fields under "about" and "fields". Only the
# "versions" list is read.
list="$(mktemp)"
trap 'rm -f "$list"' EXIT
jq '.versions' "$map" > "$list"
out="lib/salable/sdk"
entry="$out/versions.rb"

jq -e '
  type == "array" and length > 0
  and all(.[];
    (.version | type == "string" and test("^v[0-9]+$"))
    and (.spec | type == "string" and length > 0)
    and (.status == "active" or .status == "deprecated")
    and ((.sunset // "2000-01-01") | type == "string" and test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$")))
  and ([.[].version] | length == (unique | length))
  and any(.[]; .status == "active")
' "$list" > /dev/null || {
  echo "generate: \"versions\" in $map must be a non-empty list of {version: \"vN\", spec, status: active|deprecated, sunset?: YYYY-MM-DD} with unique versions and at least one active" >&2
  exit 1
}

rm -rf "$out" specs
mkdir -p "$out" specs

newest_active="$(jq -r '[.[] | select(.status == "active") | .version] | sort_by(ltrimstr("v") | tonumber) | last' "$list")"

plain="v1"
has_plain=false
plain_warning=""
requires=""
factories=""
classes=""
names=""

# v1 is generated first: it owns $out itself, and later versions sit in $out/vN.
while IFS=$'\t' read -r version spec status sunset; do
  upper="V${version#v}"
  override="SALABLE_SPEC_${upper}"
  spec="${!override:-$spec}"

  if [[ "$spec" =~ ^https?:// ]]; then
    curl -fsSL "$spec" -o "specs/$version.yaml"
    spec="specs/$version.yaml"
  fi
  [[ -f "$spec" ]] || { echo "generate: spec for $version not found at $spec" >&2; exit 1; }

  target="$out/$version"
  namespace="Salable.SDK.$upper"
  require_path="$version/salable_client"
  if [[ "$version" == "$plain" ]]; then
    target="$out"
    namespace="Salable.SDK"
    require_path="salable_client"
  fi

  "$kiota" generate \
    --openapi "$spec" \
    --output "$target" \
    --language ruby \
    --class-name SalableClient \
    --namespace-name "$namespace" \
    --exclude-backward-compatible \
    --log-level error

  warning=""
  if [[ "$status" == "deprecated" ]]; then
    message="Salable API $version is deprecated"
    [[ -n "$sunset" ]] && message+=" and stops working after $sunset"
    message+=". Use Salable::Client.$newest_active."
    [[ "$newest_active" == "$plain" ]] && message="${message%Salable::Client.$plain.}Salable::Client.new."
    warning="
      BaseClient.warn_deprecated('$version', '$message')"
  fi

  names+="${names:+ }$version"
  requires+="require_relative '$require_path'
"

  if [[ "$version" == "$plain" ]]; then
    has_plain=true
    plain_warning="$warning"
    continue
  fi

  factories+="
    # Returns a client for Salable API $version. Its request builders and models are the
    # $version shapes, and every request sends version: $version.
    def self.$version(api_key, **options)
      Client$upper.new(api_key, **options)
    end
"
  classes+="
  # Client for Salable API $version. Create one with Salable::Client.$version.
  class Client$upper < BaseClient
    API_VERSION = '$version'

    def initialize(api_key, base_url: nil, http_client: nil, adapter: nil, adapter_args: [].freeze)$warning
      super(api_key, API_VERSION, base_url: base_url, http_client: http_client, adapter: adapter,
                                  adapter_args: adapter_args)
      @api = SDK::${upper}::SalableClient.new(request_adapter).api
    end
  end
"
done < <(jq -r 'sort_by(.version | ltrimstr("v") | tonumber) | .[] | [.version, .spec, .status, (.sunset // "")] | join("\t")' "$list")

if $has_plain; then
  client="  # Reusable client for the Salable API. Salable::Client.new('your-api-key') is the $plain
  # client: its request builders and models are the $plain shapes, and every request
  # sends version: $plain. Later API versions are separate clients created from here,
  # for example Salable::Client.v2(...).
  class Client < BaseClient
    API_VERSION = '$plain'

    def initialize(api_key, base_url: nil, http_client: nil, adapter: nil, adapter_args: [].freeze)$plain_warning
      super(api_key, API_VERSION, base_url: base_url, http_client: http_client, adapter: adapter,
                                  adapter_args: adapter_args)
      @api = SDK::SalableClient.new(request_adapter).api
    end
$factories  end

  # Non-2xx responses from API $plain raise this generated error. response_status_code is the HTTP status.
  ErrorResponseBody = SDK::Models::ErrorResponseBody"
else
  client="  # Entry points for the Salable API clients, for example Salable::Client.v2(...).
  # API $plain has been removed from this package, so Salable::Client.new raises.
  class Client < BaseClient
    def self.new(*, **)
      raise NotImplementedError,
            'salable: API $plain has been removed from this package. Use Salable::Client.$newest_active.'
    end
$factories  end"
fi

cat > "$entry" <<RUBY
# frozen_string_literal: true

# Written by scripts/generate.sh from versions.json. Do not edit.

$requires
module Salable
  # API versions this package was built with, oldest first.
  API_VERSIONS = %w[$names].freeze

$client
${classes}end
RUBY
