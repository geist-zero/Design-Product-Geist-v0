#!/usr/bin/env bash
# Merge a JSON fragment into .cursor/deploy-manifest.json (shallow object merge).
# Usage: bash merge-deploy-manifest.sh <manifest-path> <fragment-json>
set -euo pipefail

MANIFEST="$1"
FRAGMENT="$2"

if [[ ! -f "$MANIFEST" ]]; then
  echo "$FRAGMENT" > "$MANIFEST"
  exit 0
fi

python3 - "$MANIFEST" "$FRAGMENT" <<'PY'
import json, sys
manifest_path, fragment = sys.argv[1], sys.argv[2]
try:
    with open(manifest_path) as f:
        base = json.load(f)
    if not isinstance(base, dict):
        base = {}
except Exception:
    base = {}
frag = json.loads(fragment)
base.update(frag)
with open(manifest_path, "w") as f:
    json.dump(base, f, indent=2)
    f.write("\n")
PY
