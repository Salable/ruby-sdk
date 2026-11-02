#!/usr/bin/env bash
# Publish the gem built from the version semantic-release just wrote.
set -euo pipefail

if [[ -z "${RUBYGEMS_API_KEY:-}" ]]; then
  echo "RUBYGEMS_API_KEY is not set" >&2
  exit 1
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

umask 077
mkdir -p "${HOME}/.gem"
printf ':rubygems_api_key: %s\n' "$RUBYGEMS_API_KEY" > "${HOME}/.gem/credentials"
rm -f ./*.gem
gem build salable-sdk.gemspec
gem push ./*.gem
