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
#
# OpenAPI numeric fields are emitted as an unqualified Double model. Kiota
# does not generate that class, so parsing a JSON number raises NameError.
# Those fields are floats. JSON integers are accepted by get_float_value.
python3 - <<'PY'
import re
from pathlib import Path

root = Path("lib/salable/sdk")
old_call = "return @request_adapter.send_async(request_info, nil, error_mapping)"
new_call = "return @request_adapter.send_no_response_content_async(request_info, error_mapping)"
require_line = re.compile(
    r"^require_relative ['\"](?:\./|\.\./)*salable::_s_d_k['\"]\n",
    re.MULTILINE,
)
double_read = re.compile(
    r"@(?P<ivar>\w+) = n\.get_object_value\(lambda \{\|pn\| Double\.create_from_discriminator_value\(pn\) \}\)"
)

for path in root.rglob("*.rb"):
    text = path.read_text()
    updated = text.replace(old_call, new_call)
    updated = require_line.sub("", updated)
    ivars = double_read.findall(updated)
    updated = double_read.sub(r"@\g<ivar> = n.get_float_value()", updated)
    for ivar in ivars:
        updated = re.sub(
            rf"writer\.write_object_value\(([^,\n]+), @{ivar}\)",
            rf"writer.write_float_value(\1, @{ivar})",
            updated,
        )
    if updated != text:
        path.write_text(updated)

for path in root.rglob("*::*"):
    path.unlink()
PY
