#!/usr/bin/env bash
# Regenerate lib/salable/sdk from the pinned OpenAPI document.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

kiota="${KIOTA:-kiota}"

"$kiota" generate \
  --openapi ./openapi.yaml \
  --output ./lib/salable/sdk \
  --language ruby \
  --class-name SalableClient \
  --namespace-name 'Salable::SDK' \
  --clean-output \
  --exclude-backward-compatible \
  --log-level error

# Kiota's Ruby generator calls send_async with a nil factory for operations
# that return no body. The adapter rejects that. Those calls publish as
# send_no_response_content_async, which still maps error bodies.
#
# It also writes an empty file named salable::_s_d_k.rb and requires it from
# every generated file. The colon is not a valid Windows filename, and the
# file defines nothing.
python3 - <<'PY'
from pathlib import Path

root = Path("lib/salable/sdk")
old_call = "return @request_adapter.send_async(request_info, nil, error_mapping)"
new_call = "return @request_adapter.send_no_response_content_async(request_info, error_mapping)"
require_line = __import__("re").compile(
    r"^require_relative ['\"](?:\./|\.\./)*salable::_s_d_k['\"]\n",
    __import__("re").MULTILINE,
)

for path in root.rglob("*.rb"):
    text = path.read_text()
    updated = text.replace(old_call, new_call)
    updated = require_line.sub("", updated)
    if updated != text:
        path.write_text(updated)

for path in root.rglob("*::*"):
    path.unlink()
PY
