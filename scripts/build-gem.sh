#!/usr/bin/env bash
# Build the gem from the version semantic-release just wrote.
# Pushing happens in the release workflow, which authenticates with
# RubyGems trusted publishing.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

rm -f ./*.gem
gem build salable-sdk.gemspec
